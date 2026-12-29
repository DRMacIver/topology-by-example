/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Realize

/-!
# Erasing a fixed sign from an incident quadrant

Quadrants through a fixed ray correspond to the four rays
perpendicular to it. A mask independent of the fixed sign gives
the same wall condition on either side of this correspondence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Function

variable {p b c : Bits} {d e : Dir} {i j k : Axis} {t u : Bool}

theorem trace_ray (hq : IsQuad d) (hp : Part (ray i t) d) : IsRay (update d i none) := by
  obtain ⟨j, b, rfl⟩ := hq
  obtain ⟨hij, -⟩ := quad_ray hp
  have go (k : Axis) (h : Tri i j k) : IsRay (update (quad j b) i none) := by
    refine ⟨k, b k, h.ext ?_ ?_ ?_⟩
    · rw [update_self, ray_other h.ik]
    · rw [update_of_ne h.ij.symm, quad_self, ray_other h.jk]
    rw [update_of_ne h.ik.symm, quad_other h.jk.symm, ray_self]
  have h := cyclic i
  rcases h.covers j with he | he | he <;> subst j
  · contradiction
  · exact go _ h
  exact go _ h.flip

theorem trace_quad (hd : IsRay d) (hi : d i = none) (t : Bool) : IsQuad (update d i (some t)) := by
  obtain ⟨j, u, rfl⟩ := hd
  have hij : i ≠ j := by rintro rfl; rw [ray_self] at hi; contradiction
  have go (k : Axis) (h : Tri i j k) : IsQuad (update (ray j u) i (some t)) := by
    refine ⟨k, update (fun _ ↦ u) i t, h.ext ?_ ?_ ?_⟩
    · rw [update_self, quad_other h.ik, update_self]
    · rw [update_of_ne h.ij.symm, ray_self, quad_other h.jk, update_of_ne h.ij.symm]
    rw [update_of_ne h.ik.symm, ray_other h.jk.symm, quad_self]
  have h := cyclic i
  rcases h.covers j with he | he | he <;> subst j
  · contradiction
  · exact go _ h
  exact go _ h.flip

theorem trace_unique (hd : Part (ray i t) d) (he : Part (ray i t) e)
    (h : update d i none = update e i none) : d = e := by
  funext j
  by_cases hj : j = i
  · subst j
    exact (ray_part.mp hd).trans (ray_part.mp he).symm
  have ht := congrFun h j
  rwa [update_of_ne hj, update_of_ne hj] at ht

theorem Mask.independent {f : Mask} (hi : ¬f.uses i) (t : Option Bool) :
    f.wall (update d i t) ↔ f.wall d :=
  wall_congr fun j hj ↦ update_of_ne (fun e : j = i ↦ hi (e ▸ hj)) ..

theorem split_axes (h : Tri i j k) (hi : d i = some t) (hj : d j = some u) :
    IsQuad d ∨ ∃ b, d = full b := by
  let b : Bits := fill d (fun _ ↦ true)
  have h₁ := (part_fill d (fun _ ↦ true)).at_full hi
  have h₂ := (part_fill d (fun _ ↦ true)).at_full hj
  cases hk : d k with
  | none =>
    left
    refine ⟨k, b, h.ext ?_ ?_ ?_⟩
    · rw [quad_other h.ik, hi, show b i = t from h₁]
    · rw [quad_other h.jk, hj, show b j = u from h₂]
    rw [quad_self, hk]
  | some v =>
    right
    exact ⟨b, h.ext (hi.trans ((part_fill _ _) hi).symm)
      (hj.trans ((part_fill _ _) hj).symm) (hk.trans ((part_fill _ _) hk).symm)⟩

theorem from_ray (h : d i = some t) : IsRay d ∨ IsQuad d ∨ ∃ b, d = full b := by
  have ht := cyclic i
  cases hj : d (nextAxis i) with
  | some u => exact .inr (split_axes ht h hj)
  | none =>
    cases hk : d (prevAxis i) with
    | some u => exact .inr (split_axes ht.flip h hk)
    | none =>
      exact .inl ⟨i, t, ht.ext (h.trans (ray_self ..).symm)
        (hj.trans (ray_other ht.ij.symm _).symm) (hk.trans (ray_other ht.ik.symm _).symm)⟩

theorem direction_cases (d : Dir) :
    d = center ∨ IsRay d ∨ IsQuad d ∨ ∃ b, d = full b := by
  by_cases h : ∃ i t, d i = some t
  · obtain ⟨i, t, h⟩ := h
    exact .inr (from_ray h)
  left
  funext i
  cases hi : d i with
  | none => rfl
  | some t => exact (h ⟨i, t, hi⟩).elim

theorem IsRay.ne (h : IsRay d) : d ≠ center := by
  obtain ⟨i, t, rfl⟩ := h
  intro he
  have hi := congrFun he i
  rw [ray_self] at hi
  contradiction

end TopologyByExample.FixedPointIndex.Cubical
