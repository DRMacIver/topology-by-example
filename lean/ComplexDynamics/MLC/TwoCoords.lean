/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Vertex

/-! # The incoming coordinate and the outgoing function at the root

Section 18 of [Jas26b] (pages 104-111), for a family of satellite components at their roots `r_H`.

Final statements (section `family`): `RootHyp.lemma_18_1bc`, `prop_18_2`, `lemma_18_3`, `prop_18_4`, `lemma_18_5`,
`lemma_18_6`, `prop_18_7_family`, `prop_18_8_family`; `lemma_18_1a` is Lemma 18.1(a). `chains_root` and `chains_julia`
give the hypotheses `Chains.Root` and (up to its two ACCEPTED fields) `Chains.Julia` of Section 21.

Hypotheses: `RootHyp` (with `Passage.PassageHyp`, `Basins`, Lemma 10.2(b)), `Centers` (Lemma 2.4, for Lemma 18.5 only) and
`RiemannMapping` (for Lemma 18.6 only). All constants are chosen before the component; "for large `k`" is `k₀ ≤ k`, and
every `o(1)` is a cutoff.

Differences from the proofs in the paper:
* 18.1(b): one turn contracts the positions near `0` and `1` (`contr_aux`), in place of the flow of Lemma 16.1.
* 18.2(b): `P = F_*^j(P₀)` with `P₀ ∈ D₀`, so no change of the origin is needed, and (18.1) holds on `|x| < 1/200`.
* 18.3(b): by the size of the steps, in place of (16.3); this gives `cΩ = 1/(8000 C0)` (`cOm`).
* 18.5: an ultrafilter in place of the diagonal argument.
* 18.6: the branches on an exhaustion of `V` are glued by the identity theorem, in place of the monodromy theorem.
* 18.8: conformal lifts of the maps of the half-plane, in place of the Riemann-Hurwitz formula and Jordan curves.
`Conf φ V` says that `φ` maps the half-plane conformally onto `V`, and `hypDist` is the hyperbolic distance (curvature
`-1`) that such maps give.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
