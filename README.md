[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000715-blue)](https://doi.org/10.82901/nemar.nm000715)

# Assessment of Surgical TAsks Using Neuroimaging Dataset (ASTaUND)

This BIDS-NIRS conversion contains 469 raw continuous-wave fNIRS recordings from 60 participants in four studies of laparoscopic pattern cutting. Participants cut marked gauze using laparoscopic tools while watching a monitor. The recordings total 141.2783 hours.

## Source

Kamat, Anil; Eastmond, Condell; Gao, Yuanyuan; Nemani, Arun; Yanik, Erim; Cavuoto, Lora; Hackett, Matthew; Norfleet, Jack; Schwaitzberg, Steven; De, Suvranu; Intes, Xavier (2023). Assessment of Surgical TAsks Using Neuroimaging Dataset (ASTaUND). Figshare collection, version 1.

- Dataset DOI https://doi.org/10.6084/m9.figshare.c.6429713.v1
- Collection URL https://springernature.figshare.com/collections/Assessment_of_Surgical_TAsks_Using_Neuroimaging_Dataset_ASTaUND_/6429713/1
- [Data descriptor](https://doi.org/10.1038/s41597-023-02603-3) in Scientific Data. Please cite both the collection and the paper.
- The collection and this conversion use CC-BY-4.0 (see LICENSE). Figshare marks each of the four component items CC0.

## Scope and task labels

The conversion includes all 469 SNIRF files from [bids compliant.zip](https://doi.org/10.6084/m9.figshare.23643138.v1). The separate [Raw.zip](https://doi.org/10.6084/m9.figshare.23643336.v1) overlaps this archive and was excluded to avoid duplicate recordings. The original archives, 28 CSV files, four workbooks, the [MATLAB analysis script](https://doi.org/10.6084/m9.figshare.22101932.v1) and the [source README](https://doi.org/10.6084/m9.figshare.22096859.v1) remain upstream. Demographic tables were not merged. The group column in participants.tsv identifies each study.

| Task label | Study | Participants | Recordings | Recorded Hz | Optical channels |
|---|---|---:|---:|---|---:|
| ExpNovPatternCutting | Expert vs. novice | 14 | 14 | 25 (13 files), 50 (1 file) | 66 |
| LearningCurvePatternCutting | Learning curve | 13 | 120 | 20 | 64 |
| ShortTermtESPatternCutting | Short-term transcranial electrical stimulation | 12 | 61 | 7.8125 | 72 |
| LongTermtESPatternCutting | Long-term transcranial electrical stimulation | 21 | 274 | 7.8125 | 72 |

The source README counts 15 expert/novice recordings. One split segment (FLSa, 50 Hz) exists only in Raw.zip. The same README counts 60 short-term sessions and notes that one session was split. The BIDS archive contains both parts, labelled 1BS1a and 1BS1b, giving 61 files.

The 455 session directories use 29 distinct labels. Expert/novice recordings have no session directory. Session labels retain the source training day or phase with underscores removed. For short-term stimulation, 0PT denotes pretest, 1BS1 and 3BS2 precede stimulation, 2S and 4S follow sham, and 2T and 4T follow transcranial random noise stimulation. The order was counterbalanced.

## Acquisition and conversion

The expert/novice and learning curve studies used TechEn CW6 instruments at 690 and 830 nm. The source README gives 20 Hz for both studies. The expert/novice time vectors instead give the rates in the table. Both stimulation studies used NIRx NIRScout instruments at 760 and 850 nm and 7.8125 Hz (7.81 Hz rounded). The SNIRF time unit is marked unknown. Rates and event times interpret the time vectors in seconds.

Each source–detector pair contributes two wavelengths. The first two studies have 25 long pairs plus eight or seven short pairs respectively. Both stimulation studies have 28 long and eight short pairs. Detector counts include short-separation detectors. Each recording also contains one auxiliary signal, bringing total channel counts to 65, 67 or 73. The channels tables describe the optical measurements as NIRSCWAMPLITUDE with units n/a because the source does not specify physical intensity units.

The montage covers prefrontal, supplementary motor and primary motor areas relative to the 10–5 system. The coordinate frame is unspecified. The stimulation studies use centimetres for the stored coordinates. This gives a median source–detector separation of 26.2 mm and a maximum span of 159 mm, consistent with head dimensions. The source unit tag of mm would give 2.62 mm and 15.9 mm. The other studies use planar coordinates in mm.

The conversion preserves the original samples without filtering, cropping, scaling or resampling. SNIRF SubjectID matches the participant label without its BIDS prefix. MeasurementDate and MeasurementTime are set to unknown. The files were rebuilt without changing signal samples, time vectors, optode positions, stimuli or auxiliary data.

## Channel quality

- **Channels without usable signal**: we compared the median intensity of each channel with the median channel of the same recording. In 42 channel rows of 13 recordings it is below 0.1%. These rows are marked `bad`, with the reason in the channel tables. They are always both wavelengths of a pair: S4_D8 and S5_D8 in eight long-term stimulation recordings (`sub-ShamL11` ses-8, `sub-ShamL18` ses-8, `sub-tDCSL14` ses-8, `sub-tDCSL15` ses-8, `sub-tDCSL19` ses-4, `sub-tRNSL10` ses-12Transfer, `sub-tRNSL13` ses-7 and `sub-tRNSL17` ses-8), S3_D4 in `sub-ShamL18` ses-5, S1_D1 in `sub-tDCSL7` ses-1, and S2_D2 in three recordings of `sub-tESsubS3` (ses-0PT, ses-1BS1 and ses-2T).
- **Six more channels marked `bad`**: `S1_D1 760`, `S6_D25 850` and `S8_D19 850` in `sub-tDCSL5` ses-5b and `S4_D17 850` in `sub-tESsubS3` ses-1BS1 stay at the detector ceiling. `S8_D23 690` in `sub-S1` ses-Retention and `S7_D13 760` in `sub-tDCSL7` ses-4 receive too little light.
- **Weak channels to check**: 154 channel rows in 47 recordings are below 1% of the recording's typical channel intensity for at least half of the time, but the heartbeat test that would confirm a missing signal does not work in these recordings. They stay `good` and are listed in `code/qc/weak_channels.tsv`. Of the 47 recordings, 36 belong to the learning curve study.
- **Invalid values**: `sub-R10` contains 709 invalid values (708 infinite, one undefined) in six channels, all within the last 22 seconds. They are already in the source file and were kept. Exclude them before filtering.

## Events

The 468 events.tsv files contain 6,861 markers. The source README defines 1 as the start of a cutting trial and 2 as the end. Onsets are relative to the first sample. Marker durations are not trial lengths. Some markers were estimated or missing upstream, so the 3,657 starts and 3,204 ends cannot all be paired. One learning curve retention recording lacks markers. The tables omit 315 duplicate rows and 14 empty stimulus placeholders while the SNIRF files retain the source stimulus groups.

## Ethics

Kamat et al. report in the [Methods](https://doi.org/10.1038/s41597-023-02603-3) section of the data descriptor.

> The Institutional Review Boards of the University at Buffalo, Rensselaer Polytechnic Institute, and Massachusetts General Hospital (MGH) approved the studies. Written consent was obtained from each subject before starting the study.

## Directory layout

- Root metadata include dataset_description.json, participants.tsv, participants.json, task event dictionaries, CHANGES and LICENSE.
- Each sub-*/ tree contains SNIRF data, NIRS acquisition sidecars, channels, optodes, coordinate metadata and event tables where markers exist.
- code/ contains historical conversion, processing and quality-control scripts and reports. The conversion snapshot needs external source archives, census and plan inputs and label information that are excluded here. It does not reproduce subsequent header and metadata edits.
- derivatives/fnirs-montage/ documents paper-reported channel coordinates for the expert/novice and learning curve montages.
- derivatives/neuralreport/ contains the automated quality summary, including report.html and summary.json.
