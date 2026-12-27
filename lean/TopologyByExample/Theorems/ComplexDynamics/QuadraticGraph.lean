/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPotential
public import TopologyByExample.Theorems.ResidualFibres

/-!
# The graph of the filled Julia sets

The continuous escape rate gives a closed graph for the family
of filled Julia sets. In particular, parameters retaining a fixed
initial point form a closed set and an empty interior is a Gδ
condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- Joint closedness of the bounded orbit condition. -/
theorem isClosed_graph_filledJuliaSet :
    IsClosed {p : ℂ × ℂ | p.2 ∈ filledJuliaSet p.1} := by
  simp only [mem_filledJuliaSet_iff_potential_eq_zero]
  exact isClosed_eq continuous_quadraticPotential continuous_const

/-- Parameters keeping a given initial point bounded form a closed set. -/
theorem isClosed_setOf_mem_filledJuliaSet (z : ℂ) :
    IsClosed {c : ℂ | z ∈ filledJuliaSet c} :=
  isClosed_graph_filledJuliaSet.preimage
    (show Continuous (fun c : ℂ ↦ (c, z)) from continuous_id.prodMk continuous_const)

/-- Empty interior of the filled Julia set is a Gδ condition on
the entire parameter plane. -/
theorem isGδ_empty_interior_filledJuliaSet :
    IsGδ {c : ℂ | interior (filledJuliaSet c) = ∅} :=
  isGδ_setOf_empty_interior isClosed_setOf_mem_filledJuliaSet

end TopologyByExample
