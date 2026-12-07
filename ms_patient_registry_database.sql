/*
Patients table is the main one which connects with
all the other tables by using the patient ID.
*/
CREATE TABLE patients (

	patient_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

/*
Demographichs table is unique and each patient 
connectsto only one.
*/
CREATE TABLE demographics (

	demographics_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	patient_id UUID NOT NULL UNIQUE,

	date_birth DATE,

	height_cm NUMERIC(5,2),

	weight_kg NUMERIC(5,2),

	sex VARCHAR(20),

	residence VARCHAR(100),

	ethnicity VARCHAR(100),

	education VARCHAR(100),

	employment VARCHAR(100),

	smoking VARCHAR(100),

	ms_family VARCHAR(20),

	FOREIGN KEY (patient_id)
		REFERENCES patients(patient_id)
		ON DELETE RESTRICT

);

/*
Clinical history table is unique and each patient
connects to only one.
*/
CREATE TABLE clinical_history (

	clinical_history_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	patient_id UUID NOT NULL UNIQUE,

	date_diagnosis DATE,

	date_onset DATE,

	FOREIGN KEY (patient_id)
		REFERENCES patients(patient_id)
		ON DELETE RESTRICT

);

/*
follow_up_visits table save all the visit data
for each patient.
*/
CREATE TABLE follow_up_visits (

	visit_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	patient_id UUID NOT NULL,

	visit_date DATE NOT NULL,

	visit_type VARCHAR(30) NOT NULL,

	physician_notes TEXT,

	next_visit_date DATE,

	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

	CONSTRAINT fk_patient
		FOREIGN KEY (patient_id)
		REFERENCES patients(patient_id)
		ON DELETE RESTRICT,
	
	CONSTRAINT uq_visit_patient UNIQUE (visit_id, patient_id)
	
);

/*
proms table connects with visit_id and saves
its data at every patient visit.
*/
CREATE TABLE proms (

	proms_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	visit_id UUID NOT NULL,

	ms_status_pat VARCHAR(100),

	current_symp VARCHAR(100),

	sever_symp NUMERIC(2,1),

	pdss_score NUMERIC(1,0),

	FOREIGN KEY (visit_id)
		REFERENCES follow_up_visits(visit_id)
		ON DELETE RESTRICT
		
);

/*
clinical_assesments table connects with visit_id
and saves its data at every patient visit.
*/
CREATE TABLE clinical_assessments (

	clinical_assessments_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	visit_id UUID NOT NULL,

	ms_course VARCHAR(20),

	ms_status_clin VARCHAR(100),
	
	edss_score NUMERIC(3,1),

	t25fw NUMERIC(4,2),

	nine_hpt NUMERIC(4,2),

	vib_sense VARCHAR(100),

	sdmt NUMERIC(3,0),

	FOREIGN KEY (visit_id)
		REFERENCES follow_up_visits(visit_id)
		ON DELETE RESTRICT
		
);

/* The following tables connects with patient id
because the new data apply can happen at any time,
sometimes connects also with visit_id */
CREATE TABLE relapse_data (

	relapse_data_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	patient_id UUID NOT NULL,

	visit_id UUID,

	relapse VARCHAR(20),

	date_relapse DATE,

	relapse_treat VARCHAR(20),

	relapse_recovery VARCHAR(100),

	FOREIGN KEY (visit_id, patient_id)
    		REFERENCES follow_up_visits(visit_id, patient_id)
    			ON DELETE RESTRICT,

	FOREIGN KEY (patient_id)
    		REFERENCES patients(patient_id)
    			ON DELETE RESTRICT
		
);

CREATE TABLE imaging_data (

	imaging_data_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	patient_id UUID NOT NULL,

	visit_id UUID,

	mri VARCHAR(20),

	mri_region VARCHAR(100),

	mri_date DATE,

	mri_field_strength VARCHAR(20),

	mri_contrast VARCHAR(20),

	mri_gd_les NUMERIC(3,0),

	mri_new_les_t1 NUMERIC(3,0),

	mri_new_les_t2 NUMERIC(3,0),

	mri_t2_lesion_volume NUMERIC(4,2),

	mri_brain_volume NUMERIC(3,2),

	mri_spinal_lesions NUMERIC(2,0),

	oct_date DATE,

	oct_gcipl NUMERIC(3,0),

	FOREIGN KEY (visit_id, patient_id)
    		REFERENCES follow_up_visits(visit_id, patient_id)
   			ON DELETE RESTRICT,
		
	FOREIGN KEY (patient_id)
    		REFERENCES patients(patient_id)
    			ON DELETE RESTRICT
);

CREATE TABLE omics_biomarkers (

	omics_biomarkers_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	patient_id UUID NOT NULL,

	visit_id UUID,

	csf_olib VARCHAR(20),

	snfl_value NUMERIC(4,2),

	csf_nfl_value NUMERIC(6,2),

	sgfap_value NUMERIC(5,2),

	csf_chi3l1_value NUMERIC(5,2),

	sample_date DATE,

	assay_platform VARCHAR(100),

	FOREIGN KEY (visit_id, patient_id)
    		REFERENCES follow_up_visits(visit_id, patient_id)
    			ON DELETE RESTRICT,

	FOREIGN KEY (patient_id)
    		REFERENCES patients(patient_id)
    			ON DELETE RESTRICT
		
);

CREATE TABLE comorbidities (

	comorbidities_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	patient_id UUID NOT NULL,

	visit_id UUID,

	comorbidity VARCHAR(20),

	com_type VARCHAR(200),

	com_system VARCHAR(200),

	FOREIGN KEY (visit_id, patient_id)
    		REFERENCES follow_up_visits(visit_id, patient_id)
    			ON DELETE RESTRICT,

	FOREIGN KEY (patient_id)
    		REFERENCES patients(patient_id)
    			ON DELETE RESTRICT
		
);

CREATE TABLE treatment_data (

	treatment_data_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

	patient_id UUID NOT NULL,

	visit_id UUID,

	dmt_status VARCHAR(100),

	dmt_type VARCHAR(100),

	dmt_start DATE,

	dmt_stop DATE,

	dmt_stop_reas VARCHAR(100),

	np_treat_type VARCHAR(100),

	np_treat_start DATE,

	np_treat_stop DATE,

	treat_symp VARCHAR(200),

	FOREIGN KEY (visit_id, patient_id)
    		REFERENCES follow_up_visits(visit_id, patient_id)
    			ON DELETE RESTRICT,

	FOREIGN KEY (patient_id)
    		REFERENCES patients(patient_id)
    			ON DELETE RESTRICT
		
);
