SELECT USER
FROM DUAL;
SELECT table_name
FROM user_tables
ORDER BY table_name;

CREATE TABLE LR56323_SRC_SEZONA (
    SEZONA_ID NUMBER(4),
    GODINA NUMBER(4) NOT NULL,

    CONSTRAINT LR56323_SEZONA_PK
        PRIMARY KEY (SEZONA_ID),

    CONSTRAINT LR56323_SEZONA_UQ
        UNIQUE (GODINA),

    CONSTRAINT LR56323_SEZONA_GOD_CHK
        CHECK (GODINA BETWEEN 1950 AND 2100)
);

SELECT table_name
FROM user_tables
WHERE table_name = 'LR56323_SRC_SEZONA';

CREATE TABLE LR56323_SRC_DRZAVA (
    DRZAVA_ID NUMBER(4),
    NAZIV VARCHAR2(100) NOT NULL,
    KOD VARCHAR2(3),

    CONSTRAINT LR56323_DRZAVA_PK
        PRIMARY KEY (DRZAVA_ID),

    CONSTRAINT LR56323_DRZAVA_NAZIV_UQ
        UNIQUE (NAZIV),

    CONSTRAINT LR56323_DRZAVA_KOD_UQ
        UNIQUE (KOD)
);

SELECT table_name
FROM user_tables
WHERE table_name = 'LR56323_SRC_DRZAVA';

DESC LR56323_SRC_DRZAVA;

CREATE TABLE LR56323_SRC_STAZA (
    STAZA_ID NUMBER(4),
    NAZIV VARCHAR2(150) NOT NULL,
    GRAD VARCHAR2(100),
    DRZAVA_ID NUMBER(4) NOT NULL,

    CONSTRAINT LR56323_STAZA_PK
        PRIMARY KEY (STAZA_ID),

    CONSTRAINT LR56323_STAZA_NAZIV_UQ
        UNIQUE (NAZIV),

    CONSTRAINT LR56323_STAZA_DRZAVA_FK
        FOREIGN KEY (DRZAVA_ID)
        REFERENCES LR56323_SRC_DRZAVA(DRZAVA_ID)
);

SELECT table_name
FROM user_tables
WHERE table_name = 'LR56323_SRC_STAZA';

DESC LR56323_SRC_STAZA;

SELECT constraint_name, constraint_type, status
FROM user_constraints
WHERE table_name = 'LR56323_SRC_STAZA'
ORDER BY constraint_name;

CREATE TABLE LR56323_SRC_TIM (
    TIM_ID NUMBER(4),
    NAZIV VARCHAR2(100) NOT NULL,
    PUNO_IME VARCHAR2(200),
    DRZAVA_ID NUMBER(4),

    CONSTRAINT LR56323_TIM_PK
        PRIMARY KEY (TIM_ID),

    CONSTRAINT LR56323_TIM_NAZIV_UQ
        UNIQUE (NAZIV),

    CONSTRAINT LR56323_TIM_DRZAVA_FK
        FOREIGN KEY (DRZAVA_ID)
        REFERENCES LR56323_SRC_DRZAVA(DRZAVA_ID)
);

CREATE TABLE LR56323_SRC_VOZAC (
    VOZAC_ID NUMBER(4),
    IME VARCHAR2(100) NOT NULL,
    PREZIME VARCHAR2(100) NOT NULL,
    DATUM_RODJENJA DATE,
    DRZAVA_ID NUMBER(4),

    CONSTRAINT LR56323_VOZAC_PK
        PRIMARY KEY (VOZAC_ID),

    CONSTRAINT LR56323_VOZAC_DRZAVA_FK
        FOREIGN KEY (DRZAVA_ID)
        REFERENCES LR56323_SRC_DRZAVA(DRZAVA_ID)
);

CREATE TABLE LR56323_SRC_TRKA (
    TRKA_ID NUMBER(6),
    SEZONA_ID NUMBER(4) NOT NULL,
    STAZA_ID NUMBER(4) NOT NULL,
    REDNI_BROJ NUMBER(2) NOT NULL,
    NAZIV VARCHAR2(150) NOT NULL,
    DATUM_TRKE DATE NOT NULL,
    BROJ_KRUGOVA NUMBER(3),
    DUZINA_KRUGA_KM NUMBER(6,3),
    DUZINA_TRKE_KM NUMBER(7,3),

    CONSTRAINT LR56323_TRKA_PK
        PRIMARY KEY (TRKA_ID),

    CONSTRAINT LR56323_TRKA_SEZONA_FK
        FOREIGN KEY (SEZONA_ID)
        REFERENCES LR56323_SRC_SEZONA(SEZONA_ID),

    CONSTRAINT LR56323_TRKA_STAZA_FK
        FOREIGN KEY (STAZA_ID)
        REFERENCES LR56323_SRC_STAZA(STAZA_ID),

    CONSTRAINT LR56323_TRKA_RBR_CHK
        CHECK (REDNI_BROJ BETWEEN 1 AND 30),

    CONSTRAINT LR56323_TRKA_KRUG_CHK
        CHECK (BROJ_KRUGOVA > 0),

    CONSTRAINT LR56323_TRKA_SEZ_RBR_UQ
        UNIQUE (SEZONA_ID, REDNI_BROJ)
);

DESC LR56323_SRC_TRKA;

SELECT table_name
FROM user_tables
WHERE table_name = 'LR56323_SRC_TRKA';

SELECT constraint_name, constraint_type, status
FROM user_constraints
WHERE table_name = 'LR56323_SRC_TRKA'
ORDER BY constraint_type, constraint_name;

