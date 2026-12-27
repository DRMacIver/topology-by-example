/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Interpolate

/-!
# Meeting countably many width requirements

For each request we can choose a horizontal position arbitrarily near
the new ray, at arbitrarily small positive width. Strictly decreasing
distances make the positions distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

/-- Meet the nth requirement at one point different from a. -/
theorem realise (a : ℝ) (R : ℕ → ℝ → ℝ → Prop)
    (h : ∀ n, ∀ ε : ℝ, 0 < ε →
      ∃ x v, x ≠ a ∧ dist x a < ε ∧ 0 < v ∧ v ≤ ε ∧ R n x v) :
    ∃ w : Pin a, ∀ n, ∃ x, R n x (w.w x) := by
  have hstep (n : ℕ) (r : Ioi (0 : ℝ)) :
      ∃ x v, x ≠ a ∧ dist x a < min (Chart.weight n) r.val ∧ 0 < v ∧
        v ≤ min (Chart.weight n) r.val ∧ R n x v :=
    h n _ (lt_min (Chart.weight_pos n) r.property)
  choose X V hx hd hp hv he using hstep
  let d (n : ℕ) (r : Ioi (0 : ℝ)) : Ioi (0 : ℝ) :=
    ⟨dist (X n r) a, dist_pos.mpr (hx n r)⟩
  let r : ℕ → Ioi (0 : ℝ) := Nat.rec ⟨1, zero_lt_one⟩ d
  let x (n : ℕ) := X n (r n)
  let v (n : ℕ) := V n (r n)
  have hdist (n : ℕ) : dist (x n) a < min (Chart.weight n) (r n).val := hd n _
  have hm : StrictAnti fun n ↦ dist (x n) a := by
    apply strictAnti_nat_of_succ_lt
    intro n
    exact (lt_min_iff.mp (hdist (n + 1))).2
  have ht : Tendsto x atTop (𝓝 a) := by
    apply tendsto_iff_dist_tendsto_zero.mpr
    exact squeeze_zero (fun _ ↦ dist_nonneg)
      (fun n ↦ (lt_min_iff.mp (hdist n)).1.le) Chart.summable_weight.tendsto_atTop_zero
  have hi : Function.Injective x :=
    fun i j h ↦ hm.injective (congrArg (fun b ↦ dist b a) h)
  obtain ⟨w, hw⟩ := interpolate ht hi (fun n ↦ hx n _) v (fun n ↦ hp n _)
    (fun n ↦ (hv n _).trans (min_le_left _ _))
  refine ⟨w, fun n ↦ ⟨x n, ?_⟩⟩
  rw [hw]
  exact he n _

end TopologyByExample.NormalSurface
