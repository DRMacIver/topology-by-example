/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.EdgeStep
public import TopologyByExample.Theorems.CellLike.StepTetra

/-!
# The carried map on the three-dimensional skeleton

Glue the chosen triangular disks to the common paths on the
edges. On the boundary of each tetrahedron their union now
gives a continuous map. Its extension in the corresponding
carrier can be attached to the old map. This yields a map
from the three-dimensional skeleton of the new stage to the
two-dimensional skeleton of the old stage.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace TriangleStep

open Weights

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  (D : TriangleStep P Q)

theorem build_disks : ∃ f, D.Carried 3 f ∧ ∀ (a : Fin 3 →o Q), StrictMono a →
    ∀ z, f (affine a z) = D.disk a z := by
  obtain ⟨u, hu, eu⟩ := D.build_edges
  apply hu.attach (fun a _ ↦ D.disk a) (fun a _ ↦ (D.disk_spec a).cont)
    (fun a _ ↦ (D.disk_spec a).mem)
  intro a ha i z
  rw [← Geo.edge_time z, disk_edge, affine_face]
  exact (eu (omitVertex a i) (omitVertex_strict ha i) _).symm

theorem build_carried : ∃ f, D.Carried 4 f := by
  obtain ⟨u, hu, eu⟩ := D.build_disks
  have h (a : Fin 4 →o Q) (ha : StrictMono a) : ∃ g : Geo 4 → Weights P, Continuous g ∧
      (∀ z, g z ∈ Skel 3 (D.carrier (a 3))) ∧
      ∀ i z, g (Geo.face i z) = u (affine a (Geo.face i z)) := by
    have hc : ContinuousOn (u ∘ affine a) {z | Geo.Boundary z} :=
      hu.cont.comp (continuous_affine a).continuousOn fun _ hz ↦ Cells.simplex_boundary a hz
    have he (i : Fin 4) (z : Geo 3) :
        (u ∘ affine a) (Geo.face i z) = D.disk (omitVertex a i) z := by
      rw [comp_apply, affine_face]
      exact eu (omitVertex a i) (omitVertex_strict ha i) z
    obtain ⟨g, hg, hm, e⟩ := D.extend_tetra a hc he
    exact ⟨g, hg, hm, fun i z ↦ (e i z).trans (he i z).symm⟩
  choose g hg hm e using h
  obtain ⟨f, hf, _⟩ := hu.attach g hg hm e
  exact ⟨f, hf⟩

end TriangleStep

end TopologyByExample.CellLike
