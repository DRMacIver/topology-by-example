/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.StepCollapsed
public import TopologyByExample.Theorems.CellLike.Uncollapse

/-!
# Extending over a tetrahedron of the new stage

The disk values on its faces have vanishing obstruction
under the collapse to the two-dimensional skeleton on the
common carrier. A collar then restores the original disks.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace TriangleStep

open Weights

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] (D : TriangleStep P Q)

theorem extend_tetra (x : Fin 4 →o Q) {f : Geo 4 → Weights P}
    (hf : ContinuousOn f {z | Geo.Boundary z})
    (he : ∀ i z, f (Geo.face i z) = D.disk (omitVertex x i) z) :
    ∃ g : Geo 4 → Weights P, Continuous g ∧ (∀ z, g z ∈ Skel 3 (D.carrier (x 3))) ∧
      ∀ i z, g (Geo.face i z) = D.disk (omitVertex x i) z := by
  have hm (z : Geo 4) (hz : Geo.Boundary z) : f z ∈ Skel 3 (D.carrier (x 3)) := by
    obtain ⟨i, y, rfl⟩ := hz.face
    rw [he]
    exact (D.disk_on _ (face_below x i)).mem y
  have ho := D.mem (x 3)
  obtain ⟨g, hg, e⟩ := D.collapsed x (collapse_probe ho)
  have h (z : Geo 4) (hz : Geo.Boundary z) : collapse ho (f z) = g z := by
    obtain ⟨i, y, rfl⟩ := hz.face
    rw [he, e]
  obtain ⟨u, hu, hm', hu'⟩ := uncollapse ho hf hm hg h
  exact ⟨u, hu, hm', fun i z ↦ (hu' _ ⟨i, Geo.face_zero i z⟩).trans (he i z)⟩

end TriangleStep

end TopologyByExample.CellLike
