/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Euler
public import TopologyByExample.Spaces.Octagon.Chart

/-!
# Cell dimensions, Euler characteristic and charts on finite powers

On a finite power we use the product cells. The cell dimension
at a tuple is the sum of the cell dimensions at its entries.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.FiveLetters

open CWComplexes CWOctagon

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Split a tuple into its head and tail. -/
def split (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] (n : ℕ) :
    (Fin (n + 1) → X) ≃ₜ X × (Fin n → X) :=
  Continuous.homeoOfEquivCompactToT2 (f := (Fin.consEquiv (fun _ : Fin (n + 1) ↦ X)).symm)
    ((continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ))

theorem power_paved {d : X → ℕ} (hd : Paved d) (n : ℕ) :
    Paved (fun y : Fin n → X ↦ ∑ i, d (y i)) := by
  induction n with
  | zero => simpa using (Paved.finite (X := Fin 0 → X))
  | succ n ih =>
    have he : (fun y : Fin (n + 1) → X ↦ ∑ i, d (y i)) =
        prodLevel d (fun y : Fin n → X ↦ ∑ i, d (y i)) ∘ split X n := by
      funext y
      exact Fin.sum_univ_succ _
    rw [he]
    exact (hd.prod ih).homeo (split X n).symm

theorem power_euler [CWComplexSpace X] {a : ℤ} (ha : HasEuler X a) (n : ℕ) :
    HasEuler (Fin n → X) (a ^ n) := by
  induction n with
  | zero =>
    rw [pow_zero]
    exact HasEulerOver.of_homeomorph (Homeomorph.homeomorphOfUnique _ _) euler_unit
  | succ n ih =>
    rw [pow_succ']
    exact HasEulerOver.of_homeomorph (split X n) (ha.prod ih)

theorem power_chart {k : ℕ} (hc : ∀ x : X, Chart k x) (n : ℕ) (y : Fin n → X) :
    Chart (n * k) y := by
  induction n with
  | zero =>
    rw [zero_mul]
    exact (LocalModels.self y).change (Homeomorph.homeomorphOfUnique _ _)
  | succ n ih =>
    rw [Nat.succ_mul, add_comm (n * k) k]
    exact LocalModels.At.pull (x := y) (f := split X n) (split X n).isOpenEmbedding
      (Chart.product (hc (y 0)) (ih (fun i ↦ y i.succ)))

end TopologyByExample.FiveLetters
