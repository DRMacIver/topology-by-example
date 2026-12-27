/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TriangleDisk

/-!
# Inserting a cycle before an affine disk

Spend the first half of the first coordinate on a based
square and the rest on the affine triangle. The basepoint
condition gives a common pause on the three remaining edges.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Weights ChainData HalfInterval IntegerArray

variable {P : Type} {a b c : P} {u : I → I → Weights P}

/-- Correct the disk by a based square, inserting the
agreed pauses on all edges. -/
def corrected (a b c : P) (u : I → I → Weights P) : I → I → Weights P :=
  pasteS u (pause (inSquare (affine ![a, b, c])))

namespace Bubble

theorem initial (a b c : P) (t : I) : inSquare (affine ![a, b, c]) 0 t = vertex a := by
  rw [inSquare, Geo.tri_zero, face2]
  exact path_zero _ _

theorem edge₀ (a b c : P) (u : I → I → Weights P) (t : I) :
    corrected a b c u 1 t = delayed b c t := by
  rw [corrected, pasteS_right, pause, inSquare, Geo.tri_one, face0]
  rfl

theorem edge₁ (h : BasedSquare (vertex a) u) (b c : P) (s : I) :
    corrected a b c u s 1 = delayed a c s := by
  unfold corrected pasteS
  split
  · rename_i hs
    rw [h.top, delayed, late_left hs, path_zero]
  · rw [pause, late_one, inSquare, Geo.tri_top, face1]
    rfl

theorem edge₂ (h : BasedSquare (vertex a) u) (b c : P) (s : I) :
    corrected a b c u s 0 = delayed a b s := by
  unfold corrected pasteS
  split
  · rename_i hs
    rw [h.bottom, delayed, late_left hs, path_zero]
  · rw [pause, late_zero, inSquare, Geo.tri_bottom, face2]
    rfl

theorem continuous_corrected (h : BasedSquare (vertex a) u) (b c : P) :
    SquareCont (corrected a b c u) := by
  refine continuous_pasteS h.cont ?_ (fun t ↦ (h.right t).trans (initial a b c (late t)).symm)
  unfold SquareCont pause inSquare
  fun_prop

variable [Fintype P] {s : Finset P} {x : Triangles P}

theorem reads_corrected (h : Bubble s a (x - atom (a, b, c)) u)
    (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) {Z : Type} [TopologicalSpace Z]
    {p : Z} {Q : Weights P → Z} (hQ : Probe s p Q) :
    squareClass p (postSquare Q (corrected a b c u)) = measure p Q x := by
  have ht : BasedSquare p (postSquare Q (inSquare (affine ![a, b, c]))) :=
    (hQ.disk ha hb hc).triangle
  rw [corrected, postSquare_first]
  change squareClass p (pasteS (postSquare Q u)
    (pause (postSquare Q (inSquare (affine ![a, b, c]))))) = _
  rw [(h.post hQ ha).add_first ht.paused, ht.pause_class, h.reads hQ,
    map_sub, measure_atom]
  exact sub_add_cancel _ _

end Bubble

end TopologyByExample.CellLike
