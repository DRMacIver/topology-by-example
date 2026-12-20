/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin024

/-!
# Symmetry of the countable metric hedgehog

The transposition of the first two coordinates preserves the hedgehog and exchanges two
endpoints. This argument also supplies the nonrigidity witnesses in `HedgehogSweep`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.Spaces.CountableMetricHedgehog

private noncomputable def flipSpines (x : E) : E :=
  x + lp.single 1 0 (x 1 - x 0) + lp.single 1 1 (x 0 - x 1)

private theorem flipSpines_apply (x : E) (n : ℕ) :
    flipSpines x n = x (Equiv.swap 0 1 n) := by
  unfold flipSpines
  rw [lp.coeFn_add, lp.coeFn_add, Pi.add_apply, Pi.add_apply, lp.coeFn_single, lp.coeFn_single]
  rcases n with _ | _ | k
  · simp only [Pi.single_eq_same, add_sub_cancel, ne_eq, zero_ne_one, not_false_eq_true,
      Pi.single_eq_of_ne, add_zero, Equiv.swap_apply_left]
  · simp only [Nat.reduceAdd, zero_add, ne_eq, one_ne_zero, not_false_eq_true, Pi.single_eq_of_ne,
      add_zero, Pi.single_eq_same, add_sub_cancel, Equiv.swap_apply_right]
  · simp only [ne_eq, Nat.add_eq_zero_iff, one_ne_zero, and_false, and_self, not_false_eq_true,
      Pi.single_eq_of_ne, add_zero, Nat.add_eq_right,
      Equiv.swap_apply_of_ne_of_ne (by omega : k + 2 ≠ 0) (by omega : k + 2 ≠ 1)]

/-- Swapping two spines gives a nonidentity self-homeomorphism. -/
public theorem not_rigid : ¬ RigidSpace Hedgehog := by
  intro hr
  have hc (n : ℕ) : Continuous (fun x : E ↦ x n) :=
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 n).continuous
  have hflip : Continuous flipSpines :=
    (continuous_id.add ((lp.isometry_single (p := 1) 0).continuous.comp
      ((hc 1).sub (hc 0)))).add
      ((lp.isometry_single (p := 1) 1).continuous.comp ((hc 0).sub (hc 1)))
  have hmem (x : Hedgehog) : flipSpines x.val ∈ carrier := by
    constructor
    · intro i
      rw [flipSpines_apply]
      exact x.property.1 _
    · intro i j hij
      rw [flipSpines_apply, flipSpines_apply]
      exact x.property.2 _ _ ((Equiv.swap 0 1).injective.ne hij)
  let f : Hedgehog → Hedgehog := fun x ↦ ⟨flipSpines x.val, hmem x⟩
  have hf : Continuous f := (hflip.comp continuous_subtypeVal).subtype_mk _
  have hi : Function.Involutive f := by
    intro x
    apply Subtype.ext
    apply lp.ext
    funext n
    change flipSpines (flipSpines x.val) n = x.val n
    rw [flipSpines_apply, flipSpines_apply, Equiv.swap_apply_self]
  let e : Hedgehog ≃ₜ Hedgehog := ⟨hi.toPerm f, hf, hf⟩
  let p : Hedgehog := ⟨lp.single 1 0 1, fun i ↦ by
    by_cases h : i = 0
    · subst i; simp only [lp.single_apply, Pi.single_eq_same, Set.mem_Icc, zero_le_one,
        Std.le_refl, and_self]
    · rw [lp.single_apply_ne 1 0 _ h]; exact ⟨le_rfl, zero_le_one⟩, fun i j hij ↦ by
    by_cases h : i = 0
    · exact Or.inr (lp.single_apply_ne _ _ _ (hij.symm.trans_eq h))
    · exact Or.inl (lp.single_apply_ne _ _ _ h)⟩
  have h := congrArg (fun g : Hedgehog ≃ₜ Hedgehog ↦ (g p).val 0) (RigidSpace.out e)
  change flipSpines p.val 0 = p.val 0 at h
  rw [flipSpines_apply] at h
  simp only [lp.single_apply, Equiv.swap_apply_left, ne_eq, one_ne_zero, not_false_eq_true,
      Pi.single_eq_of_ne, Pi.single_eq_same, zero_ne_one, p] at h

end TopologyByExample.Spaces.CountableMetricHedgehog
