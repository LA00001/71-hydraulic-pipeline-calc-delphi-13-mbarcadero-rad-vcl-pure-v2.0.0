# HydraulicCalc — Hydraulic Pipeline Calculation (Delphi / Object Pascal)

Desktop utility for **pressure-drop calculation in a straight pipe** — the classic
task of process engineering, implemented as a showcase Windows application.

> **Story:** 12 years in process engineering (oil & gas, technological design) →
> transition to software development → this project joins both chapters:
> an engineering calculation core wrapped in a clean, testable architecture.

## What it demonstrates

- **Object Pascal / Delphi VCL** — native Win64 desktop app, no runtime dependencies
- **Layered architecture** — calculation core (`uCore.pas`) is fully separated from UI (`uMain.pas`), no UI types inside the core
- **Numerical correctness** — Darcy-Weisbach friction losses, Reynolds number,
  laminar/turbulent regime detection, Altshul approximation of the Colebrook equation
- **Self-check console tool** — `CheckCore` cross-validates the laminar branch
  against the exact Hagen-Poiseuille analytical solution
- **Locale-proof parsing** — accepts both `3.14` and `3,14` (OS-locale independent),
  CSV export is always written with invariant `.` separator
- **Input validation** — non-positive inputs rejected with clear messages, not silent NaN

## Formulas

- Velocity: `v = Q / (3600 * S)`, `S = pi*d^2/4`
- Reynolds: `Re = rho*v*d/mu`
- Friction factor: laminar `lambda = 64/Re`; turbulent (Altshul):
  `lambda = 0.11 * (68/Re + eps/d)^0.25`
- Pressure drop (Darcy-Weisbach): `dp = lambda * (L/d) * rho*v^2/2`

## Validation

Case 1 — water 20C: Q = 10 m3/h, D = 100 mm, L = 50 m, roughness 0.1 mm, rho = 1000 kg/m3, mu = 0.001 Pa*s

| Value | Result |
|---|---|
| Velocity | 0.3537 m/s |
| Reynolds | 35368 (turbulent) |
| Lambda (Altshul) | 0.02558 |
| Pressure drop | 799.8 Pa |

Case 2 — viscous oil (laminar): Q = 0.5 m3/h, D = 50 mm, L = 10 m, mu = 0.05 Pa*s

| Value | Result | Hagen-Poiseuille check |
|---|---|---|
| Velocity | 0.0707 m/s | — |
| Reynolds | 70.6 (laminar) | — |
| Pressure drop | 452.71 Pa | 452.71 Pa — PASS |

`CheckCore` runs both cases and verifies the laminar branch against the
analytical Hagen-Poiseuille formula programmatically.

## Build

1. Open `HydraulicCalc.dpr` in RAD Studio / Delphi Community Edition
2. Press F9 (Run) — project compiles for Win32/Win64 out of the box
3. Optional: open `CheckCore.dpr` and run the self-check console tool

## Roadmap

- [ ] Fittings and local resistances (K coefficients)
- [ ] Compressible flow (gas pipelines)
- [ ] Unit tests via DUnitX
- [ ] CI build with GitHub Actions

## Russian summary

Десктоп-утилита для гидравлического расчёта трубопровода: потери давления
по Дарси-Вейсбаху, режим течения по Рейнольдсу, аппроксимация Альтшуля.
Ядро расчётов отделено от интерфейса, ламинарная ветка сверяется с точным
аналитическим решением (формула Гагена-Пуазейля) консольной самопроверкой.
