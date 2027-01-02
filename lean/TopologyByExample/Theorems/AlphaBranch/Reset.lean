/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.RealLabels
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Borel bounds from finite entries in a power of a convergent sequence

Replacing infinity by zero is lower semicontinuous. A continuous
map to the power whose finite entries exceed every proposed
eventual bound therefore supplies an unbounded Borel image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

variable {X : Type*} [TopologicalSpace X]

/-- Keep all finite entries of a continuous map to a countable power
of a convergent sequence and reset infinity to zero. -/
theorem reset_unbounded {r : X → ℕ → OnePoint ℕ} (hr : Continuous r)
    (hu : ∀ g : ℕ → ℕ, ∃ x, ∀ m, ∃ n ≥ m, ∃ k ≥ g n, r x n = ↑k) :
    ∃ f : X → ℕ → ℕ, Measurable[borel X, borel _] f ∧ IsUnbounded (range f) := by
  let b (z : OnePoint ℕ) := z.elim 0 id
  have hb : LowerSemicontinuous b := by
    refine lowerSemicontinuous_iff_isOpen_preimage.mpr fun m ↦ ?_
    have he : b ⁻¹' Ioi m = ((↑) : ℕ → OnePoint ℕ) '' Ioi m := by
      ext z
      induction z using OnePoint.rec with
      | infty => simp [b]
      | coe n => simp [b]
    rw [he]
    exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)
  refine ⟨fun x n ↦ b (r x n), ?_, ?_⟩
  · let : MeasurableSpace X := borel X
    have : BorelSpace X := ⟨rfl⟩
    rw [← BorelSpace.measurable_eq (α := ℕ → ℕ)]
    exact Measurable.of_eval fun n ↦ (hb.comp ((continuous_apply n).comp hr)).measurable
  rintro ⟨g, hg⟩
  obtain ⟨x, hx⟩ := hu fun n ↦ g n + 1
  obtain ⟨m, hm⟩ := eventually_atTop.1 (hg _ (mem_range_self x))
  obtain ⟨n, hn, k, hk, he⟩ := hx m
  have h : b (r x n) ≤ g n := hm n hn
  rw [he] at h
  exact (Nat.not_succ_le_self _) (hk.trans h)

end TopologyByExample.Alpha.Branch
