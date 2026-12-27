/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.Theorems.Banach.Selection.Equations.Quotients
import TopologyByExample.Theorems.Banach.Sequence.Separable
import TopologyByExample.Theorems.Banach.Dimension

/-!
# A negative answer to the finite-codimension selection question

A compact metrizable domain and a Hilbert target suffice. Each
fiber is cut out by one continuous linear equation, which may be
zero. Every continuous selection has a zero by an odd-dimensional
quotient test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach
open TopologyByExample.Banach.EquationField
open scoped lp

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelections

/-- TBE-OP-1380 fails for kernels of codimension at most one. -/
theorem not_op1380 :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionFiniteCodimensionNonzero := by
  intro h
  have hi : ¬ FiniteDimensional ℝ ℓ²(ℕ, ℝ) := infiniteDimensional_lp
  have : TopologicalSpace.SeparableSpace ℓ²(ℕ, ℝ) := separableSpace_lp (by norm_num)
  obtain ⟨F, hf, he, hz⟩ := exists_kernel_obstruction_separable hi
  obtain ⟨g, hg, hm⟩ := h (Parameter Tests ℕ) ℓ²(ℕ, ℝ) inferInstance inferInstance
    inferInstance (infiniteDimensional_iff_outside_finset.mp hi) F
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hf) fun x ↦ by
      obtain ⟨L, hl⟩ := he x
      exact ⟨1, fun _ ↦ L, by rw [hl]; ext; simp⟩
  obtain ⟨x, hx⟩ := hz g hg fun x ↦ (hm x).1
  exact (hm x).2 hx

end TopologyByExample.OpenProblems.Solutions.MichaelSelections
