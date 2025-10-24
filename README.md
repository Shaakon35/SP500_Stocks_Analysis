## Stock Pattern Discovery (Phase 1: Market‑Agnostic)

This project explores whether there are repeatable, investable patterns across stocks without looking at company‑specific details (fundamentals, sectors, news) in the first phase. The focus is on market‑agnostic signals derived from price and membership dynamics; richer context (volatility indices, stock types, global universes, macro) will be layered in later phases.

### What this project does (right now)
- **Goal**: Identify recurring patterns in stock behavior that could inform entry/exit or relative selection, before considering fundamentals.
- **Scope of Phase 1**: Use historical index membership and price‑action features to discover clusters/regimes and evaluate simple rules on risk‑adjusted returns.
- **Deliverables**: Reproducible notebooks/scripts, baseline features, initial clustering/regime views, and simple backtests with basic risk controls.

### Approach at a glance
- **Universe**: S&P 500 historical components (constituent changes over time).
- **Features (no fundamentals yet)**:
  - Rolling returns at multiple horizons (e.g., 1/3/6/12 months)
  - Volatility, drawdown, upside/downside capture, momentum persistence
  - Turnover/membership signals (entries/exits, tenure since inclusion)
  - Seasonality and regime‑aware transforms (z‑scores, rank normalizations)
- **Pattern discovery**:
  - Dimensionality reduction (PCA/UMAP) to visualize structure
  - Clustering (e.g., k‑means, HDBSCAN) to find behaviorally similar groups
  - Optional regime detection (e.g., HMM) on market‑level states
- **Signal construction**:
  - Map clusters/regimes to simple long/flat or long/short rules
  - Monthly/weekly rebalancing with basic turnover constraints
- **Evaluation**:
  - Sharpe/Sortino, maximum drawdown, hit rate, turnover, stability across time
  - Walk‑forward, expanding windows, and time‑based cross‑validation

### Current data
- `S&P 500 Historical Components & Changes.csv`
- `S&P 500 Historical Components & Changes(07-12-2025).csv`

Note: Filenames contain spaces and parentheses. When scripting, quote paths accordingly.

### How to run
- **Notebook workflow**
  - Open `Stocks.ipynb` in your preferred environment (VS Code, Jupyter, etc.).
  - Run cells top‑to‑bottom. Adjust parameters (lookback windows, cluster counts) as needed.

- **R script workflow**
  - Ensure R is installed.
  - From the project root:

```bash
Rscript stock.R
```

If the script/notebook uses packages, install any prompted dependencies in your environment.

### Repository layout
```text
/workspace
├─ README.md
├─ S&P 500 Historical Components & Changes.csv
├─ S&P 500 Historical Components & Changes(07-12-2025).csv
├─ stock.R
└─ Stocks.ipynb
```

### Roadmap (next phases)
- **Volatility context**: Incorporate VIX and realized/option‑implied volatility features.
- **Stock type/meta**: Style tags (value/growth/quality), size buckets, sector/industry encodings.
- **Global breadth**: Extend to non‑US markets and major global indices.
- **Macro overlays**: Rates, inflation, liquidity proxies, risk‑on/off indicators.
- **Signal robustness**: Regularization, stability checks, white‑box diagnostics.
- **Risk management**: Vol targeting, max position/sector caps, drawdown controls.
- **Execution realism**: Transaction costs/slippage and liquidity filters.

### Principles and guardrails
- **No fundamentals (Phase 1)**: Pattern discovery should not rely on company‑specific details yet.
- **Out‑of‑sample discipline**: Separate train/test by time; use walk‑forward.
- **Simplicity first**: Prefer simple, explainable rules before complex models.
- **Reproducibility**: Fix random seeds where applicable; document parameters.
- **Interpretability**: Visualize clusters/regimes and feature contributions.

### Results and artifacts
- Plots of clusters/regimes and time‑series performance.
- Backtest summaries with key metrics and turnover.
- Parameter/config snapshots for reproducibility.

### Disclaimer
This repository is for research and educational purposes only and does not constitute investment advice. Past performance is not indicative of future results. Use at your own risk.