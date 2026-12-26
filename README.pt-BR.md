# 🎼 ARA 4354 · Curador · Trilha sonora de filmes

[![CI](https://github.com/allyxzs/ara4354/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4354/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4354/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4354/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4354/)

## Sobre
Agent local-first e trilíngue para **Trilha sonora de filmes** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 🎼 Tema principal
- 🎼 Folha de deixas
- 🎼 Momentos de silêncio
- 🎼 Música dos créditos

## Print
![ARA 4354 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4354 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não baixa nem redistribui obras protegidas.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4354.cr` with specs in `spec/ara4354_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
