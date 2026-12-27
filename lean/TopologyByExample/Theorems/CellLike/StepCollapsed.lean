/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.StepDisk

/-!
# Extending after collapsing the edges

On every tetrahedron the signed integral boundary cancels.
Apply the additive map associated to an arbitrary probe on
a common carrier. The four disk classes then satisfy the
extension criterion in the target of that probe.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace TriangleStep

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] (D : TriangleStep P Q)

theorem face_below (x : Fin 4 →o Q) (i : Fin 4) :
    omitVertex x i 2 ≤ x 3 :=
  x.monotone (Fin.le_last _)

theorem collapsed (x : Fin 4 →o Q) {Z : Type} [TopologicalSpace Z] {p : Z}
    {F : Weights P → Z} (h : Probe (D.carrier (x 3)) p F) :
    ∃ g : Geo 4 → Z, Continuous g ∧
      ∀ i z, g (Geo.face i z) = F (D.disk (omitVertex x i) z) := by
  let f := fun i ↦ F ∘ D.disk (omitVertex x i)
  have hf : ∀ i, BasedDisk p (f i) := fun i ↦ D.disk_probe _ (face_below x i) h
  have he (i : Fin 4) : diskClass p (f i) = measure p F (D.weight (omitVertex x i)) :=
    (D.disk_on _ (face_below x i)).reads h
  apply (tetrahedron_fill_iff hf).mpr
  rw [he, he, he, he, ← map_sub, ← map_add, D.tetrahedron]

end TriangleStep

end TopologyByExample.CellLike
