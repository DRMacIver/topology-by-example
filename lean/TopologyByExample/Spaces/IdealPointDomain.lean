/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointIdeal
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# The one-point extension of a discrete set by an ideal

The extra point has a base of complements of ideal members. All other
points are isolated. Membership of all singletons in the ideal gives
separation even when the ideal is improper.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type}

/-- The discrete set together with one extra point. -/
def Domain (_I : System D) : Type := Option D

variable (I : System D)

/-- The distinguished point. -/
def star : I.Domain := none

/-- The point indexed by an element of the discrete part. -/
def point (d : D) : I.Domain := some d

/-- A neighbourhood of the extra point omits at most an ideal member. -/
instance : TopologicalSpace I.Domain where
  IsOpen U := I.star ∈ U → I.Small {d | I.point d ∉ U}
  isOpen_univ := by simpa using fun (_ : I.star ∈ (univ : Set I.Domain)) ↦ I.empty
  isOpen_inter U V hU hV h :=
    I.mono (fun _ hn ↦ not_and_or.mp hn) (I.union (hU h.1) (hV h.2))
  isOpen_sUnion S hS h := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
    apply I.mono _ (hS U hu hx)
    exact fun _ hd hm ↦ hd (mem_sUnion.mpr ⟨U, hu, hm⟩)

/-- The ideal describes exactly the open sets containing the extra point. -/
theorem isOpen_iff {U : Set I.Domain} :
    IsOpen U ↔ (I.star ∈ U → I.Small {d | I.point d ∉ U}) :=
  Iff.rfl

/-- Points in the discrete part are isolated. -/
theorem isOpen_point (d : D) : IsOpen ({I.point d} : Set I.Domain) :=
  I.isOpen_iff.mpr fun h ↦ by cases (show none = some d from h)

instance : T1Space I.Domain where
  t1 x := by
    rw [← isOpen_compl_iff, I.isOpen_iff]
    intro h
    cases x with
    | none => exact (h rfl).elim
    | some d =>
      apply I.mono _ (I.single d)
      intro e he
      exact Option.some_injective _ (show some e = some d from not_not.mp he)

/-- Every open neighbourhood of the extra point is clopen. -/
theorem isClopen_of_star {U : Set I.Domain} (ho : IsOpen U) (hs : I.star ∈ U) :
    IsClopen U :=
  ⟨isOpen_compl_iff.mp (I.isOpen_iff.mpr fun h ↦ (h hs).elim), ho⟩

instance : ZeroDimensionalSpace I.Domain := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  intro x W hx hw
  cases x with
  | none => exact ⟨W, I.isClopen_of_star hw hx, hx, Subset.rfl⟩
  | some d =>
    exact ⟨_, ⟨isClosed_singleton, I.isOpen_point d⟩, rfl, singleton_subset_iff.mpr hx⟩

instance : T35Space I.Domain where

end System

end TopologyByExample.IdealPoint
