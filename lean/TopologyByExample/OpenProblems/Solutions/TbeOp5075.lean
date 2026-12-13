/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
import TopologyByExample.Spaces.SorgenfreyLine

/-!
# TBE-OP-5075: a disconnected strongly 2-homogeneous `T₀` space with no group structure

We prove `HomeomorphismGroupsRowMUA3x062Strongly2HomogeneousAndNotAdmitsTopologicalH64B678`:
there exists a disconnected strongly 2-homogeneous `T₀` space admitting no topological group
structure.

Witness: the Sorgenfrey line `SorgenfreyLine`. It is first-countable, Hausdorff, and not
metrizable, so by Birkhoff-Kakutani it admits no topological group structure. The half-open
interval `[0, 1)` is a nontrivial proper clopen subset, so it is not connected. Translations
`x ↦ x + (b - a)` are homeomorphisms (since addition is continuous), making `SorgenfreyLine`
homogeneous; being zero-dimensional and Hausdorff, it is strongly 2-homogeneous by clopen swap.

Standard construction; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5075

private theorem not_preconnected : ¬PreconnectedSpace SorgenfreyLine := by
  intro h
  have hclop : IsClopen (Ico (0 : SorgenfreyLine) 1) := SorgenfreyLine.isClopen_Ico 0 1
  rcases isClopen_iff.1 hclop with h0 | h1
  · have hmem : (0 : SorgenfreyLine) ∈ Ico (0 : SorgenfreyLine) 1 := ⟨le_rfl, zero_lt_one⟩
    rw [h0] at hmem
    exact hmem
  · have hmem : (1 : SorgenfreyLine) ∈ Ico (0 : SorgenfreyLine) 1 := h1 ▸ mem_univ _
    exact (lt_irrefl (1 : SorgenfreyLine)) hmem.2

private theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace SorgenfreyLine :=
  stronglyTwoHomogeneousSpace_of_zeroDimensional_homogeneous fun a b ↦
    ⟨Homeomorph.addRight (b - a), by simp⟩

/-- Solution to TBE-OP-5075. -/
theorem proved : HomeomorphismGroupsRowMUA3x062Strongly2HomogeneousAndNotAdmitsTopologicalH64B678 :=
  ⟨SorgenfreyLine, inferInstance,
    not_admitsTopologicalGroupStructure_of_firstCountable_not_metrizable
      SorgenfreyLine.not_metrizableSpace,
    not_preconnected, stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5075