CREATE TABLE LR56323_SRC_NASTUP (
    NASTUP_ID NUMBER(6),
    TRKA_ID NUMBER(6) NOT NULL,
    VOZAC_ID NUMBER(4) NOT NULL,
    TIM_ID NUMBER(4) NOT NULL,
    BROJ NUMBER(2),

    CONSTRAINT LR56323_NASTUP_PK
        PRIMARY KEY (NASTUP_ID),

    CONSTRAINT LR56323_NASTUP_TRKA_FK
        FOREIGN KEY (TRKA_ID)
        REFERENCES LR56323_SRC_TRKA(TRKA_ID),

    CONSTRAINT LR56323_NASTUP_VOZAC_FK
        FOREIGN KEY (VOZAC_ID)
        REFERENCES LR56323_SRC_VOZAC(VOZAC_ID),

    CONSTRAINT LR56323_NASTUP_TIM_FK
        FOREIGN KEY (TIM_ID)
        REFERENCES LR56323_SRC_TIM(TIM_ID),

    CONSTRAINT LR56323_NASTUP_BROJ_CHK
        CHECK (BROJ BETWEEN 1 AND 99),

    CONSTRAINT LR56323_NASTUP_UQ
        UNIQUE (TRKA_ID, VOZAC_ID)
);

CREATE TABLE LR56323_SRC_REZULTAT_TRKE (
    REZULTAT_ID NUMBER(8),
    NASTUP_ID NUMBER(6) NOT NULL,
    STARTNA_POZICIJA NUMBER(2),
    ZAVRSNA_POZICIJA NUMBER(2),
    BODOVI NUMBER(6,2) DEFAULT 0 NOT NULL,
    ZAVRSENI_KRUGOVI NUMBER(3),
    STATUS VARCHAR2(100),

    CONSTRAINT LR56323_REZ_TRKE_PK
        PRIMARY KEY (REZULTAT_ID),

    CONSTRAINT LR56323_REZ_TRKE_NASTUP_FK
        FOREIGN KEY (NASTUP_ID)
        REFERENCES LR56323_SRC_NASTUP(NASTUP_ID),

    CONSTRAINT LR56323_REZ_TRKE_NASTUP_UQ
        UNIQUE (NASTUP_ID),

    CONSTRAINT LR56323_REZ_TRKE_START_CHK
        CHECK (STARTNA_POZICIJA > 0),

    CONSTRAINT LR56323_REZ_TRKE_FINIS_CHK
        CHECK (ZAVRSNA_POZICIJA > 0),

    CONSTRAINT LR56323_REZ_TRKE_BODOVI_CHK
        CHECK (BODOVI >= 0),

    CONSTRAINT LR56323_REZ_TRKE_KRUG_CHK
        CHECK (ZAVRSENI_KRUGOVI >= 0)
);

CREATE TABLE LR56323_SRC_KVALIFIKACIJE (
    KVALIFIKACIJE_ID NUMBER(8),
    NASTUP_ID NUMBER(6) NOT NULL,
    POZICIJA NUMBER(2),
    Q1_VREME NUMBER(7,3),
    Q2_VREME NUMBER(7,3),
    Q3_VREME NUMBER(7,3),

    CONSTRAINT LR56323_KVAL_PK
        PRIMARY KEY (KVALIFIKACIJE_ID),

    CONSTRAINT LR56323_KVAL_NASTUP_FK
        FOREIGN KEY (NASTUP_ID)
        REFERENCES LR56323_SRC_NASTUP(NASTUP_ID),

    CONSTRAINT LR56323_KVAL_NASTUP_UQ
        UNIQUE (NASTUP_ID),

    CONSTRAINT LR56323_KVAL_POZ_CHK
        CHECK (POZICIJA > 0),

    CONSTRAINT LR56323_KVAL_Q1_CHK
        CHECK (Q1_VREME > 0),

    CONSTRAINT LR56323_KVAL_Q2_CHK
        CHECK (Q2_VREME > 0),

    CONSTRAINT LR56323_KVAL_Q3_CHK
        CHECK (Q3_VREME > 0)
);

CREATE TABLE LR56323_SRC_PIT_STOP (
    PIT_STOP_ID NUMBER(8),
    NASTUP_ID NUMBER(6) NOT NULL,
    REDNI_BROJ NUMBER(2) NOT NULL,
    KRUG NUMBER(3) NOT NULL,
    TRAJANJE_SEK NUMBER(8,3),

    CONSTRAINT LR56323_PIT_STOP_PK
        PRIMARY KEY (PIT_STOP_ID),

    CONSTRAINT LR56323_PIT_STOP_NASTUP_FK
        FOREIGN KEY (NASTUP_ID)
        REFERENCES LR56323_SRC_NASTUP(NASTUP_ID),

    CONSTRAINT LR56323_PIT_STOP_RBR_UQ
        UNIQUE (NASTUP_ID, REDNI_BROJ),

    CONSTRAINT LR56323_PIT_STOP_RBR_CHK
        CHECK (REDNI_BROJ > 0),

    CONSTRAINT LR56323_PIT_STOP_KRUG_CHK
        CHECK (KRUG > 0),

    CONSTRAINT LR56323_PIT_STOP_TRAJ_CHK
        CHECK (TRAJANJE_SEK > 0)
);

CREATE TABLE LR56323_SRC_STINT (
    STINT_ID NUMBER(8),
    NASTUP_ID NUMBER(6) NOT NULL,
    REDNI_BROJ NUMBER(2) NOT NULL,
    POCETNI_KRUG NUMBER(3) NOT NULL,
    KRAJNJI_KRUG NUMBER(3),
    TIP_GUME VARCHAR2(20),
    STAROST_GUME NUMBER(3),

    CONSTRAINT LR56323_STINT_PK
        PRIMARY KEY (STINT_ID),

    CONSTRAINT LR56323_STINT_NASTUP_FK
        FOREIGN KEY (NASTUP_ID)
        REFERENCES LR56323_SRC_NASTUP(NASTUP_ID),

    CONSTRAINT LR56323_STINT_RBR_UQ
        UNIQUE (NASTUP_ID, REDNI_BROJ),

    CONSTRAINT LR56323_STINT_RBR_CHK
        CHECK (REDNI_BROJ > 0),

    CONSTRAINT LR56323_STINT_POC_KRUG_CHK
        CHECK (POCETNI_KRUG > 0),

    CONSTRAINT LR56323_STINT_KRAJ_KRUG_CHK
        CHECK (KRAJNJI_KRUG IS NULL OR KRAJNJI_KRUG >= POCETNI_KRUG),

    CONSTRAINT LR56323_STINT_STAROST_CHK
        CHECK (STAROST_GUME IS NULL OR STAROST_GUME >= 0)
);

