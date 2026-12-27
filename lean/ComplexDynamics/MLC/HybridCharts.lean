/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.Transfer

/-! # [Jas26a, Section 8]: charts along one hybrid class

`chartsAt'` proves `ChartsAt T (Omega T L)`, `L > 2 D² / b²`, from `Lit8'` and `New8` (NEW: Proposition 6.1,
Proposition 7.4, Lemma 7.1, Lemma 7.2 of [Jas26a]). `Lit8'` contains `Lyu417`, which is proved in `MLC.HybridLeaf`; there the
final forms `chartsAt` and `mlc_of_section8`, from accepted facts (`Lit8`) and `New8`, are derived.

What is proved here: Lemma 8.1 (`box_compact`, `limclass`, `compact_cls`), the estimate that Section 9 uses from Lemma 8.2
(`compare`), the charts and Lemma 8.3 (`exists_chart`, `OO_open`, `weak_of_closure`), Lemma 8.4 (`zero_lemma`),
Proposition 8.5 (`prop85`), "Limits in a chart" (`mem_OO`, `catch_limit`), (8.3) (`boundary_lemma`), the finite choice of
charts (`family`), and the fields `transfer` and `small` of `Charts` (`transfer_lemma`, `small_lemma`).

Differences from the paper:
* A disk with a marked point is the image of a univalent map of the unit disk, and a quadratic-like map is given by the
  relation (8.1), `g(ψ(t)) = φ(t²)`; its critical point is `0`.
* The modulus bound of Proposition 6.1 is stated as its consequence `V' ⊆ φ(D_θ)`, which is how Section 8.1 uses it (by
  [Jas26a, Lemma 6.5]). See `Bd.well`.
* Pairs `(ψ, φ)` are pairs of sequences of Taylor coefficients, with the product topology.
* `𝒞_p` is replaced by the space `Cp p` of pairs (parameter, path); see its docstring.
* In (c) of the definition of `𝒪_i` the source is replaced by a fixed compact set `T` between it and `Q`, and
  disjointness of the images from each other is not required, since it follows from disjointness from `V`.
* Lemma 8.2 is proved as an inequality `|Ψ₂| ≤ K |Ψ₁|` near a zero; the continuous factor along `c ↦ R_c` is `ratio`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
