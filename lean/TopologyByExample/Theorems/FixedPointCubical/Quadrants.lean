/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Directions

/-!
# The four quadrants incident on a ray

The two unfixed coordinates of an incident octant vary over a
square. The four sides correspond to the four quadrants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Function

variable {p b c : Bits} {d e : Dir} {i j k : Axis} {t u : Bool}

theorem quad_ray (h : Part (ray i t) (quad j b)) : i ≠ j ∧ b i = t := by
  have he := ray_part.mp h
  by_cases hi : i = j
  · subst i
    rw [quad_self] at he
    contradiction
  rw [quad_other hi] at he
  exact ⟨hi, Option.some.inj he⟩

theorem quad_top (h : i ≠ j) (t : Bool) (p : Bits) :
    Part (ray i t) (quad j (fill (ray i t) p)) := by
  rw [ray_part, quad_other h, fill_some _ (ray_self ..)]

theorem Tri.quad_options (h : Tri i j k) (t : Bool) (p : Bits)
    (hq : IsQuad d) (hr : Part (ray i t) d) :
    let a := fill (ray i t) (neg p)
    let c := fill (ray i t) p
    d = quad j a ∨ d = quad k c ∨ d = quad k a ∨ d = quad j c := by
  obtain ⟨l, b, rfl⟩ := hq
  obtain ⟨hn, hi⟩ := quad_ray hr
  have aux (l m : Axis) (ht : Tri i l m) :
      quad l b = quad l (fill (ray i t) p) ∨ quad l b = quad l (fill (ray i t) (neg p)) := by
    have go (c : Bits) (hc : b m = c m) : quad l b = quad l (fill (ray i t) c) := by
      apply quad_congr
      intro x hx
      rcases ht.covers x with rfl | rfl | rfl
      · exact hi.trans (fill_some _ (ray_self ..)).symm
      · contradiction
      exact hc.trans (fill_none _ (ray_other ht.ik.symm _)).symm
    exact (either_sign (b m) (p m)).imp (go p) (go (neg p))
  rcases h.covers l with rfl | rfl | rfl
  · contradiction
  · exact (aux _ _ h).elim (fun he ↦ .inr (.inr (.inr he))) .inl
  exact (aux _ _ h.flip).elim (fun he ↦ .inr (.inl he)) (fun he ↦ .inr (.inr (.inl he)))

theorem Tri.slice_update (h : Tri i j k) (t : Bool) (p : Bits) :
    update (fill (ray i t) (neg p)) j (p j) = update (fill (ray i t) p) k (neg p k) := by
  apply h.ext
  · rw [update_of_ne h.ij, update_of_ne h.ik, fill_some _ (ray_self ..), fill_some _ (ray_self ..)]
  · rw [update_self, update_of_ne h.jk, fill_none _ (ray_other h.ij.symm _)]
  rw [update_self, update_of_ne h.jk.symm, fill_none _ (ray_other h.ik.symm _)]

namespace Mask

variable {f g : Mask}

theorem wall.normal (h : f.wall (quad i b)) : f.uses i := by
  obtain ⟨j, hj, he⟩ := h.free
  by_cases hji : j = i
  · exact hji ▸ hj
  rw [quad_other hji] at he
  contradiction

theorem Inc.quad_test (hf : f.Inc p) :
    f.wall (quad i b) ↔ f (update b i (p i)) ∧ ¬f (update b i (neg p i)) := by
  rw [hf.boundary, quad_fill, quad_fill]

theorem Inc.lower (hf : f.Inc p) (hw : f.wall (ray i t)) (hij : i ≠ j) :
    f.wall (quad j (fill (ray i t) (neg p))) ↔ f (update (fill (ray i t) (neg p)) j (p j)) := by
  let a := fill (ray i t) (neg p)
  have he : a j = neg p j := fill_none _ (ray_other hij.symm _)
  rw [hf.quad_test, ← he, update_eq_self, and_iff_left (hf.boundary.mp hw).2]

theorem Inc.upper (hf : f.Inc p) (hw : f.wall (ray i t)) (hij : i ≠ j) :
    f.wall (quad j (fill (ray i t) p)) ↔ ¬f (update (fill (ray i t) p) j (neg p j)) := by
  let c := fill (ray i t) p
  have he : c j = p j := fill_none _ (ray_other hij.symm _)
  rw [hf.quad_test, ← he, update_eq_self, and_iff_right (hf.boundary.mp hw).1]

theorem Inc.opposite (hf : f.Inc p) (hw : f.wall (ray i t)) (h : Tri i j k) :
    f.wall (quad j (fill (ray i t) (neg p))) ↔ ¬f.wall (quad k (fill (ray i t) p)) := by
  rw [hf.lower hw h.ij, hf.upper hw h.ik, h.slice_update, not_not]

end Mask

end TopologyByExample.FixedPointIndex.Cubical