CREATE TABLE LR56323_SRC_KRUG (
    KRUG_ID NUMBER(10),
    NASTUP_ID NUMBER(6) NOT NULL,
    BROJ_KRUGA NUMBER(3) NOT NULL,
    VREME_KRUGA_SEK NUMBER(8,3),

    CONSTRAINT LR56323_KRUG_PK
        PRIMARY KEY (KRUG_ID),

    CONSTRAINT LR56323_KRUG_NASTUP_FK
        FOREIGN KEY (NASTUP_ID)
        REFERENCES LR56323_SRC_NASTUP(NASTUP_ID),

    CONSTRAINT LR56323_KRUG_NAST_BR_UQ
        UNIQUE (NASTUP_ID, BROJ_KRUGA),

    CONSTRAINT LR56323_KRUG_BROJ_CHK
        CHECK (BROJ_KRUGA > 0),

    CONSTRAINT LR56323_KRUG_VREME_CHK
        CHECK (VREME_KRUGA_SEK IS NULL OR VREME_KRUGA_SEK > 0)
);

CREATE TABLE LR56323_SRC_VREMENSKI_USLOVI (
    VREME_ID NUMBER(8),
    TRKA_ID NUMBER(6) NOT NULL,
    VREME_MERENJA DATE,
    TEMP_VAZDUHA NUMBER(5,2),
    TEMP_STAZE NUMBER(5,2),
    VLAZNOST NUMBER(5,2),
    PRITISAK NUMBER(7,2),
    BRZINA_VETRA NUMBER(6,2),
    PADAVINE NUMBER(1),

    CONSTRAINT LR56323_VREME_PK
        PRIMARY KEY (VREME_ID),

    CONSTRAINT LR56323_VREME_TRKA_FK
        FOREIGN KEY (TRKA_ID)
        REFERENCES LR56323_SRC_TRKA(TRKA_ID),

    CONSTRAINT LR56323_VREME_VLAZ_CHK
        CHECK (VLAZNOST IS NULL OR VLAZNOST BETWEEN 0 AND 100),

    CONSTRAINT LR56323_VREME_VETAR_CHK
        CHECK (BRZINA_VETRA IS NULL OR BRZINA_VETRA >= 0),

    CONSTRAINT LR56323_VREME_PAD_CHK
        CHECK (PADAVINE IS NULL OR PADAVINE IN (0,1))
);

ALTER TABLE LR56323_SRC_REZULTAT_TRKE
ADD STATUS_ZAVRSETKA VARCHAR2(3);

ALTER TABLE LR56323_SRC_REZULTAT_TRKE
ADD CONSTRAINT LR56323_REZ_STATUS_CHK
CHECK (
    STATUS_ZAVRSETKA IS NULL
    OR STATUS_ZAVRSETKA IN ('DNF', 'DNS', 'DSQ')
);

ALTER TABLE LR56323_SRC_PIT_STOP
ADD VREME_STAJANJA_SEK NUMBER(6,3);

ALTER TABLE LR56323_SRC_PIT_STOP
ADD CONSTRAINT LR56323_PIT_STOP_STAJ_CHK
CHECK (
    VREME_STAJANJA_SEK IS NULL
    OR VREME_STAJANJA_SEK > 0
);

ALTER TABLE LR56323_SRC_KRUG ADD (
    SEKTOR1_SEK NUMBER(8,3),
    SEKTOR2_SEK NUMBER(8,3),
    SEKTOR3_SEK NUMBER(8,3)
);

CREATE TABLE LR56323_SRC_DOGADJAJ_TRKE (
    DOGADJAJ_ID NUMBER(10),
    TRKA_ID NUMBER(6) NOT NULL,
    NASTUP_ID NUMBER(6),
    KRUG NUMBER(3),
    KATEGORIJA VARCHAR2(50) NOT NULL,
    TIP_ZASTAVE VARCHAR2(30),
    OPSEG VARCHAR2(30),
    SEKTOR NUMBER(2),
    OPIS VARCHAR2(500),

    CONSTRAINT LR56323_DOG_TRKE_PK
        PRIMARY KEY (DOGADJAJ_ID),

    CONSTRAINT LR56323_DOG_TRKE_TRKA_FK
        FOREIGN KEY (TRKA_ID)
        REFERENCES LR56323_SRC_TRKA(TRKA_ID),

    CONSTRAINT LR56323_DOG_TRKE_NASTUP_FK
        FOREIGN KEY (NASTUP_ID)
        REFERENCES LR56323_SRC_NASTUP(NASTUP_ID),

    CONSTRAINT LR56323_DOG_TRKE_KRUG_CHK
        CHECK (KRUG IS NULL OR KRUG > 0),

    CONSTRAINT LR56323_DOG_TRKE_SEKTOR_CHK
        CHECK (SEKTOR IS NULL OR SEKTOR BETWEEN 1 AND 3)
);

SELECT TABLE_NAME
FROM USER_TABLES
WHERE TABLE_NAME LIKE 'LR56323_SRC_%'
ORDER BY TABLE_NAME;

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE,
    STATUS
FROM USER_CONSTRAINTS
WHERE TABLE_NAME LIKE 'LR56323_SRC_%'
ORDER BY TABLE_NAME, CONSTRAINT_TYPE, CONSTRAINT_NAME;

INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2015, 2015);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2016, 2016);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2017, 2017);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2018, 2018);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2019, 2019);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2020, 2020);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2021, 2021);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2022, 2022);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2023, 2023);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2024, 2024);
INSERT INTO LR56323_SRC_SEZONA (SEZONA_ID, GODINA) VALUES (2025, 2025);

COMMIT;

SELECT *
FROM LR56323_SRC_SEZONA
ORDER BY GODINA;

SELECT COUNT(*) AS BROJ_DRZAVA
FROM LR56323_SRC_DRZAVA;

SELECT COUNT(*) AS BROJ_STAZA
FROM LR56323_SRC_STAZA;

SELECT COUNT(*) AS BROJ_TIMOVA
FROM LR56323_SRC_TIM;

