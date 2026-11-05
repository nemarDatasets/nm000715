# Review packet: figshare_collection_6429713

- cid: figshare_collection:6429713 | family: snirf | census format: snirf | device: unknown | licence: CC-BY-4.0 | census hours 141.27 | census participants 60
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/figshare_collection_6429713/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/f39c2bb7ec/scripts/fnirs_bids (commit f39c2bb7ec)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/f39c2bb7ec/scripts/fnirs_bids/configs/figshare_collection_6429713.json

## Gate report
```json
{
 "id": "figshare_collection_6429713",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 14071,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 9848,
   "warning:JSON_KEY_RECOMMENDED": 4222,
   "warning:EVENTS_TSV_MISSING": 1
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 469,
  "ok": 469,
  "data_exact": 469,
  "n_times_ok": 469,
  "time_equal": 469,
  "mne_ok": 469
 },
 "events": {
  "expected": 6861,
  "tsv": 6861,
  "src_stim_rows": 7190,
  "duplicate_rows": 315,
  "placeholder_rows": 14,
  "from_source_events_tsv": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 2822,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 2822,
 "bytes": 4165190283,
 "subjects": 60,
 "hours": 141.278,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format snirf; formats seen {'snirf': 469, 'duplicates_by_fingerprint': 0, 'added_from_listing': 0, 'listing_copies': 0}; selected 469; ok 469; fail 0; subjects 60 (census measured 52); hours 141.278; subject rules {'bids': 469}
- errors: 0
- first and last recordings (of 469):
  - {"bids": "sub-A1/nirs/sub-A1_task-ExpNovPatternCutting_nirs.snirf", "n_times_src": 26500, "n_times_out": 26500, "n_ch_src": 66, "data_exact": true, "time_equal": true, "events_src": 10, "events_tsv": 10, "events_from": "snirf_stim", "fs": 25.0, "duration_s": 1060.0, "pos_dim": 2, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 66}}
  - {"bids": "sub-A2/nirs/sub-A2_task-ExpNovPatternCutting_nirs.snirf", "n_times_src": 27400, "n_times_out": 27400, "n_ch_src": 66, "data_exact": true, "time_equal": true, "events_src": 10, "events_tsv": 10, "events_from": "snirf_stim", "fs": 25.0, "duration_s": 1096.0, "pos_dim": 2, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 66}}
  - {"bids": "sub-R1/nirs/sub-R1_task-ExpNovPatternCutting_nirs.snirf", "n_times_src": 28750, "n_times_out": 28750, "n_ch_src": 66, "data_exact": true, "time_equal": true, "events_src": 10, "events_tsv": 10, "events_from": "snirf_stim", "fs": 25.0, "duration_s": 1150.0, "pos_dim": 2, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 66}}
  - {"bids": "sub-tESsubS9/ses-3BS2/nirs/sub-tESsubS9_ses-3BS2_task-ShortTermtESPatternCutting_nirs.snirf", "n_times_src": 3954, "n_times_out": 3954, "n_ch_src": 72, "data_exact": true, "time_equal": true, "events_src": 16, "events_tsv": 12, "events_from": "snirf_stim", "fs": 7.8125, "duration_s": 506.112, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 72}}
  - {"bids": "sub-tESsubS9/ses-4S/nirs/sub-tESsubS9_ses-4S_task-ShortTermtESPatternCutting_nirs.snirf", "n_times_src": 4276, "n_times_out": 4276, "n_ch_src": 72, "data_exact": true, "time_equal": true, "events_src": 16, "events_tsv": 12, "events_from": "snirf_stim", "fs": 7.8125, "duration_s": 547.328, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 4, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 72}}
- aggregates over recordings: {'data_exact': 469, 'time_equal': 469, 'mne_ok': 469, 'optodes_differ_from_first_run': 0, 'pos_dim_2': 134, 'events_from_snirf_stim': 469, 'pos_dim_3': 335}

## Tree (top level + first subject; tree total 2822 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-A1
- sub-A2
- sub-C1
- sub-C2
- sub-C3
- sub-C4
- sub-C5
- sub-R1
- sub-R10
- sub-R11
- sub-R12
- sub-R2
- sub-R3
- sub-R4
- sub-R5
- sub-R6
- sub-R7
- sub-R8
- sub-R9
- sub-S1

## dataset_description.json
```
{
  "Name": "Assessment of Surgical TAsks Using Neuroimaging Dataset (ASTaUND) (fNIRS)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Kamat, Anil",
    "Eastmond, Condell",
    "Gao, Yuanyuan",
    "Nemani, Arun",
    "Yanik, Erim",
    "Cavuoto, Lora",
    "Hackett, Matthew",
    "Norfleet, Jack",
    "Schwaitzberg, Steven",
    "De, Suvranu",
    "Intes, Xavier"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.6084/m9.figshare.c.6429713",
    "https://doi.org/10.1038/s41597-023-02603-3"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "f39c2bb7ec",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.6084/m9.figshare.c.6429713",
      "URL": "https://doi.org/10.6084/m9.figshare.c.6429713"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1038/s41597-023-02603-3)."
}

