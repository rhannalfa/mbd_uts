
CREATE SCHEMA SALAM;

CREATE TABLE SALAM.mahasiswas (
    nim VARCHAR(10) PRIMARY KEY,
    email VARCHAR(100) UNIQUE,
    nama VARCHAR(255) NOT NULL,
    angkatan INT CHECK (angkatan > 2018) 
);


INSERT INTO SALAM.mahasiswas (nim, email, nama, angkatan) VALUES ('1237050001', 'rhannalfa@example.com', 'Raihan', 2023);
INSERT INTO SALAM.mahasiswas (nim, email, nama, angkatan) VALUES ('1237050043', 'rakel@example.com', 'Rakel', 2022);
INSERT INTO SALAM.mahasiswas (nim, email, nama, angkatan) VALUES ('98765', 'cek@example.com', 'Eka', 2017);


GRANT USAGE ON SCHEMA SALAM TO PUBLIC;


CREATE USER backend_dev WITH PASSWORD 'pass_backend';
GRANT CONNECT ON DATABASE postgres TO backend_dev;
GRANT USAGE ON SCHEMA SALAM TO backend_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO backend_dev;

CREATE USER bi_dev WITH PASSWORD 'pass_bi';
GRANT CONNECT ON DATABASE postgres TO bi_dev;
GRANT USAGE ON SCHEMA SALAM TO bi_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA SALAM TO bi_dev;

CREATE USER data_engineer WITH PASSWORD 'pass_data';
GRANT CONNECT ON DATABASE postgres TO data_engineer;
GRANT CREATE ON SCHEMA SALAM TO data_engineer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA SALAM TO data_engineer;
ALTER TABLE SALAM.mahasiswas OWNER TO data_engineer;

SELECT * FROM SALAM.mahasiswas;
DELETE FROM SALAM.mahasiswas WHERE nim = '1237050001'

DROP TABLE SALAM.mahasiswas;

UPDATE SALAM.mahasiswas SET nama = 'Budi Santoso' WHERE nim = '12345'; 
DROP TABLE SALAM.mahasiswas; 

INSERT INTO SALAM.mahasiswas (nim, email, nama, angkatan) VALUES ('98765', 'cek@example.com', 'Eka', 2019); -
