/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Iterates
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Prescribing the exact time between iterates of a planar neighbourhood

Start with the finite union of images. Passing back to a common
open neighbourhood gives a simultaneous equation at each iterate,
regardless of whether that iterate returns to the original set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns

open OrbitTime

variable {X : Type} [MetricSpace X] {D : Set X} {f : X ≃ₜ X} {N m : ℕ}

/-- All first steps from a neighbourhood, including those whose targets
lie outside the set, can be measured by one continuous function. -/
theorem Sparse.time (h : Sparse f D N) (hd : IsCompact D) (hm : 3 * m ≤ N) :
    ∃ (U : Set X) (r : C(X, ℝ)), IsOpen U ∧ D ⊆ U ∧
      (∀ x, r x ∈ Icc (0 : ℝ) ↑(3 * m)) ∧
      ∀ x ∈ U, ∀ i : ℕ, i ≤ m → r ((f ^ i) x) = r x + i := by
  obtain ⟨V, r, hv, hV, hr, he⟩ := (h.leaves hm).time (compact_band f hd m).isClosed
  let U := ⋂ i ∈ Iio m, (f ^ i) ⁻¹' V
  have hu : IsOpen U := (finite_Iio m).isOpen_biInter fun i _ ↦ hv.preimage (f ^ i).continuous
  refine ⟨U, r, hu, ?_, hr, ?_⟩
  · intro x hx
    exact mem_iInter₂.mpr fun i hi ↦ hV (mem_iUnion₂.mpr ⟨i, hi, mem_image_of_mem _ hx⟩)
  intro x hx i hi
  induction i with
  | zero => simp
  | succ i ih =>
    have hx' : (f ^ i) x ∈ V := mem_iInter₂.mp hx i (show i ∈ Iio m from hi)
    rw [pow_succ', Homeomorph.mul_apply, he _ hx', ih (Nat.le_of_succ_le hi),
      Nat.cast_succ, add_assoc]

assert_standard_axioms Sparse.time

end TopologyByExample.FixedPointIndex.PlaneReturns