```
## participants.tsv
```
participant_id	group
sub-A1	Expert-Novice
sub-A2	Expert-Novice
sub-C1	Learning_Curve
sub-C2	Learning_Curve
sub-C3	Learning_Curve
sub-C4	Learning_Curve
sub-C5	Learning_Curve
sub-R1	Expert-Novice
sub-R10	Expert-Novice
sub-R11	Expert-Novice
sub-R12	Expert-Novice
sub-R2	Expert-Novice
sub-R3	Expert-Novice
sub-R4	Expert-Novice
sub-R5	Expert-Novice
sub-R6	Expert-Novice
sub-R7	Expert-Novice
sub-R8	Expert-Novice
sub-R9	Expert-Novice
sub-S1	Learning_Curve
sub-S2	Learning_Curve
sub-S3	Learning_Curve
sub-S4	Learning_Curve
sub-S5	Learning_Curve
sub-S6	Learning_Curve
sub-S7	Learning_Curve
sub-S8	Learning_Curve
sub-ShamL11	Long-Term_tES
sub-ShamL18	Long-Term_tES
sub-ShamL24	Long-Term_tES
sub-ShamL25	Long-Term_tES
sub-ShamL26	Long-Term_tES
sub-ShamL3	Long-Term_tES
sub-ShamL6	Long-Term_tES
sub-tDCSL14	Long-Term_tES
sub-tDCSL15	Long-Term_tES
sub-tDCSL19	Long-Term_tES
sub-tDCSL22	Long-Term_tES
sub-tDCSL4	Long-Term_tES
sub-tDCSL5	Long-Term_tES
sub-tDCSL7	Long-Term_tES
sub-tESsubS1	Short-Term_tES
sub-tESsubS10	Short-Term_tES
sub-tESsubS11	Short-Term_tES
sub-tESsubS12	Short-Term_tES
sub-tESsubS2	Short-Term_tES
sub-tESsubS3	Short-Term_tES
sub-tESsubS4	Short-Term_tES
sub-tESsubS5	Short-Term_tES
sub-tESsubS6	Short-Term_tES
sub-tESsubS7	Short-Term_tES
sub-tESsubS8	Short-Term_tES
sub-tESsubS9	Short-Term_tES
sub-tRNSL10	Long-Term_tES
sub-tRNSL13	Long-Term_tES
sub-tRNSL17	Long-Term_tES
sub-tRNSL2	Long-Term_tES
sub-tRNSL21	Long-Term_tES
sub-tRNSL23	Long-Term_tES
sub-tRNSL9	Long-Term_tES

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  },
  "group": {
    "Description": "Group as given in the source"
  }
}

```
## README
```
# Assessment of Surgical TAsks Using Neuroimaging Dataset (ASTaUND) (fNIRS)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Labeled Datasets using functional near infrared spectroscopic recordings on a simulated laparoscopic training

## Source

- Repository: figshare (figshare_collection:6429713)
- Dataset DOI: https://doi.org/10.6084/m9.figshare.c.6429713
- URL: https://doi.org/10.6084/m9.figshare.c.6429713
- Creators (repository metadata): Kamat, Anil; Eastmond, Condell; Gao, Yuanyuan; Nemani, Arun; Yanik, Erim; Cavuoto, Lora; Hackett, Matthew; Norfleet, Jack; Schwaitzberg, Steven; De, Suvranu; Intes, Xavier
- Publication year: 2023
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.1038/s41597-023-02603-3 (Assessment of Surgical Tasks Using Neuroimaging Dataset (ASTaUND)) [paper link (confirmed, repo;reverse;title)]

## Contents of this copy

