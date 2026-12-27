/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.StarSelection
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covering dimension of the finite skeleta

Group the open vertex stars of a sufficiently fine subdivision
by their labels in a given finite cover. The support estimate
bounds the number of groups meeting at every point.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

open Set

theorem compact_dimension {K : Set (Poly P)} (hK : IsCompact K) {n : ℕ}
    (hk : K ⊆ skel P (n + 1)) : CoveringDimLe K n := by
  classical
  intro m U ho hc
  rcases isEmpty_or_nonempty K with h | h
  · exact ⟨U, ho, fun _ ↦ Set.Subset.rfl, hc, fun x ↦ isEmptyElim x⟩
  obtain ⟨x⟩ := h
  have : Nonempty P := ⟨x.val.greatestVertex⟩
  have : Nonempty (Fin m) := by
    obtain ⟨i, _⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hc]; trivial)
    exact ⟨i⟩
  choose V hV eV using fun i ↦ isOpen_induced_iff.mp (ho i)
  have hv : K ⊆ ⋃ i, V i := by
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show (⟨y, hy⟩ : K) ∈ ⋃ i, U i by rw [hc]; trivial)
    rw [← eV i] at hi
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨Q, _, _, D, l, ht, hl⟩ := select_stars hK hV hv
  let z := fun y : K ↦ D.homeo.symm y.val
  let W := fun i : Q ↦ {y : K | 0 < (z y).weight i}
  have hw (i : Q) : IsOpen (W i) :=
    isOpen_lt continuous_const ((Realization.continuous_weight i).comp
      (D.homeo.symm.continuous.comp continuous_subtypeVal))
  have hw' (i : Q) : W i ⊆ U (l i) := by
    intro y hy
    have e : D.homeo (z y) = y.val := D.homeo.apply_symm_apply _
    have h := hl (z y) (e.symm ▸ y.property) i hy
    rw [e] at h
    rw [← eV]
    exact h
  refine ⟨fun j ↦ ⋃ i ∈ l ⁻¹' {j}, W i, fun _ ↦ isOpen_biUnion fun i _ ↦ hw i, ?_, ?_, ?_⟩
  · intro j
    refine iUnion₂_subset fun i hi ↦ ?_
    obtain rfl : l i = j := hi
    exact hw' _
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨i, hi⟩ := (z y).exists_pos_weight
    exact mem_iUnion.mpr ⟨l i, mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩
  · intro y
    have b := ht (z y)
    rw [show D.homeo (z y) = y.val from D.homeo.apply_symm_apply _] at b
    refine le_trans ?_ (Finset.card_image_le.trans
      (b.trans (hk y.property)) : ((support (z y)).image l).card ≤ n + 1)
    rw [← ncard_coe_finset]
    refine ncard_le_ncard (fun j hj ↦ ?_) (Finset.finite_toSet _)
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp hj
    exact Finset.mem_image.mpr ⟨i, mem_support.mpr hy, hi⟩

theorem skeleton_dimension (P : Type) [PartialOrder P] [Fintype P] (n : ℕ) :
    CoveringDimLe (skel P (n + 1)) n := by
  have : CompactSpace (Poly P) := compactSpace_realization
  exact compact_dimension (skel_closed P _).isCompact Set.Subset.rfl

end Poly

end TopologyByExample.CellLike
