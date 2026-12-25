# Assessment of Surgical TAsks Using Neuroimaging Dataset (ASTaUND)

The original source files (sourcedata/) are not part of this NEMAR copy: they were removed on 2026-12-25. Statements below about sourcedata/ describe earlier versions.

[![Paper DOI](https://img.shields.io/badge/Paper%20DOI-10.1038%2Fs41597--023--02603--3-blue)](https://doi.org/10.1038/s41597-023-02603-3)

NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). Please cite the original release.

## Original description (repository metadata, shortened)

Labeled Datasets using functional near infrared spectroscopic recordings on a simulated laparoscopic training


## Citation and contact

Kamat, Anil, Eastmond, Condell, Gao, Yuanyuan, Nemani, Arun, Yanik, Erim, Cavuoto, Lora, Hackett, Matthew, Norfleet, Jack, Schwaitzberg, Steven, De, Suvranu, Intes, Xavier. "Assessment of Surgical TAsks Using Neuroimaging Dataset (ASTaUND)". https://doi.org/10.6084/m9.figshare.c.6429713.v1 (Version 1). This deposit is a BIDS-NIRS conversion of that release preserving raw continuous-wave optical intensity sample values.

## Source

- Repository: figshare (figshare_collection:6429713)
- Dataset DOI: https://doi.org/10.6084/m9.figshare.c.6429713.v1 (Version 1)
- URL: https://springernature.figshare.com/collections/Assessment_of_Surgical_TAsks_Using_Neuroimaging_Dataset_ASTaUND_/6429713/1
- Creators (repository metadata): Kamat, Anil; Eastmond, Condell; Gao, Yuanyuan; Nemani, Arun; Yanik, Erim; Cavuoto, Lora; Hackett, Matthew; Norfleet, Jack; Schwaitzberg, Steven; De, Suvranu; Intes, Xavier
- Publication year: 2023
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.1038/s41597-023-02603-3 (Assessment of Surgical Tasks Using Neuroimaging Dataset (ASTaUND)) [paper link (confirmed, repo;reverse;title)]


## Licence and ethics status (2026-12-11)

- Licence recorded for this deposit: CC-BY-4.0 (the DataCite record for Figshare collection 10.6084/m9.figshare.c.6429713.v1 declares CC-BY-4.0, and all four component Figshare items 10.6084/m9.figshare.23643138.v1, 23643336.v1, 22101932.v1, and 22096859.v1 declare CC0-1.0; compatible with CC-BY-4.0).
- Ethics approvals recorded in dataset_description.json: The Institutional Review Boards of the University at Buffalo, Rensselaer Polytechnic Institute, and Massachusetts General Hospital (MGH) approved the studies.


## At a glance

- 60 participant(s); 469 SNIRF recording(s); task(s): ExpNovPatternCutting, LearningCurvePatternCutting, LongTermtESPatternCutting, ShortTermtESPatternCutting; 64, 66, and 72 channels per recording; sampling 7.8125 (7.81 Hz), 20, 25, and 50 Hz (raw continuous-wave optical intensity preserved; details in Conversion below).

## Contents of this copy

- Recordings converted: 469 of 469 selected (snirf files in the release); subjects: 60; total duration: 141.278 h.
- fNIRS recording files found by the census, by format: {'snirf': 469}. Only the snirf files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'csv': 28, 'xlsx': 4, 'm': 1}. They stay available from the source repository.
- Tasks (BIDS task labels): ExpNovPatternCutting, LearningCurvePatternCutting, LongTermtESPatternCutting, ShortTermtESPatternCutting.
- Wavelengths (census, nm): 760; 850.
- Signal type: raw CW light intensity (SNIRF dataType 1). channels.tsv type (NIRSCWAMPLITUDE) and units (n/a) come from the SNIRF dataType, because the source BIDS channels.tsv files state type 'UNKNOWN' and units 'unknown', which BIDS does not allow; the status column is the one stated by the source channels.tsv.

## Participants

