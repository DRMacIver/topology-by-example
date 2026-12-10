/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.BoundedCone.Basic

/-!
# A narrow regular `T₁` paratopological group of countable pseudocharacter and size above `2^ℵ₀`

We disprove `ArhangelskiiTkachenkoGroups1.At523KappaNarrowRegularParaPseudocharCardBound`,
the regular `T₁` case of Open Problem 5.2.3 of A. V. Arhangel'skii and M. Tkachenko,
*Topological Groups and Related Structures* (2008), p. 302 (the book was not read; the
statement is taken from the catalogue).

Take `τ = ℵ₀` and let `G` be the group of bounded functions `Set ℕ → ℤ` with the cone
topology. It is a regular `T₁` (hence Hausdorff) paratopological group, it is left
`ℵ₀`-narrow and has countable pseudocharacter, but its cardinality exceeds `2^ℵ₀`, since the
indicator functions of subsets of `Set ℕ` are bounded and pairwise distinct. The group is
abelian, so it is also narrow with respect to right translates.

The examples were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. The topology is the cone topology of T. Banakh and A. Ravsky, *On the
submetrizability number and i-weight of quasi-uniform spaces and paratopological groups*,
Topology Proc. 47 (2016), 221–259 (arXiv:1503.04278, §7.1, read), restricted here to bounded
functions. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.BoundedCone

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1504

/-- The answer to Open Problem 5.2.3 of Arhangel'skii--Tkachenko (regular `T₁` case) is
negative. -/
theorem disproved : ¬ At523KappaNarrowRegularParaPseudocharCardBound := fun h =>
  (Cone.two_pow_aleph0_lt_mk_bdd).not_ge <|
    h ℵ₀ (Cone.bdd (Set ℕ)) le_rfl Cone.bdd_isParatopologicalGroup inferInstance inferInstance
      Cone.bdd_isLeftKappaNarrow Cone.bdd_topPseudocharacter_le

end TopologyByExample.OpenProblems.Solutions.TbeOp1504
