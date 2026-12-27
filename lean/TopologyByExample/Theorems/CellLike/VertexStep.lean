/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Carried
public import TopologyByExample.Theorems.CellLike.PausedEdge

/-!
# Starting the carried map on vertices

Send each vertex to its image under the given monotone map.
In geometric coordinates the zeroth skeleton consists of
the simplices on one vertex, with empty boundary.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

theorem empty (x : Geo 0) : False := by
  have h := x.sum_weight
  simp at h

theorem time_edge (t : I) : time (edge t) 1 = t := rfl

theorem time_first (x : Geo 1) : time (face 0 x) 1 = 1 := by
  apply Subtype.ext
  have he := (face (n := 1) 0 x).sum_weight
  rw [Fin.sum_univ_two, face_zero, zero_add] at he
  exact he

theorem time_last (x : Geo 1) : time (face 1 x) 1 = 0 := Subtype.ext (face_zero _ _)

end Geo

namespace TriangleStep

open Weights

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  (D : TriangleStep P Q)

theorem build_vertices : ∃ f, D.Carried 1 f ∧
    ∀ (a : Fin 1 →o Q) (z : Geo 1), f (affine a z) = Weights.vertex (D.map (a 0)) := by
  let g := fun (a : Fin 1 →o Q) (_ : StrictMono a) (_ : Geo 1) ↦ Weights.vertex (D.map (a 0))
  obtain ⟨f, hf, e⟩ := (Carried.empty D).attach g (fun _ _ ↦ continuous_const)
    (fun a _ _ ↦ Skel.enlarge (show 2 ≤ 3 by decide) (vertex_mem (D.mem (a 0))))
    (fun _ _ _ z ↦ (Geo.empty z).elim)
  refine ⟨f, hf, ?_⟩
  intro a z
  have ha : StrictMono a := fun i j h ↦ (h.ne (Subsingleton.elim i j)).elim
  exact e a ha z

end TriangleStep

end TopologyByExample.CellLike
