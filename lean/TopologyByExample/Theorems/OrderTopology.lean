/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.Compact

/-!
# Linearly orderable spaces

A topological space `X` is *linearly orderable* if its topology is the order topology of some
linear order on `X`, and *completely linearly orderable* if that linear order can be taken to be
complete (every subset has a supremum and an infimum, so in particular there is a least and a
greatest element). We state these as `∃ o : LinearOrder X, letI := o; OrderTopology X` and
`∃ o : CompleteLinearOrder X, letI := o; OrderTopology X`.

## Main statements

* `TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder`: a completely linearly
  orderable space is linearly orderable.
* `TopologyByExample.compactSpace_of_exists_completeLinearOrder`: a completely linearly orderable
  space is compact.
* `TopologyByExample.t2Space_of_exists_linearOrder`: a linearly orderable space is Hausdorff.

## Tags

order topology, linearly ordered topological space, LOTS, compact, Hausdorff

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space whose topology is the order topology of a complete linear order has a linear order
whose order topology is its topology. -/
theorem exists_linearOrder_of_exists_completeLinearOrder
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    ∃ o : LinearOrder X, letI := o; OrderTopology X := by
  obtain ⟨o, h⟩ := h
  exact ⟨o.toLinearOrder, h⟩

/-- A space whose topology is the order topology of a complete linear order is compact. -/
theorem compactSpace_of_exists_completeLinearOrder
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) : CompactSpace X := by
  obtain ⟨o, h⟩ := h
  have : OrderTopology X := h
  exact compactSpace_of_completeLinearOrder

/-- A space whose topology is the order topology of a linear order is Hausdorff. -/
theorem t2Space_of_exists_linearOrder (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) :
    T2Space X := by
  obtain ⟨o, h⟩ := h
  have : OrderTopology X := h
  infer_instance

end TopologyByExample
