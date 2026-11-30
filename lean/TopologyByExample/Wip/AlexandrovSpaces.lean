/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Upper and lower set topologies of partial orders: general lemmas

Lemmas shared by the spaces whose topology is the upper set (or lower set) topology of a partial
order: the divisor topology, the Khalimsky line, the pseudocircle and the poset with two zeros.

* `TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic`: a space carrying a partial
  order in which every nonempty set has a minimal element, and in which every closed initial ray
  `Set.Iic a` is open, is scattered (the linear case is
  `TopologyByExample.scatteredSpace_of_isOpen_Iic`).
* `Topology.IsLowerSet.scatteredSpace`, `Topology.IsUpperSet.scatteredSpace`: its two instances,
  for the lower set topology of a well-founded partial order and for the upper set topology of a
  partial order with no infinite strictly increasing sequence.
* `Topology.IsUpperSet.t0Space`: the upper set topology of a partial order is T₀.
* `Topology.IsUpperSet.finite_of_isCompact`, `Topology.IsLowerSet.finite_of_isCompact`: if every
  point has a finite smallest neighbourhood, every compact set is finite.

## Tags

upper set topology, lower set topology, Alexandrov topology, scattered space

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space carrying a partial order in which every nonempty set has a minimal element, and in
which every closed initial ray `Iic a` is open, is scattered: a minimal element `a` of a nonempty
set is isolated in it, since `Iic a` meets the set in `a` alone. -/
theorem scatteredSpace_of_wellFoundedLT_of_isOpen_Iic [PartialOrder X] [WellFoundedLT X]
    (h : ∀ a : X, IsOpen (Iic a)) : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min s hs
  exact ⟨a, ha, Iic a, (h a).mem_nhds le_rfl, fun x hx ↦ eq_of_le_of_not_lt hx.1 (hmin x hx.2)⟩

end TopologyByExample

namespace Topology.IsLowerSet

variable {α : Type*} [TopologicalSpace α] [PartialOrder α] [Topology.IsLowerSet α]

/-- The lower set topology of a well-founded partial order is scattered: a minimal element of a
nonempty set is isolated in it. -/
theorem scatteredSpace [WellFoundedLT α] : TopologyByExample.ScatteredSpace α :=
  TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic fun a ↦
    isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic a)

/-- In the lower set topology, if every closed initial ray `Iic a` (the smallest neighbourhood of
`a`) is finite, then every compact set is finite: it is covered by finitely many of these rays. -/
theorem finite_of_isCompact (hfin : ∀ a : α, (Iic a).Finite) {s : Set α} (hs : IsCompact s) :
    s.Finite := by
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover (fun a : s ↦ Iic (a : α))
    (fun _ ↦ isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic _))
    (fun a ha ↦ mem_iUnion.2 ⟨⟨a, ha⟩, le_rfl⟩)
  exact (t.finite_toSet.biUnion fun i _ ↦ hfin i).subset fun x hx ↦ by simpa using ht hx

end Topology.IsLowerSet

namespace Topology.IsUpperSet

variable {α : Type*} [TopologicalSpace α] [PartialOrder α] [Topology.IsUpperSet α]

/-- The upper set topology of a partial order with no infinite strictly increasing sequence is
scattered: a maximal element of a nonempty set is isolated in it. This is the lower set case for
the reversed order. -/
theorem scatteredSpace [WellFoundedGT α] : TopologyByExample.ScatteredSpace α :=
  have : TopologyByExample.ScatteredSpace αᵒᵈ := Topology.IsLowerSet.scatteredSpace
  this

/-- The upper set topology of a partial order is T₀: the specialization order is the reversed
order, so inseparable points are equal. -/
instance (priority := 100) t0Space : T0Space α :=
  ⟨fun _ _ h ↦ le_antisymm (specializes_iff_le.1 h.specializes')
    (specializes_iff_le.1 h.specializes)⟩

/-- In the upper set topology, if every closed final ray `Ici a` (the smallest neighbourhood of
`a`) is finite, then every compact set is finite. -/
theorem finite_of_isCompact (hfin : ∀ a : α, (Ici a).Finite) {s : Set α} (hs : IsCompact s) :
    s.Finite :=
  Topology.IsLowerSet.finite_of_isCompact (α := αᵒᵈ) hfin hs

end Topology.IsUpperSet
