/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.CpInterpolation

/-!
# Finite interpolation with a uniform bound and prescribed coordinates

Move slightly towards the centre before interpolating, so the continuous
approximant remains strictly inside the given uniform ball. The prescribed
coordinates are fixed by using an interpolant supported off their closure.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpReal

/-- Continuous perturbations of radius strictly less than r fixing E are
pointwise dense in the closed box with the coordinates in closure E fixed. -/
public theorem approx {X : Type} [TopologicalSpace X] [T35Space X] (g : CpSpace X)
    (r : ℝ) (hr : 0 < r) (E : Set X) (z : X → ℝ) (hz : ∀ x, |z x - g.val x| ≤ r)
    (he : ∀ x ∈ closure E, z x = g.val x) (U : Set (X → ℝ)) (ho : IsOpen U) (hu : z ∈ U) :
    ∃ (f : CpSpace X) (s : ℝ), s < r ∧ (∀ x, |f.val x - g.val x| ≤ s) ∧
      (∀ x ∈ E, f.val x = g.val x) ∧ f.val ∈ U := by
  let p (t : ℝ) (x : X) := g.val x + t * (z x - g.val x)
  have hp : Continuous p :=
    continuous_pi fun _ ↦ continuous_const.add (continuous_id.mul continuous_const)
  have hp1 : p 1 = z := by ext x; simp [p]
  have h1 : (1 : ℝ) ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact right_mem_Icc.mpr zero_le_one
  obtain ⟨t, ht, ht0, ht1⟩ := mem_closure_iff.mp h1 _ (ho.preimage hp)
    (show p 1 ∈ U by rw [hp1]; exact hu)
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp ho (p t) ht
  obtain ⟨w, hw, hw0⟩ := PointwiseFunctionSpace.exists_interpolant_on
    (F.finite_toSet.sdiff (t := closure E)) (fun x ↦ z x - g.val x) (0 : ℝ)
    isClosed_closure.isOpen_compl (fun _ hx ↦ hx.2)
  let v (x : X) := max (-r) (min r (w.toFun x))
  have hv : Continuous v :=
    continuous_const.max (continuous_const.min w.toContinuousMap.continuous)
  have hv0 (x : X) (hx : x ∈ closure E) : v x = 0 := by
    simp only [v, hw0 x (not_not.mpr hx), min_eq_right hr.le, max_eq_right (neg_nonpos.mpr hr.le)]
  let f : CpSpace X := ⟨fun x ↦ g.val x + t * v x, g.property.add (continuous_const.mul hv)⟩
  refine ⟨f, t * r, mul_lt_of_lt_one_left hr ht1, fun x ↦ ?_, fun x hx ↦ ?_, hsub ?_⟩
  · change |g.val x + t * v x - g.val x| ≤ t * r
    rw [add_sub_cancel_left, abs_mul, abs_of_pos ht0]
    exact mul_le_mul_of_nonneg_left (abs_le.mpr ⟨le_max_left _ _,
      max_le (neg_le_self hr.le) (min_le_left _ _)⟩) ht0.le
  · simp [f, hv0 x (subset_closure hx)]
  · intro x hx
    have hvx : v x = z x - g.val x := by
      by_cases h : x ∈ closure E
      · rw [hv0 x h, he x h, sub_self]
      · obtain ⟨hl, hh⟩ := abs_le.mp (hz x)
        exact (congrArg (fun a ↦ max (-r) (min r a)) (hw x ⟨hx, h⟩)).trans
          (by rw [min_eq_right hh, max_eq_right hl])
    change g.val x + t * v x ∈ V x
    rw [hvx]
    exact (hV x hx).2

end TopologyByExample.OpenProblems.Resolved.CpReal
