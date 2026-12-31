/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Interval

/-!
# Concatenation of parameterized paths

These formulas use the whole unit interval as the domain of each half
and are convenient for varying endpoints within one collar.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X Y T : Type} [TopologicalSpace X] [TopologicalSpace T] [TopologicalSpace Y]

/-- Time on the first half. -/
def firstTime : C(I, I) := ⟨fun t ↦ clamp (2 * (t : ℝ)), by fun_prop⟩

/-- Time on the second half. -/
def secondTime : C(I, I) := ⟨fun t ↦ clamp (2 * (t : ℝ) - 1), by fun_prop⟩

theorem secondTime_zero {u : I} (h : (u : ℝ) ≤ 1 / 2) : secondTime u = 0 :=
  clamp_zero (by linarith)

theorem firstTime_one {u : I} (h : 1 / 2 ≤ (u : ℝ)) : firstTime u = 1 :=
  clamp_one (by linarith)

theorem firstTime_zero : firstTime 0 = 0 := clamp_zero (by norm_num)

theorem secondTime_one : secondTime 1 = 1 := clamp_one (by norm_num)

/-- Concatenate two families of paths. -/
def splice (A B : I × X → Y) (p : I × X) : Y :=
  if (p.1 : ℝ) ≤ 1 / 2 then A (firstTime p.1, p.2) else B (secondTime p.1, p.2)

theorem continuous_splice {A B : I × X → Y} (ha : Continuous A) (hb : Continuous B)
    (he : ∀ x, A (1, x) = B (0, x)) : Continuous (splice A B) := by
  refine Continuous.if_le (ha.comp ((firstTime.continuous.comp continuous_fst).prodMk
    continuous_snd)) (hb.comp ((secondTime.continuous.comp continuous_fst).prodMk
      continuous_snd)) (continuous_subtypeVal.comp continuous_fst) continuous_const ?_
  intro p hp
  rw [firstTime_one hp.ge, secondTime_zero hp.le, he]

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem splice_zero (A B : I × X → Y) (x : X) : splice A B (0, x) = A (0, x) := by
  have h : ((0 : I) : ℝ) ≤ 1 / 2 := by norm_num
  simp only [splice, ite_eq_left h, firstTime_zero]

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem splice_one (A B : I × X → Y) (x : X) : splice A B (1, x) = B (1, x) := by
  have h : ¬ ((1 : I) : ℝ) ≤ 1 / 2 := by norm_num
  simp only [splice, ite_eq_right h, secondTime_one]

/-- Continuity of concatenation with a second, passive parameter. -/
theorem continuous_splice_family {A B : T × I × X → Y}
    (ha : Continuous A) (hb : Continuous B) (he : ∀ t x, A (t, 1, x) = B (t, 0, x)) :
    Continuous fun p : T × I × X ↦ splice (fun q ↦ A (p.1, q)) (fun q ↦ B (p.1, q)) p.2 := by
  let a (q : I × T × X) := A (q.2.1, q.1, q.2.2)
  let b (q : I × T × X) := B (q.2.1, q.1, q.2.2)
  have ha' : Continuous a := ha.comp (by fun_prop)
  have hb' : Continuous b := hb.comp (by fun_prop)
  have hh := continuous_splice ha' hb' (fun p ↦ he p.1 p.2)
  exact hh.comp (show Continuous fun p : T × I × X ↦ (p.2.1, p.1, p.2.2) by fun_prop)

end TopologyByExample.FixedPointIndex
