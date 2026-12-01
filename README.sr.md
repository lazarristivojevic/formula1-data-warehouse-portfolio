# Skladište podataka za analizu Formule 1

[English](README.md) | [Srpski](README.sr.md)

Studentski projekat Univerziteta u Novom Sadu iz 2026. godine. Cilj je integracija istorijskih podataka Formule 1 i izrada dimenzionog modela za SQL analize i izveštavanje.

## Arhitektura

F1DB (2015–2025) + OpenF1 (2023–2025) → Oracle OLTP → Pentaho ETL → Oracle DW → SQL i Pentaho izveštaji.

Originalni projekat obuhvata 11 sezona, 233 trke, 14 izvornih tabela, 7 dimenzija i 5 tabela činjenica. Tabela činjenica krugova sadrži 77.373 zapisa.


```mermaid
flowchart LR
 A[F1DB] --> C[Oracle OLTP]
 B[OpenF1] --> C
 C --> D[Pentaho ETL]
 D --> E[Oracle DW]
 E --> F[SQL analize]
 E --> G[Pentaho izveštaji]
```

## Implementacija

- Oracle SQL skripte za izvorne tabele, dimenziono modelovanje i analitičke upite.
- Pentaho ETL transformacije za dimenzije i činjenice.
- Rangiranje, LAG, kumulativne sume i materijalizovani pogled po vozaču i sezoni.
- Analize bodova, trajanja pit-stopova i upotrebe smeša guma.

## Vizuelni prikazi

### Modeli baze

![OLTP model](images/oltp-model.png)

![DW model](images/warehouse-model.jpg)

### ETL transformacije

![Dimenzija godine](images/etl-year.png)

![Pit-stopovi](images/etl-pit-stops.png)

### Analitički rezultati

![SQL rangiranje](images/sql-rank.png)

![Kumulativni bodovi](images/championship-points.png)

![Trajanje pit-stopova](images/pit-stop-duration.png)

![Smeše guma](images/tyre-compounds.png)

## Pokretanje

Potrebni su Oracle Database, SQL Developer, Pentaho Data Integration i Oracle JDBC drajver. Pregledati SQL skripte pre izvršavanja u sopstvenoj šemi. Podesiti sopstvenu konekciju i posebno pribaviti izvorne podatke. Učitati dimenzije pre činjenica.

Javna verzija ne sadrži originalne skupove podataka i izvršne Pentaho izveštaje. Nije automatski instalater niti je testirana na aktivnoj bazi.

## Izvori

[F1DB](https://github.com/f1db/f1db) i [OpenF1](https://openf1.org/). [Navođenje izvora](DATA_SOURCES.md).

Lazar Ristivojević