- participants.tsv lists the 60 converted subjects. Columns group come from the source participants.tsv or the recording file headers (60 subjects).
- The release holds four studies (column group): Expert-Novice, Learning_Curve (FLS-trained S and control C), Long-Term_tES (Sham/tDCS/tRNS in the label), Short-Term_tES (crossover sham/tRNS, labels tESsubS*).
- Wavelengths differ by study (from the SNIRF probe): Expert-Novice and Learning_Curve 690/830 nm, tES studies 760/850 nm.
- Demographic tables (EN-LC_Demographics.xlsx, tES_Demography_Long_tDCS_tRNS_Sham.csv) are in the source release and were not merged.
- Census value, population: Healthy (source: paper (gold)).

## Conversion

- SNIRF files were copied object by object (signals, time, probe, stimuli and auxiliary groups unchanged, except the SNIRF-layout fixes listed below). /nirs/metaDataTags was rewritten: SubjectID set to the BIDS label, MeasurementDate set to unknown (no acquisition date retained in SNIRF headers), and tags outside a technical allow-list (units, manufacturer, model, software version, measurement time of day) dropped.
- In 335 files metaDataTags LengthUnit is written as cm: the source states another unit for positions whose values fit only this one (see Known issues for the test); position values unchanged.
- Subject labels: upstream participant identifiers across the four sub-studies are preserved directly, with Short-Term_tES sub-S1..sub-S12 disambiguated as sub-tESsubS1..sub-tESsubS12 so they remain distinct from Learning_Curve sub-S1..sub-S8 across all 60 participants; no separate subject-code crosswalk table is distributed in the public tree.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 469 of 469 converted files open with mne.io.read_raw_snirf (MNE-Python).

## Known issues

- Optode position unit of the two tES studies (Long-Term_tES and Short-Term_tES, 335 runs): their source SNIRF files state LengthUnit mm, but the probe positions are centimetres (read as mm: median source-detector distance 2.62 mm, largest optode span 15.9 mm; read as cm: 26.2 mm and 159 mm). This copy keeps the values and writes LengthUnit cm in these SNIRF files and NIRSCoordinateUnits cm in their coordsystem.json (from version 1.0.4; earlier versions said mm). The Expert-Novice and Learning_Curve files store a flat 2-D layout in mm and are unchanged.
- Paper/report check, device.sampling_rate_hz: the data descriptor states Expert-Novice, Learning Curve: 20; tES studies: 7.8125 (7.81 Hz) (doi:10.6084/m9.figshare.c.6429713, attached document 22096859/README.md > README.md, paragraph 15); the deposited data show 7.8125 (7.81 Hz), 20, 25, 50 (match note: Paper reports20Hz for Expert-Novice/LearningCurve and7.8125 (7.81 Hz)Hz for tES. Actual14Expert-Novicefiles are13at25Hz+1at50Hz;120LearningCurve20Hz;335tES7.8125 (7.81 Hz)Hz. Keep actual per-recording file rates.). The data were kept as released (raw data are the reference).
- Paper/report check, placement.n_detectors: the data descriptor states tES studies: 19 (doi:10.1038/s41597-023-02603-3, page 2, paragraph 10); the deposited data show 27, 23, 24 (match note: Paper19 tESdetectors excludes8shortdetectors;files27includeall. TechEnfile23/24alsoinclude7/8shortdetectors;scope distinction,do not replace file counts.). The data were kept as released (raw data are the reference).
- Paper/report check, placement.n_channels: the data descriptor states Expert-Novice, Learning Curve: 25; tES studies: 28 (doi:10.6084/m9.figshare.c.6429713, attached document 22096859/README.md > README.md, paragraph 15); the deposited data show 33, 32, 36 (match note: Paper25/28 are longpairs. File32LearningCurve=25long+7short;36tES=28long+8short;33ExpertNovice=25long+8short. Difference is scope,totalpairvs longpair,not missingchannels.). The data were kept as released (raw data are the reference).
- Time unit: the SNIRF files of all 469 recordings declare the time unit 'unknown'. For 455 of them, a documented sampling rate of 7.8125 (7.81 Hz) or 20 Hz is consistent with seconds only. For the other 14, read as seconds, the time axes give a sampling rate of 25 Hz (13 recordings) or 50 Hz (1 recording), while the sampling rate documented for them, 20 Hz, is consistent with neither seconds nor milliseconds; no evidence supports milliseconds, and the time axes can be read as seconds. Signal data were not changed.