SELECT COUNT(*) AS BROJ_VOZACA
FROM LR56323_SRC_VOZAC;

SELECT VOZAC_ID, IME, PREZIME,
       TO_CHAR(DATUM_RODJENJA, 'YYYY-MM-DD') AS DATUM_RODJENJA
FROM LR56323_SRC_VOZAC
ORDER BY VOZAC_ID;

SELECT COUNT(*) AS BEZ_DATUMA
FROM LR56323_SRC_VOZAC
WHERE DATUM_RODJENJA IS NULL;

SELECT COUNT(*) AS BROJ_TRKA
FROM LR56323_SRC_TRKA;

INSERT INTO LR56323_SRC_TRKA (
    TRKA_ID,
    SEZONA_ID,
    STAZA_ID,
    REDNI_BROJ,
    NAZIV,
    DATUM_TRKE,
    BROJ_KRUGOVA,
    DUZINA_KRUGA_KM,
    DUZINA_TRKE_KM
)
VALUES (
    1,
    2015,
    16,
    1,
    'Australia',
    TO_DATE('2015-03-15', 'YYYY-MM-DD'),
    58,
    5.303,
    307.574
);

SELECT COUNT(*) AS BROJ_TRKA
FROM LR56323_SRC_TRKA;

DELETE FROM LR56323_SRC_TRKA;
COMMIT;

SELECT COUNT(*) AS BROJ_TRKA
FROM LR56323_SRC_TRKA;

SELECT SEZONA_ID, COUNT(*) AS BROJ_TRKA

FROM LR56323_SRC_TRKA

GROUP BY SEZONA_ID

ORDER BY SEZONA_ID;

SELECT COUNT(*) AS BROJ_NASTUPA
FROM LR56323_SRC_NASTUP;

SELECT
    COUNT(*) AS UKUPNO,
    COUNT(DISTINCT TRKA_ID) AS BROJ_TRKA,
    COUNT(DISTINCT VOZAC_ID) AS BROJ_VOZACA,
    COUNT(DISTINCT TIM_ID) AS BROJ_TIMOVA
FROM LR56323_SRC_NASTUP;

SELECT COUNT(*) AS BROJ_REZULTATA
FROM LR56323_SRC_REZULTAT_TRKE;

SELECT 
    STATUS_ZAVRSETKA,
    COUNT(*) AS BROJ
FROM LR56323_SRC_REZULTAT_TRKE
GROUP BY STATUS_ZAVRSETKA
ORDER BY STATUS_ZAVRSETKA;

SELECT COUNT(*) AS BROJ_KVALIFIKACIJA
FROM LR56323_SRC_KVALIFIKACIJE;

SELECT COUNT(*) AS BROJ_PIT_STOPOVA
FROM LR56323_SRC_PIT_STOP;

SELECT COUNT(*) AS BROJ_STINTOVA
FROM LR56323_SRC_STINT;

SELECT COUNT(*) AS BROJ_KRUGOVA
FROM LR56323_SRC_KRUG;

SELECT COUNT(*) AS BROJ_VREMENSKIH_MERENJA
FROM LR56323_SRC_VREMENSKI_USLOVI;

req         WARNING 	DEFAULT CACHE ENABLED! (24.0 KB) /root/.cache/fastf1
WARNING:fastf1.fastf1.req:DEFAULT CACHE ENABLED! (24.0 KB) /root/.cache/fastf1

