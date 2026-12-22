/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointCompactness
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.IsolatedUnit
import all TopologyByExample.Theorems.IsolatedUnit
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# A common specialization on the path component of an isolated point

Real functions on the closed points separate them. Pulled back along the
retraction, they are constant on the path component of an isolated point,
so all points in that component have the same closed specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IsolatedRetraction

variable {X : Type*} [TopologicalSpace X] [CozeroComplementedSpace X]

private theorem specializes_of_joined [WeaklyLocallyCompactSpace X]
    (r : ClosedPointRetraction X) {x y : X} (ho : IsOpen ({x} : Set X))
    (hy : Joined x y) : y ⤳ (r.r x).val := by
  have := r.t2
  have : T35Space (ClosedPointRetraction.Points X) :=
    @T35Space.mk _ _ inferInstance r.completelyRegular
  have he : r.r y = r.r x := by
    by_contra hne
    obtain ⟨f, hf, hsep⟩ := separatesPoints_continuous_of_t35Space hne
    exact hsep (CozeroIsolation.eq_of_joined ho hy
      ⟨f ∘ r.r, (show Continuous f from hf).comp r.continuous⟩)
  rw [← he]
  exact r.specializes y

variable [T0Space X] [LocallyRelativelyCompactSpace X] [CollectionwiseHausdorffSpace X]
  [HasIsolatedPoint X]

/-- When path components are open, the closed specialization of an isolated
point serves as a homotopy unit. -/
theorem hSpace (h : LocalHomotopy.OpenPathComponents X) : AdmitsHSpaceStructure X := by
  obtain ⟨r⟩ := ClosedPointRetraction.of_t0_collectionwiseHausdorff (X := X)
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have hp := IsolatedUnit.clopen_component h x
  exact IsolatedUnit.of_clopen hp
    ((r.specializes x).mem_closed hp.isClosed (mem_pathComponent_self x))
    fun _ hy ↦ specializes_of_joined r ho hy

/-- If every pair of points can be joined, the closed image of the
isolated point is a focal point. -/
theorem focal [PathPreconnectedSpace X] : HasFocalPoint X := by
  obtain ⟨r⟩ := ClosedPointRetraction.of_t0_collectionwiseHausdorff (X := X)
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact ⟨(r.r x).val, fun y ↦ specializes_of_joined r ho (PathPreconnectedSpace.joined x y)⟩

end TopologyByExample.IsolatedRetraction
