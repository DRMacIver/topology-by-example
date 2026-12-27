/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.WordTurn
import Mathlib.Tactic.Module

/-!
# Orthogonal dilations on a tree of words

Modify a shift of the word coordinates at the edge from the root to the
corresponding one-letter word. The new involution compresses at the
root to 3/5 times the given involution on the coefficient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped InnerProductSpace

namespace TopologyByExample.Banach.WordShift

/-- The Hilbert sum of copies of the coefficient space indexed by words. -/
abbrev Space (A K : Type*) [NormedAddCommGroup K] := lp (fun _ : List A ↦ K) 2

variable {A K : Type*} [DecidableEq A] [NormedAddCommGroup K] [InnerProductSpace ℝ K]
  (i : A) (P : K ≃ₗᵢ[ℝ] K)

/-- The shifted vector with the two exceptional coordinates corrected. -/
def mix (x : Space A K) : Space A K :=
  shift i x + lp.single 2 [] ((3 / 5 : ℝ) • P (x []) - (1 / 5 : ℝ) • x [i]) +
    lp.single 2 [i] (-((1 / 5 : ℝ) • x []) - (3 / 5 : ℝ) • P (x [i]))

/-- New base coordinate. -/
theorem mix_nil (x : Space A K) :
    mix i P x [] = (3 / 5 : ℝ) • P (x []) + (4 / 5 : ℝ) • x [i] := by
  simp only [mix, lp.coeFn_add, Pi.add_apply, shift_apply, turn, lp.single_apply_self,
    lp.single_apply_ne _ _ _ (List.cons_ne_nil _ _).symm]
  module

/-- New one-letter coordinate. -/
theorem mix_singleton (x : Space A K) :
    mix i P x [i] = (4 / 5 : ℝ) • x [] - (3 / 5 : ℝ) • P (x [i]) := by
  simp only [mix, lp.coeFn_add, Pi.add_apply, shift_apply, turn_singleton, lp.single_apply_self,
    lp.single_apply_ne _ _ _ (List.cons_ne_nil _ _)]
  module

/-- Away from the two distinguished coordinates the operator is a shift. -/
theorem mix_other (x : Space A K) {l : List A} (h₀ : l ≠ []) (h₁ : l ≠ [i]) :
    mix i P x l = x (turn i l) := by
  simp only [mix, lp.coeFn_add, Pi.add_apply, shift_apply,
    lp.single_apply_ne _ _ _ h₀, lp.single_apply_ne _ _ _ h₁, add_zero]

/-- The modified shift is involutive. -/
theorem mix_mix (hP : Function.Involutive P) (x : Space A K) : mix i P (mix i P x) = x := by
  ext l
  by_cases h₀ : l = []
  · subst l
    simp only [mix_nil, mix_singleton, map_add, map_smul, hP (x [])]
    module
  by_cases h₁ : l = [i]
  · subst l
    simp only [mix_nil, mix_singleton, map_sub, map_smul, hP (x [i])]
    module
  have hl₀ : turn i l ≠ [] := fun h ↦ h₁ ((turn_turn i l).symm.trans (congrArg (turn i) h))
  have hl₁ : turn i l ≠ [i] := fun h ↦ h₀
    ((turn_turn i l).symm.trans ((congrArg (turn i) h).trans (turn_singleton i)))
  rw [mix_other _ _ _ h₀ h₁, mix_other _ _ _ hl₀ hl₁, turn_turn]

private theorem inner_shift (x y : Space A K) :
    ⟪shift i x, y⟫_ℝ = ⟪x, shift i y⟫_ℝ := by
  have h : shift i (shift i y) = y := by ext l; rw [shift_apply, shift_apply, turn_turn]
  simpa only [h] using (shift i).inner_map_map x (shift i y)

/-- Symmetry of the modified shift. -/
theorem inner_mix (hP : Function.Involutive P) (x y : Space A K) :
    ⟪mix i P x, y⟫_ℝ = ⟪x, mix i P y⟫_ℝ := by
  have he (a b : K) : ⟪P a, b⟫_ℝ = ⟪a, P b⟫_ℝ := by
    simpa only [hP b] using P.inner_map_map a (P b)
  simp only [mix, inner_add_left, inner_add_right, lp.inner_single_left, lp.inner_single_right,
    inner_shift, inner_sub_left, inner_sub_right, real_inner_smul_left, inner_smul_right,
    inner_neg_left, inner_neg_right, he]
  ring

/-- The orthogonal dilation at the chosen edge. -/
def operator (hP : Function.Involutive P) : Space A K ≃ₗᵢ[ℝ] Space A K where
  toFun := mix i P
  invFun := mix i P
  left_inv := mix_mix i P hP
  right_inv := mix_mix i P hP
  map_add' x y := by
    ext l
    by_cases h₀ : l = []
    · subst l
      simp only [lp.coeFn_add, Pi.add_apply, mix_nil, map_add]
      module
    by_cases h₁ : l = [i]
    · subst l
      simp only [lp.coeFn_add, Pi.add_apply, mix_singleton, map_add]
      module
    simp only [lp.coeFn_add, Pi.add_apply, mix_other i P _ h₀ h₁]
  map_smul' c x := by
    ext l
    by_cases h₀ : l = []
    · subst l
      simp only [lp.coeFn_smul, Pi.smul_apply, mix_nil, map_smul, RingHom.id_apply]
      module
    by_cases h₁ : l = [i]
    · subst l
      simp only [lp.coeFn_smul, Pi.smul_apply, mix_singleton, map_smul, RingHom.id_apply]
      module
    simp only [lp.coeFn_smul, Pi.smul_apply, mix_other i P _ h₀ h₁, RingHom.id_apply]
  norm_map' x := by
    change ‖mix i P x‖ = ‖x‖
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    simpa only [mix_mix i P hP, real_inner_self_eq_norm_sq] using inner_mix i P hP x (mix i P x)

end TopologyByExample.Banach.WordShift