===== SEZONA 2023 =====
core           INFO 	Loading data for Bahrain Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Bahrain Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
2023 R1: Bahrain Grand Prix
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '11', '14', '55', '44', '18', '63', '77', '10', '23', '22', '2', '20', '21', '27', '24', '4', '31', '16', '81']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '11', '14', '55', '44', '18', '63', '77', '10', '23', '22', '2', '20', '21', '27', '24', '4', '31', '16', '81']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Saudi Arabian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Saudi Arabian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
2023 R2: Saudi Arabian Grand Prix
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['11', '1', '14', '63', '44', '55', '16', '31', '10', '20', '22', '27', '24', '21', '81', '2', '4', '77', '23', '18']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['11', '1', '14', '63', '44', '55', '16', '31', '10', '20', '22', '27', '24', '21', '81', '2', '4', '77', '23', '18']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Australian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Australian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R3: Australian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '44', '14', '18', '11', '4', '27', '81', '24', '22', '77', '55', '10', '31', '21', '2', '20', '63', '23', '16']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '44', '14', '18', '11', '4', '27', '81', '24', '22', '77', '55', '10', '31', '21', '2', '20', '63', '23', '16']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Azerbaijan Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Azerbaijan Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R4: Azerbaijan Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['11', '1', '16', '14', '55', '44', '18', '63', '4', '22', '81', '23', '20', '10', '31', '2', '27', '77', '24', '21']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['11', '1', '16', '14', '55', '44', '18', '63', '4', '22', '81', '23', '20', '10', '31', '2', '27', '77', '24', '21']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Miami Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Miami Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R5: Miami Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '11', '14', '63', '55', '44', '16', '10', '31', '20', '22', '18', '77', '23', '27', '24', '4', '21', '81', '2']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '11', '14', '63', '55', '44', '16', '10', '31', '20', '22', '18', '77', '23', '27', '24', '4', '21', '81', '2']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Monaco Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Monaco Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R6: Monaco Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '14', '31', '44', '63', '16', '10', '55', '4', '81', '77', '21', '24', '23', '22', '11', '27', '2', '20', '18']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '14', '31', '44', '63', '16', '10', '55', '4', '81', '77', '21', '24', '23', '22', '11', '27', '2', '20', '18']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Spanish Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Spanish Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R7: Spanish Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '44', '63', '11', '55', '18', '14', '31', '24', '10', '16', '22', '81', '21', '27', '23', '4', '20', '77', '2']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '44', '63', '11', '55', '18', '14', '31', '24', '10', '16', '22', '81', '21', '27', '23', '4', '20', '77', '2']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Canadian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Canadian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R8: Canadian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '14', '44', '16', '55', '11', '23', '31', '18', '77', '81', '10', '4', '22', '27', '24', '20', '21', '63', '2']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '14', '44', '16', '55', '11', '23', '31', '18', '77', '81', '10', '4', '22', '27', '24', '20', '21', '63', '2']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Austrian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Austrian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R9: Austrian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '16', '11', '4', '14', '55', '63', '44', '18', '10', '23', '24', '2', '31', '77', '81', '21', '20', '22', '27']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '16', '11', '4', '14', '55', '63', '44', '18', '10', '23', '24', '2', '31', '77', '81', '21', '20', '22', '27']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for British Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for British Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R10: British Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '44', '81', '63', '11', '14', '23', '16', '55', '2', '77', '27', '18', '24', '22', '21', '10', '20', '31']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '44', '81', '63', '11', '14', '23', '16', '55', '2', '77', '27', '18', '24', '22', '21', '10', '20', '31']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Hungarian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Hungarian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R11: Hungarian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '11', '44', '81', '63', '16', '55', '14', '18', '23', '77', '3', '27', '22', '24', '20', '2', '31', '10']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '11', '44', '81', '63', '16', '55', '14', '18', '23', '77', '3', '27', '22', '24', '20', '2', '31', '10']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Belgian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Belgian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R12: Belgian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '11', '16', '44', '14', '63', '4', '31', '18', '22', '10', '77', '24', '23', '20', '3', '2', '27', '55', '81']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '11', '16', '44', '14', '63', '4', '31', '18', '22', '10', '77', '24', '23', '20', '3', '2', '27', '55', '81']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Dutch Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Dutch Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R13: Dutch Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '14', '10', '11', '55', '44', '4', '23', '81', '31', '18', '27', '40', '77', '22', '20', '63', '24', '16', '2']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '14', '10', '11', '55', '44', '4', '23', '81', '31', '18', '27', '40', '77', '22', '20', '63', '24', '16', '2']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Italian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Italian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R14: Italian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '11', '55', '16', '63', '44', '23', '4', '14', '77', '40', '81', '2', '24', '10', '18', '27', '20', '31', '22']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '11', '55', '16', '63', '44', '23', '4', '14', '77', '40', '81', '2', '24', '10', '18', '27', '20', '31', '22']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Singapore Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Singapore Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R15: Singapore Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['55', '4', '44', '16', '1', '10', '81', '11', '40', '20', '23', '24', '27', '2', '14', '63', '77', '31', '22', '18']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['55', '4', '44', '16', '1', '10', '81', '11', '40', '20', '23', '24', '27', '2', '14', '63', '77', '31', '22', '18']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Japanese Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Japanese Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R16: Japanese Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '81', '16', '44', '55', '63', '14', '31', '10', '40', '22', '24', '27', '20', '23', '2', '18', '11', '77']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '81', '16', '44', '55', '63', '14', '31', '10', '40', '22', '24', '27', '20', '23', '2', '18', '11', '77']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Qatar Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Qatar Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R17: Qatar Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '81', '4', '63', '16', '14', '31', '77', '24', '11', '18', '10', '23', '20', '22', '27', '40', '2', '44', '55']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '81', '4', '63', '16', '14', '31', '77', '24', '11', '18', '10', '23', '20', '22', '27', '40', '2', '44', '55']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for United States Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for United States Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R18: United States Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '55', '11', '63', '10', '18', '22', '23', '2', '27', '77', '24', '20', '3', '14', '81', '31', '44', '16']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '55', '11', '63', '10', '18', '22', '23', '2', '27', '77', '24', '20', '3', '14', '81', '31', '44', '16']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Mexico City Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Mexico City Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R19: Mexico City Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '44', '16', '55', '4', '63', '3', '81', '23', '31', '10', '22', '27', '24', '77', '2', '18', '14', '20', '11']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '44', '16', '55', '4', '63', '3', '81', '23', '31', '10', '22', '27', '24', '77', '2', '18', '14', '20', '11']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for São Paulo Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for São Paulo Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
2023 R20: São Paulo Grand Prix
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '14', '11', '18', '55', '10', '44', '22', '31', '2', '27', '3', '81', '63', '77', '24', '20', '23', '16']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '14', '11', '18', '55', '10', '44', '22', '31', '2', '27', '3', '81', '63', '77', '24', '20', '23', '16']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Las Vegas Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Las Vegas Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R21: Las Vegas Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '16', '11', '31', '18', '55', '44', '63', '14', '81', '10', '23', '20', '3', '24', '2', '77', '22', '27', '4']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '16', '11', '31', '18', '55', '44', '63', '14', '81', '10', '23', '20', '3', '24', '2', '77', '22', '27', '4']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Abu Dhabi Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Abu Dhabi Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2023 R22: Abu Dhabi Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '16', '63', '11', '4', '81', '14', '22', '44', '18', '3', '31', '10', '23', '27', '2', '24', '55', '77', '20']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '16', '63', '11', '4', '81', '14', '22', '44', '18', '3', '31', '10', '23', '27', '2', '24', '55', '77', '20']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Bahrain Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Bahrain Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...

