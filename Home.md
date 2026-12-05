![Ta4 main chart](img/ta4j_main_chart.png)

# Welcome to the ta4j Wiki

ta4j gives you the building blocks for technical-analysis-driven systems in Java: bar series, indicators, rules, strategies, reports, and a unified trading-record model that now spans backtests, paper trading, and live execution.

The current wiki reflects ta4j's newer unified trading stack:

- `BaseTradingRecord` is the default trading-record implementation for both backtests and live or paper-trading flows.
- `BarSeriesManager` is the default single-strategy backtest driver and now accepts either its own default record factory or a record you provide.
- `BacktestExecutor` builds on `BarSeriesManager` when you want to rank or tune many strategies at once, including weighted normalized leaderboards.
- Manual loops are still the right tool when orders and fills are decoupled, partial fills matter, or your broker confirms executions asynchronously.
- `LiveTradingRecord` and `ExecutionFill` remain available only as 0.22.x compatibility facades. New code should use `BaseTradingRecord` and `TradeFill`.

## Choose your audience path

- **Production users and integrators** should start in [Start Here](#start-here), then follow [Canonical User Journey](Canonical-User-Journey.md).
- **Maintainers and design contributors** should use architecture and delivery artifacts under [`architecture/`](architecture/) and [`completed-features/README.md`](completed-features/README.md), which are not part of the primary user onboarding path.

## What’s Newer On Current Master

- **Configurable backtest execution models**: `BarSeriesManager` and `BacktestExecutor` can now stay on the default next-open model or switch to current-close, slippage, or stop-limit execution.
- **Weighted strategy ranking**: `BacktestExecutionResult#getTopStrategiesWeighted(...)` and `WeightedCriterion` let you rank strategies by a normalized composite score instead of a single raw metric.
- **One trade-record story for partial fills**: New code can stream `TradeFill` values directly with `TradingRecord.operate(fill)` or group an order with `Trade.fromFills(...)`, then inspect `getCurrentPosition()` and `getOpenPositions()` on the same record.
- **Broader analysis surface**: Recent current-master additions include `SharpeRatioCriterion`, `SortinoRatioCriterion`, `CalmarRatioCriterion`, `OmegaRatioCriterion`, and volume pressure indicators such as `ForceIndexIndicator`, `EaseOfMovementIndicator`, and `KlingerVolumeOscillatorIndicator`.
- **Correlation, lead-lag & event dependence**: New relationship-analysis APIs — `LeadLagCorrelationIndicator`, `DynamicTimeWarpingDistanceIndicator`, `EventSynchronizationIndicator`, and `EventMutualInformationEvaluator` — score lead/lag structure, shape similarity, sparse-event F1, and event-aware mutual information. See [Correlation, Lead-Lag & Event Dependence](Correlation-Lead-Lag-Event-Analysis.md).
- **Forecast foundation targeting 0.23.1**: Num-only summaries now declare empirical or analytic support, return estimators compose canonical `ReturnMoments`, and feature vectors publish representation-bound schemas.
- **Exact and explicit price models**: `MonteCarloPriceForecastIndicator` summarizes transformed terminal-price paths exactly; `LognormalApproximationPriceForecastIndicator` is the clearly named analytic alternative when paths are unavailable.
- **State-conditioned projections and calibrated tails**: `AnalogReturnProjectionIndicator` builds deterministic empirical neighbor forecasts, and `RollingConformalForecastProjectionIndicator` widens tails from matured residuals without changing base provenance.
- **Composable rough-volatility state**: `RoughVolatilityForecastStateIndicator` keeps canonical return moments while adding bounded roughness, vol-of-vol, cumulative horizon variance, and an explicit analog feature schema.
- **Bayesian regime state**: `OnlineChangePointForecastStateIndicator` adds canonical constant-hazard run-length inference, window-qualified recent-change posterior mass, typed component summaries, and direct analog composition.
- **Serialization named shorthand preview**: The companion ta4j PR #1507 targets 0.23.1 with compact expressions such as `SMA(7,21)`, `SmaCrossUp(7,21)`, `RSI(14)`, and `SharpeRatio` while keeping canonical descriptor JSON as the durable storage format.
- **Forecast migration required**: The 0.23.1 correction intentionally replaces the forecast API introduced in 0.23.0. See [Migration and Version Compatibility](Migration-and-Version-Compatibility.md#forecast-api-correction-in-0231).

## Start Here

- **Primary onboarding lane**: [Getting Started](Getting-started.md) -> [Usage Examples](Usage-examples.md) -> [Backtesting](Backtesting.md) -> [Live Trading](Live-trading.md) -> [Live Trading Runbook](Live-Trading-Runbook.md) -> [Troubleshooting Hub](Troubleshooting-Hub.md)
- **[Getting Started](Getting-started.md)** - Install ta4j, build a strategy, and pick the right driver
- **[Canonical User Journey](Canonical-User-Journey.md)** - Follow the end-to-end production path from data ingestion to live operations
- **[Backtesting](Backtesting.md)** - `BarSeriesManager`, `BacktestExecutor`, supplied records, and manual simulation loops
- **[Live Trading](Live-trading.md)** - Event-driven live or paper flows with `BaseTradingRecord`
- **[Usage Examples](Usage-examples.md)** - Runnable examples, including parity and bot loops
- **[Serialization and Named Shorthand](Serialization-and-Named-Shorthand.md)** - Preview guide for ta4j PR #1507 strategy, rule, indicator, and criterion serialization
- **[ta4j-cli Operator Guide](ta4j-cli-operator-guide.md)** - Backtest, forecast, and performance commands from the terminal, plus automation contracts
- **[Transparent Indicator Acceleration](Indicator-Acceleration.md)** - Optional GPU acceleration for Monte Carlo forecast backtests with automatic scalar fallback
- **[Execution Decision Matrix](Execution-Decision-Matrix.md)** - Choose execution and simulation path by workload
- **[Migration and Version Compatibility](Migration-and-Version-Compatibility.md)** - Preferred APIs and incremental migration guidance
- **[Release Notes](https://github.com/ta4j/ta4j/blob/master/CHANGELOG.md)** - Version-by-version changelog and migration notes

## Core Concepts

- **[Bar Series & Bars](Bar-series-and-bars.md)** - OHLCV data, aggregation, moving windows, and streaming updates
- **[Data Sources](Data-Sources.md)** - Loading bars or trades from files and HTTP providers
- **[Num](Num.md)** - Precision-aware numeric types such as `DoubleNum` and `DecimalNum`
- **[Technical Indicators](Technical-indicators.md)** - Indicator composition and caching
- **[Indicator Family Analysis](Indicator-Family-Analysis.md)** - Group similar indicators so research and confluence workflows do not double-count redundant signals
- **[Highs and Lows](Highs-and-Lows.md)** - Recent swing methods, canonical defaults, confirmation timing, and forming extremes
- **[Correlation, Lead-Lag & Event Dependence](Correlation-Lead-Lag-Event-Analysis.md)** - Lead/lag profiles, DTW shape distance, event-synchronization F1, and event-aware mutual information
- **[Forecast Indicators](Forecast-Indicators.md)** - Forward-looking return and price distributions, point projections, and strategy filters
- **[Forecast State Estimation](Forecast-State-Estimation.md)** - Minimal lifecycle state, canonical, rough-volatility, and Bayesian regime moments, representation-bound schemas, and provenance-aware summaries
- **[Forecast Projection Models](Forecast-Projection-Models.md)** - Analog neighbors, rolling conformal calibration, maturity guards, tuning, and failure behavior
- **[Trading Strategies](Trading-strategies.md)** - Rules, strategies, unstable bars, and serialization
- **[Static Portfolio Backtesting](Static-Portfolio-Backtesting.md)** - Multi-asset target-weight portfolio accounting, rebalances, costs, snapshots, and value-series export
- **[Serialization and Named Shorthand](Serialization-and-Named-Shorthand.md)** - Preview guide for canonical JSON, compact strategy JSON v2, and named asset expressions
- **[Charting](Charting.md)** - Visual overlays, trading-record rendering, and analysis charts

## Pick The Right Execution Path

Use the canonical matrix for execution choices:

- [Execution Decision Matrix](Execution-Decision-Matrix.md) for driver and simulation-path selection
- [Backtesting](Backtesting.md) for implementation patterns once you choose a backtest path
- [Static Portfolio Backtesting](Static-Portfolio-Backtesting.md) for deterministic multi-asset target-weight portfolio runs
- [Live Trading](Live-trading.md) for fill-driven and event-driven live loops

## Where To Go Next

- **[Analysis Criteria and Risk Metrics](Analysis-Criteria-and-Risk-Metrics.md)** - Rolling criteria, risk-adjusted return, open exposure, and risk-unit scoring
- **[Walk-Forward Research](Walk-Forward-Research.md)** - Strategy walk-forward runs and generic prediction research workflows
- **[Perpetual Futures](Perpetual-Futures.md)** - Funding, leveraged sizing, live recording, and inverse-contract recipes (requires ta4j 0.28.1 or later)

## Community

- Chat on the [ta4j Discord](https://discord.gg/HX9MbWZ)
- Explore the [ta4j repository](https://github.com/ta4j/ta4j) and its `ta4j-examples` module
- **[How to Contribute](https://github.com/ta4j/ta4j/blob/master/.github/CONTRIBUTING.md)** - Development setup and contribution workflow
- **[Roadmap & Tasks](Roadmap-and-Tasks.md)** - Planned work and known gaps
- **[Related Projects](Related-projects.md)** - Ecosystem projects built around ta4j

## Maintainer design docs

- **[Architecture proposals](architecture/proposed/index.md)** - Active design drafts and in-progress PRDs
- **[Architecture archive](architecture/archive/index.md)** - Historical decisions and implementation records
- **[Completed feature dossiers](completed-features/README.md)** - Delivered PRD/checklist records
