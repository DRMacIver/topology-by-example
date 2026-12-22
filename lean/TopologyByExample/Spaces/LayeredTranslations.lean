/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LayeredSquares

/-!
# Translations of a layered network

A sequence of group elements defines one left translation on each
regular layer. Together they give a permutation of all vertices and
therefore of all edges, respecting their labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.LayeredSquares

variable (G : Type) (n : ℕ) [Group G] [Countable G]

/-- Translate independently within each regular layer. -/
def slide (a : ℕ → G) : Perm (Nodes G n) :=
  Equiv.sumCongr
    { toFun := fun x ↦ (x.1, a x.1 * x.2)
      invFun := fun x ↦ (x.1, (a x.1)⁻¹ * x.2)
      left_inv := by rintro ⟨i, g⟩; simp
      right_inv := by rintro ⟨i, g⟩; simp }
    (Equiv.refl _)

section

omit [Countable G]

theorem slide_mul (a b : ℕ → G) (x : Nodes G n) :
    slide G n (a * b) x = slide G n a (slide G n b x) := by
  rcases x with ⟨i, g⟩ | e
  · exact congrArg (fun h ↦ Sum.inl (i, h)) (mul_assoc (a i) (b i) g)
  rfl

theorem slide_one (x : Nodes G n) : slide G n 1 x = x := by
  rcases x with ⟨i, g⟩ | e
  · exact congrArg (fun h ↦ Sum.inl (i, h)) (one_mul g)
  rfl

theorem slide_label (a : ℕ → G) (x y : Nodes G n) :
    label G n (slide G n a x) (slide G n a y) = label G n x y := by
  rcases x with ⟨i, g⟩ | e <;> rcases y with ⟨j, h⟩ | f
  · refine Prod.ext rfl (Prod.ext rfl ?_)
    change (if i = j then (a i * g)⁻¹ * (a j * h) else 1) =
      if i = j then g⁻¹ * h else 1
    by_cases h : i = j
    · subst j
      simp [mul_assoc]
    simp [h]
  · rfl
  · rfl
  rfl

end

/-- Apply the same vertex permutation to both endpoints. -/
def arrows (p : Perm (Nodes G n)) : Perm (Edges G n) where
  toFun e := ⟨(p e.val.1, p e.val.2), p.injective.ne e.property⟩
  invFun e := ⟨(p.symm e.val.1, p.symm e.val.2), p.symm.injective.ne e.property⟩
  left_inv _ := Subtype.ext (Prod.ext (p.symm_apply_apply _) (p.symm_apply_apply _))
  right_inv _ := Subtype.ext (Prod.ext (p.apply_symm_apply _) (p.apply_symm_apply _))

/-- Symmetry acting by the prescribed sequence of translations. -/
def symmetry (a : ℕ → G) : (graph G n).Symmetry where
  nodes := slide G n a
  edges := arrows G n (slide G n a)
  src _ := rfl
  dst _ := rfl
  mark e := congrArg (color G n) (slide_label G n a e.val.1 e.val.2)

/-- Action of the sequence on the whole space. -/
def shift (a : ℕ → G) := (symmetry G n a).act

theorem shift_put (a : ℕ → G) (e : Edges G n) (x : RigidSquare) :
    shift G n a ((graph G n).put e x) =
      (graph G n).put (arrows G n (slide G n a) e) x :=
  (symmetry G n a).act_put e x

theorem shift_injective : Injective (shift G n) := by
  intro a b he
  funext i
  have hh := DFunLike.congr_fun he ((graph G n).vertex (.inl (i, 1)))
  rw [shift, shift, Cayley.Plan.Symmetry.act_vertex, Cayley.Plan.Symmetry.act_vertex] at hh
  have hu : (i, a i * 1) = (i, b i * 1) := Sum.inl.inj ((graph G n).vertex_injective hh)
  exact mul_right_cancel (Prod.mk.inj hu).2

theorem shift_mul (a b : ℕ → G) :
    shift G n (a * b) = (shift G n b).trans (shift G n a) := by
  apply Homeomorph.ext
  intro z
  obtain ⟨e, x, rfl⟩ := (graph G n).edge_cases z
  rw [Homeomorph.trans_apply, shift_put, shift_put, shift_put]
  exact congrArg (fun f ↦ (graph G n).put f x)
    (Subtype.ext (Prod.ext (slide_mul G n a b _) (slide_mul G n a b _)))

theorem shift_one : shift G n 1 = Homeomorph.refl _ := by
  apply Homeomorph.ext
  intro z
  obtain ⟨e, x, rfl⟩ := (graph G n).edge_cases z
  rw [shift_put]
  exact congrArg (fun f ↦ (graph G n).put f x)
    (Subtype.ext (Prod.ext (slide_one G n _) (slide_one G n _)))

end TopologyByExample.LayeredSquares