===== SEZONA 2024 =====
2024 R1: Bahrain Grand Prix
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '11', '55', '16', '63', '4', '44', '81', '14', '18', '24', '20', '3', '22', '23', '27', '31', '10', '77', '2']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '11', '55', '16', '63', '4', '44', '81', '14', '18', '24', '20', '3', '22', '23', '27', '31', '10', '77', '2']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Saudi Arabian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Saudi Arabian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R2: Saudi Arabian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '11', '16', '81', '14', '63', '38', '4', '44', '27', '23', '20', '31', '2', '22', '3', '77', '24', '18', '10']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '11', '16', '81', '14', '63', '38', '4', '44', '27', '23', '20', '31', '2', '22', '3', '77', '24', '18', '10']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Australian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Australian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R3: Australian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 19 drivers: ['55', '16', '4', '81', '11', '18', '22', '14', '27', '20', '23', '3', '10', '77', '24', '31', '63', '44', '1']
INFO:fastf1.fastf1.core:Finished loading data for 19 drivers: ['55', '16', '4', '81', '11', '18', '22', '14', '27', '20', '23', '3', '10', '77', '24', '31', '63', '44', '1']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Japanese Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Japanese Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R4: Japanese Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '11', '55', '16', '4', '14', '63', '81', '44', '22', '27', '18', '20', '77', '31', '10', '2', '24', '3', '23']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '11', '55', '16', '4', '14', '63', '81', '44', '22', '27', '18', '20', '77', '31', '10', '2', '24', '3', '23']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Chinese Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Chinese Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R5: Chinese Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '11', '16', '55', '63', '14', '81', '44', '27', '31', '23', '10', '24', '18', '20', '2', '3', '22', '77']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '11', '16', '55', '63', '14', '81', '44', '27', '31', '23', '10', '24', '18', '20', '2', '3', '22', '77']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Miami Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Miami Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R6: Miami Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '1', '16', '11', '55', '44', '22', '63', '14', '31', '27', '10', '81', '24', '3', '77', '18', '23', '20', '2']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '1', '16', '11', '55', '44', '22', '63', '14', '31', '27', '10', '81', '24', '3', '77', '18', '23', '20', '2']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Emilia Romagna Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Emilia Romagna Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R7: Emilia Romagna Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '16', '81', '55', '44', '63', '11', '18', '22', '27', '20', '3', '31', '24', '10', '2', '77', '14', '23']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '16', '81', '55', '44', '63', '11', '18', '22', '27', '20', '3', '31', '24', '10', '2', '77', '14', '23']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Monaco Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Monaco Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
2024 R8: Monaco Grand Prix
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['16', '81', '55', '4', '63', '1', '44', '22', '23', '10', '14', '3', '77', '18', '2', '24', '31', '11', '27', '20']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['16', '81', '55', '4', '63', '1', '44', '22', '23', '10', '14', '3', '77', '18', '2', '24', '31', '11', '27', '20']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Canadian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Canadian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R9: Canadian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '63', '44', '81', '14', '18', '3', '10', '31', '27', '20', '77', '22', '24', '55', '23', '11', '16', '2']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '63', '44', '81', '14', '18', '3', '10', '31', '27', '20', '77', '22', '24', '55', '23', '11', '16', '2']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Spanish Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Spanish Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R10: Spanish Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '44', '63', '16', '55', '81', '11', '10', '31', '27', '14', '24', '18', '3', '77', '20', '23', '22', '2']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '44', '63', '16', '55', '81', '11', '10', '31', '27', '14', '24', '18', '3', '77', '20', '23', '22', '2']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Austrian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Austrian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R11: Austrian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['63', '81', '55', '44', '1', '27', '11', '20', '3', '10', '16', '31', '18', '22', '23', '77', '24', '14', '2', '4']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['63', '81', '55', '44', '1', '27', '11', '20', '3', '10', '16', '31', '18', '22', '23', '77', '24', '14', '2', '4']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for British Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for British Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R12: British Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['44', '1', '4', '81', '55', '27', '18', '14', '23', '22', '2', '20', '3', '16', '77', '31', '11', '24', '63', '10']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['44', '1', '4', '81', '55', '27', '18', '14', '23', '22', '2', '20', '3', '16', '77', '31', '11', '24', '63', '10']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Hungarian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Hungarian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R13: Hungarian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['81', '4', '44', '16', '1', '55', '11', '63', '22', '18', '14', '3', '27', '23', '20', '77', '2', '31', '24', '10']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['81', '4', '44', '16', '1', '55', '11', '63', '22', '18', '14', '3', '27', '23', '20', '77', '2', '31', '24', '10']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Belgian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Belgian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R14: Belgian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['44', '81', '16', '1', '4', '55', '11', '14', '31', '3', '18', '23', '10', '20', '77', '22', '2', '27', '24', '63']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['44', '81', '16', '1', '4', '55', '11', '14', '31', '3', '18', '23', '10', '20', '77', '22', '2', '27', '24', '63']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Dutch Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Dutch Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R15: Dutch Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '1', '16', '81', '55', '11', '63', '44', '10', '14', '27', '3', '18', '23', '31', '2', '22', '20', '77', '24']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '1', '16', '81', '55', '11', '63', '44', '10', '14', '27', '3', '18', '23', '31', '2', '22', '20', '77', '24']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Italian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Italian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R16: Italian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['16', '81', '4', '55', '44', '1', '63', '11', '23', '20', '14', '43', '3', '31', '10', '77', '27', '24', '18', '22']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['16', '81', '4', '55', '44', '1', '63', '11', '23', '20', '14', '43', '3', '31', '10', '77', '27', '24', '18', '22']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Azerbaijan Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Azerbaijan Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R17: Azerbaijan Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['81', '16', '63', '4', '1', '14', '23', '43', '44', '50', '27', '10', '3', '24', '31', '77', '11', '55', '18', '22']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['81', '16', '63', '4', '1', '14', '23', '43', '44', '50', '27', '10', '3', '24', '31', '77', '11', '55', '18', '22']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Singapore Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Singapore Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R18: Singapore Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '1', '81', '63', '16', '44', '55', '14', '27', '11', '43', '22', '31', '18', '24', '77', '10', '3', '20', '23']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '1', '81', '63', '16', '44', '55', '14', '27', '11', '43', '22', '31', '18', '24', '77', '10', '3', '20', '23']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for United States Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for United States Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R19: United States Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['16', '55', '1', '4', '81', '63', '11', '27', '30', '43', '20', '10', '14', '22', '18', '23', '77', '31', '24', '44']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['16', '55', '1', '4', '81', '63', '11', '27', '30', '43', '20', '10', '14', '22', '18', '23', '77', '31', '24', '44']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Mexico City Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Mexico City Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R20: Mexico City Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['55', '4', '16', '44', '63', '1', '20', '81', '27', '10', '18', '43', '31', '77', '24', '30', '11', '14', '23', '22']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['55', '4', '16', '44', '63', '1', '20', '81', '27', '10', '18', '43', '31', '77', '24', '30', '11', '14', '23', '22']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for São Paulo Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for São Paulo Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
2024 R21: São Paulo Grand Prix
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '31', '10', '63', '16', '4', '22', '81', '30', '44', '11', '50', '77', '14', '24', '55', '43', '23', '18', '27']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '31', '10', '63', '16', '4', '22', '81', '30', '44', '11', '50', '77', '14', '24', '55', '43', '23', '18', '27']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Las Vegas Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Las Vegas Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R22: Las Vegas Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['63', '44', '55', '16', '1', '4', '81', '27', '22', '11', '14', '20', '24', '43', '18', '30', '31', '77', '23', '10']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['63', '44', '55', '16', '1', '4', '81', '27', '22', '11', '14', '20', '24', '43', '18', '30', '31', '77', '23', '10']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Qatar Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Qatar Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R23: Qatar Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '16', '81', '63', '10', '55', '14', '24', '20', '4', '77', '44', '22', '30', '23', '27', '11', '18', '43', '31']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '16', '81', '63', '10', '55', '14', '24', '20', '4', '77', '44', '22', '30', '23', '27', '11', '18', '43', '31']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Abu Dhabi Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Abu Dhabi Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2024 R24: Abu Dhabi Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '55', '16', '44', '63', '1', '10', '27', '14', '81', '23', '22', '24', '18', '61', '20', '30', '77', '43', '11']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '55', '16', '44', '63', '1', '10', '27', '14', '81', '23', '22', '24', '18', '61', '20', '30', '77', '43', '11']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Australian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Australian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...

