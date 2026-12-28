/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Vertex.Across

/-! # Section 5 of [Jas26b]: the vertices and their multiplier

| paper | here |
|---|---|
| (5.1) | `blaschke_beta` |
| (5.2) | `Basin.crit` |
| 5.1(c), only "the vertices repel" | `SatData.V_rep`, from `attracting_period` (Fatou, proved) |
| 5.3 | `lemma_5_3`; for `MLC.Chart.Attached`: `attached_fields` |

The steps of the proof of Lemma 5.3, each with its own hypotheses:

| step | here |
|---|---|
| `Z` near `1`, and everywhere for large `k` | `near` |
| area bound `|Z|² ≤ 2 log β Re Z` from Lemma 3.6 | `area_bound`; `|μ₋ - 1| ≥ 1/(C l)`: `away_of_area`, `lb_le` |
| `|u| ≥ ε_V` near the circle | `mult_lower` |
| `|u - 1|² |u'| ≤ C` | `speed`, `speed_paper` |
| continuation across the circle | `continuation`, `stay_away`, `SatData.cont`, `glue`, `extension` |
| `Re Z ≥ c_V (1 - Re μ)` | `re_lower`, `satFun_const` |

Hypotheses: `Near.Schottky` and `BasinFact` (ACCEPTED), and the fields of `SatData` and `AreaMap` (labelled there).
Parts (a), (b) of Lemma 5.1 beyond (5.1), (5.2), and Lemma 5.2, are not proved here.

Differences from the proof in the paper: Ahlfors' lemma is used through the maximum principle at a maximum point instead of
Laplacians; the lower bound for `Re Z` is proved directly, without compactness.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
