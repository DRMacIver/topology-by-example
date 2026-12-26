/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0322
import TopologyByExample.OpenProblems.Resolved.BoundingColouring
import TopologyByExample.OpenProblems.Resolved.FoxDiscrete
import TopologyByExample.OpenProblems.Resolved.FoxTopology
import TopologyByExample.OpenProblems.Resolved.SemiMinimal

/-!
# Products of locally compact minimal groups

There is a sequence of locally compact minimal groups whose product is not minimal. The groups are
semidirect products of Cantor cubes and discrete quotients of a free group on a set of cardinality
`𝔟`, and the quotients are defined with a colouring of the pairs of elements of this set. As
locally compact groups are Raĭkov complete, products of Raĭkov complete minimal groups are not
minimal in general.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProductMinimal

open CrossedHom SemiBoolean

theorem exists_sequence : ∃ (G : ℕ → Type) (_ : ∀ i, Group (G i)) (_ : ∀ i, TopologicalSpace (G i)),
    (∀ i, IsMinimalGroup (G i) ∧ LocallyCompactSpace (G i)) ∧ ¬ IsMinimalGroup (∀ i, G i) := by
  obtain ⟨K, hK, hK₀, ⟨f, hf⟩, c, hc⟩ := BoundingColouring.exists_colouring
  have hinf : Infinite K := Cardinal.infinite_iff.2 hK₀.le
  obtain ⟨S, hS⟩ : ∃ S : K → Finset K, Surjective S := by
    obtain ⟨e⟩ := Cardinal.eq.1 (Cardinal.mk_finset_of_infinite K)
    exact ⟨e.symm, e.symm.surjective⟩
  have hcount : Countable (FreeGroup (List ℕ)) := FreeGroup.toWord_injective.countable
  obtain ⟨code, hcode⟩ := exists_injective_nat (ℕ × List ℕ × FreeGroup (List ℕ) × List ℕ)
  let τ (j : ℕ) : TopologicalSpace (Hq f c code S j) := ⊥
  have hτ (j : ℕ) : DiscreteTopology (Hq f c code S j) := ⟨rfl⟩
  refine ⟨fun j ↦ Semi (Xq f c code S j) (Hq f c code S j), inferInstance, inferInstance,
    fun j ↦ ⟨isMinimalGroup fun t h1 h2 h3 ↦ ?_, inferInstance⟩, ?_⟩
  · exact @discreteTopology K hK hK₀ f hf c hc code hcode S j t h1 h2 fun F ↦
      @Filter.mem_of_superset _ _ _ _ (h3 ⟨F, ((1 : Hq f c code S j) : _ ⧸ Kt f c code S j F)⟩)
        fun h hh ↦ exists_of_smul_eq hh
  · exact not_isMinimalGroup (basis f c code S).topology (basis f c code S).isTopologicalGroup
      t2Space pi_le stabilizer_mem (isOpen_discrete _) (not_mem_nhds hS)

/-- There are locally compact minimal groups whose product is not minimal. -/
public theorem op0470 : ¬ QagtPartQ3.DikranjanHePengArbitraryProductsLocallyCompactMinimalGroups
    := by
  intro h
  obtain ⟨G, hG, tG, h1, h2⟩ := exists_sequence
  exact h2 (h ℕ G h1)

/-- There are Raĭkov complete minimal groups whose product is not minimal. -/
public theorem op0686 :
    ¬ RecentProgress3Part1.ArbitraryProductOfRaikovCompleteMinimalGroupsIsMinimal := by
  intro h
  obtain ⟨G, hG, tG, h1, h2⟩ := exists_sequence
  refine h2 (h ℕ G fun i ↦ ⟨⟨(h1 i).1.1, (h1 i).1.2.1, ?_⟩, (h1 i).1⟩)
  intro H _ _ φ h3 h4 h5
  have := (h1 i).2
  exact (Solutions.TbeOp0322.isClosedEmbedding_of_locallyCompact φ h5).isClosed_range

end TopologyByExample.OpenProblems.Resolved.ProductMinimal
