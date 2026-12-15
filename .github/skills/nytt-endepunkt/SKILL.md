---
name: nytt-endepunkt
description: Bruk når et nytt REST-endepunkt skal legges til i nettlast-tjenesten (en ny GET- eller POST-rute under /api). Dekker tjeneste, controller, tester og dokumentasjon. Ikke for endringer i eksisterende endepunkter.
---

# Nytt endepunkt i nettlast

Følg stegene i rekkefølge. Ikke hopp over testene.

1. **Regelen først.** Legg logikken som en metode i `LastService` (eller en ny `@Service` hvis den ikke hører hjemme der).
   Controlleren skal ikke inneholde regler.
2. **Test regelen.** Skriv tester i `src/test/java/.../tjeneste/` for normaltilfellet og minst ett kanttilfelle
   (tom liste, grenseverdi, ukjent område). Kjør `mvn -q test` og se at de feiler før du implementerer.
3. **Controlleren.** Legg ruten i `MalingController` under `/api`. Bruk `ResponseEntity.of(optional)` for oppslag
   som kan mangle (gir 404), og `@ResponseStatus(HttpStatus.CREATED)` for POST.
4. **Validering.** Inndata fra klienten valideres med Bean Validation (`@Valid`, `@NotNull`, `@PositiveOrZero`).
5. **Dokumenter.** Legg til en rad i endepunkt-tabellen i `README.md` og et eksempel i `requests.http`.
6. **Verifiser.** Kjør `mvn -q test`. Rapporter hvilke tester som ble lagt til og at alle passerer.

Se `eksempel.md` i denne mappen for et ferdig eksempel.
