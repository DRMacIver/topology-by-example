/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.SelfMaps
public import TopologyByExample.Theorems.AsphericalMaps.Lefschetz
public import TopologyByExample.Spaces.TrianglePair.Properties
import TopologyByExample.Theorems.CWFixedPoints.Local.IntervalIndex
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lefschetz numbers on the permuted power bundle

The self-maps have just three possible Lefschetz numbers. Identity,
projection onto a section and a constant map realize the three values.
All are positive, so the bundle has the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Lefschetz

attribute [local instance] compact cw PairedPlanes.compact PairedPlanes.cw

theorem numbers (f : C(Space, Space)) :
    number f = ((baseEuler ^ 18 : ℤ) : ℚ) ∨ number f = (baseEuler : ℚ) ∨ number f = 1 := by
  obtain ⟨m⟩ := PairedPlanes.nonempty
  exact number_of_factorization euler PairedPlanes.euler PairedPlanes.selfMap f projection
    (f.comp (diagonal m)) (selfMap m f)

/-- The complete set of Lefschetz numbers of continuous self-maps of
the total space. -/
theorem lefschetzNumbers : Set.range (number (X := Space)) =
    {((baseEuler ^ 18 : ℤ) : ℚ), (baseEuler : ℚ), 1} := by
  obtain ⟨m⟩ := PairedPlanes.nonempty
  apply Set.ext
  intro x
  simp only [Set.mem_range, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨f, rfl⟩
    exact numbers f
  rintro (rfl | rfl | rfl)
  · exact ⟨_, number_id_of_euler euler⟩
  · refine ⟨(diagonal m).comp projection, ?_⟩
    have h : projection.comp (diagonal m) = ContinuousMap.id _ :=
      ContinuousMap.ext (projection_diagonal m)
    rw [number_comp_comm, h]
    exact number_id_of_euler PairedPlanes.euler
  exact ⟨_, number_interval (ContinuousMap.const Space 0) (ContinuousMap.const _ (diagonal m m))⟩

/-- The Lefschetz number of every self-map is positive. -/
theorem positive (f : C(Space, Space)) : 0 < number f := by
  have h : 0 < baseEuler := by unfold baseEuler; omega
  rcases numbers f with hf | hf | hf <;> rw [hf] <;> positivity

assert_standard_axioms lefschetzNumbers
assert_standard_axioms positive

end TopologyByExample.TriangleGroups.PermutedPower