## Optode positions

- Positions stored in the source files were kept as they are (dimensions seen: [2, 3]). The coordinate frame is not stated in the files, so coordsystem.json says Other.
- Census position class: (b) 3D positions, subject/unstated frame.

## Events

- 6861 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.
- 315 stimulus rows repeat another row exactly (the source files carry duplicate stim groups, as Homer3 exports do); each event is listed once in events.tsv. The SNIRF files keep the source stim groups.
- 14 placeholder stimulus entries (a condition with no trials stored as a single 0) are not events and are not listed.
- trial_type 1 and 2 are the two stimulus codes stored in the source SNIRF files; their meaning is described in the associated paper. One recording (Learning_Curve S5, Retention) has no stimulus in the source.
- Condition labels found by the census (in the release files; not necessarily in events.tsv): 1; 2.

## Known gaps

- Raw.zip is a second copy of the same recordings and was not converted; one raw file (Expert-Novice R9, FLSa, 50 Hz) has no counterpart in the authors' BIDS release and is not included.
- Session labels keep the source phase/condition codes without the underscore (e.g. 2S = sham, 2T = tRNS in the short-term tES crossover; 12Transfer, RetentionTransfer).

## Source data, code and quality checks (version 1.0.3)

- sourcedata/figshare_6429713/: companion documentation, quality-analysis script (with hardcoded local user path replaced by a relative path), and provenance manifests (MANIFEST.tsv, EXCLUDED.tsv); the two redundant 3.2 GB original archives (bids compliant.zip and Raw.zip) have been omitted because they carried unredacted acquisition dates and exceeded scanner archive limits. All 469 BIDS SNIRF recordings preserve raw optical intensity values under sub-*/**/nirs/ (with MeasurementDate set to unknown), and the original archives remain at https://doi.org/10.6084/m9.figshare.c.6429713.v1.
- code/: the conversion code and inputs used for this copy, run.sh to reproduce it from sourcedata/, review and gate reports.
- code/processing/: one-command fNIRS processing (`python code/processing/fnirs_pipeline.py --config code/processing/config.py`), see code/processing/README.
- code/qc/: unit check OK; channel layout VARIES, 136 outlier recordings.

## Reproducing the corrected copy

- code/conversion/run.sh uses the fnirs-fix-1108 reproduction snapshot 2f8dfbcdfb and conversion inputs (sourcedata/conversion_inputs/{census_row.json,plan_row.json}) against the pinned upstream release https://doi.org/10.6084/m9.figshare.c.6429713.v1 (subject-code crosswalk tables, oversized census measurement dumps, and redundant shadow overlay copies are omitted from the public BIDS repository).

## Quality-control derivatives

- `derivatives/neuralreport/` contains the 4-file automated BIDS quality-control summary (`dataset_description.json`, `README.md`, `summary.json`, and `report.html`) generated during NEMAR curation under the CC-BY-4.0 licence; it is not part of the upstream Figshare collection.
- `derivatives/fnirs-montage/` records paper-reported channel coordinates (tier T7p).

## Paper and verification

