/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Peel
public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import Mathlib.Tactic.Linarith

/-!
# Separating the transverse coordinates

Peel one real coordinate at a time. The product of the separated
scalar factors is a contraction of norm at most one half in the
maximum norm, irrespective of their signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

open Sweep

/-- A transverse contraction, allowing arbitrary signs. -/
def Contracts {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (T : F →ₗ[ℝ] F) : Prop := ∀ w, ‖T w‖ ≤ ‖w‖ / 2

theorem half_regular {a : ℝ} (ha : a = 1 / 2 ∨ a = -(1 / 2)) :
    Regular (scalar a) :=
  scalar_regular (by rcases ha with rfl | rfl <;> norm_num)
    (by rcases ha with rfl | rfl <;> norm_num)

theorem half_contracts {a : ℝ} (ha : a = 1 / 2 ∨ a = -(1 / 2)) :
    Contracts (scalar a) := by
  intro x
  rw [scalar_apply, norm_mul, Real.norm_eq_abs a]
  rcases ha with rfl | rfl <;> norm_num <;> linarith

private theorem add_scalar {n : ℕ} {T : V n →ₗ[ℝ] V n} (ht : Contracts T)
    {a : ℝ} (ha : a = 1 / 2 ∨ a = -(1 / 2)) :
    Contracts (recoordinate (heightEquiv n).symm.toLinearEquiv (T.prodMap (scalar a))) := by
  intro w
  change ‖(heightEquiv n).symm ((T.prodMap (scalar a)) (heightEquiv n w))‖ ≤ ‖w‖ / 2
  rw [LinearIsometryEquiv.norm_map, LinearMap.prodMap_apply, Prod.norm_def]
  have h := (heightEquiv n).norm_map w
  rw [Prod.norm_def] at h
  apply max_le
  · exact (ht _).trans (div_le_div_of_nonneg_right
      ((le_max_left _ _).trans_eq h) (by norm_num))
  exact (half_contracts ha _).trans (div_le_div_of_nonneg_right
    ((le_max_right _ _).trans_eq h) (by norm_num))

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D] [Nontrivial D]

/-- A prescribed nonempty block may be retained while reducing all
remaining coordinates to a contraction. -/
theorem Regular.peel_tail {n : ℕ} {A : D × V n →ₗ[ℝ] D × V n} (h : Regular A) :
    ∃ (B : D →ₗ[ℝ] D) (T : V n →ₗ[ℝ] V n), Regular B ∧ Regular T ∧
      Contracts T ∧ Connects A (B.prodMap T) := by
  induction n with
  | zero =>
    let e := LinearEquiv.prodUnique (R := ℝ) (M := D) (M₂ := V 0)
    have ht : Regular (0 : V 0 →ₗ[ℝ] V 0) :=
      ⟨fun _ _ ↦ Subsingleton.elim _ _, fun _ _ ↦ Subsingleton.elim _ _⟩
    refine ⟨_, _, h.change e, ht, ?_, ?_⟩
    · intro w
      rw [LinearMap.zero_apply, norm_zero]
      positivity
    · have he : (recoordinate e A).prodMap (0 : V 0 →ₗ[ℝ] V 0) = A := by
        apply LinearMap.ext
        intro x
        apply Prod.ext
        · rw [LinearMap.prodMap_apply, recoordinate_apply]
          change e (A (e.symm (e x))) = _
          rw [e.symm_apply_apply]
          rfl
        · exact Subsingleton.elim _ _
      rw [he]
      exact h.stay
  | succ n ih =>
    let j := (heightEquiv n).toLinearEquiv
    let e := ((LinearEquiv.refl ℝ D).prodCongr j).trans
      (LinearEquiv.prodAssoc ℝ D (V n) ℝ).symm
    obtain ⟨P, a, hp, ha, hs⟩ := (h.change e).peel
    obtain ⟨B, T, hb, ht, ht', hs'⟩ := ih hp
    have hT := (ht.prod (half_regular ha)).change j.symm
    refine ⟨B, _, hb, hT, add_scalar ht' ha, ?_⟩
    have h' := (hs.trans (hs'.prod_left (half_regular ha))).change e.symm
    rw [recoordinate_back] at h'
    exact h'

end TopologyByExample.FixedPointIndex.Cancellation
