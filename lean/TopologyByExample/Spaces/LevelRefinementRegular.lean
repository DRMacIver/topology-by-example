/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementProfiles

/-!
# Semiregularity and the heights of free ultrafilters

In a semiregular refinement the free ultrafilters retain their original
topology, forcing bounded height there. Conversely, bounded heights on
the free ultrafilters give a clopen base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- Every ordinary open set with a small deletion has all its original free points
in its refined closure. -/
theorem free_closure {O S : Set (Ultrafilter ℕ)} (ho : IsOpen O) (hs : Small h S)
    {p : Space h} (hp : p ∈ free h) (hx : p.val ∈ O) :
    p ∈ closure ((Space.val : Space h → _) ⁻¹' (O \ S)) := by
  refine closure_iff.mpr (.inr fun U hu hy ht ↦ ?_)
  let V : Set StoneCechRemainder := Subtype.val ⁻¹' (U ∩ O)
  have hv : IsOpen V := (hu.inter ho).preimage continuous_subtypeVal
  refine uncountable_open hv ⟨⟨p.val, hp⟩, hy, hx⟩
    (((ht.countable.union hs.countable).preimage Subtype.val_injective).mono ?_)
  intro q hq
  exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hq.1, ⟨q.val⟩, ⟨hq.2, hn⟩, rfl⟩

/-- Regular open neighbourhoods restrict to ordinary open sets in the remainder. -/
theorem continuous_free_of_semiregular (hr : SemiregularSpace (Space h)) :
    Continuous (fun p : StoneCechRemainder ↦ (⟨p.val⟩ : Space h)) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  let x : Space h := ⟨p.val⟩
  obtain ⟨V, hv, hx, ht⟩ := hr.isTopologicalBasis.exists_subset_of_mem_open
    (show x ∈ U from hp) hu
  obtain ⟨O, ho, hy, S, hs, _, ha⟩ :=
    isOpen_iff.mp (hr.isTopologicalBasis.isOpen hv) x hx
  have hm := hs.mono (inter_subset_left (t := principals))
  have hi : Space.val ⁻¹' (O \ (S ∩ principals)) ⊆ closure V := by
    intro q hq
    by_cases hh : q.val ∈ principals
    · exact subset_closure (ha ⟨hq.1, fun e ↦ hq.2 ⟨e, hh⟩⟩)
    exact closure_mono ha (free_closure ho hs hh hq.1)
  have hc := (isOpen_sdiff ho hm).subset_interior_iff.mpr hi
  rw [show interior (closure V) = V from hv] at hc
  exact ⟨Subtype.val ⁻¹' O, fun q hq ↦
    ht (hc (show q.val ∈ O \ (S ∩ principals) from ⟨hq, fun e ↦ q.property e.2⟩)),
    ho.preimage continuous_subtypeVal, hy⟩

/-- A semiregular refinement must have bounded heights on the remainder. -/
theorem bounded_of_semiregular (hr : SemiregularSpace (Space h)) :
    (h '' principalsᶜ).Finite := by
  have hf := (compact_iff.mp (isCompact_range (continuous_free_of_semiregular hr))).2
  exact hf.subset (image_mono fun p hp ↦
    ⟨⟨p⟩, mem_range_self (f := fun u : StoneCechRemainder ↦ (⟨u.val⟩ : Space h))
      ⟨p, hp⟩, rfl⟩)

/-- A splitting refinement cannot be semiregular. -/
theorem not_semiregular (hs : Splits h) : ¬SemiregularSpace (Space h) := by
  intro hr
  have hi : (principalsᶜ).Infinite := by
    intro hf
    exact aleph0_lt_kappa.not_ge
      (cardinal_remainder ▸ Cardinal.le_aleph0_iff_set_countable.mpr hf.countable)
  exact hs _ StoneCechRemainder.isOpen_range_pure.isClosed_compl.isCompact hi
    (bounded_of_semiregular hr)

/-- Bounded free heights give a basis of refined clopens. -/
theorem zeroDimensional (hf : (h '' principalsᶜ).Finite) : ZeroDimensionalSpace (Space h) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hv ↦ hv.2) fun p U hp hu ↦ ?_
  obtain ⟨O, ho, hx, S, hs, hn, ht⟩ := isOpen_iff.mp hu p hp
  obtain ⟨_, ⟨A, rfl⟩, hy, hi⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open
    (show p.val ∈ O \ (S ∩ principalsᶜ) from ⟨hx, fun e ↦ hn e.1⟩)
    (ho.sdiff (hs.finite_inter hf).isClosed)
  have hc : IsClopen {u : Ultrafilter ℕ | A ∈ u} :=
    ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩
  have hd : IsClopen ((Space.val : Space h → _) ⁻¹' (S ∩ principals)) :=
    ⟨(hs.mono inter_subset_left).isClosed, (open_principals inter_subset_right).preimage
      continuous_val⟩
  refine ⟨_, (hc.preimage continuous_val).diff hd, ⟨hy, fun e ↦ hn e.1⟩, ?_⟩
  intro q hq
  refine ht ⟨(hi hq.1).1, fun he ↦ ?_⟩
  exact (hi hq.1).2 ⟨he, fun hh ↦ hq.2 ⟨he, hh⟩⟩

end TopologyByExample.LevelRefinement.Beta
