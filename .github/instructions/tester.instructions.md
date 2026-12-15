---
applyTo: "src/test/**/*.java"
---

# Tester

- JUnit 5 og AssertJ (`assertThat`). Ikke Hamcrest.
- Testnavn er setninger i snake_case på norsk: `topplast_er_den_hoyeste_malingen`.
- Én atferd per test.
- Test `LastService` direkte med en ekte `MalingRepository`. Ingen mocking av repositoryet.
- Bruk faste tidspunkt (`Instant.parse(...)`), aldri `Instant.now()`.
- Hver test deles i tre blokker med kommentarene `// Gitt`, `// Når` og `// Så`.