- Recordings converted: 469 of 469 selected (snirf files in the release); subjects: 60; total duration: 141.278 h.
- fNIRS recording files found by the census, by format: {'snirf': 469}. Only the snirf files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'csv': 28, 'xlsx': 4, 'm': 1}. They stay available from the source repository.
- Tasks (BIDS task labels): ExpNovPatternCutting, LearningCurvePatternCutting, LongTermtESPatternCutting, ShortTermtESPatternCutting.
- Wavelengths (census, nm): 760; 850.
- Signal type (census): BIDS channels.tsv units: unknown; raw CW intensity (SNIRF dataType 1).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 32724}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 60 converted subjects. Columns group come from the source participants.tsv or the recording file headers (60 subjects).
- The release holds four studies (column group): Expert-Novice, Learning_Curve (FLS-trained S and control C), Long-Term_tES (Sham/tDCS/tRNS in the label), Short-Term_tES (crossover sham/tRNS, labels tESsubS*).
- Wavelengths differ by study (from the SNIRF probe): Expert-Novice and Learning_Curve 690/830 nm, tES studies 760/850 nm.
- Demographic tables (EN-LC_Demographics.xlsx, tES_Demography_Long_tDCS_tRNS_Sham.csv) are in the source release and were not merged.
- Census value, population: Healthy (source: paper (gold)).

## Conversion

- SNIRF files were copied object by object (signals, time, probe, stimuli and auxiliary groups unchanged). Only /nirs/metaDataTags was rewritten: SubjectID set to the BIDS label, MeasurementDate reduced to year-month-01 (or set to unknown when the tag held no date), and tags outside a technical allow-list (units, manufacturer, model, software version, measurement time of day) dropped.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 469 of 469 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.

## Optode positions

- Positions stored in the source files were kept as they are (dimensions seen: [2, 3]). The coordinate frame is not stated in the files, so coordsystem.json says Other.
- Census position class: (b) 3D positions, subject/unstated frame.

## Events

- 6861 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.
- 315 stimulus rows repeat another row exactly (the source files carry duplicate stim groups, as Homer3 exports do); each event is listed once in events.tsv. The SNIRF files keep the source stim groups.
- 14 placeholder stimulus entries (a condition with no trials stored as a single 0) are not events and are not listed.
- trial_type 1 and 2 are the two stimulus codes stored in the source SNIRF files; their meaning is described in the associated paper. One recording (Learning_Curve S5, Retention) has no stimulus in the source.
- Condition labels found by the census: 1; 2.

## Known gaps

- Raw.zip is a second copy of the same recordings and was not converted; one raw file (Expert-Novice R9, FLSa, 50 Hz) has no counterpart in the authors' BIDS release and is not included.
- Session labels keep the source phase/condition codes without the underscore (e.g. 2S = sham, 2T = tRNS in the short-term tES crossover; 12Transfer, RetentionTransfer).


```
## sample sub-A1/nirs/sub-A1_task-ExpNovPatternCutting_nirs.json
```
{
  "TaskName": "ExpNovPatternCutting",
  "SamplingFrequency": 25.0,
  "NIRSChannelCount": 66,
  "NIRSSourceOptodeCount": 8,
  "NIRSDetectorOptodeCount": 24,
  "RecordingDuration": 1060.0,
  "RecordingType": "continuous",
  "ACCELChannelCount": 0,
  "GYROChannelCount": 0,
  "MAGNChannelCount": 0,
  "MISCChannelCount": 1
}

