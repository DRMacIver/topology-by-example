/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Constructions
import Mathlib.Tactic.TypeStar

/-!
# Projections and replacement of coordinates

The projection of a product onto a family of its factors is open.
A point in such an image has a local section obtained by varying
only the specified coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ProductCoordinates

variable {J X : Type*}

/-- The projection to the specified coordinates. -/
def project (M : Set J) (x : J → X) : M → X := fun i ↦ x i

/-- Replace the specified coordinates of a point. -/
noncomputable def replace (M : Set J) (u : M → X) (x : J → X) (i : J) : X := by
  classical
  exact if h : i ∈ M then u ⟨i, h⟩ else x i

variable {M : Set J} {u : M → X} {x : J → X} {i : J}

theorem replace_of_mem (hi : i ∈ M) : replace M u x i = u ⟨i, hi⟩ := by
  simp [replace, hi]

theorem replace_of_notMem (hi : i ∉ M) : replace M u x i = x i := by
  simp [replace, hi]

/-- Replacement takes values in the prescribed fibre. -/
theorem project_replace (M : Set J) (u : M → X) (x : J → X) :
    project M (replace M u x) = u :=
  funext fun i ↦ replace_of_mem i.property

theorem replace_project (M : Set J) (x : J → X) : replace M (project M x) x = x := by
  funext i
  by_cases hi : i ∈ M
  · exact replace_of_mem hi
  exact replace_of_notMem hi

variable [TopologicalSpace X]

theorem continuous_project (M : Set J) : Continuous (project M (X := X)) :=
  continuous_pi fun i ↦ continuous_apply i.val

theorem continuous_replace (M : Set J) (u : M → X) : Continuous (replace M u) := by
  apply continuous_pi
  intro i
  by_cases hi : i ∈ M
  · simp only [replace_of_mem hi]
    exact continuous_const
  simp only [replace_of_notMem hi]
  exact continuous_apply i

theorem continuous_replace_left (M : Set J) (x : J → X) :
    Continuous fun u ↦ replace M u x := by
  apply continuous_pi
  intro i
  by_cases hi : i ∈ M
  · simp only [replace_of_mem hi]
    exact continuous_apply (⟨i, hi⟩ : M)
  simp only [replace_of_notMem hi]
  exact continuous_const

/-- Projection onto any family of coordinates is open. -/
theorem isOpenMap_project (M : Set J) : IsOpenMap (project M (X := X)) := by
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x, hx, rfl⟩
  have h : replace M (project M x) x ∈ U := by rwa [replace_project]
  apply Filter.mem_of_superset
    ((hu.preimage (continuous_replace_left M x)).mem_nhds h)
  exact fun u h ↦ ⟨_, h, project_replace _ _ _⟩

end TopologyByExample.ProductCoordinates
