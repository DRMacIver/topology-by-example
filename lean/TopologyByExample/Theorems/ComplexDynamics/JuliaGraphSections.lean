/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticRightFixedPoint
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
public import TopologyByExample.Theorems.GraphSections
public import Mathlib.Topology.ContinuousMap.Basic
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTraps

/-!
# Sections over arbitrary subsets of the connectedness locus

The right fixed point gives a common section for both Julia
graphs over every subspace of the Mandelbrot set. Thus each such
subspace is a retract of the corresponding graphs. The critical
point provides another section in the filled case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {A : Set ℂ}

/-- The right fixed point is a continuous function on the
connectedness locus, in the original complex coordinates. -/
theorem exists_continuous_rightFixedPoint :
    ∃ s : ℂ → ℂ, ContinuousOn s mandelbrotSet ∧ ∀ c ∈ mandelbrotSet,
      s c ∈ juliaSet c ∧ quadraticMap c (s c) = s c ∧ 1 / 2 ≤ (s c).re := by
  classical
  let s (c : ℂ) := if h : c ∈ mandelbrotSet then (rightFixedPointHomeomorph ⟨c, h⟩).val else 0
  refine ⟨s, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    exact (continuous_subtypeVal.comp rightFixedPointHomeomorph.continuous).congr
      fun c ↦ by simp [Set.domRestrict, s, c.property]
  · intro c hc
    unfold s
    rw [dite_eq_left hc]
    exact ⟨rightFixedPoint_mem_juliaSet ⟨c, hc⟩, quadraticMap_rightFixedPoint ⟨c, hc⟩,
      (rightFixedPointHomeomorph ⟨c, hc⟩).property.2⟩

/-- Over any subset of the Mandelbrot set, projection from a graph
containing the Julia sets has a continuous section consisting entirely
of fixed points. -/
theorem exists_juliaGraph_section {R : Set (ℂ × ℂ)} (hr : quadraticJuliaGraph ⊆ R)
    (ha : A ⊆ mandelbrotSet) :
    ∃ (i : C(A, ↥(R ∩ Prod.fst ⁻¹' A))) (r : C(↥(R ∩ Prod.fst ⁻¹' A), A)),
      LeftInverse r i ∧ (∀ p, (r p).val = p.val.1) ∧
        ∀ b, (i b).val.1 = b.val ∧ quadraticMap b.val (i b).val.2 = (i b).val.2 := by
  obtain ⟨s, hs, ht⟩ := exists_continuous_rightFixedPoint
  have hc : Continuous (fun b : A ↦ s b.val) := hs.comp_continuous continuous_subtypeVal
    (fun b ↦ ha b.property)
  let i (b : A) : ↥(R ∩ Prod.fst ⁻¹' A) :=
    ⟨(b.val, s b.val), hr (show (b.val, s b.val) ∈ quadraticJuliaGraph from
      (ht _ (ha b.property)).1), b.property⟩
  let r (p : ↥(R ∩ Prod.fst ⁻¹' A)) : A := ⟨p.val.1, p.property.2⟩
  exact ⟨⟨i, (continuous_subtypeVal.prodMk hc).subtype_mk _⟩,
    ⟨r, continuous_subtypeVal.fst.subtype_mk _⟩, fun _ ↦ rfl, fun _ ↦ rfl,
    fun b ↦ ⟨rfl, (ht _ (ha b.property)).2.1⟩⟩

/-- The filled Julia graph over every connected subset of the
connectedness locus is connected. -/
theorem isConnected_quadraticFilledJuliaGraph_inter_fst (ha : IsConnected A)
    (hs : A ⊆ mandelbrotSet) :
    IsConnected (quadraticFilledJuliaGraph ∩ Prod.fst ⁻¹' A) :=
  isConnected_graph_of_section (F := filledJuliaSet) (s := fun _ ↦ 0) ha continuousOn_const
    (fun _ h ↦ hs h) (fun _ h ↦ (isConnected_filledJuliaSet_of_mem (hs h)).isPreconnected)

/-- The Julia graph is path connected over a path connected
parameter set with path connected Julia sets. -/
theorem isPathConnected_quadraticJuliaGraph_inter_fst (ha : IsPathConnected A)
    (hs : A ⊆ mandelbrotSet) (hf : ∀ c ∈ A, IsPathConnected (juliaSet c)) :
    IsPathConnected (quadraticJuliaGraph ∩ Prod.fst ⁻¹' A) := by
  obtain ⟨s, h, hm⟩ := exists_continuous_rightFixedPoint
  exact isPathConnected_graph_of_section ha (h.mono hs) (fun _ hc ↦ (hm _ (hs hc)).1) hf

/-- The filled analogue uses the constant critical section. -/
theorem isPathConnected_quadraticFilledJuliaGraph_inter_fst (ha : IsPathConnected A)
    (hs : A ⊆ mandelbrotSet) (hf : ∀ c ∈ A, IsPathConnected (filledJuliaSet c)) :
    IsPathConnected (quadraticFilledJuliaGraph ∩ Prod.fst ⁻¹' A) :=
  isPathConnected_graph_of_section (s := fun _ ↦ 0) ha continuousOn_const (fun _ h ↦ hs h) hf

end TopologyByExample
