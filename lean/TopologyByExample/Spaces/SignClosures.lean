/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteNonabelian
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Theorems.ClosureIntersections

/-!
# Common specializations in finite quotients

Every sign triple extends to one above a signed first axis. All
first axes have a common image in the antipodal quotient, as do
their products in the dihedral quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A point sharing a generalization with every point belongs to the
closure of every nonempty open set. -/
theorem SuperconnectedSpace.of_common_generalizations {X : Type*} [TopologicalSpace X]
    (p : X) (h : ∀ x, ∃ z, z ⤳ x ∧ z ⤳ p) : SuperconnectedSpace X := by
  constructor
  intro S _ _ ho
  refine ⟨p, fun U hu ↦ ?_⟩
  obtain ⟨hU, x, hx⟩ := ho U hu
  obtain ⟨z, hz, hp⟩ := h x
  exact closure_mono (singleton_subset_iff.mpr (hz.mem_open hU hx)) hp.mem_closure

namespace Pseudocircle

/-- The first lower point belongs to the closure of every nonempty open set. -/
theorem superconnected : SuperconnectedSpace Pseudocircle := by
  refine SuperconnectedSpace.of_common_generalizations a₀ fun x ↦ ?_
  simp only [Topology.IsUpperSet.specializes_iff_le]
  cases x
  · exact ⟨b₀, by decide⟩
  · exact ⟨b₀, by decide⟩
  · exact ⟨b₀, by decide⟩
  · exact ⟨b₁, by decide⟩

end Pseudocircle

namespace SignTriples

open Sign
open scoped SignTriples

private def axis : Sheet := ⟨(mark true, zero, zero), Or.inl (by decide)⟩

private theorem above (x : Sheet) :
    ∃ (g : Multiplicative (ZMod 2)) (z : Sheet), z ⤳ x ∧ z ⤳ (g • axis) := by
  simp only [Topology.IsUpperSet.specializes_iff_le]
  rcases x with ⟨⟨a, b, c⟩, h⟩
  cases a with
  | zero =>
    refine ⟨1, ⟨(mark true, b, c), Or.inl (show mark true ≠ zero by decide)⟩, ?_, ?_⟩
    · exact ⟨Or.inl rfl, le_rfl, le_rfl⟩
    rw [one_smul]
    exact ⟨le_rfl, Or.inl rfl, Or.inl rfl⟩
  | mark t =>
    cases t
    · exact ⟨Multiplicative.ofAdd (1 : ZMod 2), _, le_rfl,
        ⟨le_rfl, Or.inl rfl, Or.inl rfl⟩⟩
    exact ⟨1, _, le_rfl, by rw [one_smul]; exact ⟨le_rfl, Or.inl rfl, Or.inl rfl⟩⟩

/-- The antipodal quotient of the sign triples is superconnected. -/
theorem superconnected : SuperconnectedSpace Space := by
  refine SuperconnectedSpace.of_common_generalizations (project axis) fun x ↦ ?_
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨g, z, hy, ha⟩ := above y
  have he : project (g • axis) = project axis :=
    quotient_covering.apply_eq_iff_mem_orbit.mpr ⟨g, rfl⟩
  exact ⟨project z, hy.map quotient_covering.continuous, he ▸ ha.map quotient_covering.continuous⟩

end SignTriples

namespace SignSymmetries

open scoped SignTriples
open SignTriples (axis above)

/-- Three signed first axes determine just one orbit. -/
private theorem same_axis (a b c : Bit) :
    project ((a • axis, b • axis), c • axis) = project ((axis, axis), axis) := by
  refine covering.apply_eq_iff_mem_orbit.mpr ⟨⟨(a, b), c⟩, ?_⟩
  change act _ _ = _
  unfold act
  split <;> rfl

/-- The dihedral quotient of the product of three sign spaces is superconnected. -/
theorem superconnected : SuperconnectedSpace Space := by
  refine SuperconnectedSpace.of_common_generalizations (project ((axis, axis), axis)) fun x ↦ ?_
  obtain ⟨⟨⟨u, v⟩, w⟩, rfl⟩ := covering.surjective x
  obtain ⟨a, u', hu, ha⟩ := above u
  obtain ⟨b, v', hv, hb⟩ := above v
  obtain ⟨c, w', hw, hc⟩ := above w
  refine ⟨project ((u', v'), w'), ((hu.prod hv).prod hw).map covering.continuous, ?_⟩
  rw [← same_axis a b c]
  exact ((ha.prod hb).prod hc).map covering.continuous

end SignSymmetries

end TopologyByExample
