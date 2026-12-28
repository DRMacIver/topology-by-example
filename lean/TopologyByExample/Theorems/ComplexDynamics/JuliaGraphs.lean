/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticContinuity
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import TopologyByExample.Theorems.ConnectedRelations
import TopologyByExample.Theorems.FibreClosureGraph
import TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterBounds
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# The graphs of the Julia sets and the filled Julia sets

The graph of the Julia sets is a Gδ subset of the product and
projects openly onto the parameter plane. The filled graph is
closed and both its coordinate projections are proper.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Set Metric Topology TopologicalSpace

namespace TopologyByExample

/-- The total space of the quadratic Julia sets in parameter and
dynamical coordinates. -/
def quadraticJuliaGraph : Set (ℂ × ℂ) := {p | p.2 ∈ juliaSet p.1}

/-- Pairs of parameter and starting point giving a bounded orbit. -/
def quadraticFilledJuliaGraph : Set (ℂ × ℂ) := {p | p.2 ∈ filledJuliaSet p.1}

/-- The Julia graph lies in the filled graph. -/
theorem quadraticJuliaGraph_subset : quadraticJuliaGraph ⊆ quadraticFilledJuliaGraph :=
  fun p hp ↦ juliaSet_subset_filledJuliaSet p.1 hp

/-- The Julia graph is Gδ by lower semicontinuity and closed values. -/
theorem isGδ_quadraticJuliaGraph : IsGδ quadraticJuliaGraph :=
  isGδ_graph_of_open_hits (fun _ ↦ isOpen_setOf_juliaSet_inter_nonempty)
    (fun c ↦ (isCompact_juliaSet c).isClosed)

/-- The Julia graph is Polish in its subspace topology. -/
theorem polishSpace_quadraticJuliaGraph : PolishSpace quadraticJuliaGraph :=
  isGδ_quadraticJuliaGraph.polishSpace

/-- The parameter projection of the Julia graph is open. -/
theorem isOpenMap_fst_quadraticJuliaGraph :
    IsOpenMap (fun p : quadraticJuliaGraph ↦ p.val.1) := by
  intro V hv
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
  change IsOpen ((Prod.fst ∘ Subtype.val) '' (Subtype.val ⁻¹' U : Set quadraticJuliaGraph))
  rw [image_comp, Subtype.image_preimage_coe]
  exact isOpen_fst_image_of_open_hits (fun _ ↦ isOpen_setOf_juliaSet_inter_nonempty) hu

/-- Every parameter occurs on the Julia graph. -/
theorem surjective_fst_quadraticJuliaGraph :
    Function.Surjective (fun p : quadraticJuliaGraph ↦ p.val.1) := by
  intro c
  obtain ⟨z, hz⟩ := (nontrivial_juliaSet c).nonempty
  exact ⟨⟨(c, z), hz⟩, rfl⟩

/-- Every parameter occurs on the filled graph. -/
theorem surjective_fst_quadraticFilledJuliaGraph :
    Function.Surjective (fun p : quadraticFilledJuliaGraph ↦ p.val.1) := by
  intro c
  obtain ⟨z, hz⟩ := (nontrivial_filledJuliaSet c).nonempty
  exact ⟨⟨(c, z), hz⟩, rfl⟩

/-- The inverse image of a compact parameter set in the filled graph
is compact. -/
theorem isCompact_quadraticFilledJuliaGraph_inter_fst {K : Set ℂ} (hk : IsCompact K) :
    IsCompact (quadraticFilledJuliaGraph ∩ Prod.fst ⁻¹' K) := by
  obtain ⟨L, hl, hs⟩ := exists_compact_filledJuliaSet_bound _ hk
  exact (hk.prod hl).of_isClosed_subset
    (isClosed_graph_filledJuliaSet.inter (hk.isClosed.preimage continuous_fst))
    (fun p hp ↦ ⟨hp.2, hs p.1 hp.2 hp.1⟩)

/-- A compact bound on starting points also gives compactness. -/
theorem isCompact_quadraticFilledJuliaGraph_inter_snd {K : Set ℂ} (hk : IsCompact K) :
    IsCompact (quadraticFilledJuliaGraph ∩ Prod.snd ⁻¹' K) := by
  obtain ⟨R, hR⟩ := isBounded_iff_forall_norm_le.mp hk.isBounded
  refine ((isCompact_closedBall (0 : ℂ) (max 8 (2 * R ^ 2))).prod hk).of_isClosed_subset
    (isClosed_graph_filledJuliaSet.inter (hk.isClosed.preimage continuous_snd)) ?_
  intro p hp
  refine ⟨?_, hp.2⟩
  rw [mem_closedBall, dist_zero_right]
  exact (norm_parameter_le_of_mem_filledJuliaSet hp.1).trans
    (max_le_max le_rfl (by have := hR p.2 hp.2; gcongr))

/-- Properness of the parameter projection of the filled graph. -/
theorem isProperMap_fst_quadraticFilledJuliaGraph :
    IsProperMap (fun p : quadraticFilledJuliaGraph ↦ p.val.1) := by
  refine isProperMap_iff_isCompact_preimage.mpr ⟨continuous_subtypeVal.fst, fun {K} hk ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.isCompact_iff]
  change IsCompact (Subtype.val '' (Subtype.val ⁻¹' (Prod.fst ⁻¹' K) :
    Set quadraticFilledJuliaGraph))
  rw [Subtype.image_preimage_coe]
  exact isCompact_quadraticFilledJuliaGraph_inter_fst hk

/-- Properness of the projection to the dynamical coordinate. -/
theorem isProperMap_snd_quadraticFilledJuliaGraph :
    IsProperMap (fun p : quadraticFilledJuliaGraph ↦ p.val.2) := by
  refine isProperMap_iff_isCompact_preimage.mpr ⟨continuous_subtypeVal.snd, fun {K} hk ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.isCompact_iff]
  change IsCompact (Subtype.val '' (Subtype.val ⁻¹' (Prod.snd ⁻¹' K) :
    Set quadraticFilledJuliaGraph))
  rw [Subtype.image_preimage_coe]
  exact isCompact_quadraticFilledJuliaGraph_inter_snd hk

end TopologyByExample
