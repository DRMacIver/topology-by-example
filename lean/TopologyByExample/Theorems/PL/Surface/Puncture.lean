/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Euler
public import TopologyByExample.Theorems.PL.Surface.Connected
public import TopologyByExample.Theorems.PL.Surface.LocalEuler

/-!
# A spherical surface punctured at a vertex

The surviving triangles shell a disk whose exposed boundary generates
the link. This follows from dual connectivity, the count of removed
faces and the shelling criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching Surface

namespace SphericalSurface

variable {V : Type*} [Finite V] [DecidableEq V] {K : PreAbstractSimplicialComplex V} {v : V}

/-- The deletion of a vertex in a spherical surface has a shelling. -/
theorem deletion_shelling (h : SphericalSurface K) (hv : {v} ∈ K) :
    Shelling (cells (deletion K v) 3) := by
  refine shelling_of_euler_one (triangles _) (h.thin.mono cells_deletion_subset)
    (h.deletion_dualConnected v) (h.deletion_boundary hv) ?_
  rw [EulerOne, h.spanned_deletion v]
  exact h.deletion_euler hv

/-- The deletion is a shelled disk with boundary the link. -/
theorem punctured_disk (h : SphericalSurface K) (hv : {v} ∈ K) :
    ∃ A : Finset (Finset V), Shelling A ∧ spanned A = deletion K v ∧
      spanned (rim A) = link K {v} :=
  ⟨_, h.deletion_shelling hv, h.spanned_deletion v, h.spanned_rim v⟩

end SphericalSurface

end TopologyByExample.PL
