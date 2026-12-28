/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealRefinement
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Spaces.MooreTraceOrdinal
import TopologyByExample.Spaces.OrdinalPatchExamples
import TopologyByExample.Theorems.NodecCompactSets

/-!
# The closed first uncountable ordinal with countable deletions of limit ordinals

At every point allow deletion of countably many nonisolated ordinals
from ordinary neighbourhoods. The isolated ordinals are still dense, so
the refinement is H-closed. The top point still has only cocountable
neighbourhoods, giving a winning strategy in the Rothberger game.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint
open Cardinal hiding univ

namespace TopologyByExample.RefinedOmegaOne

/-- The closed first uncountable ordinal in its ordinary topology. -/
abbrev Ordinals := OnePoint OmegaOne

/-- The nonisolated ordinals, including the top point. -/
def limits : Set Ordinals := {x | ¬ IsOpen ({x} : Set Ordinals)}

/-- Only countable subsets of the nonisolated ordinals can be deleted. -/
def deletions : Order.Ideal (Set Ordinals) where
  carrier := {A | A.Countable ∧ A ⊆ limits}
  lower' := fun _ _ h he ↦ ⟨he.1.mono h, h.trans he.2⟩
  nonempty' := ⟨∅, countable_empty, empty_subset _⟩
  directed' := fun A hA B hB ↦ ⟨A ∪ B, ⟨hA.1.union hB.1, union_subset hA.2 hB.2⟩,
    subset_union_left, subset_union_right⟩

/-- The ordinal interval with the refined topology. -/
abbrev Space := IdealRefinement deletions

/-- The underlying ordinal of a point. -/
abbrev ord : Space ≃ Ordinals := IdealRefinement.toBase

/-- The nonisolated ordinals in the refinement. -/
def remainder : Set Space := ord ⁻¹' limits

theorem cardinality : #Space = ℵ₁ :=
  (mk_congr ord).trans MooreTraces.ordinal_size

theorem continuous_ord : Continuous (ord : Space → Ordinals) :=
  IdealRefinement.continuous_toBase

theorem scattered : ScatteredSpace Space := by
  have := MooreTraces.ordinal_scattered
  exact .of_injective ord.injective continuous_ord

theorem closed_limits : IsClosed limits := isClosed_setOf_not_isOpen_singleton

theorem closed_remainder : IsClosed remainder := closed_limits.preimage continuous_ord

theorem large_limits : ¬ limits.Countable := by
  intro h
  refine OrdinalPatches.limits_uncountable ((h.preimage OnePoint.coe_injective).mono ?_)
  intro x hx ho
  apply hx
  have e : ((↑) : OmegaOne → Ordinals) ⁻¹' {(x : Ordinals)} = {x} := by
    ext y
    exact OnePoint.coe_injective.eq_iff
  rw [← e]
  exact (show IsOpen ({(x : Ordinals)} : Set Ordinals) from ho).preimage OnePoint.continuous_coe

theorem large_remainder : ¬ remainder.Countable := by
  intro h
  apply large_limits
  simpa only [remainder, image_preimage_eq _ ord.surjective] using h.image ord

theorem closed_of_countable {B : Set Space} (hc : B.Countable) (hb : B ⊆ remainder) :
    IsClosed B := by
  have he : ord '' B ∈ deletions := ⟨hc.image _, image_subset_iff.mpr hb⟩
  exact (preimage_image_eq B ord.injective) ▸ IdealRefinement.isClosed_of_mem he

theorem codense : IdealRefinement.Codense deletions := by
  have := MooreTraces.ordinal_scattered
  intro E he U hu hn
  obtain ⟨x, hx, ho⟩ := DenseIsolatedPoints.iff.mp DenseIsolatedPoints.of_scattered U hu hn
  exact ⟨x, hx, fun h ↦ he.2 h ho⟩

theorem hClosed : HClosedSpace Space := by
  classical
  refine ⟨T2Space.of_injective_continuous ord.injective continuous_ord, ?_⟩
  intro 𝒰 ho hc
  choose W hw hx using fun x : Ordinals ↦
    mem_sUnion.mp (hc.symm.subset (mem_univ (ord.symm x)))
  choose U hu hm E he hs using fun x ↦ IdealRefinement.isOpen_iff.mp (ho _ (hw x)) _ (hx x)
  obtain ⟨S, ht⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨W '' (S : Set Ordinals), image_subset_iff.mpr fun x _ ↦ hw x,
    S.finite_toSet.image W, fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (ht (mem_univ (ord x)))
  have hsub : ord ⁻¹' (U y \ E y) ⊆ W y := fun z hz ↦ hs y (a := ord z) hz
  refine ⟨_, mem_image_of_mem _ hy, closure_mono hsub ?_⟩
  rw [codense.closure_diff (hu y) (he y)]
  exact subset_closure hxy

private theorem countable_below {U : Set Ordinals} (hu : IsOpen U) (h : ∞ ∈ U) :
    Uᶜ.Countable := by
  have hk := ((OnePoint.isOpen_iff_of_mem h).mp hu).2
  obtain ⟨b, hb⟩ := hk.bddAbove
  refine ((OmegaOne.countable_Iic b).image ((↑) : OmegaOne → Ordinals)).mono ?_
  intro x hx
  obtain ⟨a, rfl⟩ := OnePoint.ne_infty_iff_exists.mp
    (show x ≠ ∞ from fun he ↦ hx (he ▸ h))
  exact ⟨a, hb hx, rfl⟩

theorem cocountable (W : Set Space) (hw : IsOpen W) (hx : ord.symm ∞ ∈ W) :
    Wᶜ.Countable := by
  obtain ⟨U, hu, hm, E, he, hs⟩ := IdealRefinement.isOpen_iff.mp hw _ hx
  refine (((countable_below hu hm).union he.1).preimage ord.injective).mono fun x h ↦ ?_
  by_cases hx : ord x ∈ U
  · exact Or.inr (by_contra fun hn ↦ h (hs (a := ord x) ⟨hx, hn⟩))
  exact Or.inl hx

theorem strategic : CoverGames.Wins .point .one .history Space :=
  CoverGames.strategic_of_cocountable _ cocountable

end TopologyByExample.RefinedOmegaOne
