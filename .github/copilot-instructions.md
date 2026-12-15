# Nettlast

Spring Boot 4 / Java 25-tjeneste for last i strømnettet per prisområde (NO1–NO5).

## Konvensjoner

- Domenespråket er norsk: `Maling`, `Prisomrade`, `snittlast`. Ikke oversett til engelsk.
- Data er `record`-typer. Ingen Lombok.
- Avhengigheter inn via konstruktør, aldri `@Autowired` på felt.
- Tidspunkt er `Instant` i UTC.
- Pakker: `domene` (modell og lagring), `tjeneste` (regler), `api` (REST), `rapport`.

## Når du endrer kode

- Kjør `mvn -q test` før du sier at du er ferdig, og si hva som ble kjørt.
- En feilretting får én test som feilet før rettingen.
- Hemmeligheter skal aldri inn i koden.
- Hold endringen liten. Nevn feil du ser utenfor oppgaven i stedet for å rette dem.
