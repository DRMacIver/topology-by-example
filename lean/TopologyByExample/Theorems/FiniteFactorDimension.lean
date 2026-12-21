/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Topology.AlexandrovDiscrete

/-!
# Covering dimension of products with a finite factor

Shrink the cover on each horizontal slice separately. The least open
neighbourhoods in the finite factor extend these shrinkings to open boxes
without leaving the original cover members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite factor multiplies the multiplicity bound by at most its cardinality.
The dimension bound uses truncated subtraction to allow the empty factor. -/
theorem CoveringDimLe.prod_finite_right [Finite Y] {d : ℕ} (h : CoveringDimLe X d) :
    CoveringDimLe (X × Y) (Nat.card Y * (d + 1) - 1) := by
  intro m U ho hc
  choose V hVo hVU hVc hVd using fun y : Y ↦
    h m (fun i ↦ (fun x ↦ (x, y)) ⁻¹' U i)
      (fun i ↦ (ho i).preimage (continuous_id.prodMk continuous_const))
      (by rw [← preimage_iUnion, hc, preimage_univ])
  let W : Fin m → Set (X × Y) := fun i ↦ ⋃ y, V y i ×ˢ nhdsKer {y}
  refine ⟨W, fun i ↦ isOpen_iUnion fun y ↦ (hVo y i).prod isOpen_nhdsKer, ?_, ?_, ?_⟩
  · intro i
    apply iUnion_subset
    rintro y ⟨x, z⟩ ⟨hx, hz⟩
    have hv : IsOpen ((fun t ↦ (x, t)) ⁻¹' U i) :=
      (ho i).preimage (continuous_const.prodMk continuous_id)
    have hxy : y ∈ (fun t ↦ (x, t)) ⁻¹' U i := hVU y i hx
    exact nhdsKer_minimal (singleton_subset_iff.mpr hxy) hv hz
  · apply eq_univ_of_forall
    rintro ⟨x, y⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V y i by rw [hVc y]; trivial)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨y, hi, subset_nhdsKer rfl⟩⟩
  · rintro ⟨x, z⟩
    let := Fintype.ofFinite Y
    let S : Y → Set (Fin m) := fun y ↦ {i | x ∈ V y i}
    have hs : {i | (x, z) ∈ W i} ⊆ ⋃ y, S y := by
      intro i hi
      obtain ⟨y, hy⟩ := mem_iUnion.mp hi
      exact mem_iUnion.mpr ⟨y, hy.1⟩
    calc
      _ ≤ (⋃ y, S y).ncard := ncard_le_ncard hs
      _ ≤ ∑ y, (S y).ncard := ncard_iUnion_le_of_fintype S
      _ ≤ ∑ _ : Y, (d + 1) := Finset.sum_le_sum fun y _ ↦ hVd y x
      _ = Nat.card Y * (d + 1) := by simp [Nat.card_eq_fintype_card]
      _ ≤ _ := by omega

/-- A product of a finite-dimensional space and a finite space is finite-dimensional. -/
theorem finiteDimensionalSpace_prod_of_finite_right (hX : FiniteDimensionalSpace X)
    (hY : Finite Y) : FiniteDimensionalSpace (X × Y) := by
  obtain ⟨d, hd⟩ := hX.out
  exact ⟨_, hd.prod_finite_right⟩

/-- A product of a finite space and a finite-dimensional space is finite-dimensional. -/
theorem finiteDimensionalSpace_prod_of_finite_left (hX : Finite X)
    (hY : FiniteDimensionalSpace Y) : FiniteDimensionalSpace (X × Y) :=
  (Homeomorph.finiteDimensionalSpace_iff (Homeomorph.prodComm X Y)).mpr
    (finiteDimensionalSpace_prod_of_finite_right hY hX)

end TopologyByExample
