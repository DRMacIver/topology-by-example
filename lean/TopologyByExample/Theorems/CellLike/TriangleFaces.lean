/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TriangleStep

/-!
# Integral weights of triangles and their cancellation

Read the distinguished triple from each ordered triangle.
The four face weights on every tetrahedron have alternating
sum zero, and their supports lie in the common carrier.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open ChainData

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q]

/-- Omit one vertex of an ordered simplex. -/
def omitVertex {n : ℕ} (x : Fin (n + 2) →o Q) (i : Fin (n + 2)) : Fin (n + 1) →o Q :=
  x.comp (SimplexCategory.δ i).toOrderHom

theorem omitVertex_apply {n : ℕ} (x : Fin (n + 2) →o Q) (i : Fin (n + 2))
    (j : Fin (n + 1)) : omitVertex x i j = x (i.succAbove j) := rfl

theorem omitVertex_strict {n : ℕ} {x : Fin (n + 2) →o Q} (hx : StrictMono x)
    (i : Fin (n + 2)) : StrictMono (omitVertex x i) :=
  hx.comp (Fin.strictMono_succAbove i)

namespace TriangleStep

variable (D : TriangleStep P Q)

/-- The formal filling of one triangle. -/
def weight (x : Fin 3 →o Q) : Triangles P :=
  (D.assignment (n := Opposite.op ⦋2⦌) x).val 0 1 2

theorem boundary_weight (x : Fin 3 →o Q) :
    boundary (D.weight x) = rim (D.map (x 0)) (D.map (x 1)) (D.map (x 2)) :=
  D.fills (n := Opposite.op ⦋2⦌) x 0 1 2

theorem weight_within (x : Fin 3 →o Q) :
    IntegerArray.Within (TripleIn (D.carrier (x 2))) (D.weight x) :=
  (D.inside (n := Opposite.op ⦋2⦌) x (x 2) le_rfl).supports 0 1 2

theorem weight_face (x : Fin 4 →o Q) (i : Fin 4) :
    D.weight (omitVertex x i) =
      (D.assignment (n := Opposite.op ⦋3⦌) x).val
        (i.succAbove 0) (i.succAbove 1) (i.succAbove 2) := by
  have h := congr_hom (D.lift.naturality (SimplexCategory.δ i).op) x
  exact congrArg (fun z : TriangleSpace P _⦋2⦌ ↦ (TriangleSpace.data z).val 0 1 2) h

theorem tetrahedron (x : Fin 4 →o Q) :
    D.weight (omitVertex x 0) - D.weight (omitVertex x 1) + D.weight (omitVertex x 2) =
      D.weight (omitVertex x 3) := by
  rw [weight_face, weight_face, weight_face, weight_face]
  exact (D.assignment (n := Opposite.op ⦋3⦌) x).boundary 0 1 2 3

end TriangleStep

end TopologyByExample.CellLike
