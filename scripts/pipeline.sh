cd 01_raw_proteomes

# Example (replace URLs with the exact RefSeq proteomes)

wget -O ecoli.faa "NCBI_PROTEOME_URL"
wget -O salmonella.faa "NCBI_PROTEOME_URL"
wget -O shigella.faa "NCBI_PROTEOME_URL"
wget -O pseudomonas.faa "NCBI_PROTEOME_URL"
wget -O acinetobacter.faa "NCBI_PROTEOME_URL"
wget -O bacillus.faa "NCBI_PROTEOME_URL"

##ORTHOFINDER

cd ..

orthofinder \
-f 01_raw_proteomes \
-S diamond \
-I 1.2 \
-T fasttree


##CHOOSE OG

cd Orthogroup_Sequences

ls | head

head OG0000200.fa

grep "^>" OG0000200.fa

##ANNOTATIONS OF THE OG

interpro, swissprot, uniprot, uniref50

##MULTIPLE SEQUENCE ALIGNMENT

conda activate mafft

mafft --auto OG0000200.fa \
> OG0000200_aligned.fa

head OG0000200_aligned.fa

##TRIM

conda activate trimal

trimal \
-in OG0000200_aligned.fa \
-out OG0000200_trimmed.fa \
-gappyout

head OG0000200_trimmed.fa

##PHYLO TREE

conda activate iqtree

iqtree2 \
-s OG0000200_trimmed.fa \
-m MFP \
-bb 1000 \
-alrt 1000
