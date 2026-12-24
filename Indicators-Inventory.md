# Indicators Inventory

This page is an **exhaustive inventory** of all indicators in **ta4j-core** and **ta4j-examples**, with fully qualified names, class names, short codebase descriptions, and minimal usage guidance. It is intended as a reference and a base for future expansion (detailed use cases, example code, and cross-references).

For an overview of indicator categories and composition patterns, see [Technical Indicators](Technical-indicators.md). For moving averages in depth, see [Moving Average Indicators](Moving-Average-Indicators.md). For Elliott Wave indicators, see [Elliott Wave Indicators](Elliott-Wave-Indicators.md). For the combined VWAP/support-resistance/Wyckoff workflow, see [VWAP, Support/Resistance, and Wyckoff Guide](VWAP-Support-Resistance-and-Wyckoff.md).

---

## Table of contents

1. [Helpers (price, volume, transforms)](#1-helpers-price-volume-transforms)
2. [Moving averages](#2-moving-averages)
3. [Volatility & bands](#3-volatility--bands)
4. [Momentum & oscillators](#4-momentum--oscillators)
5. [Trend (ADX, Aroon, Ichimoku, SuperTrend, etc.)](#5-trend-adx-aroon-ichimoku-supertrend-etc)
6. [Volume](#6-volume)
7. [Candlestick & pattern](#7-candlestick--pattern)
8. [Support / resistance & pivots](#8-support--resistance--pivots)
9. [Swing & zigzag](#9-swing--zigzag)
10. [Elliott Wave](#10-elliott-wave)
11. [Statistics & numeric](#11-statistics--numeric)
12. [Renko](#12-renko)
13. [Analysis (PnL, returns, cash flow)](#13-analysis-pnl-returns-cash-flow)
14. [Charting (ta4j-examples)](#14-charting-ta4j-examples)
15. [Forecasting](#15-forecasting)
16. [Supporting public types (facades, enums, records)](#16-supporting-public-types-facades-enums-records)

---

## 1. Helpers (price, volume, transforms)

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core` | **Indicator** | Core ta4j indicator interface; typed value provider over bar indexes. |
| `org.ta4j.core.indicators.helpers` | **ClosePriceIndicator** | Returns the close price of a bar. |
| `org.ta4j.core.indicators.helpers` | **OpenPriceIndicator** | Returns the open price of a bar. |
| `org.ta4j.core.indicators.helpers` | **HighPriceIndicator** | Returns the high price of a bar. |
| `org.ta4j.core.indicators.helpers` | **LowPriceIndicator** | Returns the low price of a bar. |
| `org.ta4j.core.indicators.helpers` | **TypicalPriceIndicator** | Typical price (high + low + close) / 3. |
| `org.ta4j.core.indicators.helpers` | **MedianPriceIndicator** | Median price (high + low) / 2. |
| `org.ta4j.core.indicators.helpers` | **TRIndicator** | True Range: max(high−low, |high−prevClose|, |low−prevClose|). |
| `org.ta4j.core.indicators.helpers` | **VolumeIndicator** | Returns the volume of a bar. |
| `org.ta4j.core.indicators.helpers` | **ClosePriceDifferenceIndicator** | Difference between current and previous close (extends DifferenceIndicator). |
| `org.ta4j.core.indicators.helpers` | **ClosePriceRatioIndicator** | Ratio of current close to previous close. |
| `org.ta4j.core.indicators.helpers` | **DifferenceIndicator** | Difference between two indicators or consecutive values. |
| `org.ta4j.core.indicators.helpers` | **DifferencePercentageIndicator** | Percentage difference between two indicators. |
| `org.ta4j.core.indicators.helpers` | **GainIndicator** | Positive price changes (gains) from the source indicator. |
| `org.ta4j.core.indicators.helpers` | **LossIndicator** | Absolute value of negative price changes (losses). |
| `org.ta4j.core.indicators.helpers` | **HighestValueIndicator** | Highest value of the source indicator over a bar count. |
| `org.ta4j.core.indicators.helpers` | **LowestValueIndicator** | Lowest value of the source indicator over a bar count. |
| `org.ta4j.core.indicators.helpers` | **PreviousValueIndicator** | Value of the source indicator at the previous index. |
| `org.ta4j.core.indicators.helpers` | **SumIndicator** | Sum of the source indicator over a bar count. |
| `org.ta4j.core.indicators.helpers` | **AverageIndicator** | Average (mean) of the source indicator over a bar count. |
| `org.ta4j.core.indicators.helpers` | **RunningTotalIndicator** | Running sum of the source indicator. |
| `org.ta4j.core.indicators.helpers` | **CombineIndicator** | Combines two indicators with a binary operator (e.g. add, subtract). |
| `org.ta4j.core.indicators.helpers` | **ConstantIndicator** | Constant value at every index. |
| `org.ta4j.core.indicators.helpers` | **FixedNumIndicator** | Fixed numeric value; useful for testing or thresholds. |
| `org.ta4j.core.indicators.helpers` | **FixedBooleanIndicator** | Fixed boolean value. |
| `org.ta4j.core.indicators.helpers` | **FixedIndicator** | Wraps a single value as an indicator over the series length. |
| `org.ta4j.core.indicators.helpers` | **BooleanTransformIndicator** | Converts a numeric indicator to boolean via a threshold or condition. |
| `org.ta4j.core.indicators.helpers` | **BandIndicator** | Generic upper/lower band around a middle indicator value. |
| `org.ta4j.core.indicators.helpers` | **CrossIndicator** | Detects crosses between two indicators (e.g. cross up/down). |
| `org.ta4j.core.indicators.helpers` | **ConvergenceDivergenceIndicator** | Convergence/divergence between two indicators. |
| `org.ta4j.core.indicators.helpers` | **CloseLocationValueIndicator** | CLV: where close sits in the bar range (-1 to 1). |
| `org.ta4j.core.indicators.helpers` | **DateTimeIndicator** | Returns the end time of each bar (or equivalent) as a numeric value. |
| `org.ta4j.core.indicators.helpers` | **PercentageChangeIndicator** | Percentage change of the source indicator over a period. |
| `org.ta4j.core.indicators.helpers` | **PercentRankIndicator** | Percent rank of the current value within a look-back window. |
| `org.ta4j.core.indicators.helpers` | **StreakIndicator** | Consecutive up or down streaks from the source indicator. |
| `org.ta4j.core.indicators.helpers` | **AmountIndicator** | Wraps a fixed amount (e.g. for position sizing). |
| `org.ta4j.core.indicators.helpers` | **NumIndicator** | Wraps a Num value as an indicator. |
| `org.ta4j.core.indicators.helpers` | **TradeCountIndicator** | Number of trades in the bar (when available). |
| `org.ta4j.core.indicators.helpers` | **UnstableIndicator** | Returns NaN for indices within the unstable period; used for warm-up. |
| `org.ta4j.core.indicators.helpers` | **LogReturnIndicator** | Available since ta4j 0.23.0: log return of a numeric source, `log(x[i] / x[i - barCount])`; returns NaN for warm-up, invalid, or non-positive inputs. |

**Short usage (per-indicator expansion)**  
- **What it is:** As in the table (e.g. close price, true range, running sum).  
- **Theory:** N/A for raw price/volume; for transforms, standard TA (e.g. True Range for volatility).  
- **When to use:** As building blocks for other indicators and rules (e.g. ClosePrice → SMA, RSI; TR → ATR).  
- **When not to use:** When a higher-level indicator (e.g. ATR, RSI) already encapsulates the logic.  
- *Future: use cases, example code.*

---

## 2. Moving averages

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.averages` | **SMAIndicator** | Simple moving average. |
| `org.ta4j.core.indicators.averages` | **EMAIndicator** | Exponential moving average; smoothing 2/(n+1); robust NaN handling and unstable period. |
| `org.ta4j.core.indicators.averages` | **MMAIndicator** | Modified moving average (Wilder-style); used in RSI, ADX. |
| `org.ta4j.core.indicators.averages` | **WildersMAIndicator** | Wilder's smoothing; same as MMA for RSI/ADX. |
| `org.ta4j.core.indicators.averages` | **WMAIndicator** | Linear weighted moving average. |
| `org.ta4j.core.indicators.averages` | **LWMAIndicator** | Linear weighted moving average (alternate implementation). |
| `org.ta4j.core.indicators.averages` | **VWMAIndicator** | Volume-weighted moving average. |
| `org.ta4j.core.indicators.averages` | **SMMAIndicator** | Smoothed moving average. |
| `org.ta4j.core.indicators.averages` | **DoubleEMAIndicator** | Double exponential moving average. |
| `org.ta4j.core.indicators.averages` | **TripleEMAIndicator** | Triple exponential moving average. |
| `org.ta4j.core.indicators.averages` | **HMAIndicator** | Hull moving average (reduces lag). |
| `org.ta4j.core.indicators.averages` | **JMAIndicator** | Jurik moving average; smooth response with reduced lag. |
| `org.ta4j.core.indicators.averages` | **KAMAIndicator** | Kaufman adaptive moving average; adapts to volatility. |
| `org.ta4j.core.indicators.averages` | **MCGinleyMAIndicator** | McGinley dynamic; reduces lag and adapts to market speed. |
| `org.ta4j.core.indicators.averages` | **VIDYAIndicator** | Chande VIDYA; smoothing adjusted by CMO (volatility). |
| `org.ta4j.core.indicators.averages` | **TMAIndicator** | Triangular moving average; double-smoothed SMA. |
| `org.ta4j.core.indicators.averages` | **LSMAIndicator** | Least squares moving average (linear regression over window). |
| `org.ta4j.core.indicators.averages` | **SGMAIndicator** | Savitzky–Golay moving average; polynomial smoothing. |
| `org.ta4j.core.indicators.averages` | **DMAIndicator** | Displaced moving average; EMA shifted in time. |
| `org.ta4j.core.indicators.averages` | **EDMAIndicator** | Exponential displaced moving average. |
| `org.ta4j.core.indicators.averages` | **ZLEMAIndicator** | Zero-lag exponential moving average. |
| `org.ta4j.core.indicators.averages` | **ATMAIndicator** | Asymmetric triangular moving average. |
| `org.ta4j.core.indicators.averages` | **KiJunV2Indicator** | Kihon (Ichimoku-style) midpoint of high-low range over period. |

**Short usage**  
- **What it is:** Smoothing of price (or other series) over a window; type varies (simple, exponential, weighted, adaptive).  
- **Theory:** Averages reduce noise and lag; EMAs weight recent data more; adaptive MAs (KAMA, VIDYA, McGinley) adjust to volatility or speed.  
- **When to use:** Trend identification, crossover strategies, dynamic support/resistance, and as inputs to MACD, Bollinger, etc.  
- **When not to use:** In very fast scalping without tuning; or when lag is unacceptable and a faster variant (e.g. HMA, ZLEMA) is preferred.  
- *Future: use cases, example code.*  
- See also: [Moving Average Indicators](Moving-Average-Indicators.md).

---

## 3. Volatility & bands

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators` | **ATRIndicator** | Average True Range; MMA of True Range. |
| `org.ta4j.core.indicators.bollinger` | **BollingerBandsUpperIndicator** | Upper Bollinger Band (middle + k × std dev). |
| `org.ta4j.core.indicators.bollinger` | **BollingerBandsLowerIndicator** | Lower Bollinger Band (middle − k × std dev). |
| `org.ta4j.core.indicators.bollinger` | **BollingerBandsMiddleIndicator** | Middle line (e.g. SMA of close). |
| `org.ta4j.core.indicators.bollinger` | **BollingerBandWidthIndicator** | Band width (upper − lower) or normalized. |
| `org.ta4j.core.indicators.bollinger` | **PercentBIndicator** | %B: where price is within the bands (0–1 scale). |
| `org.ta4j.core.indicators.keltner` | **KeltnerChannelMiddleIndicator** | Keltner middle (e.g. EMA). |
| `org.ta4j.core.indicators.keltner` | **KeltnerChannelUpperIndicator** | Keltner upper band (middle + multiplier × ATR). |
| `org.ta4j.core.indicators.keltner` | **KeltnerChannelLowerIndicator** | Keltner lower band. |
| `org.ta4j.core.indicators.donchian` | **DonchianChannelUpperIndicator** | Highest high over the period. |
| `org.ta4j.core.indicators.donchian` | **DonchianChannelLowerIndicator** | Lowest low over the period. |
| `org.ta4j.core.indicators.donchian` | **DonchianChannelMiddleIndicator** | Midpoint of Donchian channel. |
| `org.ta4j.core.indicators.donchian` | **DonchianChannelFacade** | Fluent builder that exposes cached numeric Donchian lower/upper/middle channels from one constructor call. |
| `org.ta4j.core.indicators` | **ChandelierExitLongIndicator** | Chandelier Exit (long): highest high minus ATR-based offset. |
| `org.ta4j.core.indicators` | **ChandelierExitShortIndicator** | Chandelier Exit (short): lowest low plus ATR-based offset. |
| `org.ta4j.core.indicators` | **ChopIndicator** | Choppiness Index; defaults to percentage output (0–100), supports decimal output (0–1), and retains deprecated arbitrary integer scaling. |
| `org.ta4j.core.indicators` | **UlcerIndexIndicator** | Ulcer Index; depth and duration of drawdowns. |
| `org.ta4j.core.indicators` | **SqueezeProIndicator** | Squeeze Pro; momentum in low volatility (e.g. Bollinger vs Keltner). |
| `org.ta4j.core.indicators` | **CompressionIndicator** | Composite contraction score (0–100) from inverted ATR, Bollinger width, and Donchian width percentile ranks. |

**Short usage**  
- **What it is:** ATR measures volatility; Bollinger/Keltner/Donchian define channels; Chandelier/Chop/Ulcer/SqueezePro add exit or regime context; CompressionIndicator scores tightening regimes.
- **Theory:** Volatility expands in trends and contracts in consolidation; bands and ATR-based stops adapt to current volatility.  
- **When to use:** Stops (ATR, Chandelier), breakout/mean-reversion (bands, %B), and filtering (Chop, SqueezePro).  
- **When not to use:** When volatility input (e.g. ATR) is not yet stable (respect unstable bars).  
- *Future: use cases, example code.*

---

## 4. Momentum & oscillators

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators` | **RSIIndicator** | Relative Strength Index; Welles Wilder formula (gain/loss smoothing). |
| `org.ta4j.core.indicators` | **StochasticRSIIndicator** | Stochastic of RSI: (RSI − min RSI) / (max RSI − min RSI) over period. |
| `org.ta4j.core.indicators` | **StochasticIndicator** | Stochastic oscillator (K and D style). |
| `org.ta4j.core.indicators` | **StochasticOscillatorKIndicator** | Stochastic %K. |
| `org.ta4j.core.indicators` | **StochasticOscillatorDIndicator** | Stochastic %D (smoothed %K). |
| `org.ta4j.core.indicators` | **MACDIndicator** | MACD (APO): short EMA − long EMA. |
| `org.ta4j.core.indicators` | **MACDVIndicator** | Deprecated compatibility shim for `org.ta4j.core.indicators.macd.MACDVIndicator`. |
| `org.ta4j.core.indicators.macd` | **MACDVIndicator** | MACD-V using volume/ATR-weighted EMA inputs (ATR used in weighting term, not direct division). |
| `org.ta4j.core.indicators.macd` | **MACDVMomentumStateIndicator** | Classifies MACD-V values into momentum states via configurable thresholds. |
| `org.ta4j.core.indicators.macd` | **VolatilityNormalizedMACDIndicator** | Volatility-normalized MACD-V (`(EMAfast - EMAslow) / ATR * scale`), often called Spiroglou-style. |
| `org.ta4j.core.indicators` | **PPOIndicator** | Percentage Price Oscillator (MACD as % of longer EMA). |
| `org.ta4j.core.indicators` | **ROCIndicator** | Rate of change (price change over period). |
| `org.ta4j.core.indicators` | **CMOIndicator** | Chande Momentum Oscillator. |
| `org.ta4j.core.indicators` | **NetMomentumIndicator** | Net momentum (e.g. gains minus losses over period). |
| `org.ta4j.core.indicators` | **WilliamsRIndicator** | Williams %R (overbought/oversold oscillator). |
| `org.ta4j.core.indicators` | **CCIIndicator** | Commodity Channel Index. |
| `org.ta4j.core.indicators` | **KRIIndicator** | Kairi Relative Index: percent distance of price from its moving average. |
| `org.ta4j.core.indicators` | **AwesomeOscillatorIndicator** | Awesome Oscillator (median price, 5 vs 34 period). |
| `org.ta4j.core.indicators` | **GatorOscillatorIndicator** | Bill Williams gator oscillator derived from alligator line spreads. |
| `org.ta4j.core.indicators` | **AccelerationDecelerationIndicator** | AC: acceleration/deceleration of momentum. |
| `org.ta4j.core.indicators` | **TrueStrengthIndexIndicator** | TSI: double-smoothed momentum. |
| `org.ta4j.core.indicators` | **UltimateOscillatorIndicator** | Multi-window oscillator combining short/mid/long buying pressure. |
| `org.ta4j.core.indicators` | **SchaffTrendCycleIndicator** | Schaff Trend Cycle; MACD + stochastic-style normalization. |
| `org.ta4j.core.indicators` | **ConnorsRSIIndicator** | Connors RSI (streak + RSI components). |
| `org.ta4j.core.indicators` | **FisherIndicator** | Fisher transform (normalizes price to Gaussian-like). |
| `org.ta4j.core.indicators` | **RAVIIndicator** | Range Action Verification Index; optional absolute value. |
| `org.ta4j.core.indicators` | **IntraDayMomentumIndexIndicator** | Intraday momentum index. |
| `org.ta4j.core.indicators` | **CoppockCurveIndicator** | Coppock Curve (long-term momentum). |
| `org.ta4j.core.indicators` | **KSTIndicator** | Know Sure Thing (weighted ROC sum). |
| `org.ta4j.core.indicators` | **DPOIndicator** | Detrended Price Oscillator. |
| `org.ta4j.core.indicators` | **DistanceFromMAIndicator** | Distance of price from a moving average. |
| `org.ta4j.core.indicators` | **KalmanFilterIndicator** | Kalman filter on price (smoothing/estimation). |
| `org.ta4j.core.indicators` | **CorrentropyKalmanFilterIndicator** | Robust same-index smoothing that downweights or rejects outlier measurements; not a forward forecast. |
| `org.ta4j.core.indicators` | **CorrentropyKalmanWeightIndicator** | Filter-owned measurement weight in `[0, 1]`; zero means rejection, and unavailable estimates report `NaN`. The weight is not a confidence probability. |
| `org.ta4j.core.indicators` | **RWIHighIndicator** | RWI high (range expansion). |
| `org.ta4j.core.indicators` | **RWILowIndicator** | RWI low. |
| `org.ta4j.core.indicators` | **MassIndexIndicator** | Mass Index (range expansion for reversals). |
| `org.ta4j.core.indicators` | **ParabolicSarIndicator** | Parabolic SAR (trailing stop / trend). |

Obtain the correntropy weight through `filter.measurementWeight()` and the residual (`source - estimate`) through `filter.residual()`. Both views share the filter's state and warm-up. See [Technical Indicators](Technical-indicators.md) for noise-variance units, bandwidth, and failure/recovery behavior.

**Short usage**  
- **What it is:** Oscillators and momentum measures (RSI, Stochastic, MACD, ROC, CCI, etc.) from price and optionally volume.  
- **Theory:** Momentum leads or confirms price; overbought/oversold and divergence often used for reversals or filters.  
- **When to use:** Entry/exit signals, divergence, trend confirmation, and blending with trend/volume (e.g. NetMomentum + MACD).  
- **When not to use:** In strong trends without trend filter; or when period is too short (noisy).  
- *Future: use cases, example code.*

---

## 5. Trend (ADX, Aroon, Ichimoku, SuperTrend, etc.)

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.adx` | **ADXIndicator** | Average Directional Index; strength of trend. |
| `org.ta4j.core.indicators.adx` | **DXIndicator** | Directional Movement index (raw). |
| `org.ta4j.core.indicators.adx` | **PlusDIIndicator** | +DI (plus directional indicator). |
| `org.ta4j.core.indicators.adx` | **MinusDIIndicator** | −DI. |
| `org.ta4j.core.indicators.adx` | **PlusDMIndicator** | +DM (plus directional movement). |
| `org.ta4j.core.indicators.adx` | **MinusDMIndicator** | −DM. |
| `org.ta4j.core.indicators.aroon` | **AroonUpIndicator** | Aroon Up (periods since highest high). |
| `org.ta4j.core.indicators.aroon` | **AroonDownIndicator** | Aroon Down (periods since lowest low). |
| `org.ta4j.core.indicators.aroon` | **AroonOscillatorIndicator** | Aroon Up − Aroon Down. |
| `org.ta4j.core.indicators` | **AlligatorIndicator** | Bill Williams alligator line (jaw/teeth/lips displaced SMMAs). |
| `org.ta4j.core.indicators.ichimoku` | **IchimokuTenkanSenIndicator** | Tenkan-sen (conversion line). |
| `org.ta4j.core.indicators.ichimoku` | **IchimokuKijunSenIndicator** | Kijun-sen (base line). |
| `org.ta4j.core.indicators.ichimoku` | **IchimokuSenkouSpanAIndicator** | Senkou Span A (leading span A). |
| `org.ta4j.core.indicators.ichimoku` | **IchimokuSenkouSpanBIndicator** | Senkou Span B (leading span B). |
| `org.ta4j.core.indicators.ichimoku` | **IchimokuChikouSpanIndicator** | Chikou Span (lagging span). |
| `org.ta4j.core.indicators.ichimoku` | **IchimokuLineIndicator** | Generic Ichimoku line (configurable). |
| `org.ta4j.core.indicators.supertrend` | **SuperTrendIndicator** | SuperTrend: ATR-based dynamic support/resistance; flips between upper/lower band. |
| `org.ta4j.core.indicators.supertrend` | **SuperTrendUpperBandIndicator** | SuperTrend upper band. |
| `org.ta4j.core.indicators.supertrend` | **SuperTrendLowerBandIndicator** | SuperTrend lower band. |
| `org.ta4j.core.indicators.trend` | **UpTrendIndicator** | Boolean: price in uptrend (e.g. above MA). |
| `org.ta4j.core.indicators.trend` | **DownTrendIndicator** | Boolean: price in downtrend. |
| `org.ta4j.core.indicators` | **VortexIndicator** | Vortex (+VI, −VI, and oscillator) trend-strength/direction indicator. |
| `org.ta4j.core.indicators` | **TrendScoreIndicator** | Directional composite (−100 to +100) from EMA alignment, MACD histogram, and signed ADX strength/change. |
| `org.ta4j.core.indicators` | **TrendConclusionIndicator** | Composite (0–100) estimating whether a strong trend has cooled (ADX fade, MACD mean reversion, price recenter, compression). |
| `org.ta4j.core.indicators` | **EntryEdgeIndicator** | Rolling realized entry edge in basis points vs an unconditional baseline; uses only matured forward returns (no look-ahead). |
| `org.ta4j.core.indicators` | **EdgeDecaySlopeIndicator** | Rolling slope of an edge indicator; positive values indicate improving edge, negative values indicate decay. |
| `org.ta4j.core.indicators` | **StretchZScoreIndicator** | Z-score of deviation between a source and reference indicator (e.g. price vs SMA or VWAP stretch). |

**Short usage**  
- **What it is:** ADX/DI measure trend strength and direction; Aroon and Ichimoku add structure; SuperTrend gives a single trend line; TrendScore/TrendConclusion compress multi-factor regime context; EntryEdge/EdgeDecaySlope quantify signal quality over time.
- **Theory:** Trend strength (ADX) filters choppy markets; Ichimoku and SuperTrend provide levels and direction.  
- **When to use:** Filtering entries (e.g. only when ADX &gt; 25), trend-following exits (SuperTrend), and multi-timeframe structure (Ichimoku).  
- **When not to use:** In ranging markets (ADX low) for trend-only strategies; SuperTrend can whipsaw in chop.  
- *Future: use cases, example code.*

---

## 6. Volume

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.volume` | **OnBalanceVolumeIndicator** | OBV: cumulative volume signed by close direction. |
| `org.ta4j.core.indicators.volume` | **AccumulationDistributionIndicator** | A/D: cumulative volume weighted by CLV. |
| `org.ta4j.core.indicators.volume` | **ChaikinMoneyFlowIndicator** | CMF: volume-weighted money flow over period. |
| `org.ta4j.core.indicators.volume` | **ChaikinOscillatorIndicator** | Chaikin Oscillator (A/D short - long EMA). |
| `org.ta4j.core.indicators.volume` | **ForceIndexIndicator** | Force Index: EMA-smoothed close-price change multiplied by volume. |
| `org.ta4j.core.indicators.volume` | **EaseOfMovementIndicator** | Ease of Movement: price-range movement normalized by volume and smoothed over a window. |
| `org.ta4j.core.indicators.volume` | **KlingerVolumeOscillatorIndicator** | Klinger Volume Oscillator: short/long EMA spread of volume force. |
| `org.ta4j.core.indicators.volume` | **MoneyFlowIndexIndicator** | MFI: volume-weighted RSI-style oscillator. |
| `org.ta4j.core.indicators` | **MarketFacilitationIndexIndicator** | Bill Williams MFI: `(high - low) / volume` (not Money Flow Index). |
| `org.ta4j.core.indicators.volume` | **VWAPIndicator** | Volume-weighted average price (from open). |
| `org.ta4j.core.indicators.volume` | **AnchoredVWAPIndicator** | Anchored VWAP from a configurable start index/time anchor. |
| `org.ta4j.core.indicators.volume` | **VWAPBandIndicator** | VWAP ± multiplier × VWAP standard deviation bands. |
| `org.ta4j.core.indicators.volume` | **VWAPDeviationIndicator** | Absolute price deviation from VWAP (premium/discount vs value). |
| `org.ta4j.core.indicators.volume` | **VWAPStandardDeviationIndicator** | Volume-weighted standard deviation used by VWAP-derived bands/z-scores. |
| `org.ta4j.core.indicators.volume` | **VWAPZScoreIndicator** | Z-score of price relative to VWAP and VWAP standard deviation. |
| `org.ta4j.core.indicators.volume` | **MVWAPIndicator** | Moving VWAP (VWAP over a rolling window). |
| `org.ta4j.core.indicators.volume` | **NVIIndicator** | Negative Volume Index. |
| `org.ta4j.core.indicators.volume` | **PVIIndicator** | Positive Volume Index. |
| `org.ta4j.core.indicators.volume` | **IIIIndicator** | Intraday Intensity Index. |
| `org.ta4j.core.indicators.volume` | **ROCVIndicator** | Rate of change of volume. |
| `org.ta4j.core.indicators.volume` | **RelativeVolumeStandardDeviationIndicator** | Volume relative to average (e.g. in standard deviations). |
| `org.ta4j.core.indicators.volume` | **TimeSegmentedVolumeIndicator** | Volume segmented by time (e.g. intraday buckets). |
| `org.ta4j.core.indicators` | **PVOIndicator** | Percentage Volume Oscillator (short − long volume MA). |

**Short usage**  
- **What it is:** Volume-based indicators: OBV, A/D, Chaikin, Force Index, Ease of Movement, Klinger Volume Oscillator, MFI, VWAP, PVI/NVI, III, ROCV, relative volume, PVO.
- **Theory:** Volume confirms price moves; accumulation/distribution, force/effort oscillators, and VWAP help assess participation, institutional flow, and fair value.
- **When to use:** Confirming breakouts, detecting price/volume divergence, filtering weak moves, and using VWAP as an execution reference.
- **When not to use:** When volume data is missing or unreliable (e.g. some instruments or bars).  
- *Future: use cases, example code.*

---

## 7. Candlestick & pattern

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.candles` | **DojiIndicator** | True when bar is doji (open ≈ close). |
| `org.ta4j.core.indicators.candles` | **CandleBodyIndicator** | Non-negative candle body magnitude: `abs(close - open)`; available in 0.24.2 development. |
| `org.ta4j.core.indicators.candles` | **CandleRangeIndicator** | Full current-candle range: `high - low`; distinct from true range; available in 0.24.2 development. |
| `org.ta4j.core.indicators.candles` | **RealBodyIndicator** | Deprecated legacy signed close-to-open change (`close - open`); use `CandleBodyIndicator` for magnitude and `Bar#isBullish()` / `Bar#isBearish()` for direction. |
| `org.ta4j.core.indicators.candles` | **UpperShadowIndicator** | Upper shadow (high − max(open, close)). |
| `org.ta4j.core.indicators.candles` | **LowerShadowIndicator** | Lower shadow (min(open, close) − low). |
| `org.ta4j.core.indicators.candles` | **HammerIndicator** | Hammer pattern (long lower shadow, small body). |
| `org.ta4j.core.indicators.candles` | **HangingManIndicator** | Hanging Man (hammer-like at top). |
| `org.ta4j.core.indicators.candles` | **InvertedHammerIndicator** | Inverted hammer. |
| `org.ta4j.core.indicators.candles` | **ShootingStarIndicator** | Shooting star. |
| `org.ta4j.core.indicators.candles` | **BullishEngulfingIndicator** | Bullish engulfing (current body engulfs previous). |
| `org.ta4j.core.indicators.candles` | **BearishEngulfingIndicator** | Bearish engulfing. |
| `org.ta4j.core.indicators.candles` | **BullishHaramiIndicator** | Bullish harami. |
| `org.ta4j.core.indicators.candles` | **BearishHaramiIndicator** | Bearish harami. |
| `org.ta4j.core.indicators.candles` | **BullishMarubozuIndicator** | Bullish marubozu (full body, no/small shadows). |
| `org.ta4j.core.indicators.candles` | **BearishMarubozuIndicator** | Bearish marubozu. |
| `org.ta4j.core.indicators.candles` | **MorningStarIndicator** | Morning star (three-candle reversal). |
| `org.ta4j.core.indicators.candles` | **EveningStarIndicator** | Evening star. |
| `org.ta4j.core.indicators.candles` | **DarkCloudIndicator** | Dark cloud cover. |
| `org.ta4j.core.indicators.candles` | **DarkCloudCoverIndicator** | Dark cloud cover candlestick pattern indicator. |
| `org.ta4j.core.indicators.candles` | **PiercingIndicator** | Piercing line. |
| `org.ta4j.core.indicators.candles` | **PiercingLineIndicator** | Piercing line candlestick pattern indicator. |
| `org.ta4j.core.indicators.candles` | **BullishKickerIndicator** | Bullish kicker (gap + opposite body). |
| `org.ta4j.core.indicators.candles` | **BearishKickerIndicator** | Bearish kicker. |
| `org.ta4j.core.indicators.candles` | **ThreeWhiteSoldiersIndicator** | Three white soldiers. |
| `org.ta4j.core.indicators.candles` | **ThreeBlackCrowsIndicator** | Three black crows. |
| `org.ta4j.core.indicators.candles` | **ThreeInsideUpIndicator** | Three inside up. |
| `org.ta4j.core.indicators.candles` | **ThreeInsideDownIndicator** | Three inside down. |

**Short usage**  
- **What it is:** Candle geometry primitives plus single- or multi-candle pattern detectors. For current development code, keep body magnitude (`CandleBodyIndicator`) separate from direction (`Bar#isBullish()` / `Bar#isBearish()`).  
- **Theory:** Price action patterns (engulfing, harami, stars, etc.) are used for reversal or continuation signals.  
- **When to use:** Geometry primitives as composable measurements; pattern indicators as entry/exit conditions or filters combined with trend/volume.  
- **When not to use:** Do not treat a pattern as a complete strategy or use deprecated `RealBodyIndicator` as an unsigned body-size measurement.  
- See also: [Technical Indicators — Candlestick foundation](Technical-indicators.md#candlestick-foundation-0242-development).

---

## 8. Support / resistance & pivots

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.supportresistance` | **TrendLineSupportIndicator** | Support level from trend line (e.g. swing lows). |
| `org.ta4j.core.indicators.supportresistance` | **TrendLineResistanceIndicator** | Resistance level from trend line. |
| `org.ta4j.core.indicators.supportresistance` | **BounceCountSupportIndicator** | Support estimate from clustered bounce frequency below/around price levels. |
| `org.ta4j.core.indicators.supportresistance` | **BounceCountResistanceIndicator** | Resistance estimate from clustered bounce frequency above/around price levels. |
| `org.ta4j.core.indicators.supportresistance` | **PriceClusterSupportIndicator** | Support levels from close-price clustering with configurable tolerance. |
| `org.ta4j.core.indicators.supportresistance` | **PriceClusterResistanceIndicator** | Resistance levels from close-price clustering with configurable tolerance. |
| `org.ta4j.core.indicators.supportresistance` | **VolumeProfileKDEIndicator** | Smoothed volume-at-price profile using kernel density estimation. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffPhaseIndicator** | Inferred Wyckoff phase classification from structural/volume context. |
| `org.ta4j.core.indicators.pivotpoints` | **PivotPointIndicator** | Standard pivot point (and optionally R1/R2/S1/S2). |
| `org.ta4j.core.indicators.pivotpoints` | **DeMarkPivotPointIndicator** | DeMark pivot points. |
| `org.ta4j.core.indicators.pivotpoints` | **StandardReversalIndicator** | Reversal level from standard pivots. |
| `org.ta4j.core.indicators.pivotpoints` | **DeMarkReversalIndicator** | DeMark reversal levels. |
| `org.ta4j.core.indicators.pivotpoints` | **FibonacciReversalIndicator** | Fibonacci-based reversal levels from pivots. |
| `org.ta4j.core.indicators` | **SwingPointMarkerIndicator** | Chart markers for confirmed swing highs/lows; `getValue` marks only swings confirmed at their own bar. |

**Short usage**  
- **What it is:** Trend-line-based support/resistance and pivot-based (standard, DeMark, Fibonacci) levels.  
- **Theory:** Pivots and trend lines define key levels for intraday or swing trading.  
- **When to use:** Day/session pivots, break/retest strategies, and trend-line bounces.  
- **When not to use:** When bar series is not aligned to session (e.g. session-based pivots on non-session data).  
- *Future: use cases, example code.*  
- See also: [Trendlines & Swing Points](Trendlines-and-Swing-Points.md).

---

## 9. Swing & zigzag

### 9.1. First-class swing indicators

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators` | **RecentSwingIndicator** | Generic recent swing (e.g. value at last swing). |
| `org.ta4j.core.indicators` | **FractalHighIndicator** | Bill Williams fractal high confirmation indicator (no look-ahead). |
| `org.ta4j.core.indicators` | **FractalLowIndicator** | Bill Williams fractal low confirmation indicator (no look-ahead). |
| `org.ta4j.core.indicators` | **RecentFractalSwingHighIndicator** | Most recent fractal swing high (Bill Williams style). |
| `org.ta4j.core.indicators` | **RecentFractalSwingLowIndicator** | Most recent fractal swing low. |
| `org.ta4j.core.indicators` | **RecentProminenceSwingHighIndicator** | Most recent ATR-qualified bounded-prominence swing high. |
| `org.ta4j.core.indicators` | **RecentProminenceSwingLowIndicator** | Most recent ATR-qualified bounded-prominence swing low. |
| `org.ta4j.core.indicators.zigzag` | **ZigZagPivotHighIndicator** | True at ZigZag pivot high bars. |
| `org.ta4j.core.indicators.zigzag` | **ZigZagPivotLowIndicator** | True at ZigZag pivot low bars. |
| `org.ta4j.core.indicators.zigzag` | **ZigZagStateIndicator** | ZigZag state (e.g. current segment direction and levels). |
| `org.ta4j.core.indicators.zigzag` | **RecentZigZagSwingHighIndicator** | Most recent ZigZag swing high price. |
| `org.ta4j.core.indicators.zigzag` | **RecentZigZagSwingLowIndicator** | Most recent ZigZag swing low price. |

### 9.2. Swing indicator factory

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators` | **RecentSwingIndicators** | Canonical factory and paired confirmed/provisional view for all swing methodologies; not itself an indicator. |

**Short usage**  
- **What it is:** Swing high/low and ZigZag pivots; “recent” variants expose the last confirmed swing level.  
- **Theory:** Swing points define structure; ZigZag filters small moves and highlights significant reversals.  
- **When to use:** Trend lines, invalidation levels, and structure for Elliott or other pattern logic.  
- **When not to use:** When look-back or threshold is too small (noisy pivots).  
- See also: [Highs and Lows](Highs-and-Lows.md).

---

## 10. Elliott Wave

### 10.1. First-class Elliott indicators

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.elliott` | **ElliottSwingIndicator** | List of Elliott swings (structure) at each index. |
| `org.ta4j.core.indicators.elliott` | **ElliottWaveCountIndicator** | Elliott wave count (e.g. current wave number). |
| `org.ta4j.core.indicators.elliott` | **ElliottChannelIndicator** | Elliott channel (e.g. trend channel for wave). |
| `org.ta4j.core.indicators.elliott` | **ElliottRatioIndicator** | Elliott ratio (e.g. Fibonacci ratios between waves). |
| `org.ta4j.core.indicators.elliott` | **ElliottProjectionIndicator** | Projected level (e.g. target from wave structure). |
| `org.ta4j.core.indicators.elliott` | **ElliottInvalidationLevelIndicator** | Price level that invalidates current count. |
| `org.ta4j.core.indicators.elliott` | **ElliottInvalidationIndicator** | Boolean: current count invalidated. |
| `org.ta4j.core.indicators.elliott` | **ElliottPhaseIndicator** | Current Elliott phase (e.g. impulse/corrective). |
| `org.ta4j.core.indicators.elliott` | **ElliottScenarioIndicator** | Set of possible Elliott scenarios at index. |
| `org.ta4j.core.indicators.elliott` | **ElliottConfluenceIndicator** | Confluence score (e.g. agreement across scenarios). |
| `org.ta4j.core.indicators.elliott` | **ElliottTrendBiasIndicator** | Aggregate directional bias across Elliott wave scenarios (bullish/bearish/neutral). |

### 10.2. Elliott support types

These types support Elliott analysis but are not first-class indicators. Some
remain in `org.ta4j.core.indicators.elliott` for existing API continuity.

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.elliott` | **ElliottWaveAnalysisRunner** | One-shot Elliott analysis entry point; can analyze supporting degrees and returns `ElliottWaveAnalysisResult`. |
| `org.ta4j.core.indicators.elliott` | **ElliottScenarioSet** | Immutable container of ranked alternative Elliott scenarios (base case + alternatives). |
| `org.ta4j.core.indicators.elliott` | **PatternSet** | Configures which Elliott scenario pattern types are enabled (impulse, corrective zigzag, etc.). |

### 10.3. Elliott swing detection (org.ta4j.core.analysis.elliott.swing)

These are analysis support types for detector, configuration, pivot, and filter workflows. They are not first-class `Indicator` implementations; first-class indicators use the `*Indicator` naming convention and are listed in the indicator tables above.

#### Detector API and factories

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.analysis.elliott.swing` | **SwingDetector** | Interface: detects swing pivots and constructs swing sequences for a bar index. |
| `org.ta4j.core.analysis.elliott.swing` | **SwingDetectors** | Factory helpers for fractal, adaptive ZigZag, slope-change, prominence, composite, and tolerant multi-scale swing detectors. |
| `org.ta4j.core.analysis.elliott.swing` | **FractalSwingDetector** | Swing detector backed by fractal swing high/low (fixed lookback/lookforward window). |
| `org.ta4j.core.analysis.elliott.swing` | **ZigZagSwingDetector** | Swing detector backed by ZigZag state (reversal threshold or ATR-based). |
| `org.ta4j.core.analysis.elliott.swing` | **AdaptiveZigZagSwingDetector** | ZigZag swing detector that adapts reversal threshold to volatility (ATR-based). |
| `org.ta4j.core.analysis.elliott.swing` | **SlopeChangeSwingDetector** | Detects rounded turns from sustained causal changes in rolling regression slope; supports balanced window-only construction. |
| `org.ta4j.core.analysis.elliott.swing` | **ProminenceSwingDetector** | Detects bounded topographic price prominence with ATR-scaled qualification. |
| `org.ta4j.core.analysis.elliott.swing` | **CompositeSwingDetector** | Combines detectors with exact AND/OR agreement or tolerant clustered quorum voting. |

#### Configuration records

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.analysis.elliott.swing` | **AdaptiveZigZagConfig** | Record: ATR period, multiplier, min/max threshold, smoothing for adaptive ZigZag. |
| `org.ta4j.core.analysis.elliott.swing` | **SlopeChangeConfig** | Record: slope window, confirmation persistence, ATR period, and magnitude filters. |
| `org.ta4j.core.analysis.elliott.swing` | **ProminenceSwingConfig** | Record: bounded baseline, confirmation, plateau, and ATR prominence configuration. |

#### Pivot/filter support

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.analysis.elliott.swing` | **SwingDetectorResult** | Record: detected pivots and derived swings for a given index. |
| `org.ta4j.core.analysis.elliott.swing` | **MinMagnitudeSwingFilter** | SwingFilter that drops swings below a relative magnitude of the largest swing. |
| `org.ta4j.core.analysis.elliott.swing` | **SwingFilter** | Interface: post-processes swing lists (e.g. remove noise, apply constraints). |
| `org.ta4j.core.analysis.elliott.swing` | **SwingPivot** | Record: confirmed swing pivot (index, price, type high/low). |
| `org.ta4j.core.analysis.elliott.swing` | **SwingPivotType** | Enum: pivot classification (high/low). |

### 10.4. Elliott confidence (org.ta4j.core.indicators.elliott.confidence)

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.elliott.confidence` | **ConfidenceModel** | Interface: supplies confidence profile for a scenario. |
| `org.ta4j.core.indicators.elliott.confidence` | **ConfidenceProfile** | Weights and factors for confidence scoring (Fibonacci, time, alternation, channel, completeness). |
| `org.ta4j.core.indicators.elliott.confidence` | **ConfidenceProfiles** | Default and scenario-type–aware confidence models. |
| `org.ta4j.core.indicators.elliott.confidence` | **ElliottConfidenceBreakdown** | Per-scenario confidence breakdown (factor scores and category). |
| `org.ta4j.core.indicators.elliott.confidence` | **ConfidenceFactor** | Interface: single confidence factor (e.g. Fibonacci, channel). |
| `org.ta4j.core.indicators.elliott.confidence` | **ChannelAdherenceFactor** | Scores how well price adheres to projected channel. |
| `org.ta4j.core.indicators.elliott.confidence` | **FibonacciRelationshipFactor** | Scores Fibonacci proximity of swing ratios. |
| `org.ta4j.core.indicators.elliott.confidence` | **ScenarioTypeConfidenceModel** | Confidence model that selects profiles by ScenarioType. |
| `org.ta4j.core.indicators.elliott.confidence` | **StructureCompletenessFactor** | Scores wave structure completeness. |
| `org.ta4j.core.indicators.elliott.confidence` | **TimeAlternationFactor** | Scores wave 2/4 alternation with time diagnostics. |
| `org.ta4j.core.indicators.elliott.confidence` | **TimeProportionFactor** | Scores time proportion conformance. |

**Short usage**  
- **What it is:** Elliott Wave structure (swings, count, channel, ratios, projection, invalidation, phase, scenarios, confluence); trend bias across scenarios; pluggable analysis runner with swing detectors, confidence profiles, and optional supporting degrees.
- **Theory:** Elliott Wave Theory models market structure in impulsive and corrective waves with Fibonacci relationships.  
- **When to use:** When applying Elliott-based rules or targets; use confluence, invalidation, and trend bias for robustness; use `ElliottWaveAnalysisRunner` for one-shot analysis with custom detectors or multi-degree validation.
- **When not to use:** When wave rules or degree are not clearly defined; interpretation is subjective.  
- *Future: use cases, example code.*  
- See also: [Elliott Wave Indicators](Elliott-Wave-Indicators.md).

---

## 11. Statistics & numeric

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.statistics` | **StandardDeviationIndicator** | Standard deviation of source over period; supports sample/population modes. |
| `org.ta4j.core.indicators.statistics` | **VarianceIndicator** | Variance of source over period; defaults to sample variance and supports explicit sample/population modes. |
| `org.ta4j.core.indicators.statistics` | **HurstExponentIndicator** | Rolling bounded `[0, 1]` Hurst estimate from a configurable log-variogram regression over close prices or any numeric indicator. |
| `org.ta4j.core.indicators.statistics` | **MeanDeviationIndicator** | Mean absolute deviation. |
| `org.ta4j.core.indicators.statistics` | **CovarianceIndicator** | Covariance between two indicators. |
| `org.ta4j.core.indicators.statistics` | **CorrelationCoefficientIndicator** | Correlation between two series; supports sample/population variance normalization; unstable bars follow variance/covariance warm-up. |
| `org.ta4j.core.indicators.statistics` | **PearsonCorrelationIndicator** | Pearson correlation. |
| `org.ta4j.core.indicators.statistics` | **KendallTauIndicator** | Rolling Kendall tau-b rank correlation (ordinal association with tie corrections). |
| `org.ta4j.core.indicators.statistics` | **SpearmanRankCorrelationIndicator** | Rolling Spearman rank correlation (Pearson on ranks with average-rank ties). |
| `org.ta4j.core.indicators.statistics` | **LaggedCorrelationIndicator** | Rolling Pearson correlation with configurable lag between the two series. |
| `org.ta4j.core.indicators.statistics` | **LeadLagCorrelationIndicator** | Rolling lead/lag correlation profile over a bounded lag range; deterministic best-lag selection (signed or absolute correlation policy). |
| `org.ta4j.core.indicators.statistics` | **DynamicTimeWarpingDistanceIndicator** | Minimum-cost monotonic alignment between two rolling windows; z-score normalization, Sakoe–Chiba band, path-length normalization. |
| `org.ta4j.core.indicators.statistics.event` | **EventSynchronizationIndicator** | Rolling F1 scorer for two sparse Boolean event streams; deterministic one-to-one matching with signed-offset diagnostics. |
| `org.ta4j.core.indicators.statistics` | **DistanceCorrelationIndicator** | Rolling distance correlation (detects linear and non-linear dependence; O(n²) per index). |
| `org.ta4j.core.indicators.statistics` | **MutualInformationIndicator** | Rolling mutual information from equal-width binned windows (natural log, nats). |
| `org.ta4j.core.indicators.statistics` | **RegimeSegmentedCorrelationIndicator** | Rolling Pearson correlation using only bars where a Boolean regime indicator is true. |
| `org.ta4j.core.indicators.statistics` | **SimpleLinearRegressionIndicator** | Moving simple linear regression (slope/intercept). |
| `org.ta4j.core.indicators.statistics` | **StandardErrorIndicator** | Standard error of regression (or estimate); supports sample/population standard-deviation modes. |
| `org.ta4j.core.indicators.statistics` | **SigmaIndicator** | Z-score (value in standard deviations from mean); supports sample/population standard-deviation modes. |
| `org.ta4j.core.indicators.statistics` | **ZScoreIndicator** | Z-score indicator. |
| `org.ta4j.core.indicators.statistics` | **PeriodicalGrowthRateIndicator** | Period-over-period growth rate (e.g. annualized). |
| `org.ta4j.core.indicators.numeric` | **BinaryOperationIndicator** | Binary operation (add, subtract, multiply, divide, min, max) on two indicators. |
| `org.ta4j.core.indicators.numeric` | **UnaryOperationIndicator** | Unary operation (negate, abs, log, etc.) on one indicator. |
| `org.ta4j.core.indicators.numeric` | **NumericIndicator** | Wraps a numeric expression (e.g. from indicator arithmetic) as an indicator. |

**Short usage**  
- **What it is:** Variance, std dev, correlation (Pearson, Kendall, Spearman, lagged, distance, regime-segmented), mutual information, regression, z-score, growth rate; numeric combinators (binary/unary); sample/population mode selection via `SampleType`.
- **Theory:** Statistics describe distribution and relationship between series; operations allow custom formulas.  
- **When to use:** Volatility (std dev), normalization (z-score), lead/lag analysis (`LaggedCorrelationIndicator`, `LeadLagCorrelationIndicator`), shape comparison (`DynamicTimeWarpingDistanceIndicator`), sparse-event scoring (`EventSynchronizationIndicator`), non-linear dependence checks (`DistanceCorrelationIndicator`), and regime-conditioned correlation (`RegimeSegmentedCorrelationIndicator`).
- **When not to use:** When period is too short for stable statistics.  
- *Future: use cases, example code.*

### 11.1. Event analysis (org.ta4j.core.analysis.event)

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.analysis.event` | **EventMutualInformationEvaluator** | One-shot evaluation of how much a continuous predictor reduces uncertainty about a target event in an explicit future bar window; reports raw/normalized MI (nats), entropy, prevalence, and bin diagnostics. |
| `org.ta4j.core.analysis.event` | **EventMutualInformationConfig** | Immutable config: inclusive target window offsets, requested predictor bin count, binning strategy, missing-history policy (CLAMP default). |
| `org.ta4j.core.analysis.event` | **EventMutualInformationResult** | Immutable, self-validating result: raw MI, target entropy, normalized MI, sample/positive counts and rate, requested/effective bin counts, strategy, window offsets. |
| `org.ta4j.core.analysis.event` | **BinningStrategy** | Predictor discretization: `EQUAL_WIDTH` (matches `MutualInformationIndicator`) or `EQUAL_FREQUENCY` (never splits tied values; effective bin count reported). |

**Short usage**  
- **What it is:** Partition-safe event-aware mutual information (see the [Correlation, Lead-Lag & Event Dependence guide](Correlation-Lead-Lag-Event-Analysis.md)).  
- **When to use:** Ranking a continuous predictor by how well it predicts sparse current-or-future events without look-ahead into validation data.  
- **When not to use:** When you need a rolling scalar (use `MutualInformationIndicator`).  
- *Future: use cases, example code.*

---

## 12. Renko

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.renko` | **RenkoUpIndicator** | Renko “up” brick signal or value. |
| `org.ta4j.core.indicators.renko` | **RenkoDownIndicator** | Renko “down” brick. |
| `org.ta4j.core.indicators.renko` | **RenkoXIndicator** | Renko brick size or generic Renko value. |

**Short usage**  
- **What it is:** Renko-based indicators for brick direction or size (used with Renko bar series).  
- **Theory:** Renko filters noise by fixed price move; indicators align with brick logic.  
- **When to use:** Trend and breakout on Renko charts.  
- **When not to use:** When bars are not Renko or brick size is inconsistent.  
- *Future: use cases, example code.*

---

## 13. Analysis (PnL, returns, cash flow)

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.analysis` | **PerformanceIndicator** | Interface for performance indicators derived from trading records (equity curve, open-position handling). |
| `org.ta4j.core.analysis` | **CashFlow** | Cash flow series from a strategy over the bar series (implements Indicator&lt;Num&gt;). |
| `org.ta4j.core.analysis` | **Returns** | Returns (e.g. per-bar or compounded) from a strategy; implements Indicator&lt;Num&gt;. |
| `org.ta4j.core.analysis` | **CumulativePnL** | Cumulative P&amp;L over the bar series for given position(s); implements Indicator&lt;Num&gt;. |
| `org.ta4j.core.analysis` | **InvestedInterval** | Boolean indicator: true when invested (position open) at the bar. |

**Short usage**  
- **What it is:** Strategy result series (cash flow, returns, cumulative PnL) and invested flag.  
- **Theory:** Used for performance attribution, equity curve, and “only when invested” analytics.  
- **When to use:** Backtest analysis, reporting, and conditioning other logic on being in the market.  
- **When not to use:** As entry/exit signals (they reflect past trades).  
- *Future: use cases, example code.*

---

## 14. Charting (ta4j-examples)

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `ta4jexamples.charting.annotation` | **BarSeriesLabelIndicator** | Sparse bar-index labels for chart annotations; getValue returns label Y (e.g. price) at labeled indices and NaN elsewhere; labels() for text. |
| `ta4jexamples.charting` | **ChannelBoundaryIndicator** | Wraps a channel (e.g. PriceChannel); extracts upper, lower, or median boundary for chart overlay; forwards Num when source is already Num. |
| `ta4jexamples.charting` | **AnalysisCriterionIndicator** | Visualizes an `AnalysisCriterion` as an indicator for chart overlays. |
| `ta4jexamples.indicators` | **CandlestickChartWithChopIndicator** | Example candlestick chart workflow with a Chop indicator overlay. |

**Short usage**  
- **What it is:** Charting helpers: annotation labels and channel-boundary extraction for display.  
- **Theory:** Presentation only; no trading logic.  
- **When to use:** Plotting labels and channel lines in ta4j-examples charting.  
- **When not to use:** In core strategy logic (they live in examples).  
- *Future: use cases, example code.*  
- See also: [Charting](Charting.md).

---

## 15. Forecasting

Forecast types live under `org.ta4j.core.indicators.forecast`. The root package holds primary indicators, while `forecast.state`, `forecast.projection`, and `forecast.adapters` hold composition contracts and the explicitly analytic bridge. The 0.23.1 surface includes Num-only summaries, support provenance, exact terminal-price simulation, minimal state, return-moment composition, representation-bound feature schemas, rough-volatility diagnostics, Bayesian run-length state, state-conditioned analog projection, and rolling conformal calibration. For tutorial and migration guidance, see [Forecast Indicators](Forecast-Indicators.md).

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators.helpers` | **LogReturnIndicator** | Numeric helper indicator for `log(x[i] / x[i - barCount])`, often used as the input to return forecasts. |
| `org.ta4j.core.indicators` | **ReturnIndicator** | Semantic contract for indicators that declare their return representation. |
| `org.ta4j.core.indicators.averages` | **EWMAIndicator** | Reusable exponentially weighted moving average indicator with explicit decay and SMA initialization. |
| `org.ta4j.core.indicators.forecast.projection` | **ForecastProjectionIndicator** | Horizon-aware `Indicator<Forecast>` with mean/median/std-dev/quantile point adapters. |
| `org.ta4j.core.indicators.forecast.projection` | **ForecastSupport** | Sealed unavailable, empirical-count, or named-analytic distribution provenance. |
| `org.ta4j.core.indicators.forecast.state` | **ForecastStateIndicator** | Indicator interface for hidden state used by forecast projections. |
| `org.ta4j.core.indicators.forecast.state` | **ForecastState** | Minimal estimator lifecycle contract: index and stability. |
| `org.ta4j.core.indicators.forecast.state` | **ReturnMoments** | Validated representation-aware mean, drift, canonical variance, observations, and derived volatility. |
| `org.ta4j.core.indicators.forecast.state` | **ReturnMomentState** | State composition contract exposing one `ReturnMoments` component. |
| `org.ta4j.core.indicators.forecast.state` | **ForecastFeatureSchema** | Durable schema ID/version/representation and ordered names/units. |
| `org.ta4j.core.indicators.forecast.state` | **ForecastFeatureExtractor** | Schema-aware primitive feature boundary with allocation-free `extractInto`. |
| `org.ta4j.core.indicators.forecast.state` | **ForecastFeatureExtractors** | Standard representation-bound return-moment feature vectors. |
| `org.ta4j.core.indicators.forecast.state` | **ReturnForecastStateIndicator&lt;S&gt;** | Typed indicator interface for hidden state derived from a `ReturnIndicator`, including source and return representation. |
| `org.ta4j.core.indicators.forecast` | **EwmaReturnForecastStateIndicator** | Builds return forecast state from a log-return `ReturnIndicator` using EWMA mean and variance. |
| `org.ta4j.core.indicators.forecast.state` | **ReturnForecastState** | Default state record composing one validated `ReturnMoments` value. |
| `org.ta4j.core.indicators.forecast` | **RoughVolatilityForecastStateIndicator** | Enriches shared EWMA log-return moments with bounded roughness, log-volatility vol-of-vol, and cumulative fractional horizon variances. |
| `org.ta4j.core.indicators.forecast.state` | **RoughVolatilityForecastState** | Immutable rich return state containing canonical moments and typed rough-volatility diagnostics. |
| `org.ta4j.core.indicators.forecast` | **OnlineChangePointForecastStateIndicator** | Constant-hazard Bayesian online run-length estimator with reset-aware warm-up and recent-change posterior mass. |
| `org.ta4j.core.indicators.forecast.state` | **OnlineChangePointForecastState** | Immutable return state containing MAP moments, the probability's recent-change window, and ordered posterior summaries. |
| `org.ta4j.core.indicators.forecast.state` | **RunLengthPosterior** | Typed run-length probability and posterior expected observation moments from the complete distribution. |
| `org.ta4j.core.indicators.forecast.projection` | **ReturnForecastProjectionIndicator** | Interface for return projections that declare their return representation. |
| `org.ta4j.core.indicators.forecast` | **MonteCarloPriceForecastIndicator** | Exact terminal-path price simulation with inferred or explicit price source and advanced builder. |
| `org.ta4j.core.indicators.forecast` | **MonteCarloReturnProjectionIndicator** | Monte Carlo cumulative log-return projection indicator with standard constructors and a builder for advanced configuration. |
| `org.ta4j.core.indicators.forecast` | **AnalogReturnProjectionIndicator&lt;S&gt;** | Weighted empirical cumulative log-return projection from matured, schema-compatible historical states. |
| `org.ta4j.core.indicators.forecast` | **RollingConformalForecastProjectionIndicator** | Rolling finite-sample tail calibration over matured realized values; cumulative log-return calibration preserves semantic return typing and tail-less inputs remain unavailable. |
| `org.ta4j.core.indicators.forecast.adapters` | **LognormalApproximationPriceForecastIndicator** | Explicit analytic lognormal moment-match from a cumulative log-return summary. |
| `org.ta4j.core.indicators.forecast.projection` | **ForwardForecastIndicator** | Adapts a forecast projection indicator into a point forecast indicator. |
| `org.ta4j.core.indicators.forecast.projection` | **Forecast** | Num-only immutable distribution summary with empirical samples, validated builder, affine transforms, and provenance. |

**Short usage**
- **What it is:** A forecasting layer that estimates future return or price distributions from historical returns and rolling volatility state.
- **Theory:** Pipelines convert prices to semantic returns, estimate canonical, rough-volatility, or Bayesian run-length state, then choose exact simulation, state-conditioned analogs, or explicit analytic projection; rolling conformal calibration can widen an existing model's tails from matured errors.
- **When to use:** Probabilistic research labels, forecast-aware filters, risk bounds, tail checks, and point projections exposed as regular ta4j indicators.
- **When not to use:** As a guaranteed target, without warm-up checks, or as a replacement for realistic execution and out-of-sample validation.
- See also: [Forecast Indicators](Forecast-Indicators.md) and [Forecast Projection Models](Forecast-Projection-Models.md).

---

## 16. Supporting public types (facades, enums, records)

These types live in `org.ta4j.core.indicators` and its subpackages and are part of the public indicator API surface, even though they are not all `*Indicator` classes.

| FQN | Class | Description (from codebase) |
|-----|-------|-----------------------------|
| `org.ta4j.core.indicators` | **AbstractIndicator** | Base class for indicators that stores the backing `BarSeries`. |
| `org.ta4j.core.indicators` | **CachedIndicator** | Base class for cached indicators; caches calculated values, including the latest bar with mutation detection. |
| `org.ta4j.core.indicators` | **RecursiveCachedIndicator** | Cached base class for recursive indicators with iterative warmup support. |
| `org.ta4j.core.indicators` | **AbstractRecentSwingIndicator** | Base class for recent-swing indicators that expose the latest confirmed swing level. |
| `org.ta4j.core.indicators.averages` | **AbstractEMAIndicator** | Base class for EMA-family implementations. |
| `org.ta4j.core.indicators.pivotpoints` | **AbstractPivotPointIndicator** | Base class for pivot-point indicators. |
| `org.ta4j.core.indicators.supportresistance` | **AbstractBounceCountIndicator** | Base class for bounce-count support/resistance indicators. |
| `org.ta4j.core.indicators.supportresistance` | **AbstractPriceClusterIndicator** | Base class for clustered-price support/resistance indicators. |
| `org.ta4j.core.indicators.supportresistance` | **AbstractTrendLineIndicator** | Base class for rolling trend-line support/resistance indicators. |
| `org.ta4j.core.indicators.volume` | **AbstractVWAPIndicator** | Base class for VWAP-family indicators. |
| `org.ta4j.core.indicators` | **PriceChannel** | Interface for channel-like outputs (upper/lower/median), used by channel indicators. |
| `org.ta4j.core.indicators` | **IndicatorUtils** | Utility helpers for indicator composition contracts (same-series validation and numeric invalid checks). |
| `org.ta4j.core.indicators.aroon` | **AroonFacade** | Convenience wrapper exposing Aroon Up/Down/Oscillator values from a common setup. |
| `org.ta4j.core.indicators.bollinger` | **BollingerBandFacade** | Convenience wrapper exposing middle/upper/lower Bollinger values together. |
| `org.ta4j.core.indicators.donchian` | **DonchianChannelFacade** | Convenience wrapper exposing Donchian channel components from one entry point. |
| `org.ta4j.core.indicators.keltner` | **KeltnerChannelFacade** | Convenience wrapper exposing Keltner channel components from one entry point. |
| `org.ta4j.core.indicators.macd` | **MACDHistogramMode** | Enum controlling histogram calculation mode for MACD-V helper APIs. |
| `org.ta4j.core.indicators.macd` | **MACDLineValues** | Record containing MACD, signal, and histogram line values as one object. |
| `org.ta4j.core.indicators.macd` | **MACDVMomentumProfile** | Record encapsulating configurable MACD-V momentum state thresholds. |
| `org.ta4j.core.indicators.macd` | **MACDVMomentumState** | Enum for MACD-V momentum regimes used by momentum-state indicators/rules. |
| `org.ta4j.core.indicators.pivotpoints` | **PivotLevel** | Enum for pivot-derived levels (pivot/support/resistance variants). |
| `org.ta4j.core.indicators.pivotpoints` | **TimeLevel** | Enum describing pivot timeframe granularity (for example day/week/month). |
| `org.ta4j.core.indicators.statistics` | **SampleType** | Enum selecting sample (`n - 1`) or population (`n`) formulas for rolling statistics. |
| `org.ta4j.core.indicators.elliott` | **ElliottAnalysisResult** | Single-degree analysis snapshot produced inside `ElliottWaveAnalysisRunner` with scenarios, confidence, and diagnostics. |
| `org.ta4j.core.indicators.elliott` | **ElliottWaveAnalysisResult** | Multi-degree analysis result returned by `ElliottWaveAnalysisRunner`, including ranked base-scenario assessments. |
| `org.ta4j.core.indicators.elliott` | **ElliottWaveFacade** | Facade for per-bar Elliott indicator access from one shared swing configuration. |
| `org.ta4j.core.indicators.elliott` | **ElliottChannel** | Record representing Elliott channel boundaries (`PriceChannel` implementation). |
| `org.ta4j.core.indicators.elliott` | **ElliottConfidence** | Record capturing aggregate and component confidence values for Elliott analysis. |
| `org.ta4j.core.indicators.elliott` | **ElliottConfidenceScorer** | Direct weighted confidence scorer for Elliott swings, phases, and channels. |
| `org.ta4j.core.indicators.elliott` | **ElliottDegree** | Enum for Elliott wave degrees (multi-timeframe wave scale). |
| `org.ta4j.core.indicators.elliott` | **ElliottFibonacciValidator** | Validator for Elliott Fibonacci relationship checks across swings/waves. |
| `org.ta4j.core.indicators.elliott` | **ElliottPhase** | Enum representing Elliott phase classification (impulse/corrective states). |
| `org.ta4j.core.indicators.elliott` | **ElliottRatio** | Record representing a computed Elliott ratio and its ratio type. |
| `org.ta4j.core.indicators.elliott` | **ElliottScenario** | Record describing one candidate Elliott scenario and associated metadata. |
| `org.ta4j.core.indicators.elliott` | **ElliottScenarioComparator** | Utility for scenario divergence, consensus, and shared invalidation analysis. |
| `org.ta4j.core.indicators.elliott` | **ElliottScenarioGenerator** | Generates ranked Elliott scenario alternatives from recent swings and confidence profiles. |
| `org.ta4j.core.indicators.elliott` | **ElliottSwing** | Record describing a swing segment used by Elliott scenario generation/scoring. |
| `org.ta4j.core.indicators.elliott` | **ElliottSwingCompressor** | Utility that compresses/noise-filters Elliott swing sequences. |
| `org.ta4j.core.indicators.elliott` | **ElliottSwingMetadata** | Validated swing-statistics snapshot used by Elliott analysis and diagnostics. |
| `org.ta4j.core.indicators.elliott` | **ElliottTrendBias** | Record representing bullish/bearish/neutral Elliott trend-bias weighting. |
| `org.ta4j.core.indicators.elliott` | **ScenarioType** | Enum for supported Elliott scenario families (used in pattern selection/scoring). |
| `org.ta4j.core.indicators.elliott.confidence` | **ConfidenceFactorCategory** | Enum categorizing confidence factors in Elliott confidence scoring. |
| `org.ta4j.core.indicators.elliott.confidence` | **ConfidenceFactorResult** | Record containing one factor's raw score, weighted score, and diagnostics. |
| `org.ta4j.core.indicators.elliott.confidence` | **ElliottConfidenceContext** | Record containing context input used by Elliott confidence factors/models. |
| `org.ta4j.core.indicators.elliott.walkforward` | **ElliottWaveOutcome** | Fixed-horizon realized outcome record for Elliott walk-forward evaluation. |
| `org.ta4j.core.indicators.elliott.walkforward` | **ElliottWaveOutcomeLabeler** | Labels realized Elliott outcomes for generic walk-forward prediction evaluation. |
| `org.ta4j.core.indicators.elliott.walkforward` | **ElliottWavePredictionProvider** | Adapts `ElliottWaveAnalysisRunner` ranked scenarios into walk-forward predictions. |
| `org.ta4j.core.indicators.elliott.walkforward` | **ElliottWaveWalkForwardContext** | Runner, series selector, max-prediction, and metadata context for Elliott walk-forward runs. |
| `org.ta4j.core.indicators.elliott.walkforward` | **ElliottWaveWalkForwardProfiles** | Baseline Elliott walk-forward profiles and split geometry for repeatable comparisons. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffCycleAnalysisResult** | Record containing cycle-analysis outcomes and supporting notes. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffCycleAnalysisRunner** | One-shot multi-degree/configuration Wyckoff analysis entry point for complete cycle snapshots. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffCycleFacade** | Facade that wires Wyckoff cycle indicators and exposes per-bar phase/range helpers. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffCycleType** | Enum representing inferred Wyckoff cycle type. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffEvent** | Record describing a detected Wyckoff event and its properties. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffEventDetector** | Structural/volume event detector used by Wyckoff phase and cycle pipelines. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffPhase** | Record representing inferred Wyckoff phase classification with confidence. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffPhaseType** | Enum for Wyckoff phase labels. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffStructureTracker** | Tracks trading-range structure from recent fractal swing highs/lows. |
| `org.ta4j.core.indicators.wyckoff` | **WyckoffVolumeProfile** | Relative-volume profile (climax/dry-up context) for Wyckoff event detection. |
| `org.ta4j.core.indicators.zigzag` | **ZigZagState** | Immutable ZigZag state snapshot used by `ZigZagStateIndicator`. |
| `org.ta4j.core.indicators.zigzag` | **ZigZagTrend** | Enum representing ZigZag directional state. |

---

## Summary

- **ta4j-core** currently provides indicator classes across helpers, averages, volatility, momentum, trend, volume, candles, pivots, swing, Elliott, statistics, renko, analysis, and forecasting. The representation-aware forecast foundation above targets 0.23.1 and intentionally corrects the initial 0.23.0 forecast API.
- The inventory also tracks supporting public types (facades, enums, records, interfaces) in indicator packages that are required for complete API coverage.
- **ta4j-examples** adds charting-oriented indicators (labels, channel boundary).  
- All entries above use the **fully qualified name** and **class name** and a **short description as in the ta4j codebase**.  
- Each category includes a **short usage** block (what it is, theory, when to use, when not to use) and **room for expansion** (use cases, example code).  

For composition patterns and caching, see [Technical Indicators](Technical-indicators.md). For new indicators or rules, use the **ta4j-functionality-finder** workflow to avoid duplication and reuse building blocks.