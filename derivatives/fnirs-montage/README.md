# fnirs-montage derivative of nm000715 (tier T7p: channel positions stated in the dataset's paper)

This derivative (geomd0_v46, base commit `d5ad806eb3b47d749a464705b19893819d9923bb`) records the channel positions the dataset's paper states for the recordings of the montages listed in `montages.tsv`, read in the paper round of 11-12 Nov 2026 (evidence file `audit317/paper_montage_1111/evidence/nm000715.json`, numbering explicit_in_paper). The recordings' own 2D layout does not fit these positions (paper fit RMS 30.7 and 30.5 mm, above QA's 14.72 mm), so no optode position is written. Raw files are not modified.

## What is written

- `paper_placements.tsv`: one row per stated position; 42 rows of kind coordinate are the channel coordinates as the paper prints them (space and registration as stated).
- `paper_channels.tsv`: the 42 paper channels with their deposit source/detector and label; their positions are rows of `paper_placements.tsv` (column `placement_row`).
- `paper_evidence.tsv`: every evidence row of the paper round (DOI, section/table/figure, quote or figure reading) and what it is used for; `paper_placements.json` describes the columns.
- `montages.tsv`: 2 montages, tier T7p, state channels-only: `mb7ea5aae32b8fe3f` (14 recordings, 4.610 h); `mceb52fea40a77ea1` (120 recordings, 44.351 h).
- `montage_recordings.tsv`: their 134 recordings, `written` = channels-only (no `positions_id`: no optode positions).

## Positions are approximate

- Tier T7p (heuristic): positions are template positions of 10-10/10-5 labels stated in the papers, not measured.
- Tier T7p (heuristic): the positions are the channel coordinates the paper prints, not optode positions and not measured on the participants; they are not converted and not projected onto the scalp.
- Transform of `mb7ea5aae32b8fe3f` (T7p): none (channel coordinates as printed).
- Transform of `mceb52fea40a77ea1` (T7p): none (channel coordinates as printed).
- Left/right: the channel coordinates keep the sign the paper prints (MNI, x > 0 = right); no optode is placed, so no placement can be mirrored.
- Rebuilt by geomd0_v46 from the geomd0_v45 tree (manifest `c37510e0370fc6bdadab95cd1b3f7d73333596de6b33daf9bac580a4c1901846`): `paper_*.tsv`, `paper_placements.json` and the rows of `montages.tsv` and `montage_recordings.tsv` are byte-identical to it.
- This README was rewritten by geomd0_v47 (README only: the T7p sentence added). Every other file is byte-identical to the geomd0_v46 tree with manifest `536941c59ceeb4d422c40cba838dede276dd26307e952b2ed438b1db9076d1bb`.

## Space

fsaverage MRI (FreeSurfer surface RAS) coordinates in millimetres. fsaverage's talairach.xfm is the identity, so these are also MNI305 coordinates; MNI152 coordinates reported by a source were used as reported (MNI152 and MNI305 differ by a few millimetres).
