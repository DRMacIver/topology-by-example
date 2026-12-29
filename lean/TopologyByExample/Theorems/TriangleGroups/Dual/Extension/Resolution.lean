/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Diagonal
public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Exact

/-!
# An extended free resolution

Simultaneous translation commutes with the two differentials
separately. Together with the vertical retraction this gives
a free resolution with the natural orbit labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Extension

open OrbitLefschetz Product CWComplexes.CyclicChains

variable {G T : Type} [Group G] [Group T] {t : Signature}
  (R : Resolution G) (p : T →* G) (q : T →* t.D)

theorem move_v (n g x y) :
    push (moveBy R p q n g) (v R t n x y) =
      v R t n (push (p g • ·) x) (push (tr₀ (q g)) y) := by
  refine box_apply _ _ (left (push (p g • ·)) (right (push (tr₀ (q g))) (v R t n))) ?_ x y
  intro a b
  rw [left_apply, right_apply, push_atom, push_atom, push_atom, v, box_atom]
  rfl

theorem move_e (n g x y) :
    push (moveBy R p q n g) (e R t n x y) =
      e R t n (push (p g • ·) x) (push (tr₁ (q g)) y) := by
  refine box_apply _ _ (left (push (p g • ·)) (right (push (tr₁ (q g))) (e R t n))) ?_ x y
  intro a b
  rw [left_apply, right_apply, push_atom, push_atom, push_atom, e, box_atom]
  rfl

theorem move_c (n g x y) :
    push (moveBy R p q n g) (c R t n x y) =
      c R t n (push (p g • ·) x) (push (tr₂ (q g)) y) := by
  refine box_apply _ _ (left (push (p g • ·)) (right (push (tr₂ (q g))) (c R t n))) ?_ x y
  intro a b
  rw [left_apply, right_apply, push_atom, push_atom, push_atom, c, box_atom]
  rfl

theorem equiv (n) (g : T) (z) :
    letI : ∀ n, MulAction T (B R t n) := diagonal R p q
    d R t n (translate g z) = translate g (d R t n z) := by
  let _ : ∀ n, MulAction T (B R t n) := diagonal R p q
  rw [translate_eq_push, translate_eq_push]
  suffices (d R t n).comp (push (moveBy R p q (n + 1) g)) =
      (push (moveBy R p q n g)).comp (d R t n) from DFunLike.congr_fun this z
  apply ext R t
  · intro x y
    rw [LinearMap.comp_apply, LinearMap.comp_apply, move_v, d_v, d_v, move_v, horizontal_equiv]
  · intro x y
    rw [LinearMap.comp_apply, LinearMap.comp_apply, move_e, d_e, d_e,
      map_sub, move_v, move_e, horizontal_equiv, tr_d₁]
  intro x y
  rw [LinearMap.comp_apply, LinearMap.comp_apply, move_c, d_c, d_c,
    map_add, move_e, move_c, horizontal_equiv, tr_d₂]

/-- Resolution obtained by adjoining a plane and lifting the group action. -/
def total [Infinite t.W] (h : ∀ g, p g = 1 → AtCorner (q g) → g = 1) :
    Resolution T where
  B := B R t
  act := diagonal R p q
  free := free R p q h
  base := .inl (R.base, origin t)
  d := d R t
  dd := dd R t
  equiv := equiv R p q
  exact₀ := exact₀ R t
  exactS := exactS R t
  C n := letI := diagonal R p q n; Orbits T (B R t n)
  π n := letI := diagonal R p q n; Projection.canonical T (B R t n)

end TopologyByExample.TriangleGroups.Dual.Extension
