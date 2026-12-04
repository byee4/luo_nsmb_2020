# Large-scale tethered function assays identify factors that regulate mRNA stability and translation

Luo E-C, Nathanson JL, Tan FE, Schwartz JL, Schmok JC, Shankar A, Markmiller S, Yee BA, Sathe S, Pratt GA, Scaletta DB, Ha Y, Hill DE, Aigner S, Yeo GW.
Nat Struct Mol Biol 27(10):989-1000 (2020). DOI: [10.1038/s41594-020-0477-6](https://doi.org/10.1038/s41594-020-0477-6). PMID 32807991.

This repo holds B. Yee's code for the paper (eCLIP peak annotation for Fig. 2e inputs and a BOLL metagene check for Fig. 2f).
All paths refer to TSCC storage. Nothing else in the paper's eCLIP, RNA-seq or screen analysis was done by B. Yee (see co-author section).

## Data accessions

- SuperSeries GSE117294 (BioProject PRJNA482133), subseries:
  - GSE117290 eCLIP, 56 libraries (14 RBPs x 2 replicates x IP/SMInput), SRA SRP154578, runs SRR11683564 onward (list in `permanent_data/SRR_Acc_List_ENCHING_ECLIP.txt` of the project folder).
  - GSE117293 HEK293T RNA-seq (50 samples).
  - GSE117291 polysome profiling (12 samples).
- The main text available to us does not print the accession; GSE117294 is the series whose `Series_pubmed_id` is 32807991.

## Contents

| File | What it does | Feeds |
|---|---|---|
| `01_annotate_peaks/annoation.sh` | 14 `annotator` calls (GENCODE v19, hg19) on the per-RBP significant-peak beds `<RBP>.peaks.l2inputnormnew.bed.compressed.bed.p3fc2.bed` (E.-C. Luo's inputs, l10p >= 3, l2fc >= 2) | Fig. 2e cluster region distribution (probable) |
| `02_metagene_BOLL/run_bedToBigBed.sh` | bed to bigBed for the BOLL overlapped peaks | Fig. 2f BOLL metagene (probable) |
| `02_metagene_BOLL/run_metagene.sh` | `rbp-maps plot_map.py --event metagene` with HepG2 top-TPM-transcript CDS/3'UTR/5'UTR annotations (TPM >= 1) | Fig. 2f BOLL metagene (probable) |

Script name `annoation.sh` is the original spelling.

## Tools and versions

- `annotator` (Yeo lab) with `gencode.v19.annotation.gtf.db`, `--species hg19`. Version not recorded in any surviving output.
- `rbpmaps` module / `/home/bay001/projects/codebase/rbp-maps` (https://github.com/YeoLab/rbp-maps), version not recorded.
- `ucsctools/377` (`bedToBigBed`).

## Notes

- `01_annotate_peaks/annoation.sh` was originally run on 15 RBPs. CPEB4 is not in the paper or GEO; the first commit has the script as run, the second removes the CPEB4 line.
- The significant-peak input beds are identical (md5) to those in the co-author's folder (checked for all 14 RBPs). The inputs were removed from the project folder when `permanent_data` was archived and survive in `/tscc/projects/ps-yeolab3/bay001/enching_ubap2l_20180601.tar.gz`.
- Threshold note. The inputs use P <= 10^-3 (l10p >= 3) and >= 4-fold (l2fc >= 2). The paper is not self-consistent: Results, "To determine binding sites at higher resolution...": "significant clusters were defined as those with P <= 10^-2 ... and >= 4-fold enrichment over SMInput"; Fig. 2 legend (2e) also P <= 10^-2; Methods, "Computational analysis of eCLIP sequencing data": "Peaks were deemed significant at >= 4-fold enrichment and P <= 10^-5". The P <= 10^-3 inputs are a subset of the Results/legend criterion. All 14 input beds have minimum l10p just above 3 and minimum l2fc just above 2, so they match the lab's later standard cutoff (P <= 10^-3, >= 4-fold), not the Methods (10^-5) or Results/legend (10^-2) values. Per B. Yee: early eCLIP analyses were kept conservative (most confident P values), some peaks looked real at P <= 10^-2 (likely what the legend reflects), and P <= 10^-3 was later chosen as the standard; the peak / non-peak boundary is fuzzy.
- Missing figure sources are tracked as issues #1-6 on the project repo (byee4/enching_ubap2l_20180601).
- Metagene. Methods, "Metagene mapping analyses" says transcripts with TPM < 1 were removed and the highest-TPM transcript per gene kept (ENCODE HepG2). `02_metagene_BOLL` uses that annotation (`..._topENSTbyTPM.wnoncoding.tpm1.bed`). The co-author's own batch metagene script (`metagene.sh`, same day) uses the older `HepG2_merged` annotations, so which version drew each panel in Fig. 2f/ED Fig. 2e-h is not settled; only BOLL was re-run here.
- Confirming step for the Fig. 2f BOLL link (still probable). The archive folder `check_metagene_plots/outputs/` (2020-05-02 14:47) holds the BOLL histogram/matrix tables and one rendered PNG, but no published figure image to compare. To confirm, compare the BOLL panel in Fig. 2f with `BOLL_R1R2overlapped...HepG2.meta.hist.txt` / the PNG there, or ask E.-C. Luo or the Yeo lab which annotation drew Fig. 2f.
- Left out (see git-ignored MANIFEST.md): 2018 metagene batch (HepG2/K562 merged annotations, includes FXR/FMRP/PKM2 peaks, does not match the Methods annotation), `check_binding_distribution_FMR1.ipynb` (FMRP, not this paper), 2023 Skipper (hg38) reprocessing manifest, SRA download and exploratory notebooks (post-publication; the exploratory notebook compares GEO peak CSVs to the co-author's files and traces to no panel).
- GEO processed files (peak `*.peak.foldchange.pvalue.csv`, bigWigs) were produced by the co-author's eCLIP pipeline (row counts for UBAP2L R1/R2, 111,504 / 139,964, equal the co-author's `peakClusters.normed.compressed` beds), not by code kept here.
- Notebooks: none included. No outputs, data or emails in tracked files.

## Datasets: raw and processed locations on TSCC

- eCLIP (GSE117290): processed GEO files (peak CSV + bigWig, 141 files) are in `/tscc/projects/ps-yeolab3/bay001/enching_ubap2l_20180601/permanent_data/GSE117294/`; the raw FASTQs and pipeline outputs are in the co-author's eCLIP project storage (paths in the git-ignored MANIFEST.md); SRA copies are the 56 runs in SRP154578.
- RNA-seq (GSE117293) and polysome (GSE117291): not verified. Not in this project folder. Co-author folders exist but were not matched to GEO: the co-author storage folders `enching/RNAseq` (`Yang_RANseq`) and `enching/polysome` (full paths in the git-ignored MANIFEST.md; `Corina_polysome`, `Cov2-polysome`, `Fred_polysome`, `MSI_polysome`).

## Co-author analyses (not included)

Git-ignored folder `en-ching_luo/` holds symlinks to En-Ching Luo's code (her account is retired).

| Analysis | Co-author | Code |
|---|---|---|
| eCLIP processing (STAR, CLIPper, input norm), manifests | En-Ching Luo | `en-ching_luo/enching/eclip/UBAP2L_paper_set2/001_results/ECLIP_eCLIPset2All_INPUT.yaml`, `en-ching_luo/enching/eclip/202004_UBAP2L-R56/001_results/ECLIP_eCLIP_UBAP2L_R56_INPUT.yaml` |
| Reproducible peaks (R1/R2 overlap) | En-Ching Luo | `en-ching_luo/enching/eclip/202004_UBAP2L-R56/016_newoverlap/overlap.sh`, `.../UBAP2L_paper_set2/007_overlapR1R2/scripts/R1R2_overlappedpeaks.yaml`, `.../007_02_overlap_filteredR1R2/scripts/filtered_R1R2_overlappedpeaks.fc2p2.yaml` |
| Peak annotation | En-Ching Luo | `en-ching_luo/enching/eclip/UBAP2L_paper_set2/003_peaks_annotation/annotator.sh` |
| Region-based fold enrichment (Fig. 2b-d) | En-Ching Luo | `en-ching_luo/enching/eclip/202004_UBAP2L-R56/008_regionnorm/*.sh` |
| Cluster region distribution (Fig. 2e) | En-Ching Luo | `en-ching_luo/notebooks/reprocessed_tetheringCLIP1/Peak_distribution-p3fc2.ipynb` |
| Metagene plots (Fig. 2f-h, ED Fig. 2e-h) | En-Ching Luo | `en-ching_luo/enching/eclip/202004_UBAP2L-R56/016_newoverlap/017_metagen_from016/scripts/metagene.sh` |
| Replicate correlation (ED Fig. 2c) | En-Ching Luo | `en-ching_luo/enching/eclip/202004_UBAP2L-R56/015_correlation/scripts/UBAP2L_R56_update.sh` |
| Repeat-family mapping (ED Fig. 5) | En-Ching Luo | `en-ching_luo/enching/eclip/202004_UBAP2L-R56/010_repmap/scripts/Repmap.R5.sh` |
| eCLIP vs RNA-seq integration (Fig. 3) | En-Ching Luo | `en-ching_luo/notebooks/reprocessed_tetheringCLIP1/fig3_redo.ipynb`, `CDF_region.ipynb`, `Try to plot fold change with CDF RNAseq.ipynb` |
| Polysome RNA-seq input | En-Ching Luo | `en-ching_luo/enching/polysome/MSI_polysome/RNASEQ_msi_polysome_INPUT.yaml` (probable) |
| RNA-seq DESeq2 (KD/OE), Fig. 3a-b | not stated | Not found |
| Luciferase tethering screen (Fig. 1) | not stated | Not found |
