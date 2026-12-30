/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Topologies from clopen traces of ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanTrace

/-- The points choose ultrafilters. The tests used for neighbourhoods
are stable under intersections and admit complements on the points. -/
structure System (A X : Type*) where
  /-- Ultrafilter at each point. -/
  p : X → Ultrafilter A
  /-- Sets used as tests. -/
  good : Set A → Prop
  /-- The full set is a test. -/
  full : good Set.univ
  /-- Tests are stable under intersections. -/
  inter : ∀ {U V}, good U → good V → good (U ∩ V)
  /-- Complementation need only hold on the chosen ultrafilters. -/
  compl : ∀ {U}, good U → ∃ V, good V ∧ ∀ x, V ∈ p x ↔ U ∉ p x

namespace System

variable {A X : Type*} (s : System A X)

/-- A copy of the index set with the trace topology. -/
structure Space (s : System A X) where
  /-- Original point. -/
  val : X

/-- The trace of an ambient set on the chosen points. -/
def trace (U : Set A) : Set s.Space := {x | U ∈ s.p x.val}

/-- Trace membership is a single ultrafilter test. -/
theorem mem_trace {x : s.Space} {U : Set A} : x ∈ s.trace U ↔ U ∈ s.p x.val :=
  Iff.rfl

/-- Inclusion of sets implies inclusion of traces. -/
theorem trace_mono {U V : Set A} (h : U ⊆ V) : s.trace U ⊆ s.trace V :=
  fun _ hx ↦ mem_of_superset hx h

/-- Every point passes the full test. -/
@[simp] theorem trace_univ : s.trace univ = univ :=
  eq_univ_of_forall fun _ ↦ univ_mem

/-- Binary intersections commute with traces. -/
theorem trace_inter (U V : Set A) : s.trace (U ∩ V) = s.trace U ∩ s.trace V :=
  Set.ext fun _ ↦ inter_mem_iff

instance : TopologicalSpace s.Space where
  IsOpen W := ∀ x ∈ W, ∃ U, s.good U ∧ x ∈ s.trace U ∧ s.trace U ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, s.full, univ_mem, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨U, hU, h, i⟩ := hu x hx.1
    obtain ⟨V, hV, k, j⟩ := hv x hx.2
    exact ⟨U ∩ V, s.inter hU hV, inter_mem h k,
      (s.trace_inter _ _).subset.trans (inter_subset_inter i j)⟩
  isOpen_sUnion _ ho x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, hU, h, i⟩ := ho _ hw x hm
    exact ⟨U, hU, h, i.trans (subset_sUnion_of_mem hw)⟩

/-- The traces of tests form a basis. -/
theorem isOpen_iff {W : Set s.Space} :
    IsOpen W ↔ ∀ x ∈ W, ∃ U, s.good U ∧ x ∈ s.trace U ∧ s.trace U ⊆ W := Iff.rfl

/-- A test gives an open set. -/
theorem isOpen_trace {U : Set A} (h : s.good U) : IsOpen (s.trace U) :=
  fun _ hx ↦ ⟨U, h, hx, Subset.rfl⟩

/-- Each basic open set has a basic open complement. -/
theorem isClopen_trace {U : Set A} (h : s.good U) : IsClopen (s.trace U) := by
  obtain ⟨V, hv, he⟩ := s.compl h
  have e : (s.trace U)ᶜ = s.trace V := Set.ext fun x ↦ (he x.val).symm
  exact ⟨isOpen_compl_iff.mp (e.symm ▸ s.isOpen_trace hv), s.isOpen_trace h⟩

instance : ZeroDimensionalSpace s.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun p V hp hv ↦ ?_
  obtain ⟨U, hu, hm, hs⟩ := s.isOpen_iff.mp hv p hp
  exact ⟨_, s.isClopen_trace hu, hm, hs⟩

/-- To compute closure it suffices to meet each basic neighbourhood. -/
theorem mem_closure_iff {x : s.Space} {W : Set s.Space} :
    x ∈ closure W ↔ ∀ U, s.good U → x ∈ s.trace U → (s.trace U ∩ W).Nonempty := by
  rw [_root_.mem_closure_iff]
  refine ⟨fun h _ hu ↦ h _ (s.isOpen_trace hu), fun h V hv hx ↦ ?_⟩
  obtain ⟨U, hu, hm, hs⟩ := s.isOpen_iff.mp hv x hx
  exact (h _ hu hm).mono (inter_subset_inter_left _ hs)

/-- It is enough to realize the closure of a union of tests by one test. -/
theorem extremallyDisconnected
    (h : ∀ B : Set (Set A), (∀ U ∈ B, s.good U) →
      ∃ V, s.good V ∧ closure (⋃ U ∈ B, s.trace U) = s.trace V) :
    ExtremallyDisconnected s.Space where
  open_closure W hw := by
    let B := {U | s.good U ∧ s.trace U ⊆ W}
    have e : W = ⋃ U ∈ B, s.trace U := by
      refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun _ hu ↦ hu.2)
      obtain ⟨U, hu, hm, hs⟩ := s.isOpen_iff.mp hw x hx
      exact mem_iUnion₂.mpr ⟨U, ⟨hu, hs⟩, hm⟩
    obtain ⟨V, hv, he⟩ := h B fun _ hu ↦ hu.1
    rw [e, he]
    exact s.isOpen_trace hv

end System

end TopologyByExample.BooleanTrace
