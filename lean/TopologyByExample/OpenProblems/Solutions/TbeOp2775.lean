/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Witness

/-!
# TBE-OP-2775: products of groups of countable `G_δ`-tightness and pseudocharacter

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Open Problem 1.6.2,
asks whether the product of two topological groups of countable `G_δ`-tightness has countable
`G_δ`-tightness if, in addition, both factors have countable pseudocharacter (for such groups
`G_δ`-tightness is tightness). The answer is no.

The witnesses are `G = E(K)` and `H`, where `K = C_p(X_B, 2)` and `H` is countable, from
O. Okunev, *A remark on the tightness of products*, Comment. Math. Univ. Carolin. 37 (1996),
397–399, Theorem 1: `K` has countable tightness and `K × H` does not. Here `B` is an uncountable
subset of the Cantor set for which every finite power of the space `X_B` (the Cantor set with
the points of `B` isolated) is Lindelöf, and `E(K) → K` is an open continuous homomorphism from
a group with `G_δ` points that keeps countable tightness. Points of `G × H` are `G_δ`-sets, so
`G × H` has neither countable `G_δ`-tightness nor countable `δ`-tightness, while `G` and `H`
are countably tight. The lift `E(K)` and the use of Okunev's example for this question were
proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.OkunevProduct

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2775

/-- The catalogue statement is false. -/
theorem disproved : ¬ At162ProductGDeltaTightCountablePseudocharGroups := fun h ↦
  not_isGDeltaTight_prod_w (h Gw Hw inferInstance inferInstance isGDeltaTight_of_countablyTight
    (topPseudocharacter_le_of isGδ_singleton_Gw) inferInstance inferInstance
    isGDeltaTight_of_countablyTight (topPseudocharacter_le_of isGδ_singleton_Hw))

end TopologyByExample.OpenProblems.Solutions.TbeOp2775
