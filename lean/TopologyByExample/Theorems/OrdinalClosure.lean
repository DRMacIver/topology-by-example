/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OnePointWithTop
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.Real.Cardinality

/-!
# Endpoints of complete orders

The least element obstructs a two-sided real chart. Adjoining a greatest
element to an ordinal space yields another ordinal space and preserves
the cardinality of the power set of the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Use the complete order on the double arrow also for the order topology. -/
theorem DoubleArrow.completeOrderWitness :
    ∃ o : CompleteLinearOrder DoubleArrow,
      @OrderTopology DoubleArrow _ o.toLinearOrder.toPartialOrder.toPreorder :=
  ⟨inferInstance, DoubleArrow.instOrderTopology⟩

/-- Use the complete lexicographic order also for the order topology. -/
theorem LexicographicSquare.completeOrderWitness :
    ∃ o : CompleteLinearOrder LexicographicSquare,
      @OrderTopology LexicographicSquare _ o.toLinearOrder.toPartialOrder.toPreorder :=
  ⟨ProdLex.instCompleteLinearOrder, LexicographicSquare.instOrderTopology⟩

variable {X : Type*} [TopologicalSpace X]

/-- An endpoint of a complete linear order cannot have a chart in the real line. -/
theorem completeLinearOrder_not_line
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    ¬LocalModels.Charts X ℝ := by
  obtain ⟨o, ho⟩ := h
  intro he
  obtain ⟨e, hx⟩ := he.out (⊥ : X)
  obtain ⟨a, b, hm, ht, hs⟩ := exists_Icc_mem_subset_of_mem_nhds
    (e.open_target.mem_nhds (e.map_source hx))
  have hab : a ≤ b := hm.1.trans hm.2
  obtain ⟨ha, hb⟩ := Icc_mem_nhds_iff.mp ht
  have hmin : ∀ t, e.symm (e ⊥) ≤ e.symm t := fun t ↦ by rw [e.left_inv hx]; exact bot_le
  rcases (e.continuousOn_symm.mono hs).strictMonoOn_of_injOn_Icc' hab (e.symm.injOn.mono hs)
    with h | h
  · exact (h (left_mem_Icc.mpr hab) hm ha).not_ge (hmin a)
  · exact (h hm (right_mem_Icc.mpr hab) hb).not_ge (hmin b)

/-- One-point compactification preserves the order topology of a well-order. -/
theorem OrdinalTopologySpace.onePoint (h : OrdinalTopologySpace X) :
    OrdinalTopologySpace (OnePoint X) := by
  obtain ⟨o, hw, ht⟩ := h.out
  obtain ⟨e, _, _⟩ := exists_onePoint_homeomorph_withTop_of_wellFoundedLT (W := X)
  exact (Homeomorph.ordinalTopology_iff e).mpr ⟨inferInstance, inferInstance, inferInstance⟩

omit [TopologicalSpace X] in
/-- Adjoining one point preserves the cardinality of the power set of the reals. -/
theorem onePoint_power_continuum (h : #X = 2 ^ 𝔠) : #(OnePoint X) = 2 ^ 𝔠 := by
  change #(Option X) = _
  rw [mk_option, h, add_eq_left (aleph0_le_continuum.trans (Cardinal.cantor _).le)
    (one_le_aleph0.trans (aleph0_le_continuum.trans (Cardinal.cantor _).le))]

end TopologyByExample
