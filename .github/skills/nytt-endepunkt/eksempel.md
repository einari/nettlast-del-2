# Eksempel: `GET /api/omrader/{omrade}/antall`

Tjeneste (`LastService`):

```java
public long antallMalinger(Prisomrade omrade) {
    return repository.forOmrade(omrade).size();
}
```

Controller (`MalingController`):

```java
@GetMapping("/omrader/{omrade}/antall")
public long antall(@PathVariable Prisomrade omrade) {
    return lastService.antallMalinger(omrade);
}
```

Test (`src/test/java/.../tjeneste/`):

```java
@Test
void antall_teller_bare_malinger_i_omradet() {
    lastService.registrer(new Maling(Prisomrade.NO2, KL_08, 5_000));
    lastService.registrer(new Maling(Prisomrade.NO2, KL_09, 6_000));
    lastService.registrer(new Maling(Prisomrade.NO5, KL_09, 1_000));

    assertThat(lastService.antallMalinger(Prisomrade.NO2)).isEqualTo(2);
}
```
