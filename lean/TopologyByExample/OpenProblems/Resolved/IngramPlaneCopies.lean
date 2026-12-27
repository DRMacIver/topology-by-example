/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.HoehnCopies.Copies
import TopologyByExample.Spaces.HoehnCopies.Obstruction

/-!
# Ingram's problem on uncountably many copies in the plane

TBE-OP-3367, Lewis, Problem 20 in Pearl's *Problems from Topology Proceedings*.
We use a five-arm variant of L. C. Hoehn's construction, *An uncountable family
of copies of a non-chainable tree-like continuum in the plane*, Proc. Amer.
Math. Soc. 141 (2013), 2543–2556. See also Chapter 4, Example 2 of his 2011
Toronto thesis *Non-chainable Continua and Lelek's Problem*.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.IngramPlaneCopies

open HoehnCopies PearlTopologyProceedings2

/-- The plane contains uncountably many disjoint copies of one tree-like
non-chainable metric continuum. -/
theorem copies :
    Lewis20UncountablyManyDisjointCopiesTreeLikeNonChainableInPlane := by
  obtain ⟨a, e, he, hd⟩ := disjoint_copies
  let := modelMetric a
  refine ⟨Model a, modelMetric a, ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩,
    inferInstance⟩, tree_refinements a⟩, ?_, ℕ → Bool, e, ?_, he, hd⟩
  · intro hc
    obtain ⟨ε, hε, hg⟩ := large_fibre a
    obtain ⟨q, hq, _, hs⟩ := hc.2 ε hε
    obtain ⟨x, y, hxy, h⟩ := hg ⟨q, hq⟩
    exact h.not_gt (hs (q y) x y hxy rfl)
  · rw [not_countable_iff, ← Cardinal.aleph0_lt_mk_iff]
    simpa using Cardinal.cantor Cardinal.aleph0

end TopologyByExample.OpenProblems.Solutions.IngramPlaneCopies
