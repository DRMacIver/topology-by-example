/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Levels

/-!
# Collars at real multipliers and levels at growing scales

Sections 17.1 to 17.4 of [Jas26b]: Lemmas 17.1 to 17.8 and Proposition 17.9.

The real multiplier `μ = e^{-1/J}` is `s = sJ J = log (1 - μ) + iπ` in the coordinate `s = log (μ - 1)` of Section 15.
"For large `k` and `J`" is always a cutoff for `k` and a cutoff for `J` that are chosen before the component, the edge and the point
(`Cyc.lim`, `Cyc.real_cutoff`, `Cyc.eventually_sat`). The scale `J/U → ∞` is a cutoff `J ≥ K U`.

* `Cyc.par Z i s ω` is the point of the collar with parameter `ω = χ + iλ` in the chart of the edge `(w_i, w_{i+h})`: it lies on the curve
  of level `λ`, `Cyc.curve`. `Cyc.inside` is the inside `Δ` of a curve, defined by bounded components of the complement (`fill`).
* `Cyc.collars_real`: Lemma 17.1, `Cyc.lemma_17_2_b`, `Cyc.lemma_17_2_c`, `Cyc.lemma_17_2_d`: Lemma 17.2.
* `change_of_scale`, `Cyc.lemma_17_3`: Lemma 17.3, `Cyc.lemma_17_4`: Lemma 17.4, `Cyc.loops`, `transport`: Lemma 17.5 and its use.
* `Cyc.lemma_17_6`, `Cyc.prop_17_7`, `Cyc.lemma_17_8`, `Cyc.prop_17_9`, `Cyc.prop_17_9_c`.

Hypotheses. ACCEPTED: `Schottky`, `Slodkowski`, the structures `Rays`, `Mov`, `Disks`, `Mid` (rays, implicit functions, universal coverings).
NEW: `Vert` (Lemma 15.1), `InjDisks` (Lemma 6.5), `OneRay` (Proposition 11.3(b)). No Jordan curve theorem is assumed.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
