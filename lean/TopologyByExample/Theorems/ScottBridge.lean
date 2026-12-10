/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# The Scott topology of a poset as a Scott space of its specialisation order

The catalogue states the Scott topology of a poset as the predicate `IsScottTopology t`, while the
domain theory part of the library has the class `ScottTopologySpace` (the open sets are the
Scott-open sets of the specialisation preorder). For the Scott topology of a poset:

* `ScottBridge.specLE_iff_le`: the specialisation order is the given order;
* `ScottBridge.t0Space`: the topology is `T₀`;
* `ScottBridge.scottTopologySpace`: the space is a `ScottTopologySpace`.

These are routine facts, proved here directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.ScottBridge

open TopologyByExample TopologyByExample.OpenProblems SpmAndArxivSurveys

section Poset

variable {P : Type*} [PartialOrder P] [t : TopologicalSpace P]

/-- For the Scott topology of a poset, the specialisation order is the given order. -/
theorem specLE_iff_le (h : IsScottTopology t) {x y : P} : SpecLE x y ↔ x ≤ y := by
  constructor
  · intro hxy
    by_contra hn
    have hopen : IsOpen {z : P | ¬z ≤ y} := by
      refine (h _).2 ⟨fun a ha b hab hb ↦ ha (hab.trans hb), ?_⟩
      intro D _ _ s hs hsU
      by_contra hD
      refine hsU (hs.2 fun d hd ↦ ?_)
      by_contra hdy
      exact hD ⟨d, hd, hdy⟩
    exact specLE_iff_forall_isOpen.1 hxy _ hopen hn le_rfl
  · intro hxy
    exact specLE_iff_forall_isOpen.2 fun U hU hx ↦ ((h U).1 hU).1 x hx y hxy

/-- The Scott topology of a poset is `T₀`. -/
theorem t0Space (h : IsScottTopology t) : T0Space P :=
  ⟨fun x y hxy ↦ by
    rw [inseparable_iff_specializes_and] at hxy
    exact le_antisymm ((specLE_iff_le h).1 (specLE_iff_specializes.2 hxy.2))
      ((specLE_iff_le h).1 (specLE_iff_specializes.2 hxy.1))⟩

/-- For the Scott topology of a poset, `SpecLE`-directed sets are the directed sets. -/
theorem directedOn_specLE_iff (h : IsScottTopology t) {D : Set P} :
    DirectedOn SpecLE D ↔ DirectedOn (· ≤ ·) D := by
  simp only [DirectedOn, specLE_iff_le h]

/-- For the Scott topology of a poset, `SpecLE`-least upper bounds are least upper bounds. -/
theorem isSpecLUB_iff (h : IsScottTopology t) {D : Set P} {s : P} :
    IsSpecLUB D s ↔ IsLUB D s := by
  simp only [IsSpecLUB, specLE_iff_le h]
  exact Iff.rfl

/-- A poset with its Scott topology carries the Scott topology of its specialisation order. -/
theorem scottTopologySpace (h : IsScottTopology t) : ScottTopologySpace P where
  isOpen_iff_isScottOpenSpec U := by
    rw [h U, IsScottOpenSpec, isSaturated_iff_forall_specLE]
    simp only [directedOn_specLE_iff h, isSpecLUB_iff h, specLE_iff_le h]

end Poset

end TopologyByExample.OpenProblems.Solutions.ScottBridge
