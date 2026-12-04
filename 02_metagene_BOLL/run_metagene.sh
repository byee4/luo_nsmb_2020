module load rbpmaps;

python /home/bay001/projects/codebase/rbp-maps/maps/plot_map.py \
--event metagene \
--peak /home/bay001/projects/enching_ubap2l_20180601/permanent_data/check_metagene_plots/inputs/BOLL_R1R2overlapped.peaks.bed.fc2p2.annotated.fixcol.bed.sorted.bed.bb \
--output /home/bay001/projects/enching_ubap2l_20180601/permanent_data/check_metagene_plots/outputs/BOLL_R1R2overlapped.peaks.bed.fc2p2.annotated.fixcol.bed.sorted.bed.bb.HepG2.png \
--annotations \
/home/bay001/projects/enching_ubap2l_20180601/permanent_data/check_metagene_plots/inputs/hg19_v19_cds.transcripts.HepG2_topENSTbyTPM.wnoncoding.tpm1.bed \
/home/bay001/projects/enching_ubap2l_20180601/permanent_data/check_metagene_plots/inputs/hg19_v19_three_prime_utrs.transcripts.HepG2_topENSTbyTPM.wnoncoding.tpm1.bed \
/home/bay001/projects/enching_ubap2l_20180601/permanent_data/check_metagene_plots/inputs/hg19_v19_five_prime_utrs.transcripts.HepG2_topENSTbyTPM.wnoncoding.tpm1.bed \
--annotation_type cds 3utr 5utr \
--normalization_level 0
