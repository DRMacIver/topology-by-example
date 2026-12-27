/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Low

/-!
# An intrinsic recognition test on a topological space

At a point consider the closures of components of the low-dimensional
part. Two such components are adjacent there if their closures have
another common point arbitrarily nearby. We will apply a test on this
relation to recognize the singleton branch points in a hyperspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {Z W : Type*} [TopologicalSpace Z] [TopologicalSpace W]
  {z : Z} {C D : Set Z}

/-- A component of the open low-dimensional part. -/
def Cell (C : Set Z) : Prop := ∃ x ∈ low Z, C = connectedComponentIn (low Z) x

/-- A component whose closure contains z. -/
def Incident (z : Z) (C : Set Z) : Prop := Cell C ∧ z ∈ closure C

/-- Nonisolation in the common part of two component closures. -/
def Adjacent (z : Z) (C D : Set Z) : Prop :=
  ∀ U, IsOpen U → z ∈ U → ∃ y ∈ U, y ≠ z ∧ y ∈ closure C ∧ y ∈ closure D

/-- An incident component whose incident neighbors are pairwise adjacent. -/
def Simplicial (z : Z) (C : Set Z) : Prop :=
  Incident z C ∧ ∀ D E, Incident z D → Incident z E → Adjacent z C D →
    Adjacent z C E → Adjacent z D E

/-- Two component closures cut out the point, and it admits a simplicial
incident component. -/
def Recognized (z : Z) : Prop :=
  (∃ C D, Incident z C ∧ Incident z D ∧ ∀ y, y ∈ closure C → y ∈ closure D → y = z) ∧
  ∃ C, Simplicial z C

/-- Passing to one image and then the inverse image recovers the original set. -/
theorem symm_image (e : Z ≃ₜ W) (C : Set Z) : e.symm '' (e '' C) = C := by
  rw [image_image]
  simp

/-- The inverse direction of the same identity. -/
theorem image_symm (e : Z ≃ₜ W) (D : Set W) : e '' (e.symm '' D) = D :=
  symm_image e.symm D

/-- Test incidence with the image of a closed set. -/
theorem in_image_closure (e : Z ≃ₜ W) : e z ∈ closure (e '' C) ↔ z ∈ closure C := by
  rw [← e.image_closure]
  exact e.injective.mem_set_image

private theorem image_low (e : Z ≃ₜ W) : e '' low Z = low W := by
  ext y
  refine ⟨?_, fun h ↦ ⟨e.symm y, map_low e.symm h, e.apply_symm_apply _⟩⟩
  rintro ⟨x, h, rfl⟩
  exact map_low e h

private theorem map_low_component (e : Z ≃ₜ W) (h : z ∈ low Z) :
    MapsTo e (connectedComponentIn (low Z) z) (connectedComponentIn (low W) (e z)) := by
  simpa only [image_low] using e.continuous.continuousOn.mapsTo_connectedComponentIn h

/-- Components of the low-dimensional part are preserved by homeomorphisms. -/
theorem Cell.map (h : Cell C) (e : Z ≃ₜ W) : Cell (e '' C) := by
  obtain ⟨x, hx, rfl⟩ := h
  refine ⟨e x, map_low e hx, Subset.antisymm (map_low_component e hx).image_subset ?_⟩
  intro y hy
  refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
  simpa only [e.symm_apply_apply] using map_low_component e.symm (map_low e hx) hy

/-- Incidence is preserved. -/
theorem Incident.map (h : Incident z C) (e : Z ≃ₜ W) : Incident (e z) (e '' C) :=
  ⟨h.1.map e, (in_image_closure e).mpr h.2⟩

/-- Adjacency is preserved. -/
theorem Adjacent.map (h : Adjacent z C D) (e : Z ≃ₜ W) :
    Adjacent (e z) (e '' C) (e '' D) := by
  intro U hu hz
  obtain ⟨y, hy, hn, hc, hd⟩ := h _ (hu.preimage e.continuous) hz
  exact ⟨e y, hy, e.injective.ne hn, (in_image_closure e).mpr hc,
    (in_image_closure e).mpr hd⟩

/-- Simpliciality is preserved. -/
theorem Simplicial.map (h : Simplicial z C) (e : Z ≃ₜ W) : Simplicial (e z) (e '' C) := by
  refine ⟨h.1.map e, ?_⟩
  intro D E hd he hd' he'
  have h₁ : Incident z (e.symm '' D) := by simpa using hd.map e.symm
  have h₂ : Incident z (e.symm '' E) := by simpa using he.map e.symm
  have h₃ : Adjacent z C (e.symm '' D) := by simpa [symm_image] using hd'.map e.symm
  have h₄ : Adjacent z C (e.symm '' E) := by simpa [symm_image] using he'.map e.symm
  simpa only [image_symm] using (h.2 _ _ h₁ h₂ h₃ h₄).map e

/-- The recognition test is topological. -/
theorem Recognized.map (h : Recognized z) (e : Z ≃ₜ W) : Recognized (e z) := by
  obtain ⟨⟨C, D, hc, hd, he⟩, E, hs⟩ := h
  refine ⟨⟨_, _, hc.map e, hd.map e, ?_⟩, _, hs.map e⟩
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  rw [in_image_closure, in_image_closure]
  exact fun hx hx' ↦ congrArg e (he x hx hx')

end TopologyByExample.DendriteC2
