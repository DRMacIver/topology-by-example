/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CorrectedSquare

/-!
# Realization of an integral filling

Every supported chain with the prescribed boundary can
be realized by a disk in the union of the triangles on
its carrier. This realization prescribes the paths on all
edges and works simultaneously for all edge collapses.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace TriangleDisk

open ChainData Weights IntegerArray

variable {P : Type} [Fintype P] {s : Finset P} {a b c : P} {x : Triangles P}

theorem exists_disk (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s)
    (hx : Within (TripleIn s) x) (he : boundary x = rim a b c) :
    ∃ f, TriangleDisk s a b c x f := by
  obtain ⟨u, hu⟩ := Bubble.correction ha hb hc hx he
  have h₀ (t : I) : corrected a b c u 0 t = vertex a :=
    (pasteS_left _).trans (hu.based.left t)
  obtain ⟨f, hf, h⟩ := Geo.tri_descend (Bubble.continuous_corrected hu.based b c)
    (fun t t' ↦ (h₀ t).trans (h₀ t').symm)
  have hs : SquareIn (Skel 3 s) (corrected a b c u) :=
    hu.mem.first fun _ _ ↦ affine_skel (labels ha hb hc) _
  refine ⟨f, hf, ?_, ?_, ?_, ?_, ?_⟩
  · intro z
    obtain ⟨r, t, rfl⟩ := Geo.tri_surj z
    rw [h]
    exact hs r t
  · intro t
    rw [← Geo.tri_one, h, Bubble.edge₀]
  · intro t
    rw [← Geo.tri_top, h, Bubble.edge₁ hu.based]
  · intro t
    rw [← Geo.tri_bottom, h, Bubble.edge₂ hu.based]
  · intro Z _ p Q hQ
    unfold diskClass
    simp only [comp_apply, h]
    exact hu.reads_corrected ha hb hc hQ

end TriangleDisk

end TopologyByExample.CellLike
