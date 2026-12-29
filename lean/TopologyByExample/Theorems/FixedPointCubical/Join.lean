/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Across
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The fan is connected across rays

If the two normals coincide, try raising a varying sign to its
preferred value. If this eliminates the crossing, the change itself
supplies a quadrant with a different normal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

variable {r : Dir → Bit}

theorem Uniform.raise (hr : f.Uniform g r) (hf : f.Inc p) (hg : g.Inc p) (ha : f.apart g)
    (hb : f.piece g (quad i b)) (hc : f.piece g (quad i c))
    (h : Tri i j k) (hj : b j = neg p j) (hj' : c j = p j) :
    r (quad i b) = r (quad i c) := by
  by_cases hw : f.wall (quad i (update b j (p j)))
  · have he := hg.piece_raise ha hb j hw
    exact (hr.share hb he h.ik.symm h.ik.symm (update_of_ne h.jk.symm ..).symm).trans
      (hr.share he hc h.ij.symm h.ij.symm ((update_self ..).trans hj'.symm))
  have hv := (hf.opp.lowered (opp_wall.mpr hb.1) h.flip hj
    (by rw [opp_wall, neg_neg]; exact hw)).2
  have he : f.piece g (quad j (update b i (neg p i))) :=
    ⟨opp_wall.mp hv, _, quad_part.mpr (fun _ _ ↦ rfl),
      (ignore (ha hb.1.normal) ..).mpr (hb.other ha)⟩
  exact (hr.share hb he h.ik.symm h.jk.symm (update_of_ne h.ik.symm ..).symm).trans
    (hr.different hf ha he hc h.mirror)

theorem Uniform.same (hr : f.Uniform g r) (hf : f.Inc p) (hg : g.Inc p) (ha : f.apart g)
    (hb : f.piece g (quad i b)) (hc : f.piece g (quad i c)) : r (quad i b) = r (quad i c) := by
  have h := cyclic i
  rcases either_sign (b (nextAxis i)) (p (nextAxis i)) with h₁ | h₁ <;>
    rcases either_sign (c (nextAxis i)) (p (nextAxis i)) with h₂ | h₂
  · exact hr.share hb hc h.ij.symm h.ij.symm (h₁.trans h₂.symm)
  · exact (hr.raise hf hg ha hc hb h h₂ h₁).symm
  · exact hr.raise hf hg ha hb hc h h₁ h₂
  exact hr.share hb hc h.ij.symm h.ij.symm (h₁.trans h₂.symm)

theorem Uniform.joined (hr : f.Uniform g r) (hf : f.Inc p) (hg : g.Inc p) (ha : f.apart g)
    (hd : IsQuad d) (hd' : f.piece g d) (he : IsQuad e) (he' : f.piece g e) :
    r d = r e := by
  obtain ⟨i, x, rfl⟩ := hd
  obtain ⟨j, y, rfl⟩ := he
  have h := cyclic i
  rcases h.covers j with h' | h' | h' <;> subst j
  · exact hr.same hf hg ha hd' he'
  · exact hr.different hf ha hd' he' h
  exact hr.different hf ha hd' he' h.flip

assert_standard_axioms Uniform.joined

end TopologyByExample.FixedPointIndex.Cubical.Mask
