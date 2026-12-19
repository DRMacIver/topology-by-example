/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedRay.Base

/-!
# Induction on finite stretches of the decorated ray

The part strictly below 1 retracts by a straight-line homotopy onto the copy at 0.
Enlarge a stretch ending just before n+1 by the open strip between n and n+2.
The strip retracts onto the next copy and the overlap is an open interval.
This gives the same induction for simple connectivity and vanishing in any
positive homology degree. No neighbourhood hypothesis on the attachment point
is needed. Every compact subset lies in one of these stretches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.AttachedRay

variable {K : Type} [TopologicalSpace K] (b : K)

private def height : C(Space b, ℝ) := ⟨fun x ↦ x.val.1, by fun_prop⟩

/-- A strip containing just one attachment level deformation retracts to that copy. -/
private def strip (s : Set ℝ) (hs : Convex ℝ s) (n : ℕ) (hn : (n : ℝ) ∈ s)
    (h : ∀ m : ℕ, (m : ℝ) ∈ s → m = n) :
    ContinuousMap.HomotopyEquiv (height b ⁻¹' s) K := by
  let U := height b ⁻¹' s
  let r : C(U, K) := ⟨fun x ↦ x.val.val.2, by fun_prop⟩
  let i : C(K, U) := ⟨fun x ↦ ⟨includeAt b n x, hn⟩, by fun_prop⟩
  let t (p : I × U) := (1 - (p.1 : ℝ)) * (n : ℝ) + (p.1 : ℝ) * height b p.2.val
  have ht (p : I × U) : 0 ≤ t p :=
    add_nonneg (mul_nonneg (sub_nonneg.mpr p.1.property.2) (Nat.cast_nonneg _))
      (mul_nonneg p.1.property.1 p.2.val.property.1)
  have hm (p : I × U) : p.2.val.val.2 = b ∨ ∃ m : ℕ, t p = m := by
    rcases p.2.val.property.2 with hh | ⟨m, hm⟩
    · exact Or.inl hh
    change height b p.2.val = (m : ℝ) at hm
    have hm' : (m : ℝ) ∈ s := hm ▸ (show height b p.2.val ∈ s from p.2.property)
    obtain rfl := h m hm'
    exact Or.inr ⟨m, by unfold t; rw [hm]; ring⟩
  have hs' (p : I × U) : t p ∈ s :=
    hs hn p.2.property (sub_nonneg.mpr p.1.property.2) p.1.property.1 (sub_add_cancel _ _)
  refine ⟨r, i, ⟨{
    toFun := fun p ↦ ⟨⟨(t p, p.2.val.val.2), ht p, hm p⟩, hs' p⟩
    continuous_toFun := by unfold t; fun_prop
    map_zero_left := fun x ↦ Subtype.ext (Subtype.ext (Prod.ext ?_ rfl))
    map_one_left := fun x ↦ Subtype.ext (Subtype.ext (Prod.ext ?_ rfl))
  }⟩, ContinuousMap.Homotopic.refl _⟩
  · change t (0, x) = (n : ℝ)
    simp [t]
  · change t (1, x) = height b x.val
    simp [t]

private def stage (n : ℕ) := height b ⁻¹' Iio (n + 1 : ℝ)

private def piece (n : ℕ) := height b ⁻¹' Ioo (n : ℝ) (n + 2)

/-- In the overlap the first coordinate determines the point. -/
private def overlap (n : ℕ) :
    (stage b n ∩ piece b n : Set (Space b)) ≃ₜ Ioo (n : ℝ) (n + 1) where
  toFun p := ⟨height b p.val, p.property.2.1, p.property.1⟩
  invFun t := ⟨⟨(t.val, b), (Nat.cast_nonneg n).trans t.property.1.le, Or.inl rfl⟩,
    t.property.2, t.property.1, t.property.2.trans (by linarith)⟩
  left_inv p := by
    refine Subtype.ext (Subtype.ext (Prod.ext rfl ?_))
    change b = p.val.val.2
    rcases p.val.property.2 with h | ⟨m, hm⟩
    · exact h.symm
    have hl : (n : ℝ) < p.val.val.1 := p.property.2.1
    have hu : p.val.val.1 < (n : ℝ) + 1 := p.property.1
    rw [hm] at hl hu
    have : n < m := by exact_mod_cast hl
    have : m < n + 1 := by exact_mod_cast hu
    omega
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- A homotopy invariant preserved by open unions over contractible overlaps
holds on arbitrarily large initial stretches if it holds on the attached space. -/
theorem compact_stages (P : ∀ Y : Type, [TopologicalSpace Y] → Prop) (h : P K)
    (he : ∀ {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z],
      ContinuousMap.HomotopyEquiv Y Z → P Z → P Y)
    (hu : ∀ {Y : Type} [TopologicalSpace Y] {U V : Set Y}, IsOpen U → IsOpen V →
      U ∪ V = univ → ContractibleSpace (U ∩ V : Set Y) → P U → P V → P Y)
    (C : Set (Space b)) (hc : IsCompact C) : ∃ U : Set (Space b), C ⊆ U ∧ P U := by
  obtain ⟨a, ha⟩ := (hc.image (height b).continuous).bddAbove
  obtain ⟨N, hn⟩ := exists_nat_gt a
  refine ⟨stage b N, fun x hx ↦ lt_of_le_of_lt (ha (mem_image_of_mem _ hx))
    (hn.trans (lt_add_one _)), ?_⟩
  clear hn
  induction N with
  | zero =>
    apply he (strip b _ (convex_Iio _) 0 (by simp) ?_) h
    intro m hm
    simp only [mem_Iio, Nat.cast_zero, zero_add] at hm
    have : m < 1 := by exact_mod_cast hm
    omega
  | succ n ih =>
    have hp : P (piece b n) := by
      apply he (strip b _ (convex_Ioo _ _) (n + 1) (by
        simp only [mem_Ioo, Nat.cast_add, Nat.cast_one]
        constructor <;> linarith) ?_) h
      intro m hm
      have hl : n < m := by exact_mod_cast hm.1
      have hu : m < n + 2 := by exact_mod_cast hm.2
      omega
    have hcov : stage b n ∪ piece b n = stage b (n + 1) := by
      ext x
      simp only [stage, piece, mem_union, mem_preimage, mem_Iio, mem_Ioo,
        Nat.cast_succ]
      constructor
      · rintro (hl | ⟨-, hl⟩) <;> linarith
      intro hl
      by_cases ht : height b x < n + 1
      · exact Or.inl ht
      exact Or.inr ⟨by linarith, by linarith⟩
    rw [← hcov]
    let i : (stage b n ∪ piece b n : Set (Space b)) → Space b := Subtype.val
    have hi : IsEmbedding i := IsEmbedding.subtypeVal
    have hr : Set.range i = stage b n ∪ piece b n := Subtype.range_val
    have h₁ : IsOpen (stage b n) := isOpen_Iio.preimage (height b).continuous
    have h₂ : IsOpen (piece b n) := isOpen_Ioo.preimage (height b).continuous
    refine hu (h₁.preimage hi.continuous) (h₂.preimage hi.continuous)
      (by rw [← preimage_union]; exact eq_univ_of_forall fun x ↦ x.property) ?_
      (he (hi.homeomorphOfSubsetRange (by rw [hr]; exact subset_union_left)).toHomotopyEquiv ih)
      (he (hi.homeomorphOfSubsetRange (by rw [hr]; exact subset_union_right)).toHomotopyEquiv hp)
    rw [← preimage_inter]
    have e := hi.homeomorphOfSubsetRange (s := stage b n ∩ piece b n)
      (by rw [hr]; exact inter_subset_left.trans subset_union_left)
    exact (e.trans (overlap b n)).contractibleSpace_iff.mpr
      ((convex_Ioo _ _).contractibleSpace (nonempty_Ioo.mpr (lt_add_one _)))

end TopologyByExample.AttachedRay
