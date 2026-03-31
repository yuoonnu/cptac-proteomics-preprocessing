library(tidyverse)

# 1. Patient Clinical Data Preprocessing
# Read clinical data
patient_table <- read_tsv("data_clinical_patient.txt", skip = 4) %>%
  
  # Select key demographic and breast cancer receptor status columns
  select(
    PATIENT_ID, 
    AGE, 
    SEX, 
    ETHNICITY,
    ER_UPDATED_CLINICAL_STATUS,
    PR_CLINICAL_STATUS,
    ERBB2_UPDATED_CLINICAL_STATUS,
    TNBC_UPDATED_CLINICAL_STATUS
  ) %>%
  
  # Keep only unique samples
  distinct(PATIENT_ID, .keep_all = TRUE) %>%
  
  # Handle missing values 
  mutate(
    # Replace NAs in all character columns with "Unknown"
    SEX = replace_na(SEX, "Unknown"),
    ETHNICITY = replace_na(ETHNICITY, "Unknown"),
    ER_UPDATED_CLINICAL_STATUS = replace_na(ER_UPDATED_CLINICAL_STATUS, "Unknown"),
    PR_CLINICAL_STATUS = replace_na(PR_CLINICAL_STATUS, "Unknown"),
    ERBB2_UPDATED_CLINICAL_STATUS = replace_na(ERBB2_UPDATED_CLINICAL_STATUS, "Unknown"),
    TNBC_UPDATED_CLINICAL_STATUS = replace_na(TNBC_UPDATED_CLINICAL_STATUS, "Unknown"),
    
    # Replace NAs in numerical column with the statistical mean
    AGE = replace_na(AGE, mean(AGE, na.rm = TRUE))
  )


# 2. Sample Clinical Data Preprocessing
# Read sample data
sample_table <- read_tsv("data_clinical_sample.txt", skip = 4) %>%
  
  # Select essential sample identification and tumor characteristics
  select(
    SAMPLE_ID, 
    PATIENT_ID,   
    `CANCER TYPE`, 
    TUMOR_STAGE,
    PAM50
  )%>%
  
  # Keep only unique samples
  distinct(SAMPLE_ID, .keep_all = TRUE) %>%
  
  # Replace NAs in all character columns with "Unknown"
  mutate(
    TUMOR_STAGE = replace_na(TUMOR_STAGE, "Unknown"),
    PAM50 = replace_na(PAM50, "Unknown"),
    `CANCER TYPE` = replace_na(`CANCER TYPE`, "Unknown")
  )


# 3. Protein Expression Data Preprocessing
# Read protein quantification data
protein_data <- read_tsv("data_protein_quantification.txt")

# Convert wide-format data to long-format
expression_table <- protein_data %>%
  # Rename the first column for clarity
  rename(Protein_ID = 1) %>%
  # Pivot all columns except Protein_ID
  pivot_longer(
    cols = -Protein_ID,
    names_to = "Sample_ID",
    values_to = "Expression_Value"
  ) %>%
  # Remove rows with missing expression values to optimize database size
  drop_na(Expression_Value)



# 4. Protein Metadata Extraction
# Create a master table of unique proteins
protein_metadata <- expression_table %>%
  distinct(Protein_ID)


# 5. Export Processed Data to CSV
# Save the cleaned dataframes as CSV files for SQL database import
write_csv(patient_table, "patient_table_clean.csv")
write_csv(sample_table, "sample_table_clean.csv")
write_csv(expression_table, "protein_expression_clean.csv")
write_csv(protein_metadata, "protein_metadata_clean.csv")