===== SEZONA 2025 =====
2025 R1: Australian Grand Prix
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '1', '63', '12', '23', '18', '27', '16', '81', '44', '10', '22', '31', '87', '30', '5', '14', '55', '7', '6']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '1', '63', '12', '23', '18', '27', '16', '81', '44', '10', '22', '31', '87', '30', '5', '14', '55', '7', '6']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Chinese Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Chinese Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R2: Chinese Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['81', '4', '63', '1', '31', '12', '23', '87', '18', '55', '6', '30', '7', '5', '27', '22', '14', '16', '44', '10']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['81', '4', '63', '1', '31', '12', '23', '87', '18', '55', '6', '30', '7', '5', '27', '22', '14', '16', '44', '10']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Japanese Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Japanese Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R3: Japanese Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '81', '16', '63', '12', '44', '6', '23', '87', '14', '22', '10', '55', '7', '27', '30', '31', '5', '18']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '81', '16', '63', '12', '44', '6', '23', '87', '14', '22', '10', '55', '7', '27', '30', '31', '5', '18']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Bahrain Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Bahrain Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R4: Bahrain Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['81', '63', '4', '16', '44', '1', '10', '31', '22', '87', '12', '23', '6', '7', '14', '30', '18', '5', '55', '27']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['81', '63', '4', '16', '44', '1', '10', '31', '22', '87', '12', '23', '6', '7', '14', '30', '18', '5', '55', '27']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Saudi Arabian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Saudi Arabian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R5: Saudi Arabian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['81', '1', '16', '4', '63', '12', '44', '55', '23', '6', '14', '30', '87', '31', '27', '18', '7', '5', '22', '10']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['81', '1', '16', '4', '63', '12', '44', '55', '23', '6', '14', '30', '87', '31', '27', '18', '7', '5', '22', '10']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Miami Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Miami Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R6: Miami Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['81', '4', '63', '1', '23', '12', '16', '44', '55', '22', '6', '31', '10', '27', '14', '18', '30', '5', '87', '7']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['81', '4', '63', '1', '23', '12', '16', '44', '55', '22', '6', '31', '10', '27', '14', '18', '30', '5', '87', '7']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Emilia Romagna Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Emilia Romagna Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R7: Emilia Romagna Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '81', '44', '23', '16', '63', '55', '6', '22', '14', '27', '10', '30', '18', '43', '87', '5', '12', '31']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '81', '44', '23', '16', '63', '55', '6', '22', '14', '27', '10', '30', '18', '43', '87', '5', '12', '31']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Monaco Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Monaco Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R8: Monaco Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '16', '81', '1', '44', '6', '31', '30', '23', '55', '63', '87', '43', '5', '18', '27', '22', '12', '14', '10']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '16', '81', '1', '44', '6', '31', '30', '23', '55', '63', '87', '43', '5', '18', '27', '22', '12', '14', '10']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Spanish Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Spanish Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R9: Spanish Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 19 drivers: ['81', '4', '16', '63', '27', '44', '6', '10', '14', '1', '30', '5', '22', '55', '43', '31', '87', '12', '23']
INFO:fastf1.fastf1.core:Finished loading data for 19 drivers: ['81', '4', '16', '63', '27', '44', '6', '10', '14', '1', '30', '5', '22', '55', '43', '31', '87', '12', '23']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Canadian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Canadian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R10: Canadian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['63', '1', '12', '81', '16', '44', '14', '27', '31', '55', '87', '22', '43', '5', '10', '6', '18', '4', '30', '23']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['63', '1', '12', '81', '16', '44', '14', '27', '31', '55', '87', '22', '43', '5', '10', '6', '18', '4', '30', '23']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Austrian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Austrian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R11: Austrian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '81', '16', '44', '63', '30', '14', '5', '27', '31', '87', '6', '10', '18', '43', '22', '23', '1', '12', '55']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '81', '16', '44', '63', '30', '14', '5', '27', '31', '87', '6', '10', '18', '43', '22', '23', '1', '12', '55']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for British Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for British Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R12: British Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '81', '27', '44', '1', '10', '18', '23', '14', '63', '87', '55', '31', '16', '22', '12', '6', '5', '30', '43']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '81', '27', '44', '1', '10', '18', '23', '14', '63', '87', '55', '31', '16', '22', '12', '6', '5', '30', '43']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Belgian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Belgian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R13: Belgian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['81', '4', '16', '1', '63', '23', '44', '30', '5', '10', '87', '27', '22', '18', '31', '12', '14', '55', '43', '6']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['81', '4', '16', '1', '63', '23', '44', '30', '5', '10', '87', '27', '22', '18', '31', '12', '14', '55', '43', '6']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Hungarian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Hungarian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R14: Hungarian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '81', '63', '16', '14', '5', '18', '30', '1', '12', '6', '44', '27', '55', '23', '31', '22', '43', '10', '87']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '81', '63', '16', '14', '5', '18', '30', '1', '12', '6', '44', '27', '55', '23', '31', '22', '43', '10', '87']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Dutch Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Dutch Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R15: Dutch Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['81', '1', '6', '63', '23', '87', '18', '14', '22', '31', '43', '30', '55', '27', '5', '12', '10', '4', '16', '44']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['81', '1', '6', '63', '23', '87', '18', '14', '22', '31', '43', '30', '55', '27', '5', '12', '10', '4', '16', '44']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Italian Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Italian Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R16: Italian Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '81', '16', '63', '44', '23', '5', '12', '6', '55', '87', '22', '30', '31', '10', '43', '18', '14', '27']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '81', '16', '63', '44', '23', '5', '12', '6', '55', '87', '22', '30', '31', '10', '43', '18', '14', '27']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Azerbaijan Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Azerbaijan Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R17: Azerbaijan Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '63', '55', '12', '30', '22', '4', '44', '16', '6', '5', '87', '23', '31', '14', '27', '18', '10', '43', '81']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '63', '55', '12', '30', '22', '4', '44', '16', '6', '5', '87', '23', '31', '14', '27', '18', '10', '43', '81']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Singapore Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Singapore Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R18: Singapore Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['63', '1', '4', '81', '12', '16', '14', '44', '87', '55', '6', '22', '18', '23', '30', '43', '5', '31', '10', '27']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['63', '1', '4', '81', '12', '16', '14', '44', '87', '55', '6', '22', '18', '23', '30', '43', '5', '31', '10', '27']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for United States Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for United States Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R19: United States Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '4', '16', '44', '81', '63', '22', '27', '87', '14', '30', '18', '12', '23', '31', '6', '43', '5', '10', '55']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '4', '16', '44', '81', '63', '22', '27', '87', '14', '30', '18', '12', '23', '31', '6', '43', '5', '10', '55']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Mexico City Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Mexico City Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R20: Mexico City Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '16', '1', '87', '81', '12', '63', '44', '31', '5', '22', '23', '6', '18', '10', '43', '55', '14', '27', '30']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '16', '1', '87', '81', '12', '63', '44', '31', '5', '22', '23', '6', '18', '10', '43', '55', '14', '27', '30']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for São Paulo Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for São Paulo Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R21: São Paulo Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['4', '12', '1', '63', '81', '87', '30', '6', '27', '10', '23', '31', '55', '14', '43', '18', '22', '44', '16', '5']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['4', '12', '1', '63', '81', '87', '30', '6', '27', '10', '23', '31', '55', '14', '43', '18', '22', '44', '16', '5']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Las Vegas Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Las Vegas Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R22: Las Vegas Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '63', '12', '16', '55', '6', '27', '44', '31', '87', '14', '22', '10', '30', '43', '23', '5', '18', '4', '81']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '63', '12', '16', '55', '6', '27', '44', '31', '87', '14', '22', '10', '30', '43', '23', '5', '18', '4', '81']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Qatar Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Qatar Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
2025 R23: Qatar Grand Prix
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '81', '55', '4', '12', '63', '14', '16', '30', '22', '23', '44', '5', '43', '31', '10', '18', '6', '87', '27']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '81', '55', '4', '12', '63', '14', '16', '30', '22', '23', '44', '5', '43', '31', '10', '18', '6', '87', '27']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
core           INFO 	Loading data for Abu Dhabi Grand Prix - Race [v3.8.3]
INFO:fastf1.fastf1.core:Loading data for Abu Dhabi Grand Prix - Race [v3.8.3]
req            INFO 	No cached data found for session_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for session_info. Loading data...
_api           INFO 	Fetching session info data...
INFO:fastf1.api:Fetching session info data...
2025 R24: Abu Dhabi Grand Prix
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load session info data!
WARNING:fastf1.fastf1.core:Failed to load session info data!
DEBUG:fastf1.fastf1.core:Traceback for failure in session info data
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 1452, in _load_session_info
    self._session_info = api.session_info(self.api_path,
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
                                          livedata=livedata)
                                          ^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1730, in session_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for driver_info. Loading data...
