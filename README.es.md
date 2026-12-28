# 🏠 ARA 5616 · Organizador · Seguridad Doméstica

[![CI](https://github.com/allyxzs/ara5616/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5616/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5616/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5616/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5616/)

## Acerca de
Agente local-first y trilingüe para **Seguridad Doméstica** en el rol de **Organizador**. Organiza invitados, confirmaciones, mesas y responsabilidades.

- 🏠 Mapa de seguridad doméstica
- 🏠 Diario de seguridad doméstica
- 🏠 Preguntas sobre seguridad doméstica
- 🏠 Próximos pasos en seguridad doméstica

## Captura
![ARA 5616 screenshot](docs/screenshot.png)

## Demostración
![ARA 5616 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Orientación general y educativa: no sustituye servicios de emergencia ni autoridades oficiales. En una emergencia, llama al número de emergencia local.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5616.cr` with specs in `spec/ara5616_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
