/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Order
public import MLC.LemmaA2

/-!
# The map `E` of Appendix B.3 and Lemmas 5.1, 5.2 of [Jas26b]

`c = ψ μ`, `|μ| < 1`, runs over a hyperbolic component of period `n` (for the vertices a satellite component, `n = k n₋`), `μ` the multiplier.

| [Jas26b] | here |
|---|---|
| Lemma 5.1(a) | `lemma_5_1a`, `Bl_eq`, `hasDerivAt_Bl_one` ((5.1)), `Crit`; from `BasinFact` |
| Lemma 5.1(b), only fixed point on `∂D_i` | `fixed_on_frontier`; from `JordanFact` |
| Lemma 5.1(b), joint continuity | open disk only: `NB.continuousAt` (all that is used here) |
| Lemma 5.1(c), repelling, holomorphic motion | `repelling`, `vertices_repel`, `lemma_5_1c` |
| Lemma 5.1(c), a cycle stays on `∂D_i` | only for the vertices: `exists_vertex`, `lemma_5_2a` |
| Lemma 5.2(a), arms and vertices | `lemma_5_2a`; order at the center in `lemma_5_2b` |
| Lemma 5.2(b), arms | `lemma_5_2b` |
| Appendix B.3 | `exists_areaMap`, `exists_areaMap_sat` (`Vertex.AreaMap` as stated there) |
| Appendix B.4 | `vertex_eq`; from `ParabolicFact` |
| Lemma 5.3 without the hypothesis `AreaMap` | `lemma_5_3` |
| the field `touch` of `Delay.Sat` | `touch` |

Not here: Lemma 5.1(b) on the closed disk and for the Böttcher map, the external rays in Lemma 5.2(a),(b) (their number, the alternation, their shift),
the cyclic order of the arms away from the center, Lemma 5.2(c),(d).

Hypotheses, all ACCEPTED: `Vertex.BasinFact`, `ParabolicFact`, `JordanFact` (only for uniqueness of the vertex on `∂D_i`), `Near.Schottky` (in Lemma 5.3).
The structure `SatCore` in Lemma 5.3 carries the NEW and other fields of `Vertex.SatData`, except for `area`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
