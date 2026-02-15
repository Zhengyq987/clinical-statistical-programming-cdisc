# Clinical Statistical Programming Project  
## CDISC SDTM → ADaM (ADSL, ADAE) → TLF + QC using R

### Author
Yuqing Zheng  
M.S. in Computer Science, Boston University  

---

# 1. Project Objective
This project demonstrates a modular statistical programming workflow aligned with industry practices for clinical trial data analysis.  

The goal is to:
- Read CDISC SDTM datasets (XPT format)
- Derive ADaM-like datasets (ADSL and ADAE)
- Generate Tables, Listings, and Figures (TLF)
- Perform quality control (QC) and validation
- Ensure traceability and reproducibility of outputs

This workflow simulates real-world responsibilities of a Statistical Programmer using R in clinical research environments.

---

# 2. Data Source
Public dataset: https://github.com/cdisc-org/sdtm-adam-pilot-project.git

Domains used:
- DM (Demographics) – Subject-level information
- AE (Adverse Events) – Safety events data  

Format:
- SAS Transport Files (.xpt)
- Standard CDISC SDTM structure

Data Path Example:
tabulations/sdtm/dm.xpt
tabulations/sdtm/ae.xpt

---

# 3. Project Structure (Modular Codebase)
scripts/
01_read_sdtm.R # Read SDTM XPT datasets (DM, AE)
02_build_adsl.R # Generate ADaM ADSL (subject-level dataset)
03_build_adae.R # Generate ADaM ADAE (occurrence-style AE dataset)
04_tlf_tables.R # Create TLF tables (AE frequency, Top 10 AE)
05_tlf_figures.R # Generate TLF figures (AE bar plots)
06_qc.R # QC and validation checks

outputs/
datasets/ # ADaM-like datasets (ADSL, ADAE)
tables/ # TLF tables
figures/ # TLF visualizations
qc/ # QC reports


This modular structure reflects a maintainable **global codebase** for clinical statistical programming.

---

# 4. ADaM Datasets Generated

## 4.1 ADSL (Subject-Level Analysis Dataset)
- One record per subject
- Derived from SDTM DM domain
- Key variables:
  - STUDYID
  - USUBJID
  - TRT01P / TRT01A (Treatment)
  - ITTFL / SAFFL (Analysis flags)
  - AGE, SEX, RACE (Demographics)

Purpose:
- Define analysis populations
- Serve as the denominator for TLF outputs

---

## 4.2 ADAE (Adverse Events Analysis Dataset)
- Occurrence-style ADaM dataset (OccDS-like)
- One record per subject per AE term
- Derived from SDTM AE domain
- Merged with ADSL for treatment grouping

Key features:
- Subject-level AE occurrence tracking
- Traceability to SDTM AE domain
- Analysis-ready for safety summaries

---

# 5. TLF Outputs (Tables, Listings, Figures)

## 5.1 Tables
Location: `outputs/tables/`

Generated tables include:
- AE Occurrence Frequency by Treatment Group
- Top 10 Adverse Events by Treatment Group
- Subject counts (denominator validation)

These tables mimic standard clinical safety summary tables.

---

## 5.2 Figures
Location: `outputs/figures/`

Generated figures:
- Top 10 Adverse Events Bar Plot (by Treatment)

Tools used:
- ggplot2 for clinical-style visualization
- Reproducible and script-driven figure generation

---

# 6. Quality Control (QC) and Validation
Location: `outputs/qc/qc_report.txt`

QC checks implemented:
- ADSL uniqueness (1 record per USUBJID)
- Subject reconciliation (SDTM DM vs ADSL)
- ADAE key uniqueness (USUBJID + AETERM)
- AE subject traceability to ADSL
- Missing treatment group checks

These validation steps ensure:
- Data integrity
- Consistency
- Regulatory-style traceability

---

# 7. Tools and Technologies
- R (tidyverse, dplyr, readr)
- haven (XPT file reading)
- ggplot2 (data visualization)
- CDISC SDTM standards (DM, AE domains)
- ADaM dataset concepts (ADSL, ADAE)
- Modular statistical programming workflow

---

# 8. How to Run the Project
Run scripts in the following order:

```r
source("scripts/01_read_sdtm.R")
source("scripts/02_build_adsl.R")
source("scripts/03_build_adae.R")
source("scripts/04_tlf_tables.R")
source("scripts/05_tlf_figures.R")
source("scripts/06_qc.R")

