/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlatBundle.Paving
public import TopologyByExample.Theorems.FlatBundle.Euler

/-!
# Finite powers with permutation-invariant cell dimensions

Product cells have dimensions given by the sum of the dimensions at all
coordinates. This supplies a paving suited to permutation actions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWOctagon

open CWComplexes

variable {X : Type} [TopologicalSpace X]

private def separate (n : ℕ) : (Fin (n + 1) → X) ≃ₜ X × (Fin n → X) where
  toEquiv := (Fin.consEquiv fun _ : Fin (n + 1) ↦ X).symm
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
  continuous_invFun := by
    apply continuous_pi
    intro i
    cases i using Fin.cases with
    | zero => exact continuous_fst
    | succ i => exact (continuous_apply i).comp continuous_snd

/-- The dimension function on a finite power. -/
def powerLevel (d : X → ℕ) {n : ℕ} (y : Fin n → X) := ∑ i, d (y i)

/-- Finite powers carry a paving by products of cells. -/
theorem Paved.power {d : X → ℕ} (hd : Paved d) (n : ℕ) :
    Paved (powerLevel d (n := n)) := by
  induction n with
  | zero =>
    have h : powerLevel d (n := 0) = fun _ ↦ 0 := by ext; simp [powerLevel]
    rw [h]
    exact Paved.finite
  | succ n ih =>
    have h : powerLevel d (n := n + 1) = prodLevel d (powerLevel d) ∘ separate n := by
      funext y
      rw [powerLevel, Fin.sum_univ_succ]
      rfl
    rw [h]
    exact (hd.prod ih).homeomorph (separate n)

omit [TopologicalSpace X] in
/-- Permuting the factors preserves the cell dimensions. -/
theorem powerLevel_perm (d : X → ℕ) {n : ℕ} (σ : Equiv.Perm (Fin n)) (y : Fin n → X) :
    powerLevel d (y ∘ σ) = powerLevel d y :=
  Equiv.sum_comp σ (fun i ↦ d (y i))

/-- Euler characteristic of a finite power of a compact CW complex. -/
theorem powerEuler [CompactSpace X] [CWComplexSpace X] {a : ℤ}
    (ha : HasEuler X a) (n : ℕ) : HasEuler (Fin n → X) (a ^ n) := by
  induction n with
  | zero =>
    rw [pow_zero]
    have : RationallyAcyclicSpace (Fin 0 → X) := contractible_rationallyAcyclic
    exact HasEulerOver.of_acyclic
  | succ n ih =>
    rw [pow_succ']
    exact HasEulerOver.of_homeomorph (separate n) (ha.prod ih)

end TopologyByExample.CWOctagon
