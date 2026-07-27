# QASL Karate API — Auth + CRUD flow with a self-contained mock

[![Karate API Tests](https://github.com/E-Gregorio/qasl-karate-api/actions/workflows/karate.yml/badge.svg)](https://github.com/E-Gregorio/qasl-karate-api/actions/workflows/karate.yml)
[![Karate](https://img.shields.io/badge/Karate-1.4.1-blue)](https://github.com/karatelabs/karate)
[![Java](https://img.shields.io/badge/Java-17%2B-orange)](https://adoptium.net/)
[![License](https://img.shields.io/badge/license-MIT-lightgrey)](LICENSE)

API test automation with **[Karate](https://github.com/karatelabs/karate)** that runs a full
integration flow — **token authentication → create → read → update → delete** — with **value
chaining** between calls, JSON validation and a **built-in mock server**, so the suite runs
green with **zero external dependencies**. It executes automatically on every push via
**GitHub Actions**.

> **Author:** Elyer Gregorio Maldonado — Senior QA Automation Lead
> **Portfolio:** https://e-gregorio.github.io/mi-portafolio/qasl-platform.html

---

## Test execution report

![Karate HTML report — full booking lifecycle, every step passed](img/report-karate1.png)

*The Karate HTML report: the complete `auth → create → read → update → delete` flow, green end
to end. The `token` from `/auth` and the `id` from `POST /booking` are captured and reused across
the following requests — real request/response, no hardcoded data.*

---

## What it demonstrates

- **BDD / Gherkin** — Karate is Gherkin-native; scenarios read as plain business steps.
- **API testing** — HTTP methods, headers/cookies, request bodies and status-code assertions.
- **Value chaining** — the auth `token` and the created `id` flow from one call to the next.
- **JSON validation** — Karate matchers (`#string`, `#number`, `contains`) instead of brittle asserts.
- **Mock server** — a self-contained Karate mock (`mock-booking.feature`) started from within the
  test, so the pipeline never depends on a third-party API and is fully reliable.
- **CI/CD** — a GitHub Actions workflow that runs the suite and publishes the HTML report as an artifact.

## Tech stack

| Layer            | Tool                          |
|------------------|-------------------------------|
| Test framework   | Karate 1.4.1 (JUnit 5)        |
| Language / build | Java 17+ · Maven              |
| Mocking          | Karate mock server            |
| CI/CD            | GitHub Actions                |
| Reporting        | Karate HTML report            |

## Project structure

```
qasl-karate-api/
├── pom.xml                              # Maven + karate-junit5
├── .github/workflows/karate.yml         # GitHub Actions pipeline
└── src/test/java/
    ├── karate-config.js                 # global config (timeouts)
    └── booking/
        ├── booking.feature              # the API flow (the test)
        ├── mock-booking.feature         # the mock server
        └── BookingRunnerTest.java       # JUnit 5 runner
```

## Run locally

Requires **Java 17+** and **Maven**.

```bash
mvn test
```

The HTML report is generated at `target/karate-reports/karate-summary.html`.

## Continuous Integration

Every push to `main` triggers the **Karate API Tests** workflow (`.github/workflows/karate.yml`),
which runs `mvn test` on Ubuntu with JDK 17 and uploads the Karate report as a build artifact —
turning the suite into a **quality gate**: if any assertion fails, the build goes red.

![GitHub Actions — Karate API Tests pipeline passing](img/pipeline-gitAction.png)

*The pipeline running on GitHub Actions: checkout → JDK 17 → `mvn test` → report upload, green on every push.*

## Author

**Elyer Gregorio Maldonado** — Senior QA Automation Lead
[Portfolio](https://e-gregorio.github.io/mi-portafolio/qasl-platform.html) ·
[LinkedIn](https://linkedin.com/in/elyergregorio) ·
[GitHub](https://github.com/E-Gregorio)
