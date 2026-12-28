/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.SortedStages
public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.EfimovSpace.Cohen
import TopologyByExample.Forcing.HechlerSouslin.Catch
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.Sorted.Countable
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Refined splitting with a small nonmeagre set and no Souslin tree

Interleave Cohen forcing with an enumeration of the slim sorted posets.
All stages have countable traces. This keeps a small nonmeagre set and rules
out uncountable Q-sets. The forcing axiom for sorted orders rules out Souslin
trees and makes the covering number of the meagre ideal large.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile IndependentSplitting Sorted

namespace EfimovSpace

/-- At all successor stages keep a name for a slim sorted order, or choose such an order
when the listed name does not qualify. -/
theorem exists_sortedBook_traces {M : CTM.{u}} (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) (S : Setup M) :
    ∃ B : Book M, IsSortedBook S true B ∧ ∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
      ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
        CountableTraces (aleph1In M.carrier) (B.rel hβ K) := by
  have hL : Book.Rule.Followable (M := M) (Book.Has (SomeSet WithSort) ZFSet.omega) := by
    refine Book.followable_has pureFormula_withSort.ex omega_mem fun B α hα K hK ↦ ?_
    rw [← B.aleph1_stage (B.index_lt hα) hK]
    exact ⟨_, prod_mem aleph1In_mem aleph1In_mem, fun _ h ↦ h, withSort_full⟩
  obtain ⟨B, hB, -⟩ := exists_sortedSchedule hpow S true hL
  have hs (β) (hβ : β ∈ aleph2In M.carrier) (hl : ¬ IsLim β) : Sorts B hβ := by
    rcases hB.succ β hβ hl with ⟨-, h⟩ | ⟨_, _, h⟩ <;> exact h
  refine ⟨B, ⟨⟨hB.lim, fun β hβ hl ↦ .inl ⟨rfl, hs β hβ hl⟩⟩, hB.uses⟩, fun β hβ K hK ↦ ?_⟩
  by_cases hl : IsLim β
  · exact countableTraces_cohen (hB.lim β hβ hl K hK)
  obtain ⟨_, _, h⟩ := hs β hβ hl K hK
  exact h.1.traces

/-- **Refined splitting without Souslin trees or uncountable Q-sets, where
`non(ℳ) = ℵ₁ < cov(ℳ)`.** -/
theorem exists_ctm_refinedSplitting_traces :
    ∃ N : CTM.{u}, (withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨raw, hr, hrf, -⟩ := exists_fsBookkeeping_of_gch (hM.gch rfl)
  obtain ⟨S, -⟩ := exists_setup M hr hrf
  obtain ⟨B, hB, ht⟩ := exists_sortedBook_traces
    (hM.gch rfl _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) S
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have hn := B.meagreUniformity_of_traces hM.ch (fun β hβ _ ↦ ht β hβ) hG
  obtain ⟨-, -, hQ⟩ := Book.small_of_traced (B := B) hM.ch
    (fun β hβ hg K hK ↦
      .inr (.inl (Book.uniformTraces_of_countable hβ hg hK (ht β hβ K hK)))) hG
  have hcov := Sorted.not_meagreCovering (hB.uses rfl) hG
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering (hM.gch rfl) hG hcov
  exact ⟨_, (InvariantValues.of_small_uniformity hn hcov).holds_withoutTree
    (continuumEqAleph2In_implies_not_chIn hc)
    (iff_of_false Bool.false_ne_true (not_not_intro hp))
    (Sorted.not_existsBinarySouslinTreeIn (hB.uses rfl) hG) hQ, hc, hB.refinedSplittingIn hG hM.ch⟩

end EfimovSpace

end TopologyByExample.Forcing
