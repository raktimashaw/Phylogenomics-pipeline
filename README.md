## Dataset

Six complete bacterial reference proteomes were downloaded from the **NCBI RefSeq** database in FASTA protein format (`.faa`).

### Species used

- *Escherichia coli* K-12 MG1655
- *Salmonella enterica* subsp. enterica serovar Typhimurium LT2
- *Shigella flexneri* 2a str. 301
- *Pseudomonas aeruginosa* PAO1
- *Acinetobacter baylyi* ADP1
- *Bacillus subtilis* subsp. subtilis str. 168

### Downloading the proteomes

Protein FASTA files were downloaded from the NCBI RefSeq FTP server using `wget`.

Example:

```bash
mkdir 01_raw_proteomes
cd 01_raw_proteomes

wget -O ecoli.faa "<NCBI RefSeq protein FASTA URL>"
wget -O salmonella.faa "<NCBI RefSeq protein FASTA URL>"
wget -O shigella.faa "<NCBI RefSeq protein FASTA URL>"
wget -O pseudomonas.faa "<NCBI RefSeq protein FASTA URL>"
wget -O acinetobacter.faa "<NCBI RefSeq protein FASTA URL>"
wget -O bacillus.faa "<NCBI RefSeq protein FASTA URL>"
```

The downloaded proteomes were renamed for simplicity:

```
ecoli.faa
salmonella.faa
shigella.faa
pseudomonas.faa
acinetobacter.faa
bacillus.faa
```

These six proteomes served as the input for OrthoFinder.

### Orthology inference

```bash
orthofinder \
-f 01_raw_proteomes \
-S diamond \
-I 1.2 \
-T fasttree
```

Outputs include:

- Orthogroups

---

### Select an orthogroup

Example:

OG0000200

Protein family identified:

> Putative PTS multiphosphoryl transfer protein FryA

---

### Multiple sequence alignment

mafft --auto OG0000200.fa > OG0000200_aligned.fa


---

### Alignment trimming

trimal \
-in OG0000200_aligned.fa \
-out OG0000200_trimmed.fa \
-gappyout

---

### Phylogenetic inference

iqtree2 \
-s OG0000200_trimmed.fa \
-m MFP \
-bb 1000 \
-alrt 1000

IQ-TREE automatically:

- selected the best amino acid substitution model
- inferred the maximum likelihood tree
- calculated ultrafast bootstrap support
- calculated SH-aLRT branch support

---

## Example Output

The pipeline generates:

- Multiple sequence alignment
- Trimmed alignment
- Maximum likelihood phylogenetic tree
- Bootstrap-supported evolutionary relationships

---

## Biological Interpretation

This workflow enables investigation of:

- orthologous protein families
- gene duplication events
- protein family evolution
- evolutionary conservation
- phylogenetic relationships

---

## Skills Demonstrated

- Linux command line
- Comparative genomics
- Protein sequence analysis
- Orthology inference
- Multiple sequence alignment
- Alignment quality control
- Maximum likelihood phylogenetics
- Bioinformatics workflow organisation

---

## Future Improvements

- Functional annotation with InterProScan
- Structural annotation with Foldseek
- Redundancy reduction using CD-HIT
- Tree visualization using FigTree, iTOL, or ggtree
- Automated workflow using Snakemake or Nextflow

---

## References

Emms DM & Kelly S. (2019). OrthoFinder: phylogenetic orthology inference for comparative genomics. *Genome Biology*, 20:238.

Katoh K & Standley DM. (2013). MAFFT multiple sequence alignment software version 7. *Molecular Biology and Evolution*, 30(4), 772–780.

Capella-Gutiérrez S, Silla-Martínez JM & Gabaldón T. (2009). trimAl: a tool for automated alignment trimming. *Bioinformatics*, 25(15), 1972–1973.

Minh BQ et al. (2020). IQ-TREE 2: New models and efficient methods for phylogenetic inference. *Molecular Biology and Evolution*, 37(5), 1530–1534.

