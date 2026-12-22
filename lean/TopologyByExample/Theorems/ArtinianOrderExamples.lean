/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrderRetract
public import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Examples at the boundary of the partition criterion for finite retracts

The integers can be partitioned into a well-order and a reversed well-order.
The rational numbers cannot, although the finite-retract question has an
elementary positive answer in every chain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set OrderDual

namespace TopologyByExample.ArtinianSpace

/-- The integers have neither chain condition, but split into parts of the two kinds. -/
theorem int_partition :
    ¬ WellFoundedLT ℤ ∧ ¬ WellFoundedGT ℤ ∧
    WellQuasiOrderedLE ↥(Ici (0 : ℤ)) ∧ WellQuasiOrderedLE (↥((Ici (0 : ℤ))ᶜ))ᵒᵈ := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, wellQuasiOrderedLE_iff_wellFoundedLT.mpr ?_,
    wellQuasiOrderedLE_iff_wellFoundedLT.mpr ?_⟩
  · obtain ⟨n, -, hn⟩ := h.has_min univ univ_nonempty
    exact hn (n - 1) (mem_univ _) (by omega)
  · obtain ⟨n, -, hn⟩ := h.has_min univ univ_nonempty
    exact hn (n + 1) (mem_univ _) (by omega)
  · have hm : StrictMono fun x : Ici (0 : ℤ) ↦ x.val.toNat := by
      intro x y h
      have hx : 0 ≤ x.val := x.property
      change x.val < y.val at h
      change x.val.toNat < y.val.toNat
      omega
    exact hm.wellFoundedLT
  have hm : StrictMono fun x : (↥((Ici (0 : ℤ))ᶜ))ᵒᵈ ↦ (-(ofDual x).val).toNat := by
    intro x y h
    have hx : ¬ 0 ≤ (ofDual x).val := (ofDual x).property
    change (ofDual y).val < (ofDual x).val at h
    change (-(ofDual x).val).toNat < (-(ofDual y).val).toNat
    omega
  exact hm.wellFoundedLT

/-- The rational chain does not have a partition of the stated kind. -/
theorem rat_no_partition (A : Set ℚ) (ha : WellQuasiOrderedLE ↥A)
    (hb : WellQuasiOrderedLE (↥(Aᶜ))ᵒᵈ) : False := by
  let B := (↥(Aᶜ))ᵒᵈ
  have low (c : ℚ) (hc : ∀ x < c, x ∉ A) : False := by
    obtain ⟨y, hy⟩ := exists_lt c
    have hn : {x : B | (ofDual x).val < c}.Nonempty := ⟨toDual ⟨y, hc y hy⟩, hy⟩
    obtain ⟨b, hbc, hmin⟩ := (wellFounded_lt (α := B)).has_min _ hn
    obtain ⟨z, hz, hzc⟩ := exists_between (show (ofDual b).val < c from hbc)
    exact hmin (toDual ⟨z, hc z hzc⟩) hzc hz
  by_cases h : A.Nonempty
  · obtain ⟨a, -, hmin⟩ := (wellFounded_lt (α := ↥A)).has_min univ
      ⟨⟨h.choose, h.choose_spec⟩, mem_univ _⟩
    exact low a.val fun x hx hxA ↦ hmin ⟨x, hxA⟩ (mem_univ _) hx
  exact low 0 fun x _ hx ↦ h ⟨x, hx⟩

/-- In every chain each nonempty finite subset is itself a retract. -/
theorem chain_retract {P : Type*} [LinearOrder P] {D : Set P}
    (hd : D.Finite) (hn : D.Nonempty) :
    ∃ r : P → D, Monotone r ∧ ∀ d : D, r d.val = d := by
  obtain ⟨m, hm, hmin⟩ := D.exists_min_image id hd hn
  let F (x : P) := insert m (D ∩ Iic x)
  have h (x : P) : ∃ y ∈ F x, ∀ z ∈ F x, z ≤ y :=
    (F x).exists_max_image id ((hd.inter_of_left _).insert m) ⟨m, mem_insert _ _⟩
  choose f hf hmax using h
  have hsub (x : P) : F x ⊆ D := insert_subset hm inter_subset_left
  refine ⟨fun x ↦ ⟨f x, hsub x (hf x)⟩, fun x y hxy ↦ hmax y _ ?_, fun d ↦ Subtype.ext ?_⟩
  · exact insert_subset_insert (inter_subset_inter_right _ (Iic_subset_Iic.mpr hxy)) (hf x)
  refine le_antisymm ?_ (hmax d.val _ (Or.inr ⟨d.property, le_rfl⟩))
  change f d.val ≤ d.val
  rcases hf d.val with h | h
  · rw [show f d.val = m from h]
    exact hmin _ d.property
  exact h.2

end TopologyByExample.ArtinianSpace
