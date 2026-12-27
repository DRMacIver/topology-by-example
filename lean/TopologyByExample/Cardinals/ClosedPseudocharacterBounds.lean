/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClosedPseudocharacter
public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Theorems.RegularDiagonal
import Mathlib.Tactic.TypeStar

/-!
# Bounds on closed pseudocharacter

Compare point-separating families with ordinary neighbourhood bases and
pseudobases. For Hausdorff spaces use a subcover of the complement of
each member of a pseudobase. For regular spaces shrink the members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The countable form of closed pseudocharacter. -/
theorem closedPseudocharacter_eq_aleph0_iff [T2Space X] :
    closedPseudocharacter X = ℵ₀ ↔ CountableClosedPseudocharacter X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_closedPseudocharacter X),
    closedPseudocharacter_le_iff le_rfl]
  refine forall_congr' fun x ↦ ⟨?_, ?_⟩
  · rintro ⟨U, ho, he, hm⟩
    exact ⟨U, le_aleph0_iff_set_countable.mp hm, fun u hu ↦
      ⟨(ho u hu).1, singleton_subset_iff.mpr (ho u hu).2⟩, he⟩
  rintro ⟨U, hc, ho, he⟩
  exact ⟨U, fun u hu ↦ ⟨(ho u hu).1, (ho u hu).2 rfl⟩, he, le_aleph0_iff_set_countable.mpr hc⟩

/-- Intersecting the open sets still isolates the point. -/
theorem pseudocharacter_le_closedPseudocharacter (X : Type u) [TopologicalSpace X] [T2Space X] :
    pseudocharacter X ≤ closedPseudocharacter X := by
  have hκ := aleph0_le_closedPseudocharacter X
  refine (pseudocharacter_le_iff hκ).mpr fun x ↦ ?_
  obtain ⟨U, ho, he, hm⟩ := (closedPseudocharacter_le_iff hκ).mp le_rfl x
  refine ⟨U, fun u hu ↦ (ho _ hu).1, Subset.antisymm ?_ ?_, hm⟩
  · exact fun _ hy ↦ he.subset (mem_iInter₂.mpr fun u hu ↦ subset_closure (mem_sInter.mp hy u hu))
  exact singleton_subset_iff.mpr (mem_sInter.mpr fun u hu ↦ (ho _ hu).2)

/-- The closures of a neighbourhood basis have no other common point. -/
theorem closedPseudocharacter_le_character (X : Type u) [TopologicalSpace X] [T2Space X] :
    closedPseudocharacter X ≤ character X := by
  have hκ := aleph0_le_character X
  refine (closedPseudocharacter_le_iff hκ).mpr fun x ↦ ?_
  obtain ⟨U, ho, hb, hm⟩ := (character_le_iff hκ).mp le_rfl x
  refine ⟨U, ho, Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr
    (mem_iInter₂.mpr fun u hu ↦ subset_closure (ho _ hu).2)), hm⟩
  by_contra hne
  obtain ⟨s, t, hs, ht, hx, hyt, hd⟩ := t2_separation (Ne.symm (show y ≠ x from hne))
  obtain ⟨u, hu, hus⟩ := hb s hs hx
  exact disjoint_left.mp (hd.closure_left ht) (closure_mono hus (mem_iInter₂.mp hy u hu)) hyt

/-- Shrink each member of a pseudobase in a regular Hausdorff space. -/
theorem closedPseudocharacter_le_pseudocharacter (X : Type u) [TopologicalSpace X] [T3Space X] :
    closedPseudocharacter X ≤ pseudocharacter X := by
  have hκ := aleph0_le_pseudocharacter X
  refine (closedPseudocharacter_le_iff hκ).mpr fun x ↦ ?_
  obtain ⟨U, ho, he, hm⟩ := (pseudocharacter_le_iff hκ).mp le_rfl x
  have hx := he.symm.subset (mem_singleton x)
  choose V hv ha hs using fun u : U ↦ isCompact_singleton.exists_isOpen_closure_subset
    (by simpa [nhdsSet_singleton] using
      (ho u.val u.property).mem_nhds (mem_sInter.mp hx _ u.property))
  refine ⟨range V, forall_mem_range.mpr (fun i ↦ ⟨hv i, ha i rfl⟩),
    Subset.antisymm (fun y hy ↦ ?_) ?_, mk_range_le.trans hm⟩
  · exact he.subset (mem_sInter.mpr fun u hu ↦ hs ⟨u, hu⟩
      (mem_iInter₂.mp hy _ (mem_range_self _)))
  refine singleton_subset_iff.mpr (mem_iInter₂.mpr ?_)
  rintro _ ⟨i, rfl⟩
  exact subset_closure (ha i rfl)