```
## sample sub-A1/nirs/sub-A1_task-ExpNovPatternCutting_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 690	NIRSCWAMPLITUDE	S1	D1	690.0	n/a	good
S1_D2 690	NIRSCWAMPLITUDE	S1	D2	690.0	n/a	good
S1_D17 690	NIRSCWAMPLITUDE	S1	D17	690.0	n/a	good
S2_D2 690	NIRSCWAMPLITUDE	S2	D2	690.0	n/a	good
S2_D3 690	NIRSCWAMPLITUDE	S2	D3	690.0	n/a	good
S2_D18 690	NIRSCWAMPLITUDE	S2	D18	690.0	n/a	good
S3_D3 690	NIRSCWAMPLITUDE	S3	D3	690.0	n/a	good
S3_D4 690	NIRSCWAMPLITUDE	S3	D4	690.0	n/a	good
S3_D19 690	NIRSCWAMPLITUDE	S3	D19	690.0	n/a	good
S4_D5 690	NIRSCWAMPLITUDE	S4	D5	690.0	n/a	good
S4_D6 690	NIRSCWAMPLITUDE	S4	D6	690.0	n/a	good
S4_D7 690	NIRSCWAMPLITUDE	S4	D7	690.0	n/a	good
S4_D8 690	NIRSCWAMPLITUDE	S4	D8	690.0	n/a	good
S4_D20 690	NIRSCWAMPLITUDE	S4	D20	690.0	n/a	good
S5_D7 690	NIRSCWAMPLITUDE	S5	D7	690.0	n/a	good
S5_D8 690	NIRSCWAMPLITUDE	S5	D8	690.0	n/a	good
S5_D9 690	NIRSCWAMPLITUDE	S5	D9	690.0	n/a	good
S5_D10 690	NIRSCWAMPLITUDE	S5	D10	690.0	n/a	good
S5_D21 690	NIRSCWAMPLITUDE	S5	D21	690.0	n/a	good
S6_D9 690	NIRSCWAMPLITUDE	S6	D9	690.0	n/a	good
S6_D10 690	NIRSCWAMPLITUDE	S6	D10	690.0	n/a	good
S6_D11 690	NIRSCWAMPLITUDE	S6	D11	690.0	n/a	good
S6_D12 690	NIRSCWAMPLITUDE	S6	D12	690.0	n/a	good
S6_D22 690	NIRSCWAMPLITUDE	S6	D22	690.0	n/a	good
S7_D11 690	NIRSCWAMPLITUDE	S7	D11	690.0	n/a	good
S7_D12 690	NIRSCWAMPLITUDE	S7	D12	690.0	n/a	good
S7_D13 690	NIRSCWAMPLITUDE	S7	D13	690.0	n/a	good
S7_D14 690	NIRSCWAMPLITUDE	S7	D14	690.0	n/a	good
S7_D23 690	NIRSCWAMPLITUDE	S7	D23	690.0	n/a	good
S8_D9 690	NIRSCWAMPLITUDE	S8	D9	690.0	n/a	good
S8
```
## sample sub-A1/nirs/sub-A1_task-ExpNovPatternCutting_events.tsv
```
onset	duration	trial_type	value
68.96	10.0	1	1.0
184.96	10.0	2	1.0
283.96	10.0	1	1.0
407.96	10.0	2	1.0
501.96	10.0	1	1.0
639.96	10.0	2	1.0
751.96	10.0	1	1.0
855.96	10.0	2	1.0
967.96	10.0	1	1.0
1055.96	10.0	2	1.0

```
## sample sub-A1/nirs/sub-A1_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	-60.0	90.0	n/a	n/a	n/a	n/a
S2	source	0.0	90.0	n/a	n/a	n/a	n/a
S3	source	60.0	90.0	n/a	n/a	n/a	n/a
S4	source	-60.0	0.0	n/a	n/a	n/a	n/a
S5	source	-20.0	0.0	n/a	n/a	n/a	n/a
S6	source	20.0	0.0	n/a	n/a	n/a	n/a
S7	source	60.0	0.0	n/a	n/a	n/a	n/a
S8	source	0.0	30.0	n/a	n/a	n/a	n/a
D1	detector	-60.0	60.0	n/a	n/a	n/a	n/a
D2	detector	-30.0	90.0	n/a	n/a	n/a	n/a
D3	detector	30.0	90.0	n/a	n/a	n/a	n/a
D4	detector	60.0	60.0	n/a	n/a	n/a	n/a
D5	detector	-80.0	20.0	n/a	n/a	n/a	n/a
D6	detector	-80.0	-20.0	n/a	n/a	n/a	n/a
D7	detector	-40.0	20.0	n/a	n/a	n/a	n/a
D8	detector	-40.0	-20.0	n/a	n/a	n/a	n/a
D9	detector	0.0	20.0	n/a	n/a	n/a	n/a
D10	detector	0.0	-20.0	n/a	n/a	n/a	n/a
D11	detector	40.0	20.0	n/a	n/a	n/a	n/a
D12	detector	40.0	-20.0	n/a	n/a	n/a	n/a
D13	detector	80.0	20.0	n/a	n/a	n/a	n/a
D14	detector	80.0	-20.0	n/a	n/a	n/a	n/a
D15	detector	-15.0	50.0	n/a	n/a	n/a	n/a
D16	detector	15.0	50.0	n/a	n/a	n/a	n/a
D17	detector	-65.0	90.0	n/a	n/a	n/a	n/a
D18	detector	0.0	85.0	n/a	n/a	n/a	n/a
D19	detector	65.0	90.0	n/a	n/a	n/a	n/a
D20	detector	-68.0	0.0	n/a	n/a	n/a	n/a
D21	detector	-28.0	0.0	n/a	n/a	n/a	n/a
D22	detector	12.0	0.0	n/a	n/a	n/a	n/a
D23	detector	52.0	0.0	n/a	n/a	n/a	n/a
D24	detector	0.0	35.0	n/a	n/a	n/a	n/a

```
## sample sub-A1/nirs/sub-A1_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "Only a flat 2-D probe layout (x, y; z absent or 0) is stored in the source file; z is n/a. These are layout coordinates, not anatomical positions, so no unit is given."
}

```
