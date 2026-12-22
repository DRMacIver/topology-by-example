/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.InductiveDimension.Functions

/-!
# Dimension of subspaces under countable dispersion

In a σ-compact metric space with countable dispersion set `D`, take balls with radii
avoiding the distances from the centre to points of `D`. These balls form a basis.
Their frontiers are totally disconnected and closed, hence σ-compact and zero-dimensional.
The resulting bound on small inductive dimension passes to every subspace, where second
countability allows us to deduce the bound on covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable (X : Type*) [MetricSpace X] [SigmaCompactSpace X] [HasCountableDispersionSet X]

/-- A σ-compact metric space with a countable dispersion set has small inductive
dimension at most one. -/
theorem smallInductiveDimensionLE_one_of_sigmaCompact_dispersion :
    HasSmallInductiveDimensionLE X 1 := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  let B : Set (Set X) := {U | IsOpen U ∧ frontier U ⊆ Dᶜ}
  have hb : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    intro x U hx ho
    obtain ⟨ε, he, hu⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hx)
    have hn : ¬Ioo 0 ε ⊆ (fun y ↦ dist y x) '' D :=
      fun h ↦ he.not_ge (Cardinal.Real.Ioo_countable_iff.mp ((hc.image _).mono h))
    obtain ⟨r, hr, hD⟩ := not_subset.mp hn
    refine ⟨ball x r, ⟨isOpen_ball, ?_⟩, mem_ball_self hr.1, (ball_subset_ball hr.2.le).trans hu⟩
    exact fun y hy hyD ↦ hD ⟨y, hyD, mem_sphere.mp (frontier_ball_subset_sphere hy)⟩
  refine .succ 1 B hb ?_
  rintro U ⟨_, hU⟩
  let : SigmaCompactSpace (frontier U) := isClosed_frontier.sigmaCompactSpace
  let : TotallyDisconnectedSpace (frontier U) :=
    totallyDisconnectedSpace_subtype_iff.mpr fun S hS ↦ hd S (hS.trans hU)
  let : PunctiformSpace (frontier U) := totallyDisconnected_punctiform
  exact sigmaCompact_regular_t1_punctiform_zeroDimensional

/-- Every subspace of a σ-compact metric space with a countable dispersion set
has covering dimension at most one. -/
theorem dimAtMostOne_subspace_of_sigmaCompact_dispersion (S : Set X) :
    DimAtMostOneSpace S := by
  let : HasSmallInductiveDimensionLE S 1 := IsInducing.subtypeVal.hasSmallInductiveDimensionLE
    (smallInductiveDimensionLE_one_of_sigmaCompact_dispersion X)
  exact dimAtMostOne_of_smallInductiveDimensionLE_one

end TopologyByExample.PolishSpaces