INFO:fastf1.fastf1.req:No cached data found for driver_info. Loading data...
_api           INFO 	Fetching driver list...
INFO:fastf1.api:Fetching driver list...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
core        WARNING 	Failed to load extended driver information!
WARNING:fastf1.fastf1.core:Failed to load extended driver information!
DEBUG:fastf1.fastf1.core:Exception while loading driver list
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2459, in _drivers_from_f1_api
    f1di = api.driver_info(self.api_path, livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1564, in driver_info
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
req            INFO 	No cached data found for race_control_messages. Loading data...
INFO:fastf1.fastf1.req:No cached data found for race_control_messages. Loading data...
_api           INFO 	Fetching race control messages...
INFO:fastf1.api:Fetching race control messages...
DEBUG:fastf1.api:Falling back to livetiming mirror (https://livetiming-mirror.fastf1.dev)
logger      WARNING 	Failed to load race control messages!
WARNING:fastf1.fastf1.core:Failed to load race control messages!
DEBUG:fastf1.fastf1.core:Traceback for failure in race control messages
Traceback (most recent call last):
  File "/usr/local/lib/python3.13/dist-packages/fastf1/logger.py", line 112, in __wrapped
    return func(*args, **kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/core.py", line 2618, in _load_race_control_messages
    race_control_messages = api.race_control_messages(self.api_path,
                                                      livedata=livedata)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/req.py", line 459, in _cached_api_request
    data = func(api_path, **func_kwargs)
  File "/usr/local/lib/python3.13/dist-packages/fastf1/_api.py", line 1433, in race_control_messages
    raise SessionNotAvailableError(
    ...<2 lines>...
    )
fastf1._api.SessionNotAvailableError: No data for this session! If this session only finished recently, please try again in a few minutes.
core           INFO 	Finished loading data for 20 drivers: ['1', '81', '4', '16', '63', '14', '31', '44', '27', '18', '5', '87', '55', '22', '12', '23', '6', '30', '10', '43']
INFO:fastf1.fastf1.core:Finished loading data for 20 drivers: ['1', '81', '4', '16', '63', '14', '31', '44', '27', '18', '5', '87', '55', '22', '12', '23', '6', '30', '10', '43']
  -> GRESKA: The data you are trying to access has not been loaded yet. See `Session.load`
Nisu pronađeni podaci.