# Karate API Demo — Auth + CRUD flow with a self-contained mock

API test automation with **[Karate](https://github.com/karatelabs/karate)** that runs a full
integration flow — **token authentication → create → read → update → delete** — with value
chaining between calls, JSON validation and a **built-in mock server**, so the pipeline runs
green with **zero external dependencies**.

Runs automatically on every push via **GitHub Actions**.

By **Elyer Gregorio Maldonado** — Senior QA Automation Lead
· [Portfolio](https://e-gregorio.github.io/mi-portafolio/qasl-platform.html)

---

## What it demonstrates

- **BDD / Gherkin** scenarios (Karate is Gherkin-native).
- **API testing**: HTTP methods, headers/cookies, request bodies, status codes.
- **Value chaining**: the `token` from `/auth` and the `id` from `POST /booking`
  are reused in the following requests.
- **JSON validation** with Karate matchers (`#string`, `#number`, `contains`).
- **Karate mock server** (`mock-booking.feature`): a stateless mock started from
  within the test, so no third-party API is needed and the CI is fully reliable.
- **CI/CD**: GitHub Actions workflow that runs the suite and publishes the HTML report.

## Project structure

```
karate-api-demo/
├── pom.xml                                  # Maven + karate-junit5
├── .github/workflows/karate.yml             # GitHub Actions pipeline
└── src/test/java/
    ├── karate-config.js                     # global config (timeouts)
    └── booking/
        ├── booking.feature                  # the API flow (the test)
        ├── mock-booking.feature             # the mock server
        └── BookingRunnerTest.java           # JUnit5 runner
```

## Run locally

Requires **Java 17+** and **Maven**.

```bash
mvn test
```

The HTML report is generated at `target/karate-reports/karate-summary.html`.

## CI

Every push to `main` triggers the **Karate API Tests** workflow (`.github/workflows/karate.yml`),
which runs `mvn test` on Ubuntu with JDK 17 and uploads the Karate report as an artifact.
