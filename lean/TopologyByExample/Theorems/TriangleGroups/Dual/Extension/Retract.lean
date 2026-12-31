/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Column
public import TopologyByExample.Theorems.TriangleGroups.Dual.Exact

/-!
# Retracting the total complex onto its horizontal row

Use the contraction of the single triangle complex in the vertical
direction. The two terms involving the horizontal differential
cancel because the vertical degree changes by one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Extension

open OrbitLefschetz Product

variable {G : Type} [Group G] (R : Resolution G) (t : Signature)

/-- Include the resolution at the chosen vertex. -/
def insert (n) : Ch (R.B n) →ₗ[ℤ] Ch (B R t n) := (v R t n).flip (atom (origin t))

/-- Augment the vertical degree. -/
def erase (n) : Ch (B R t n) →ₗ[ℤ] Ch (R.B n) :=
  lin fun
  | .inl (a, _) => atom a
  | .inr _ => 0

theorem erase_v (n x y) : erase R t n (v R t n x y) = aug _ y • x := by
  let M : Bi (H R (n + 2)) (Vertex t) (R.B n) :=
    (((LinearMap.lsmul ℤ (Ch (R.B n))).comp (aug (Vertex t)))).flip
  refine box_apply _ _ M ?_ x y
  intro a b
  change lin _ (atom _) = aug _ (atom b) • atom a
  rw [lin_atom, aug_atom, one_smul]

theorem erase_e (n x y) : erase R t n (e R t n x y) = 0 := by
  refine box_apply _ _ (0 : Bi _ _ _) ?_ x y
  exact fun _ _ ↦ lin_atom _ _

theorem erase_c (n x y) : erase R t n (c R t n x y) = 0 := by
  refine box_apply _ _ (0 : Bi _ _ _) ?_ x y
  exact fun _ _ ↦ lin_atom _ _

theorem erase_d (n z) : erase R t n (d R t n z) = R.d n (erase R t (n + 1) z) := by
  suffices (erase R t n).comp (d R t n) = (R.d n).comp (erase R t (n + 1)) from
    DFunLike.congr_fun this z
  apply ext R t
  · intro x y
    rw [LinearMap.comp_apply, LinearMap.comp_apply, d_v, erase_v, erase_v, map_smul]
    rfl
  · intro x y
    rw [LinearMap.comp_apply, LinearMap.comp_apply, d_e, map_sub, erase_v, erase_e,
      erase_e, aug_d₁, zero_smul, sub_zero, map_zero]
  intro x y
  rw [LinearMap.comp_apply, LinearMap.comp_apply, d_c, map_add, erase_e, erase_c,
    erase_c, add_zero, map_zero]

theorem d_insert (n z) : d R t n (insert R t (n + 1) z) = insert R t n (R.d n z) :=
  d_v R t n z _

variable {t} (A : Contraction t)

/-- Apply the contraction in the last factor. -/
def raise (n) : Ch (B R t n) →ₗ[ℤ] Ch (B R t (n + 1)) :=
  lin fun
  | .inl (a, b) => e R t (n + 1) (atom a) (A.path (atom b))
  | .inr (.inl (a, b)) => c R t (n + 1) (atom a) (A.fill (atom b))
  | .inr (.inr _) => 0

theorem raise_v (n x y) :
    raise R A n (v R t n x y) = e R t (n + 1) x (A.path y) :=
  box_apply _ _ (right A.path (e R t (n + 1))) (fun _ _ ↦ lin_atom _ _) x y

theorem raise_e (n x y) :
    raise R A n (e R t n x y) = c R t (n + 1) x (A.fill y) :=
  box_apply _ _ (right A.fill (c R t (n + 1))) (fun _ _ ↦ lin_atom _ _) x y

theorem raise_c (n x y) : raise R A n (c R t n x y) = 0 := by
  refine box_apply _ _ (0 : Bi _ _ _) ?_ x y
  exact fun _ _ ↦ lin_atom _ _

theorem contraction_step (n z) :
    d R t (n + 1) (raise R A (n + 1) z) + raise R A n (d R t n z) =
      z - insert R t (n + 1) (erase R t (n + 1) z) := by
  suffices (d R t (n + 1)).comp (raise R A (n + 1)) + (raise R A n).comp (d R t n) =
      LinearMap.id - (insert R t (n + 1)).comp (erase R t (n + 1)) from
    DFunLike.congr_fun this z
  apply ext R t
  · intro x y
    rw [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_apply,
      LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply,
      raise_v, d_e, d_v, raise_v, erase_v, A.endpoints,
      map_sub, map_smul, map_smul, sub_add_cancel]
    rfl
  · intro x y
    rw [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_apply,
      LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply,
      raise_e, d_c, d_e, map_sub, raise_v, raise_e, erase_e, map_zero,
      A.sides, map_sub]
    abel
  intro x y
  rw [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_apply,
    LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply,
    raise_c, map_zero, d_c, map_add, raise_e, raise_c, erase_c, map_zero,
    A.face, add_zero, zero_add, sub_zero]

end TopologyByExample.TriangleGroups.Dual.Extension
