/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosBridge.Homeomorphism
public import TopologyByExample.Spaces.TinyBundle013
public import Mathlib.Data.Nat.Log

/-!
# The reciprocal and dyadic presentations of complete Erdős space

Rounding a positive denominator down to the nearest power of two increases its
reciprocal by at most a factor of two. The resulting regrouping of finite levels
gives a homeomorphism with controlled growth in the norm. In particular the
unboundedness of nonempty clopen sets transfers to the reciprocal presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CompleteErdosBridge

open OpenProblems.Solutions.ErdosCoding OpenProblems.Solutions.ErdosLevels

/-- Rounding a positive denominator down to a power of two. -/
def dyadic : Rounding where
  index k := 2 ^ Nat.log 2 (k + 1) - 1
  factor := 2
  le k := by
    have := Nat.pow_log_le_self 2 (x := k + 1) (Nat.succ_ne_zero k)
    omega
  bound k := by
    have h := Nat.lt_pow_succ_log_self (by decide : 1 < 2) (k + 1)
    rw [pow_succ] at h
    omega

theorem weight_dyadic (n : ℕ) : weight (2 ^ n - 1) = (1 / 2 : ℝ) ^ n := by
  have h : 1 ≤ (2 : ℕ) ^ n := Nat.one_le_pow n 2 (by decide)
  rw [weight, Nat.cast_sub h, Nat.cast_one, sub_add_cancel, Nat.cast_pow, Nat.cast_ofNat,
    div_pow, one_pow]

private theorem dyadic_index (n : ℕ) : dyadic.index (2 ^ n - 1) = 2 ^ n - 1 := by
  have h : 1 ≤ (2 : ℕ) ^ n := Nat.one_le_pow n 2 (by decide)
  simp only [dyadic, Nat.sub_add_cancel h, Nat.log_pow (by decide : 1 < 2)]

/-- The retained positive reciprocal levels are precisely the dyadic ones. -/
theorem weight_mem_dyadicValues (k : ℕ) : weight k ∈ dyadicValues ↔ k ∈ range dyadic.index := by
  constructor
  · rintro (hz | ⟨n, hn⟩)
    · exact ((weight_pos k).ne' hz).elim
    · have h := weight_strictAnti.injective ((weight_dyadic n).trans hn)
      exact ⟨_, (dyadic_index n).trans h⟩
  · rintro ⟨i, rfl⟩
    exact Or.inr ⟨_, (weight_dyadic (Nat.log 2 (i + 1))).symm⟩

theorem retained_iff (x : CompleteErdos) :
    (∀ b, rows x b ≠ ∅ → b ∈ range dyadic.index) ↔ ∀ i, x.val i ∈ dyadicValues := by
  have he (b : ℕ) : rows x b ≠ ∅ ↔ (level x b).Nonempty := by
    rw [← Finset.card_pos, ← rows_card, Finset.card_pos, Finset.ne_empty_iff_nonempty]
  constructor
  · intro h i
    rcases x.property i with hz | ⟨k, hk⟩
    · exact Or.inl hz
    · rw [← hk]
      exact (weight_mem_dyadicValues k).mpr (h k ((he k).mpr
        ⟨i, (mem_level _ _ _).mpr hk.symm⟩))
  · intro h b hb
    obtain ⟨i, hi⟩ := (he b).mp hb
    rw [← weight_mem_dyadicValues, ← (mem_level _ _ _).mp hi]
    exact h i

/-- The retained subspace identifies isometrically with the dyadic presentation. -/
def retype : dyadic.Retained ≃ₜ CompleteErdosSpace where
  toFun x := ⟨x.val.val, (retained_iff _).mp x.property⟩
  invFun y := ⟨⟨y.val, fun i ↦ by
    rcases y.property i with hz | ⟨n, hn⟩
    · exact Or.inl hz
    · exact Or.inr ⟨_, (weight_dyadic n).trans hn⟩⟩, (retained_iff _).mpr y.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by apply Isometry.continuous; intro x y; rfl
  continuous_invFun := by apply Isometry.continuous; intro x y; rfl

end TopologyByExample.CompleteErdosBridge

namespace TopologyByExample.CompleteErdos

open CompleteErdosBridge

/-- A homeomorphism between the reciprocal and dyadic presentations of complete Erdős space. -/
def dyadicHomeomorph : CompleteErdos ≃ₜ CompleteErdosSpace :=
  dyadic.homeomorph.trans retype

/-- The map increases norms by a factor between one and two. -/
theorem norm_dyadicHomeomorph (x : CompleteErdos) :
    ‖x.val‖ ≤ ‖(dyadicHomeomorph x).val‖ ∧ ‖(dyadicHomeomorph x).val‖ ≤ 2 * ‖x.val‖ := by
  have h := dyadic.norm_bounds x
  rw [show dyadic.factor = 2 from rfl, Nat.cast_ofNat] at h
  exact h

@[simp] theorem dyadicHomeomorph_origin : dyadicHomeomorph origin = 0 := by
  apply Subtype.ext
  apply norm_le_zero_iff.mp
  have h := (norm_dyadicHomeomorph origin).2
  simpa only [show origin.val = 0 from rfl, norm_zero, mul_zero] using h

/-- Every nonempty clopen set in the reciprocal presentation has unbounded norm. -/
theorem exists_norm_gt_of_isClopen {U : Set CompleteErdos} (hU : IsClopen U)
    (hne : U.Nonempty) (R : ℝ) : ∃ x ∈ U, R < ‖x.val‖ := by
  have ho := hU.preimage dyadicHomeomorph.symm.continuous
  obtain ⟨y, hy, h⟩ := CompleteErdosSpace.exists_norm_gt_of_isClopen ho
    (hne.preimage dyadicHomeomorph.symm.surjective) (2 * R)
  refine ⟨dyadicHomeomorph.symm y, hy, ?_⟩
  have hb := (norm_dyadicHomeomorph (dyadicHomeomorph.symm y)).2
  rw [Homeomorph.apply_symm_apply] at hb
  change 2 * R < ‖y.val‖ at h
  linarith

end TopologyByExample.CompleteErdos