/-- Continuous injections pull back closed pseudobases. -/
theorem closedPseudocharacter_le_of_injective [T2Space Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) :
    closedPseudocharacter X ≤ closedPseudocharacter Y := by
  have := T2Space.of_injective_continuous hi hf
  have hκ := aleph0_le_closedPseudocharacter Y
  refine (closedPseudocharacter_le_iff hκ).mpr fun x ↦ ?_
  obtain ⟨U, ho, he, hm⟩ := (closedPseudocharacter_le_iff hκ).mp le_rfl (f x)
  refine ⟨Set.preimage f '' U, forall_mem_image.mpr (fun u hu ↦
    ⟨(ho _ hu).1.preimage hf, (ho _ hu).2⟩), Subset.antisymm ?_ ?_, mk_image_le.trans hm⟩
  · intro y hy
    refine hi (he.subset (mem_iInter₂.mpr fun u hu ↦ ?_))
    exact closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf)
      (mem_iInter₂.mp hy _ (mem_image_of_mem _ hu))
  refine singleton_subset_iff.mpr (mem_iInter₂.mpr ?_)
  rintro _ ⟨u, hu, rfl⟩
  exact subset_closure (show x ∈ f ⁻¹' u from (ho _ hu).2)

/-- Cover the complement of each neighbourhood by the complements of
closed neighbourhoods of the given point. -/
theorem closedPseudocharacter_le (X : Type u) [TopologicalSpace X] [T2Space X] :
    closedPseudocharacter X ≤ max (lindelofDegree X) (pseudocharacter X) := by
  let κ := max (lindelofDegree X) (pseudocharacter X)
  have hκ : ℵ₀ ≤ κ := (aleph0_le_lindelofDegree X).trans (le_max_left ..)
  refine (closedPseudocharacter_le_iff hκ).mpr fun x ↦ ?_
  obtain ⟨U, ho, he, hm⟩ := (pseudocharacter_le_iff hκ).mp (le_max_right ..) x
  have hx := he.symm.subset (mem_singleton x)
  let S := {s : Set X | IsOpen s ∧ x ∈ s}
  have h : ∀ u : U, ∃ W : Set (Set X), W ⊆ S ∧ #W ≤ κ ∧ (⋂ w ∈ W, closure w) ⊆ u.val := by
    intro u
    let V (s : S) := u.val ∪ (closure s.val)ᶜ
    have hv : ∀ s, IsOpen (V s) := fun s ↦
      (ho _ u.property).union isClosed_closure.isOpen_compl
    have hc : ⋃ s, V s = univ := by
      refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_
      by_cases hy : x = y
      · subst y
        exact ⟨⟨univ, isOpen_univ, trivial⟩, Or.inl (mem_sInter.mp hx _ u.property)⟩
      obtain ⟨s, t, hs, ht, hxs, hyt, hd⟩ := t2_separation hy
      exact ⟨⟨s, hs, hxs⟩, Or.inr (fun h ↦ disjoint_left.mp (hd.closure_left ht) h hyt)⟩
    obtain ⟨A, ha, hcov⟩ := exists_indexed_subcover_of_lindelofDegree_le
      (show lindelofDegree X ≤ κ from le_max_left ..) hv hc
    refine ⟨Subtype.val '' A, image_subset_iff.mpr (fun s _ ↦ s.property),
      mk_image_le.trans (lift_le.mp ha), fun y hy ↦ ?_⟩
    obtain ⟨s, hs, hys⟩ := mem_iUnion₂.mp (hcov.symm.subset (mem_univ y))
    exact hys.resolve_right fun h ↦ h (mem_iInter₂.mp hy _ (mem_image_of_mem _ hs))
  choose W hw hcard hsub using h
  have hs : ⋃ u, W u ⊆ S := iUnion_subset hw
  refine ⟨⋃ u, W u, fun _ hu ↦ hs hu, Subset.antisymm ?_ ?_,
    mk_iUnion_le_of_bounds hκ hm hcard⟩
  · exact fun y hy ↦ he.subset (mem_sInter.mpr fun u hu ↦ hsub ⟨u, hu⟩
      (mem_iInter₂.mpr fun w hw ↦ mem_iInter₂.mp hy w (mem_iUnion.mpr ⟨⟨u, hu⟩, hw⟩)))
  exact singleton_subset_iff.mpr (mem_iInter₂.mpr fun w hw ↦ subset_closure (hs hw).2)

/-- A common bound on Lindelöf degree and pseudocharacter controls closed pseudocharacter. -/
theorem closedPseudocharacter_le_of_bounds [T2Space X] {κ : Cardinal.{u}}
    (hl : lindelofDegree X ≤ κ) (hp : pseudocharacter X ≤ κ) :
    closedPseudocharacter X ≤ κ :=
  (closedPseudocharacter_le X).trans (max_le hl hp)

end TopologyByExample.Cardinals
