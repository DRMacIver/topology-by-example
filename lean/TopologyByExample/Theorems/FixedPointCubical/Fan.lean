/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.DegreeEdge

/-!
# Colours on a fan of quadrants

A quadrant is adjacent to every quadrant sharing a fixed sign.
A colouring constant on adjacent quadrants is unchanged on reversing
the side of the wall used to describe the fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

/-- Two-sectors of a wall with fixed ray adjacency. -/
def Uniform (f g : Mask) (r : Dir → Bit) : Prop :=
  ∀ ⦃d e : Dir⦄, IsQuad d → f.piece g d → IsQuad e → f.piece g e →
    ∀ ⦃i t⦄, d i = some t → e i = some t → r d = r e

variable {r : Dir → Bit}

theorem Uniform.share (hr : f.Uniform g r)
    (hb : f.piece g (quad i b)) (hc : f.piece g (quad j c)) {k : Axis}
    (hi : k ≠ i) (hj : k ≠ j) (h : b k = c k) : r (quad i b) = r (quad j c) :=
  hr ⟨_, _, rfl⟩ hb ⟨_, _, rfl⟩ hc (quad_other hi _)
    ((quad_other hj _).trans (congrArg some h.symm))

theorem Uniform.reverse (hr : f.Uniform g r) : f.opp.Uniform g r := by
  simpa only [Uniform, piece, opp_wall] using hr

theorem Uniform.everywhere (hr : f.Uniform g r) (hg : ∀ b, g b) :
    f.Uniform Mask.all r := by
  intro d e hd hd' he he' i t hi hi'
  exact hr hd ⟨hd'.1, _, part_fill _ (fun _ ↦ false), hg _⟩ he
    ⟨he'.1, _, part_fill _ (fun _ ↦ false), hg _⟩ hi hi'

theorem piece.other (ha : f.apart g) (h : f.piece g (quad i b)) : g b := by
  obtain ⟨c, hc, ht⟩ := h.2
  refine (agrees ?_).mp ht
  intro j hj
  exact quad_part.mp hc _ (fun e ↦ ha h.1.normal (e ▸ hj))

theorem Inc.piece_raise (hg : g.Inc p) (ha : f.apart g) (hb : f.piece g (quad i b))
    (j : Axis) (h : f.wall (quad i (update b j (p j)))) :
    f.piece g (quad i (update b j (p j))) :=
  ⟨h, _, quad_part.mpr (fun _ _ ↦ rfl), hg (hb.other ha) j⟩

theorem apart.trivial (ha : f.apart g) (hb : f.piece g (quad i b))
    (hc : f.piece g (quad j c)) (h : Tri i j k) (hh : b k ≠ c k) : ∀ v, g v := by
  have go (v x : Bits) (hv : v k = x k) (hx : g x) : g v := by
    refine (agrees ?_).mpr hx
    intro l hl
    rcases h.covers l with rfl | rfl | rfl
    · exact (ha hb.1.normal hl).elim
    · exact (ha hc.1.normal hl).elim
    exact hv
  intro v
  have hu : v k = b k ∨ v k = c k :=
    (show ∀ a b c : Bool, a ≠ b → c = a ∨ c = b by decide) _ _ _ hh
  exact hu.elim (fun hv ↦ go _ _ hv (hb.other ha)) (fun hv ↦ go _ _ hv (hc.other ha))

end TopologyByExample.FixedPointIndex.Cubical.Mask