- Data descriptor: Anil Kamat (first author) (2023). Assessment of Surgical Tasks Using Neuroimaging Dataset (ASTaUND). Scientific Data. https://doi.org/10.1038/s41597-023-02603-3
- Association with this dataset: confirmed (data statement: data descriptor of this figshare collection (same title) / deposit ReferencesAndLinks https://doi.org/10.6084/m9.figshare.c.6429713 and doi 10.1 ...; N: 14 + 13 + 12 + 21 = 60 participants in four studies / deposit Current exact main: 60 subjects; nirs469; task: FLS pattern cutting task / deposit Current tasks {"LongTermtESPatternCutting": 274, "LearningCurvePatternCutting": 120, "ShortTermtESPatternCutting": 61, ...; device: TechEn CW6 690/830 nm 20 Hz (25 long + 8 short) and NIRx NIRScout 760/850 nm 7.8125 (7.81 Hz) Hz (28 long + 8 short) / deposit Current NIRS metadata: {"Manufactur ...; authors: Kamat A, ..., Intes X (Scientific Data) / deposit same authors).
- Checked against this deposit at commit 4da76ba0503e (match in code/paper_match/match.json; every fact with deposit value, paper value, verdict, quote and source/page in code/paper_match/MATCH.md).
- Agrees (3): device.wavelengths_nm (Expert-Novice, Learning Curve: 690, 830; tES studies: 760, 8 ...); placement.n_sources (8); participants.n (60).
- Filled in from the data descriptor (2): NIRSPlacementScheme = montage relative to the 10-5 system, over prefrontal cortex, supplementary motor area, primary motor cortex (see README) in *_nirs.json (469 files) (doi:10.1038/s41597-023-02603-3, page 2, paragraph 9; rule: descriptive); EthicsApprovals = The Institutional Review Boards of the University at Buffalo, Rensselaer Polytechnic Institute, and Massachusetts Genera ... in dataset_description.json (doi:10.1038/s41597-023-02603-3, page 2, paragraph 7).
- Stated by the data descriptor, not in the BIDS metadata of this deposit (documented in MATCH.md, not written into data or participant files) (11): device.make (Expert-Novice, Learning Curve: TechEn; tES studies: NIRx); device.model (Expert-Novice, Learning Curve: CW6; tES studies: NIRScout); device.short_separation (yes); device.n_short (8); device.short_distance_mm (8); placement.sd_distance_mm (30-40, 8); placement.holder (fNIRS recording cap); placement.regions (prefrontal cortex, supplementary motor area, primary motor cortex); participants.age_mean (Expert-Novice novices: 31.33; Expert-Novice experts: 35.1; Learning Curve: 26.1; ...); participants.age_unit (years); participants.population (adults).
- Disagrees (3): device.sampling_rate_hz: deposit 7.8125 (7.81 Hz), 20, 25, 50, data descriptor Expert-Novice, Learning Curve: 20; tES studies: 7.8125 (7.81 Hz); placement.n_detectors: deposit 27, 23, 24, data descriptor tES studies: 19; placement.n_channels: deposit 33, 32, 36, data descriptor Expert-Novice, Learning Curve: 25; tES studies: 28. The data were kept; see Known issues.
- Ethics (data descriptor): "The Institutional Review Boards of the University at Buffalo, Rensselaer Polytechnic Institute, and Massachusetts General Hospital (MGH) approved the studies." (doi:10.1038/s41597-023-02603-3, page 2, paragraph 7); consent: "Written consent was obtained from each subject before start ing the study.".

## Identifier-screen note (added 2026-11-26)

The hardcoded Windows user path previously present in sourcedata/figshare_6429713/22101932/DataQualityAnalysis.m has been replaced with a relative path (`./Curated_Data/Long-Term_tES`).

## Directory layout
- `dataset_description.json`, `README.md`, `CHANGES`, `LICENSE`, `participants.tsv`, `participants.json`, `task-ExpNovPatternCutting_events.json`, `task-LearningCurvePatternCutting_events.json`, `task-LongTermtESPatternCutting_events.json`, `task-ShortTermtESPatternCutting_events.json`: BIDS root metadata and official CC-BY-4.0 license text.
- `sub-*/`: 60 subject directories containing 469 SNIRF fNIRS recordings across 4 surgical training tasks (`ExpNovPatternCutting`, `LearningCurvePatternCutting`, `LongTermtESPatternCutting`, `ShortTermtESPatternCutting`) with per-file `*_nirs.json`, `*_channels.tsv`, `*_events.tsv`, `*_optodes.tsv`, and `*_coordsystem.json`.
- `sourcedata/`: upstream Figshare collection manifests (`MANIFEST.tsv`, `EXCLUDED.tsv`), `DataQualityAnalysis.m`, provenance notes (`sourcedata/README`, `sourcedata/LICENCE-source.txt`), and conversion input summaries.
- `code/`: BIDS-NIRS conversion, QC, and paper-match scripts/reports.
- `derivatives/neuralreport/` and `derivatives/fnirs-montage/`: automated signal-quality report and optode montage coordinates.
