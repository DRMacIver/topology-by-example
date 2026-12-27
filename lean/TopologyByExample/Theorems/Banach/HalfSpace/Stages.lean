/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.Blocks
public import TopologyByExample.Theorems.Banach.HalfSpace.Shears
import Mathlib.Tactic.Linarith

/-!
# Moving the parity split towards the end of a sequence

At stage zero split a sequence into even and odd entries, keep the
head fixed and turn the two remaining sequences. The endpoint agrees
with splitting after the first coordinate, with a sign change on the
second output. Iterating this construction gives paths agreeing at
successive endpoints. All stages have a common bound in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped ZeroAtInfty

namespace TopologyByExample.Banach.C0Blocks

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "F" => C₀(ℕ, E)

/-- Fix the first sequence and reverse the sign of the second one. -/
def sign : (F × F) ≃L[ℝ] F × F :=
  (ContinuousLinearEquiv.refl ℝ F).prodCongr (ContinuousLinearEquiv.neg ℝ)

/-- Changing sign on a factor preserves norms. -/
@[simp] theorem norm_sign (p : F × F) : ‖sign p‖ = ‖p‖ := by
  change max ‖p.1‖ ‖-p.2‖ = max ‖p.1‖ ‖p.2‖
  rw [norm_neg]

/-- The stage n path splits off the initial n terms before turning the tail. -/
def stage : ℕ → ℝ → F ≃L[ℝ] F × F
  | 0, t => ((parity.trans peel).trans ((ContinuousLinearEquiv.refl ℝ E).prodCongr
      (Shear.turn t))).trans peel.symm
  | n + 1, t => (split.trans ((ContinuousLinearEquiv.refl ℝ E).prodCongr
      ((stage n t).trans sign))).trans peel.symm

/-- At stage zero the parity split is followed by a turn on the two tails. -/
theorem peel_stage_zero (t : ℝ) (x : F) :
    peel (stage 0 t x) =
      ((peel (parity x)).1, Shear.turn t (peel (parity x)).2) := by
  rw [stage, ContinuousLinearEquiv.trans_apply, peel.apply_symm_apply]; rfl

/-- At each successive stage keep one more term and reverse the second output. -/
theorem peel_stage_succ (n : ℕ) (t : ℝ) (x : F) :
    peel (stage (n + 1) t x) = ((split x).1, sign (stage n t (split x).2)) := by
  rw [stage, ContinuousLinearEquiv.trans_apply, peel.apply_symm_apply]; rfl

/-- The initial map is the parity split. -/
theorem stage_zero_zero (x : F) : stage 0 0 x = parity x := by
  apply peel.injective
  rw [peel_stage_zero, Shear.turn_zero]

/-- Consecutive paths have matching endpoints. -/
theorem stage_end (n : ℕ) (x : F) : stage n 1 x = stage (n + 1) 0 x := by
  induction n generalizing x with
  | zero =>
    apply peel.injective
    rw [peel_stage_zero, peel_stage_succ, stage_zero_zero, peel_parity, Shear.turn_one]
    rfl
  | succ n ih =>
    apply peel.injective
    rw [peel_stage_succ, peel_stage_succ, ih]

/-- At each fixed input the path varies continuously. -/
theorem continuous_stage (n : ℕ) (x : F) : Continuous (fun t ↦ stage n t x) := by
  induction n generalizing x with
  | zero =>
    apply (peel (E := E)).toHomeomorph.isInducing.continuous_iff.mpr
    change Continuous fun t ↦ peel (stage 0 t x)
    simp only [peel_stage_zero]
    exact continuous_const.prodMk (Shear.continuous_turn continuous_id continuous_const)
  | succ n ih =>
    apply (peel (E := E)).toHomeomorph.isInducing.continuous_iff.mpr
    change Continuous fun t ↦ peel (stage (n + 1) t x)
    simp only [peel_stage_succ]
    exact continuous_const.prodMk (sign.continuous.comp (ih (split x).2))

omit [NormedSpace ℝ E] in
private theorem pair_bounds {G H : Type*} [NormedAddCommGroup G] [NormedAddCommGroup H]
    (a : E) {p : G} {q : H} (h : ‖q‖ ≤ 8 * ‖p‖) (h' : ‖p‖ ≤ 8 * ‖q‖) :
    ‖(a, q)‖ ≤ 8 * ‖(a, p)‖ ∧ ‖(a, p)‖ ≤ 8 * ‖(a, q)‖ := by
  have hv : (1 : ℝ) ≤ 8 := by norm_num
  exact ⟨max_le ((norm_fst_le (a, p)).trans (le_mul_of_one_le_left (norm_nonneg _) hv))
    (h.trans (mul_le_mul_of_nonneg_left (norm_snd_le (a, p)) (by positivity))),
    max_le ((norm_fst_le (a, q)).trans (le_mul_of_one_le_left (norm_nonneg _) hv))
      (h'.trans (mul_le_mul_of_nonneg_left (norm_snd_le (a, q)) (by positivity)))⟩

/-- All stages and inverses have a common norm bound, independently of the index. -/
theorem norm_stage (n : ℕ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (x : F) :
    ‖stage n t x‖ ≤ 8 * ‖x‖ ∧ ‖x‖ ≤ 8 * ‖stage n t x‖ := by
  induction n generalizing x with
  | zero =>
    let p := peel (parity x)
    have h := Shear.norm_turn_symm_le ht (Shear.turn t p.2)
    rw [ContinuousLinearEquiv.symm_apply_apply] at h
    rw [← norm_peel (stage 0 t x), peel_stage_zero,
      show ‖x‖ = ‖p‖ by rw [norm_peel, norm_parity]]
    exact pair_bounds p.1 (Shear.norm_turn_le ht p.2) h
  | succ n ih =>
    obtain ⟨hu, hl⟩ := ih (split x).2
    rw [← norm_peel (stage (n + 1) t x), peel_stage_succ, ← norm_split x]
    exact pair_bounds (split x).1 (by rw [norm_sign]; exact hu) (by rw [norm_sign]; exact hl)

/-- If the tail is uniformly small, the stage is close to inclusion in the first factor. -/
theorem dist_stage_inclusion_le (n : ℕ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (x : F)
    {r : ℝ} (hr : 0 ≤ r) (hx : ∀ i ≥ n, ‖x i‖ ≤ r) :
    dist (stage n t x) (x, 0) ≤ 9 * r := by
  induction n generalizing x with
  | zero =>
    have h := (BanachCK.C0.norm_le hr).mpr fun i ↦ hx i (Nat.zero_le i)
    refine (dist_le_norm_add_norm _ _).trans ?_
    rw [Prod.norm_def (x, (0 : F)), norm_zero, max_eq_left (norm_nonneg _)]
    linarith [(norm_stage 0 ht x).1]
  | succ n ih =>
    have he (p q : F × F) : dist p q = dist (peel p) (peel q) := by
      rw [dist_eq_norm, dist_eq_norm, ← map_sub, norm_peel]
    rw [he, peel_stage_succ]
    let y := (split x).2
    change dist ((split x).1, sign (stage n t y)) ((split x).1, y, (0 : F)) ≤ _
    rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg]
    change dist ((stage n t y).1, -(stage n t y).2) (y, (0 : F)) ≤ _
    rw [Prod.dist_eq, dist_zero_right, norm_neg]
    have h := ih y (fun i hi ↦ hx (i + 1) (Nat.succ_le_succ hi))
    rwa [Prod.dist_eq, dist_zero_right] at h

end TopologyByExample.Banach.C0Blocks
