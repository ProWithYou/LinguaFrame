# Changelog

## v0.0.8

- Consolidated time criterion, subtitle boundary, and grouping controls in one settings card; removed the duplicate workspace subtitle-add control.
- Replaced playback action buttons with an on/off segmented control.
- Added Audio criterion: sample per-language video/audio RMS levels, ignore silence runs shorter than 250 ms, align source cue start/end to nearby detected speech edges, preserve subtitle text, and draw a per-cue waveform in the group timeline.
- Threshold defaults to -38 dBFS and can be adjusted.

## v0.0.9

- The first press of the player Play button starts full cross-play; the full cross-play toggle is selected by default.
- Clicking a timeline caption during cross-play restarts the queue from that caption, follows language-track order for the rest of its group, then continues through later groups.
- Timeline clicks during active cross-play seek to that cue even when the selected time criterion is sentence selection.

## v0.0.10

- Load media metadata at normal playback speed before applying accelerated audio analysis.
- Report the selected media filename and browser media error details when decoding fails.

## v0.0.11

- Added a bundled single-thread FFmpeg WebAssembly decoder fallback for audio analysis when Safari or another browser cannot decode the selected media natively.
- FFmpeg extracts mono 8 kHz PCM for the selected or language-matched audio stream; analysis remains local in the browser.
- Requires localhost or HTTPS, with an input limit of 512 MB to control browser memory use. Browser playback still depends on the browser’s own supported playback codecs.

## v0.0.12

- Set maximum time overlap as the default grouping criterion for new study materials.
- Within each group, use its widest cue as the timing anchor and combine overlapping split cues from other languages into one timeline row and one playback item, while preserving the source subtitle cues.

## v0.0.13

- Added a top-level Speaker Talks library that groups saved study projects by speaker name and lets users reopen a project or visit its JW.org source URL.
- Added editable talk title, speaker names, and JW.org source URL metadata to each study project.


## v0.0.14

- Reworked the empty study screen into two clear entry methods: JW.org link import and local video/subtitle uploads.
- Added JW public media metadata lookup with automatic title and speaker extraction when the title uses a `Speaker: Talk` prefix.
- Added selectable language import, with missing subtitle languages skipped and reported.
- Added a per-import choice between streaming remote media and saving selected language videos on this device.
- Extended playback media sources to support either local blobs or JW streaming URLs.


## v0.0.15

- Read `wtlocale` from JW finder links.
- Automatically preselect every supported app language reported by the JW media metadata, so a KO link also selects English (E) when available.
- Skip language variants without readable subtitle tracks.
- Fixed the app's `en-US` to JW `E` mapping and canonical English project track mapping.


## v0.0.16

- Streaming imports now default to the link's language only; local-save imports default to all supported languages exposed by JW metadata.
- Users can still change the selected languages before import.


## v0.0.17

- Moved timeline and playback settings from the side panel into a speech-bubble popover opened by a settings icon beside the timeline heading.
- Replaced three separate selectors with one combined preset selector for subtitle timing, boundary alignment, and grouping.
- Kept audio threshold and reanalysis controls inside the popover when the audio preset is active.


## v0.0.18

- Fixed maximum-time-overlap grouping so split captions are assigned by comparing each cue against all longer cues, rather than only one representative cue per provisional group.
- Concatenates split cues from the same language after assignment, so two adjacent English cues overlapping one longer Korean cue appear as one English row in the same group.


## v0.0.19

- Resized the player frame to each video's decoded native aspect ratio to remove side letterboxing caused by a fixed frame ratio.
- Added distinct, state-aware icons for the layout, caption-focus, and video-focus modes; the fullscreen/exit control remains visually separate.


## v0.0.20

- Added a maximum-overlap completion pass: groups with fewer active subtitle languages than the project are merged into the adjacent group with the greatest total cue overlap.
- Allows overlap-based merging even when groups share a language; the later maximum-overlap pass joins same-language fragments into one row.


## v0.0.21

- The import confirmation now transitions to the study workspace immediately and shows a visible progress banner.
- Adds each successful language as it completes and reports skipped languages or errors in the interface.
- If every language fails, returns to the language selection dialog with the failure reason.


## v0.0.22

- Added an immediate import progress dialog with a spinner, current language, and completed/total count.
- The progress dialog stays visible until imports finish; clicking its backdrop does not dismiss it.


## v0.0.23

- Restored the missing screen-mode icon updater that caused a runtime exception during render and stopped the JW import confirmation flow.
- Wrapped the full import start/render sequence in error handling so failures return a visible reason and re-enable the action button.


## v0.0.24

- Consolidated the timeline settings into three modes: preserve source subtitles, group by time overlap, and align boundaries to audio before grouping.
- Made time-overlap grouping the default and normalized older fine-grained grouping settings into the consolidated modes.
