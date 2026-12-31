# Harvest Log

A small practice project for learning how GitHub, Google Cloud, and Cloudflare work together. It shows the average moisture of three crop residues on a one-page website.

**The data is made up.** It is not from a real experiment.

## How it works

1. GitHub stores the data, the web page and the history of every change.
2. BigQuery (Google Cloud) loads `readings.csv` and calculates the moisture of each residue with SQL.
3. The result is saved as `public/summary.json`.
4. Cloudflare publishes the `public` folder each time `main` changes.

## Files

| File | Purpose |
| --- | --- |
| `readings.csv` | Sample wet and dry weights for each batch |
| `public/index.html` | The web page |
| `public/summary.json` | The results shown on the page |
| `wrangler.jsonc` | Cloudflare settings |

## Calculation

Moisture (%) = 100 × (1 − total dry weight ÷ total wet weight)

## Status

Complete. Live page: https://harvest-log.tobioguntunde.workers.dev

## Credits

Built by Oluwatobi Oguntunde while following a guide written with Claude, which also supplied the starter code and sample data.
