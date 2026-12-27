/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Axes

/-!
# Extracting a signed permutation from the coordinate test

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Axes

variable {E F ι κ : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  {A : Axes E ι} {B : Axes F κ} {T : E ≃ₗᵢ[ℝ] F}

/-- A signed bijection acts on all vectors by the same coordinate formula. -/
def SignedPermutation (A : Axes E ι) (B : Axes F κ) (T : E ≃ₗᵢ[ℝ] F) : Prop :=
  ∃ (e : ι ≃ κ) (σ : ι → ℝ), (∀ i, |σ i| = 1) ∧
    ∀ x i, B.coord (e i) (T x) = σ i * A.coord i x

theorem PreservesAxes.signedPermutation (h : PreservesAxes A B T)
    (h' : PreservesAxes B A T.symm) : SignedPermutation A B T := by
  choose e he using fun i ↦ B.exists_coord ((T.norm_map (A.unit i)).trans (A.norm_unit i))
  choose d hd using fun j ↦ A.exists_coord ((T.symm.norm_map (B.unit j)).trans (B.norm_unit j))
  have hl : LeftInverse d e := by
    intro i
    exact h'.unique (hd (e i)) (left_ne_zero_of_mul_eq_one (h.inverse (he i)))
  have hr : RightInverse d e := by
    intro j
    exact h.unique (he (d j)) (left_ne_zero_of_mul_eq_one (h'.inverse (hd j)))
  refine ⟨⟨e, d, hl, hr⟩, _, fun i ↦ h.abs_eq (he i), fun x i ↦ ?_⟩
  exact (h.apply_eq (he i) x).trans (mul_comm _ _)

theorem PreservesAxes.unit_eq (h : PreservesAxes A B T) {i : ι} {j : κ}
    (hj : B.coord j (T (A.unit i)) ≠ 0) :
    T (A.unit i) = B.coord j (T (A.unit i)) • B.unit j := by
  apply B.separates
  intro k
  rw [map_smul, smul_eq_mul]
  by_cases hk : k = j
  · rw [hk, B.self, mul_one]
  rw [B.other hk, mul_zero]
  exact not_ne_iff.mp fun hn ↦ hk (h.unique hn hj)

/-- Moving a unit vector changes it by at least one. -/
theorem PreservesAxes.isolated {g : E ≃ₗᵢ[ℝ] E} (h : PreservesAxes A A g)
    {i : ι} (hd : dist (g (A.unit i)) (A.unit i) < 1) : g (A.unit i) = A.unit i := by
  rw [dist_eq_norm] at hd
  have hlt := (A.bound i _).trans_lt hd
  rw [map_sub, A.self] at hlt
  have hp : 0 < A.coord i (g (A.unit i)) := by linarith [(abs_lt.mp hlt).1]
  have he := h.abs_eq hp.ne'
  rw [abs_of_pos hp] at he
  rw [h.unit_eq hp.ne', he, one_smul]

end TopologyByExample.Banach.Axes
