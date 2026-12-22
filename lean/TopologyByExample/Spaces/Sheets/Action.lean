/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Sheets.Base

/-!
# Homeomorphisms of the space of sheets

The old points are closed and the connected sheets are permuted. Sheets
with the same projection still have the same projection after applying a
homeomorphism. Counting them recovers each member of the basis, forcing
the homeomorphism to fix every old point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Sheets

open Space

variable {A : FibreChain.Data} (e : Space A ≃ₜ Space A)

private def onBase (x : A.carrier) := p (e (old x))

private theorem preserves_old (x : A.carrier) : old (onBase e x) = e (old x) := by
  have hc : IsClosed ({old x} : Set (Space A)) := by
    simpa only [image_singleton] using
      (oldEmbedding A).isClosedMap _ (isClosed_singleton (x := x))
  have he : IsClosed ({e (old x)} : Set (Space A)) := by
    simpa only [image_singleton] using e.isClosedMap _ hc
  exact (specializes_old (e (old x))).mem_closed he rfl

private theorem inverse_base (x : A.carrier) : onBase e.symm (onBase e x) = x := by
  change p (e.symm (old (onBase e x))) = x
  rw [preserves_old, e.symm_apply_apply, p_old]

private theorem projection (z : Space A) : p (e z) = onBase e (p z) :=
  ((specializes_old z).map ((continuous_p A).comp e.continuous)).eq

private theorem label_unique {i j : Label A} {z : Space A}
    (hi : z ∈ range (copy i)) (hj : z ∈ range (copy j)) : i = j := by
  obtain ⟨x, rfl⟩ := hi
  obtain ⟨y, he⟩ := hj
  cases he
  rfl

private theorem copy_image (i : Label A) (x : dom i) :
    ∃ j : Label A, e (copy i x) ∈ range (copy j) := by
  cases he : e (copy i x) with
  | old y =>
    have h := preserves_old e.symm y
    rw [← he, e.symm_apply_apply] at h
    cases h
  | copy j y => exact ⟨j, mem_range_self y⟩

private theorem destination_exists (i : Label A) :
    ∃ j : Label A, ∀ x : dom i, e (copy i x) ∈ range (copy j) := by
  obtain ⟨x⟩ := (connected_dom i).nonempty.to_subtype
  obtain ⟨j, hj⟩ := copy_image e i x
  let V := ⋃ k : Label A, ⋃ _ : k ≠ j, range (copy k)
  have hv : IsOpen V := isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (copyEmbedding k).isOpen_range
  have hd : Disjoint (range (copy j)) V := by
    apply disjoint_left.mpr
    intro z hz hz'
    obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp hz'
    exact hk (label_unique h hz)
  have hcov : range (e ∘ copy i) ⊆ range (copy j) ∪ V := by
    rintro _ ⟨y, rfl⟩
    obtain ⟨k, hk⟩ := copy_image e i y
    by_cases h : k = j
    · exact Or.inl (h ▸ hk)
    exact Or.inr (mem_iUnion₂.mpr ⟨k, h, hk⟩)
  have hc := isPreconnected_range (e.continuous.comp (copyEmbedding i).continuous)
  have hs := hc.subset_left_of_subset_union (copyEmbedding j).isOpen_range hv hd hcov
    ⟨e (copy i x), mem_range_self x, hj⟩
  exact ⟨j, fun y ↦ hs (mem_range_self y)⟩

private def dest (i : Label A) : Label A := (destination_exists e i).choose

private theorem dest_inverse (i : Label A) : dest e.symm (dest e i) = i := by
  obtain ⟨x⟩ := (connected_dom i).nonempty.to_subtype
  obtain ⟨y, hy⟩ := (destination_exists e i).choose_spec x
  have hz := (destination_exists e.symm (dest e i)).choose_spec y
  change copy (dest e i) y = e (copy i x) at hy
  rw [hy, e.symm_apply_apply] at hz
  exact label_unique hz (mem_range_self x)

/-- The permutation of the sheets induced by a homeomorphism. -/
def sheetPerm : Equiv.Perm (Label A) where
  toFun := dest e
  invFun := dest e.symm
  left_inv := dest_inverse e
  right_inv := dest_inverse e.symm

/-- Every point of a sheet is taken to its designated destination sheet. -/
theorem map_copy (i : Label A) (x : dom i) : e (copy i x) ∈ range (copy (sheetPerm e i)) :=
  (destination_exists e i).choose_spec x

private theorem base_mem (i : Label A) {x : A.carrier} (hx : x ∈ dom i) :
    onBase e x ∈ dom (sheetPerm e i) := by
  obtain ⟨y, hy⟩ := map_copy e i ⟨x, hx⟩
  have he : y.val = onBase e x := (congrArg p hy).trans (projection e _)
  exact he ▸ y.property

private theorem image_dom (i : Label A) : onBase e '' dom i = dom (sheetPerm e i) := by
  refine Subset.antisymm (image_subset_iff.mpr fun _ hx ↦ base_mem e i hx) fun y hy ↦ ?_
  have h := base_mem e.symm (sheetPerm e i) hy
  change onBase e.symm y ∈ dom ((sheetPerm e).symm (sheetPerm e i)) at h
  rw [Equiv.symm_apply_apply] at h
  exact ⟨_, h, inverse_base e.symm y⟩

private theorem same_chart (i j : Label A) :
    j.1 = i.1 ↔ (sheetPerm e j).1 = (sheetPerm e i).1 := by
  have hi : Function.Injective (onBase e) := Function.LeftInverse.injective (inverse_base e)
  rw [Subtype.ext_iff, Subtype.ext_iff]
  change dom j = dom i ↔ dom (sheetPerm e j) = dom (sheetPerm e i)
  rw [← image_dom, ← image_dom]
  exact (image_injective.mpr hi).eq_iff.symm

private theorem fixed_chart (i : Label A) : (sheetPerm e i).1 = i.1 := by
  let f : {j : Label A // j.1 = i.1} ≃ {j : Label A // j.1 = (sheetPerm e i).1} :=
    (sheetPerm e).subtypeEquiv (same_chart e i)
  let g : Fin (code i.1 + 2) ≃ Fin (code (sheetPerm e i).1 + 2) :=
    (Equiv.sigmaSubtype i.1).symm.trans (f.trans (Equiv.sigmaSubtype _))
  have h := Fintype.card_congr g
  rw [Fintype.card_fin, Fintype.card_fin] at h
  exact code_injective A (Nat.add_right_cancel h.symm)

private theorem fixed_base (x : A.carrier) : onBase e x = x := by
  by_contra hn
  obtain ⟨U, hu, hx, hs⟩ := (basis A).exists_subset_of_mem_open
    (show x ∈ ({onBase e x} : Set A.carrier)ᶜ from Ne.symm hn) isClosed_singleton.isOpen_compl
  let i : Label A := ⟨⟨U, hu⟩, ⟨0, by omega⟩⟩
  have he : dom (sheetPerm e i) = U := congrArg Subtype.val (fixed_chart e i)
  exact hs (he ▸ base_mem e i (show x ∈ dom i from hx)) rfl

/-- The homeomorphism fixes each original point. -/
theorem map_old (x : A.carrier) : e (old x) = old x := by
  rw [← preserves_old, fixed_base]

/-- Projection to the original space is invariant under homeomorphisms. -/
theorem proj_map (z : Space A) : p (e z) = p z :=
  (projection e z).trans (fixed_base e _)

end TopologyByExample.Sheets
