/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.SingularFibers
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer073
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer075
public import TopologyByExample.Theorems.Consolidated.SingularFibers
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer024`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SingularFibers/Example.lean
section _Consolidated_001

/-!
# A compactum with a one-dimensional subspace and no one-dimensional subcompactum

Embed complete Erdős space as a Gδ graph. At countably many distinct heights,
choose closed sets disjoint from the graph whose union is dense on every vertical
line. Resolve these sets by oscillating into neighborhoods of a continuum taken
from a strongly infinite-dimensional remainder of the Hilbert cube.

The graph lifts unchanged. By contrast, every compact weakly infinite-dimensional
subspace of the resolution is totally disconnected. This gives negative answers
to Questions 19 (for weak infinite dimension and for property C) and 22 of
Fedorchuk, Chapter 58 of *Open Problems in Topology II*.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

open CoverTests Solutions.TbeOp1242

/-- A suitable fiber and curve exist in the Hilbert cube. -/
theorem oscillation_nonempty : Nonempty Oscillation := by
  have hn : ¬ IsWeaklyInfiniteDimensional Cube := fun hw ↦
    PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
      (weak_iff_weaklyInfiniteDimensionalSpace.mp hw)
  obtain ⟨S, hs, hbad, ht⟩ := exists_strong_remainder hn
  have : CompactSpace ↥S := isCompact_iff_compactSpace.mp hs.isCompact
  have hnt : ¬ IsTotallyDisconnected S := by
    intro htd
    have : TotallyDisconnectedSpace ↥S := totallyDisconnectedSpace_subtype_iff.mpr htd
    exact hbad (weak_of_coveringDimLe (coveringDimLe_of_coveringDimLe_shrink
      (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥S))))
  obtain ⟨A, hAS, hp, a, ha, b, hb, hab⟩ :
      ∃ A ⊆ S, IsPreconnected A ∧ ∃ a ∈ A, ∃ b ∈ A, a ≠ b := by
    by_contra! h
    exact hnt fun A hA hc x hx y hy ↦ h A hA hc x hx y hy
  have hsub := closure_minimal hAS hs
  obtain ⟨g, hg, hcl, hv⟩ :=
    exists_oscillation isClosed_closure.isCompact hp.closure (subset_closure ha) (subset_closure hb)
  obtain ⟨K, -, hK, haK, hbK, htail⟩ := exists_cluster_continuum hg hcl hv
  refine ⟨⟨closure A, g, hg, hcl, ?_, K, hK, fun h ↦ hab (h haK hbK), htail⟩⟩
  intro F hf hfc hfw
  simpa only [inter_eq_self_of_subset_right (hf.trans hsub)] using ht F hfc hfw

/-- The resolution has a one-dimensional subspace, although each of its compact
weakly infinite-dimensional subspaces is totally disconnected. -/
theorem example_exists : ExampleExists := by
  obtain ⟨C, _, hc, hm, ht, G, hG, hone, hd, hn⟩ := exists_graph
  obtain ⟨r, D, hr, hD, ha, hden⟩ := exists_heights hG hone
  obtain ⟨l, hl⟩ := levels_of_heights hr hD ha hden
  obtain ⟨o⟩ := oscillation_nonempty
  obtain ⟨f, hf⟩ := l.lift o hl
  have : CompactSpace ↥(l.resolution o) :=
    isCompact_iff_compactSpace.mp (l.closed_resolution o).isCompact
  refine ⟨↥(l.resolution o), inferInstance, inferInstance, inferInstance, ?_,
    fun _ hk hw ↦ Levels.totallyDisconnected_of_weak hk hw⟩
  exact ⟨range f, coveringDimLe_of_homeomorph hf.toHomeomorph hd,
    fun h ↦ hn (coveringDimLe_of_homeomorph hf.toHomeomorph.symm h)⟩

/-- TBE-OP-1176 has a negative answer. -/
theorem not_1176 :
    ¬ ContinuaAndDimension.CompactMetricOneDimSubsetImpliesCompactOneDimSubset :=
  not_1176_of_example example_exists

/-- TBE-OP-3346 has a negative answer. -/
theorem not_3346 :
    ¬ Opit2Ch57To70.FedorchukCompactHereditarilyNonWidIsStrongly :=
  not_3346_of_example example_exists

/-- TBE-OP-4021 has a negative answer. -/
theorem not_4021 :
    ¬ Opit2Ch57To70.FedorchukCompactHereditarilyNonCIsStrongly :=
  not_4021_of_example example_exists

end TopologyByExample.OpenProblems.SingularFibers

end

end _Consolidated_001
