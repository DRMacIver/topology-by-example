/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Bubble
public import TopologyByExample.Theorems.CellLike.ConeMeasure

/-!
# Realizing a generator minus the cone on its boundary

The affine disk and conical disk have the same boundary.
Their capped difference represents the corresponding cycle
at the first vertex. Moving the basepoint brings the cycle
to the vertex used as cone apex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open ChainData IntegerArray Weights

variable {P : Type} [Fintype P] {s : Finset P} {o a b c : P}

/-- View a triangular disk in square coordinates. -/
def inSquare {X : Type*} (u : Geo 3 → X) (r t : I) : X := u (Geo.tri r t)

theorem inSquare_cont {X : Type*} [TopologicalSpace X] {u : Geo 3 → X}
    (hu : Continuous u) : SquareCont (inSquare u) := hu.comp (by fun_prop)

namespace Bubble

theorem matching (ho : o ∈ s) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) :
    RimPair (Skel 3 s) (vertex a) (inSquare (affine ![a, b, c]))
      (inSquare (coneDisk o a b c)) := by
  have he (i : Fin 3) (t : I) :
      coneDisk o a b c (Geo.face i (Geo.edge t)) =
        affine ![a, b, c] (Geo.face i (Geo.edge t)) := coneDisk_rim _ _ _ _ ⟨i, Geo.face_zero _ _⟩
  refine ⟨inSquare_cont (continuous_affine _), inSquare_cont (continuous_coneDisk _ _ _ _),
    fun _ _ ↦ affine_skel (labels ha hb hc) _, fun _ _ ↦ coneDisk_mem ho ha hb hc _,
    ?_, ?_, ?_, ?_, ?_⟩
  · intro t
    rw [inSquare, Geo.tri_zero, face2]
    exact path_zero _ _
  · intro t
    rw [inSquare, Geo.tri_zero, he, face2]
    exact path_zero _ _
  · intro t
    rw [inSquare, inSquare, Geo.tri_one, he]
  · intro r
    rw [inSquare, inSquare, Geo.tri_bottom, he]
  · intro r
    rw [inSquare, inSquare, Geo.tri_top, he]

theorem difference (ho : o ∈ s) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) :
    Bubble s a (atom (a, b, c) - cone o (rim a b c))
      (RimPair.capped (inSquare (affine ![a, b, c])) (inSquare (coneDisk o a b c))) := by
  have h := matching ho ha hb hc
  refine ⟨h.based, h.mem, ?_⟩
  intro Z _ p Q hQ
  have h₁ : BasedSquare p (postSquare Q (inSquare (affine ![a, b, c]))) :=
    (hQ.disk ha hb hc).triangle
  have h₂ : BasedSquare p (postSquare Q (inSquare (coneDisk o a b c))) :=
    (hQ.cone ho ha hb hc).triangle
  rw [RimPair.class_capped h₁ h₂, map_sub, measure_atom, ← hQ.cone_class ho ha hb hc]
  rfl

theorem generator (ho : o ∈ s) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) :
    atom (a, b, c) - cone o (boundary (atom (a, b, c))) ∈ subgroup ho := by
  rw [boundary_atom]
  exact ⟨_, (difference ho ha hb hc).move ha ho⟩

end Bubble

end TopologyByExample.CellLike
