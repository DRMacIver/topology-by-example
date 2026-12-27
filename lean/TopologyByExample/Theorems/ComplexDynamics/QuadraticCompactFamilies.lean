/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactFibreRecovery
public import TopologyByExample.Theorems.ComplexDynamics.MarkedSemicontinuity
public import TopologyByExample.Theorems.ComplexDynamics.MarkedComparison
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticContinuity

/-!
# Two disjoint closed families of plane compacta

Take any compactum between a Julia set and its filled Julia set,
or between a marked boundary and its parameter set. These two
families are closed under Hausdorff limits, and disjoint. The
freedom to fill part of the interior allows for discontinuities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Allow any compact set between a Julia set and the corresponding filled Julia set. -/
noncomputable def quadraticJuliaFamily : Set (NonemptyCompacts ℂ) :=
  compactsBetween juliaSet filledJuliaSet univ

/-- Allow any compact set between a marked boundary and its parameter set. -/
noncomputable def markedMandelbrotFamily : Set (NonemptyCompacts ℂ) :=
  compactsBetween (fun z ↦ frontier (markedMandelbrotSet z)) markedMandelbrotSet univ

/-- The Julia constraints define a closed family even with a closed
restriction on the parameter. -/
theorem isClosed_compactsBetween_juliaSet (S : Set ℂ) (hs : IsClosed S) :
    IsClosed (compactsBetween juliaSet filledJuliaSet S) := by
  refine isClosed_compactsBetween (fun _ ↦ isOpen_setOf_juliaSet_inter_nonempty)
    isClosed_graph_filledJuliaSet ?_ hs
  intro L hl
  refine ⟨_, (isCompact_quadraticFilledJuliaGraph_inter_snd hl).image continuous_fst, ?_⟩
  rintro c ⟨z, hz, hL⟩
  exact ⟨(c, z), ⟨hz, hL⟩, rfl⟩

/-- The marked constraints define a closed family for every closed set of marks. -/
theorem isClosed_compactsBetween_markedMandelbrotSet (S : Set ℂ) (hs : IsClosed S) :
    IsClosed (compactsBetween (fun z ↦ frontier (markedMandelbrotSet z))
      markedMandelbrotSet S) := by
  refine isClosed_compactsBetween (fun _ ↦ isOpen_setOf_frontier_markedMandelbrotSet_inter_nonempty)
    (isClosed_graph_filledJuliaSet.preimage continuous_swap) ?_ hs
  intro L hl
  refine ⟨_, (isCompact_quadraticFilledJuliaGraph_inter_fst hl).image continuous_snd, ?_⟩
  rintro z ⟨c, hz, hL⟩
  exact ⟨(c, z), ⟨hz, hL⟩, rfl⟩

/-- Hausdorff limits of Julia sets still lie between a Julia set
and its filled Julia set. -/
theorem isClosed_quadraticJuliaFamily : IsClosed quadraticJuliaFamily :=
  isClosed_compactsBetween_juliaSet _ isClosed_univ

/-- Hausdorff limits of marked loci lie between a marked boundary and the locus. -/
theorem isClosed_markedMandelbrotFamily : IsClosed markedMandelbrotFamily :=
  isClosed_compactsBetween_markedMandelbrotSet _ isClosed_univ

/-- Even allowing partial filling, Julia sets and marked sets are disjoint
families of compacta. -/
theorem disjoint_quadraticJuliaFamily_markedMandelbrotFamily :
    Disjoint quadraticJuliaFamily markedMandelbrotFamily := by
  rw [disjoint_left]
  rintro K ⟨c, -, h, -⟩ ⟨z, -, -, hs⟩
  exact juliaSet_not_subset_markedMandelbrotSet c z (h.trans hs)

/-- The Julia sets themselves belong to the first family. -/
theorem quadraticJuliaCompact_mem_family (c : ℂ) :
    quadraticJuliaCompact c ∈ quadraticJuliaFamily :=
  ⟨c, mem_univ _, Subset.rfl, juliaSet_subset_filledJuliaSet c⟩

/-- So do their filled versions. -/
theorem quadraticFilledJuliaCompact_mem_family (c : ℂ) :
    quadraticFilledJuliaCompact c ∈ quadraticJuliaFamily :=
  ⟨c, mem_univ _, juliaSet_subset_filledJuliaSet c, Subset.rfl⟩

/-- The boundary of every marked set belongs to the second family. -/
theorem markedBoundaryCompact_mem_family (z : ℂ) :
    markedBoundaryCompact z ∈ markedMandelbrotFamily :=
  ⟨z, mem_univ _, Subset.rfl, (isClosed_markedMandelbrotSet z).frontier_subset⟩

/-- So does every marked set. -/
theorem markedMandelbrotCompact_mem_family (z : ℂ) :
    markedMandelbrotCompact z ∈ markedMandelbrotFamily :=
  ⟨z, mem_univ _, (isClosed_markedMandelbrotSet z).frontier_subset, Subset.rfl⟩

end TopologyByExample
