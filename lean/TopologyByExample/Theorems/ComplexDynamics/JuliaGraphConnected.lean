/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
public import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Theorems.ConnectedRelations
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Spaces.Mandelbrot.Connected

/-!
# Connectedness of both quadratic Julia graphs

The two graphs agree over the escaping parameters and at the
endpoint minus two. Lower semicontinuity on one graph and
properness on the other suffice to attach the part over the
escape locus to the connected part over the Mandelbrot set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Over any connected subset of the Mandelbrot set the graph of
the Julia sets is connected. -/
theorem isConnected_quadraticJuliaGraph_inter_fst {A : Set ℂ} (ha : IsConnected A)
    (hs : A ⊆ mandelbrotSet) :
    IsConnected (quadraticJuliaGraph ∩ Prod.fst ⁻¹' A) := by
  obtain ⟨c, hc⟩ := ha.nonempty
  obtain ⟨z, hz⟩ := (nontrivial_juliaSet c).nonempty
  exact ⟨⟨(c, z), hz, hc⟩, isPreconnected_graph_of_open_hits
    (fun _ ↦ isOpen_setOf_juliaSet_inter_nonempty) ha.isPreconnected
    (fun _ h ↦ isConnected_juliaSet_of_mem (hs h))⟩

/-- Connectedness of the Julia graph, including all the Cantor fibres
over the complement of the Mandelbrot set. -/
theorem isConnected_quadraticJuliaGraph : IsConnected quadraticJuliaGraph := by
  have ha := isConnected_quadraticJuliaGraph_inter_fst isConnected_mandelbrotSet Subset.rfl
  have hb := real_endpoints_mem_frontier_mandelbrotSet.1
  have hm := isCompact_mandelbrotSet.isClosed.frontier_subset hb
  rw [frontier_eq_closure_inter_closure] at hb
  refine ⟨ha.nonempty.mono inter_subset_left,
    isPreconnected_of_open_closed_extension (f := Prod.fst)
      (fun _ ↦ isOpen_fst_image_of_open_hits (fun _ ↦ isOpen_setOf_juliaSet_inter_nonempty))
      (fun _ h ↦ isClosed_fst_image_of_filledJuliaSet (isClosed_graph_filledJuliaSet.inter h)
        fun _ he ↦ he.1) quadraticJuliaGraph_subset ha.isPreconnected
      isConnected_compl_mandelbrotSet.isPreconnected hm hb.2 ?_⟩
  rintro ⟨c, z⟩ hz (hc | hc)
  · change z ∈ juliaSet c
    rw [juliaSet_eq_filledJuliaSet_of_notMem hc]
    exact hz
  · change c = -2 at hc
    subst c
    change z ∈ juliaSet (-2)
    rw [juliaSet_neg_two, ← filledJuliaSet_neg_two]
    exact hz

/-- Filling in the Julia sets preserves connectedness, since
every new point belongs to a connected fibre meeting the graph. -/
theorem isConnected_quadraticFilledJuliaGraph : IsConnected quadraticFilledJuliaGraph := by
  obtain ⟨p, hp⟩ := isConnected_quadraticJuliaGraph.nonempty
  refine ⟨⟨p, quadraticJuliaGraph_subset hp⟩, isPreconnected_of_forall p ?_⟩
  rintro ⟨c, z⟩ hz
  by_cases hc : c ∈ mandelbrotSet
  · obtain ⟨w, hw⟩ := (nontrivial_juliaSet c).nonempty
    let T := Prod.mk c '' filledJuliaSet c
    have ht : IsPreconnected T := (isConnected_filledJuliaSet_of_mem hc).isPreconnected.image
      _ (continuous_const.prodMk continuous_id).continuousOn
    have hs : T ⊆ quadraticFilledJuliaGraph := by
      rintro _ ⟨y, hy, rfl⟩
      exact hy
    exact ⟨_, union_subset quadraticJuliaGraph_subset hs, .inl hp, .inr ⟨z, hz, rfl⟩,
      isConnected_quadraticJuliaGraph.isPreconnected.union (c, w) hw
        ⟨w, juliaSet_subset_filledJuliaSet c hw, rfl⟩ ht⟩
  · refine ⟨_, quadraticJuliaGraph_subset, hp, ?_, isConnected_quadraticJuliaGraph.isPreconnected⟩
    change z ∈ juliaSet c
    rw [juliaSet_eq_filledJuliaSet_of_notMem hc]
    exact hz

/-- The set of escaping pairs is path connected. -/
theorem isPathConnected_compl_quadraticFilledJuliaGraph :
    IsPathConnected quadraticFilledJuliaGraphᶜ := by
  have ho : IsOpen quadraticFilledJuliaGraphᶜ := isClosed_graph_filledJuliaSet.isOpen_compl
  apply ho.isConnected_iff_isPathConnected.mp
  obtain ⟨w, hw⟩ := (isConnected_compl_filledJuliaSet 0).nonempty
  refine ⟨⟨(0, w), hw⟩, ?_⟩
  have hh : ∀ V, IsOpen V → IsOpen {c | ((filledJuliaSet c)ᶜ ∩ V).Nonempty} := by
    intro V hv
    apply isOpen_iff_mem_nhds.mpr
    rintro c ⟨z, hz, hzv⟩
    filter_upwards [(isClosed_setOf_mem_filledJuliaSet z).isOpen_compl.mem_nhds hz] with b hb
    exact ⟨z, hb, hzv⟩
  have h := isPreconnected_graph_of_open_hits hh isConnected_univ.isPreconnected
    (fun c _ ↦ isConnected_compl_filledJuliaSet c)
  rw [preimage_univ, inter_univ] at h
  exact h

end TopologyByExample
