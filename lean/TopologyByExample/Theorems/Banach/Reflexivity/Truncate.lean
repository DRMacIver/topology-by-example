/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Stable
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith

/-!
# Bounded translation kernel of a stable norm

A stable norm gives a bounded continuous translation kernel with
commuting iterated limits on arbitrary families. If one family tends to
infinity, both iterated limits are the truncation threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Banach.HasStableNorm

universe u

variable {I J : Type u} {E : Type u} [NormedAddCommGroup E]

/-- The bounded translation kernel of a norm. -/
noncomputable def kernel (x y : E) : ℝ := min ‖x + y‖ 1

/-- Symmetry of the translation kernel. -/
theorem kernel_comm (x y : E) : kernel x y = kernel y x := by simp only [kernel, add_comm x y]

/-- The kernel is bounded in absolute value by one. -/
theorem abs_kernel_le (x y : E) : |kernel x y| ≤ 1 := by
  unfold kernel
  rw [abs_of_nonneg (by positivity)]
  exact min_le_right _ _

private theorem upper (p : Ultrafilter I) (q : Ultrafilter J) {x : I → E} {y : J → E}
    {C D : ℝ} (hx : ∀ i, ‖x i‖ ≤ C) (hy : ∀ j, ‖y j‖ ≤ D) :
    limUnder p (fun i ↦ limUnder q fun j ↦ kernel (x i) (y j)) =
      min √(limUnder p fun i ↦ limUnder q fun j ↦ ‖x i + y j‖ ^ 2) 1 := by
  have ht (i : I) :
      limUnder q (fun j ↦ kernel (x i) (y j)) =
        min √(limUnder q fun j ↦ ‖x i + y j‖ ^ 2) 1 := by
    simpa only [kernel, Real.sqrt_sq (norm_nonneg _)] using
      ((tendsto_sq_add q (x i) hy).sqrt.min (tendsto_const_nhds (x := (1 : ℝ)))).limUnder_eq
  simp only [ht]
  exact ((tendsto_iterated p q hx hy).sqrt.min tendsto_const_nhds).limUnder_eq

private theorem kernel_of_le {x y : E} (h : ‖y‖ + 1 ≤ ‖x‖) : kernel x y = 1 := by
  refine min_eq_right ?_
  have ht := norm_le_norm_add_norm_sub' x (-y)
  rw [norm_neg, sub_neg_eq_add] at ht
  linarith

private theorem escape (p : Ultrafilter E) (hp : ∀ C : ℝ, ¬∀ᶠ x in p.toFilter, ‖x‖ ≤ C) (y : E) :
    limUnder p.toFilter (fun x ↦ kernel x y) = 1 := by
  apply Filter.Tendsto.limUnder_eq
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [Ultrafilter.eventually_not.mpr (hp (‖y‖ + 1))] with x hx
  exact (kernel_of_le (lt_of_not_ge hx).le).symm

private theorem flip_limit (q : Ultrafilter E) (x : E) :
    limUnder q.toFilter (fun y ↦ kernel x y) = limUnder q.toFilter (fun y ↦ kernel y x) :=
  congrArg (limUnder q.toFilter) (funext fun y ↦ kernel_comm x y)

private theorem flip_both (p q : Ultrafilter E) :
    limUnder p.toFilter (fun x ↦ limUnder q.toFilter fun y ↦ kernel x y) =
      limUnder p.toFilter (fun x ↦ limUnder q.toFilter fun y ↦ kernel y x) :=
  congrArg (limUnder p.toFilter) (funext (flip_limit q))

private theorem escape_left (p q : Ultrafilter E) (hp : ∀ C : ℝ, ¬∀ᶠ x in p.toFilter, ‖x‖ ≤ C) :
    limUnder p.toFilter (fun x ↦ limUnder q.toFilter fun y ↦ kernel x y) =
      limUnder q.toFilter (fun y ↦ limUnder p.toFilter fun x ↦ kernel x y) := by
  simp only [escape p hp]
  rw [tendsto_const_nhds.limUnder_eq]
  by_cases hq : ∃ C : ℝ, ∀ᶠ y in q.toFilter, ‖y‖ ≤ C
  · obtain ⟨C, hC⟩ := hq
    apply Filter.Tendsto.limUnder_eq
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Ultrafilter.eventually_not.mpr (hp (C + 1))] with x hx
    symm
    apply Filter.Tendsto.limUnder_eq
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hC] with y hy
    exact (kernel_of_le (by linarith : ‖y‖ + 1 ≤ ‖x‖)).symm
  · replace hq := not_exists.mp hq
    simp only [flip_limit q, escape q hq]
    exact tendsto_const_nhds.limUnder_eq

private theorem restrict_bounded (p : Ultrafilter E) {C : ℝ} (hp : ∀ᶠ x in p.toFilter, ‖x‖ ≤ C) :
    ∃ x : E → E, (∀ i, ‖x i‖ ≤ C) ∧ x =ᶠ[p.toFilter] id := by
  obtain ⟨z, hz⟩ := hp.exists
  refine ⟨fun i ↦ if ‖i‖ ≤ C then i else 0, ?_, ?_⟩
  · intro i
    dsimp
    split
    · assumption
    · simpa using (norm_nonneg z).trans hz
  · filter_upwards [hp] with i hi
    exact ite_eq_left hi

private theorem restrict_kernel (p q : Ultrafilter E) {x y : E → E}
    (hx : x =ᶠ[p.toFilter] id) (hy : y =ᶠ[q.toFilter] id) :
    limUnder p.toFilter (fun i ↦ limUnder q.toFilter fun j ↦ kernel (x i) (y j)) =
      limUnder p.toFilter (fun i ↦ limUnder q.toFilter fun j ↦ kernel i j) := by
  unfold limUnder
  apply congrArg lim
  apply Filter.map_congr
  filter_upwards [hx] with i hi
  apply congrArg lim
  apply Filter.map_congr
  filter_upwards [hy] with j hj
  exact congrArg₂ kernel hi hj

/-- Truncation gives commutation for arbitrary ultrafilters, without a
boundedness hypothesis. -/
theorem kernel_commute (h : HasStableNorm E) (p q : Ultrafilter E) :
    limUnder p.toFilter (fun x ↦ limUnder q.toFilter fun y ↦ kernel x y) =
      limUnder q.toFilter (fun y ↦ limUnder p.toFilter fun x ↦ kernel x y) := by
  by_cases hp : ∃ C : ℝ, ∀ᶠ x in p.toFilter, ‖x‖ ≤ C
  · by_cases hq : ∃ D : ℝ, ∀ᶠ y in q.toFilter, ‖y‖ ≤ D
    · obtain ⟨C, hC⟩ := hp
      obtain ⟨D, hD⟩ := hq
      obtain ⟨x, hx, hx'⟩ := restrict_bounded p hC
      obtain ⟨y, hy, hy'⟩ := restrict_bounded q hD
      rw [← restrict_kernel p q hx' hy', upper p q hx hy, h p q x y hx hy]
      rw [← flip_both q p, ← restrict_kernel q p hy' hx', upper q p hy hx]
      simp only [add_comm (x _) (y _)]
    · rw [flip_both p q, ← flip_both q p]
      exact (escape_left q p (not_exists.mp hq)).symm
  · exact escape_left p q (not_exists.mp hp)

end TopologyByExample.Banach.HasStableNorm
