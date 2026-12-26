/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin

/-!
# Heads, tails and parity in countable c₀ sums

Splitting off the first coordinate or separating even and odd
coordinates preserves the supremum norm. The two splittings are
compatible after interchanging the parity factors on the tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.Banach.C0Blocks

open BanachCK

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "F" => C₀(ℕ, E)

/-- Separate the zeroth coordinate and the tail. -/
def split : F ≃L[ℝ] E × F := C0.shiftEquiv.symm

/-- Separate the even and odd coordinates. -/
def parity : F ≃L[ℝ] F × F := C0.doubleEquiv.symm

/-- The first coordinate is the zeroth entry. -/
@[simp] theorem split_fst (x : F) : (split x).1 = x 0 := rfl

/-- The remaining entries are the tail of the original sequence. -/
@[simp] theorem split_snd (x : F) (n : ℕ) : (split x).2 n = x (n + 1) := rfl

/-- The first factor contains the even entries. -/
@[simp] theorem parity_fst (x : F) (n : ℕ) : (parity x).1 n = x (2 * n) := by
  change x (Equiv.natSumNatEquivNat (Sum.inl n)) = _
  rw [Equiv.natSumNatEquivNat_apply]; rfl

/-- The second factor contains the odd entries. -/
@[simp] theorem parity_snd (x : F) (n : ℕ) : (parity x).2 n = x (2 * n + 1) := by
  change x (Equiv.natSumNatEquivNat (Sum.inr n)) = _
  rw [Equiv.natSumNatEquivNat_apply]; rfl

/-- Separating the head from the tail preserves norms. -/
@[simp] theorem norm_split (x : F) : ‖split x‖ = ‖x‖ := by
  refine le_antisymm (max_le (C0.norm_apply_le x 0) ((C0.norm_le (norm_nonneg _)).mpr
    fun n ↦ (split_snd x n) ▸ C0.norm_apply_le x (n + 1)))
    ((C0.norm_le (norm_nonneg _)).mpr fun n ↦ ?_)
  cases n with
  | zero => exact norm_fst_le (split x)
  | succ n => exact (C0.norm_apply_le (split x).2 n).trans (norm_snd_le (split x))

/-- Separating even and odd entries preserves norms. -/
@[simp] theorem norm_parity (x : F) : ‖parity x‖ = ‖x‖ := by
  refine le_antisymm (max_le ((C0.norm_le (norm_nonneg _)).mpr fun n ↦ ?_)
    ((C0.norm_le (norm_nonneg _)).mpr fun n ↦ ?_))
    ((C0.norm_le (norm_nonneg _)).mpr fun n ↦ ?_)
  · rw [parity_fst]
    exact C0.norm_apply_le x _
  · rw [parity_snd]
    exact C0.norm_apply_le x _
  obtain ⟨i, rfl⟩ := Equiv.natSumNatEquivNat.surjective n
  rw [Equiv.natSumNatEquivNat_apply]
  cases i with
  | inl n =>
    change ‖x (2 * n)‖ ≤ _
    rw [← parity_fst]
    exact (C0.norm_apply_le _ _).trans (norm_fst_le _)
  | inr n =>
    change ‖x (2 * n + 1)‖ ≤ _
    rw [← parity_snd]
    exact (C0.norm_apply_le _ _).trans (norm_snd_le _)

/-- Separate the head of the first of two sequences. -/
def peel : (F × F) ≃L[ℝ] E × F × F :=
  (split.prodCongr (ContinuousLinearEquiv.refl ℝ F)).trans (ContinuousLinearEquiv.prodAssoc ℝ E F F)

/-- Peeling off one coordinate preserves the maximum of the norms. -/
@[simp] theorem norm_peel (p : F × F) : ‖peel p‖ = ‖p‖ := by
  change max ‖(split p.1).1‖ (max ‖(split p.1).2‖ ‖p.2‖) = max ‖p.1‖ ‖p.2‖
  rw [← max_assoc, ← Prod.norm_def, norm_split]

/-- Peeling off a coordinate from the even sequence switches the parity of the tail. -/
theorem peel_parity (x : F) :
    peel (parity x) = ((split x).1, (parity (split x).2).2, (parity (split x).2).1) := by
  change ((split (parity x).1).1, (split (parity x).1).2, (parity x).2) = _
  refine Prod.ext (by simp) (Prod.ext (ZeroAtInftyContinuousMap.ext fun n ↦ ?_)
    (ZeroAtInftyContinuousMap.ext fun n ↦ ?_))
  · simp only [split_snd, parity_fst, parity_snd]
    congr 1
  simp

end TopologyByExample.Banach.C0Blocks
