/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementRemainder
import TopologyByExample.Theorems.Disconnectedness

/-!
# Regularity and extremal disconnectedness of the refined remainder

The closure in the refinement of an ordinary open set with countably
many points deleted is its ordinary closure. Regularity would therefore
force the original topology on the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- Deleting countably many points from an ordinary open set leaves the same closure
in the refined remainder that the undeleted open set has in the ordinary remainder. -/
theorem closure_free {V S : Set StoneCechRemainder} (hv : IsOpen V) (hs : S.Countable) :
    closure ((forget (h := h)) ⁻¹' (V \ S)) = forget ⁻¹' closure V := by
  refine Subset.antisymm ((closure_mono (preimage_mono sdiff_subset)).trans
    (forget_continuous.closure_preimage_subset V)) ?_
  intro p hp
  rw [mem_closure_iff]
  intro U hu hx
  obtain ⟨W, T, hw, ht, hy, hi⟩ := free_difference hu hx
  have hn := mem_closure_iff.mp hp W hw hy.1
  have hm : ¬W ∩ V ⊆ T ∪ S :=
    fun hsub ↦ uncountable_open (hw.inter hv) hn ((ht.union hs).mono hsub)
  obtain ⟨q, ⟨hq, hr⟩, hn⟩ := not_subset.mp hm
  obtain ⟨x, rfl⟩ := forget_surjective (h := h) q
  exact ⟨x, hi ⟨hq, fun he ↦ hn (.inl he)⟩, hr, fun he ↦ hn (.inr he)⟩

/-- A refined neighbourhood whose refined closure lies in a set already yields an
ordinary open neighbourhood inside that set. -/
theorem free_shrink {p : free h} {U : Set (free h)} (hu : IsOpen U) (hp : p ∈ U) :
    ∃ V : Set StoneCechRemainder, forget p ∈ V ∧ IsOpen V ∧ forget ⁻¹' V ⊆ closure U := by
  obtain ⟨V, S, hv, hs, hx, ht⟩ := free_difference hu hp
  refine ⟨V, hx.1, hv, (preimage_mono subset_closure).trans ?_⟩
  rw [← closure_free hv hs]
  exact closure_mono ht

/-- A splitting refinement is never regular. -/
theorem not_regular (hs : Splits h) : ¬RegularSpace (Space h) := by
  intro hr
  let g : StoneCechRemainder → free h := fun p ↦ ⟨⟨p.val⟩, p.property⟩
  have hc : Continuous g := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
    obtain ⟨O, ⟨hx, ho⟩, ht⟩ :=
      (hasBasis_opens_closure (g p)).mem_iff.mp (hu.mem_nhds hp)
    obtain ⟨V, hv, hv', hi⟩ := free_shrink ho hx
    exact ⟨V, fun q hq ↦ ht (hi (show forget (g q) ∈ V from hq)), hv', hv⟩
  have hfin := (anticompact hs).finite_of_isCompact _
    (isCompact_range (continuous_subtypeVal.comp hc))
  have hi : Injective (Subtype.val ∘ g) := fun _ _ he ↦
    Subtype.ext (congrArg Space.val he)
  exact infinite_range_of_injective hi hfin

/-- With distinct principal heights, extremal disconnectedness would descend to ℕ*. -/
theorem not_extremallyDisconnected (hp : InjOn h principals) :
    ¬ExtremallyDisconnected (Space h) := by
  intro he
  have := ExtremallyDisconnected.of_isOpenEmbedding
    (open_free hp).isOpenEmbedding_subtypeVal
  apply StoneCechRemainder.not_extremallyDisconnected
  constructor
  intro V hv
  have ho : IsOpen ((forget (h := h)) ⁻¹' closure V) := by
    rw [← closure_free hv countable_empty, sdiff_empty]
    exact ExtremallyDisconnected.open_closure _ (hv.preimage forget_continuous)
  apply isOpen_iff_forall_mem_open.mpr
  intro p hx
  obtain ⟨x, rfl⟩ := forget_surjective (h := h) p
  obtain ⟨W, hw, hw', ht⟩ := free_shrink (p := x) ho hx
  rw [((isClosed_closure.preimage forget_continuous).closure_eq)] at ht
  exact ⟨W, fun q hq ↦ by
    obtain ⟨y, rfl⟩ := forget_surjective (h := h) q
    exact ht hq, hw', hw⟩

end TopologyByExample.LevelRefinement.Beta
