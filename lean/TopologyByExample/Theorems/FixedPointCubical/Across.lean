/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Fan

/-!
# Joining quadrants of different normals

If the common coordinate has opposite signs, lower it on one of
the quadrants. The old normal still works or a new crossing appears
along the lowered coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

variable {r : Dir → Bit}

theorem Inc.lowered (hf : f.Inc p) (hb : f.wall (quad i b))
    (h : Tri i j k) (hk : b k = p k)
    (hn : ¬f.wall (quad i (update b k (neg p k)))) :
    ¬f (update (update b i (p i)) k (neg p k)) ∧ f.wall (quad k (update b i (p i))) := by
  have ht := hf.quad_test.mp hb
  have h₁ : ¬f (update (update b i (neg p i)) k (neg p k)) := by
    intro he
    have he' := hf he k
    rw [update_idem, update_comm h.ik, ← hk, update_eq_self] at he'
    exact ht.2 he'
  have h₂ : ¬f (update (update b i (p i)) k (neg p k)) := by
    intro he
    apply hn
    rw [hf.quad_test, update_comm h.ik.symm, update_comm h.ik.symm]
    exact ⟨he, h₁⟩
  refine ⟨h₂, hf.quad_test.mpr ⟨?_, h₂⟩⟩
  rw [update_comm h.ik, ← hk, update_eq_self]
  exact ht.1

private theorem negative (hf : f.Inc p) (hr : f.Uniform Mask.all r)
    (hb : f.wall (quad i b)) (hc : f.wall (quad j c))
    (h : Tri i j k) (hk : b k = p k) (hl : c k = neg p k)
    (hne : r (quad i b) ≠ r (quad j c)) : c i ≠ p i ∧ b j ≠ p j := by
  have hn : ¬f.wall (quad i (update b k (neg p k))) := by
    intro he
    exact hne ((hr.share (piece_all.mpr hb) (piece_all.mpr he) h.ij.symm h.ij.symm
      (update_of_ne h.jk ..).symm).trans
        (hr.share (piece_all.mpr he) (piece_all.mpr hc) h.ik.symm h.jk.symm
          ((update_self ..).trans hl.symm)))
  obtain ⟨h₂, hw⟩ := hf.lowered hb h hk hn
  constructor
  · intro he
    exact hne ((hr.share (piece_all.mpr hb) (piece_all.mpr hw) h.ij.symm h.jk
      (update_of_ne h.ij.symm ..).symm).trans
        (hr.share (piece_all.mpr hw) (piece_all.mpr hc) h.ik h.ij
          ((update_self ..).trans he.symm)))
  intro he
  have ht := hf (hf.quad_test.mp hc).1 i
  have eq : update (update c j (p j)) i (p i) = update (update b i (p i)) k (neg p k) := by
    apply h.ext
    · rw [update_self, update_of_ne h.ik, update_self]
    · rw [update_of_ne h.ij.symm, update_self, update_of_ne h.jk, update_of_ne h.ij.symm, he]
    rw [update_of_ne h.ik.symm, update_of_ne h.jk.symm, update_self, hl]
  exact h₂ (eq ▸ ht)

private theorem across (hf : f.Inc p) (hr : f.Uniform Mask.all r)
    (hb : f.wall (quad i b)) (hc : f.wall (quad j c))
    (h : Tri i j k) (hk : b k = p k) (hl : c k = neg p k) :
    r (quad i b) = r (quad j c) := by
  by_contra hn
  have ht := (negative hf hr hb hc h hk hl hn).1
  have hu := (negative hf.opp hr.reverse (opp_wall.mpr hc) (opp_wall.mpr hb)
    h.mirror hl (by rw [neg_neg, hk]) (Ne.symm hn)).2
  exact hu ((either_sign (c i) (p i)).resolve_left ht)

theorem Uniform.different (hr : f.Uniform g r) (hf : f.Inc p) (ha : f.apart g)
    (hb : f.piece g (quad i b)) (hc : f.piece g (quad j c))
    (h : Tri i j k) : r (quad i b) = r (quad j c) := by
  by_cases he : b k = c k
  · exact hr.share hb hc h.ik.symm h.jk.symm he
  have ht := hr.everywhere (ha.trivial hb hc h he)
  rcases either_sign (b k) (p k) with hb' | hb' <;> rcases either_sign (c k) (p k) with hc' | hc'
  · exact (he (hb'.trans hc'.symm)).elim
  · exact across hf ht hb.1 hc.1 h hb' hc'
  · exact (across hf ht hc.1 hb.1 h.mirror hc' hb').symm
  exact (he (hb'.trans hc'.symm)).elim

end TopologyByExample.FixedPointIndex.Cubical.Mask
