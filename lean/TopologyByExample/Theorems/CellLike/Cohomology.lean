/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Class

/-!
# Simplicial cohomology over the two-element field

A cohomology class is recorded by a fixed normalized representative. The
class map is linear. On homogeneous cocycles its kernel is precisely the
coboundaries, and pullback of classes is functorial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y Z : SSet.{0}} {m n : ℕ} {a b c : Co X}

/-- The representatives fixed by the cohomology projection. -/
def fixed (X : SSet.{0}) : Submodule F (Co X) where
  carrier := {x | rep x = x}
  zero_mem' := map_zero _
  add_mem' {x y} hx hy := (map_add rep x y).trans (congrArg₂ (· + ·) hx hy)
  smul_mem' k x hx := (map_smul rep k x).trans (congrArg (k • ·) hx)

/-- The completed mod two cohomology, before taking degree components. -/
abbrev H (X : SSet.{0}) := ↥(fixed X)

/-- The class map, extended linearly to all cochains. -/
def cl : Co X →ₗ[F] H X :=
  (rep.comp rep).codRestrict (fixed X) fun a ↦ rep_rep (d_rep a)

theorem cl_val (hc : d c = 0) : (cl c).val = rep c := rep_rep hc

@[simp] theorem cl_d (c : Co X) : cl (d c) = 0 := by
  apply Subtype.ext
  rw [cl_val (d_d _), rep_d]
  rfl

@[simp] theorem cl_normCo (c : Co X) : cl (normCo c) = cl c := by
  apply Subtype.ext
  change rep (rep (normCo c)) = _
  rw [rep_normCo]
  rfl

theorem cl_zero_of_exact (h : ∃ t, c = d t) : cl c = 0 := by
  obtain ⟨t, rfl⟩ := h
  exact cl_d _

theorem cl_zero_iff (h : Pure n c) (hc : d c = 0) : cl c = 0 ↔ ∃ t, c = d t := by
  refine ⟨fun he ↦ ?_, cl_zero_of_exact⟩
  have hz : rep c = 0 := by rw [← cl_val hc, he]; rfl
  obtain ⟨t, ht⟩ := rep_pure_cycle hc h
  exact ⟨t, by rw [← add_zero c, ← hz, ht, ← add_assoc, twice_zero, zero_add]⟩

namespace H

variable (u : H X)

@[simp] theorem rep_val : rep u.val = u.val := u.property

@[simp] theorem d_val : d u.val = 0 := by
  rw [← rep_val u]
  exact d_rep _

theorem normal : Nrm u.val := by rw [← rep_val u]; exact nrm_rep _

@[simp] theorem cl_val_eq : cl u.val = u := by
  apply Subtype.ext
  rw [cl_val u.d_val, u.rep_val]

end H

theorem Pure.on_cl (h : Pure n c) : Pure n (cl c).val := h.on_rep.on_rep

/-- Pullback of cohomology classes. -/
def act (f : X ⟶ Y) : H Y →ₗ[F] H X :=
  cl.comp ((pull f).comp (fixed Y).subtype)

theorem act_def (f : X ⟶ Y) (u : H Y) : act f u = cl (pull f u.val) := rfl

theorem act_cl (f : Y ⟶ X) (hc : d c = 0) : act f (cl c) = cl (pull f c) := by
  rw [act_def, cl_val hc]
  apply Subtype.ext
  change rep (rep (pull f (rep c))) = _
  rw [rep_pull_cycle hc]
  rfl

@[simp] theorem act_id (u : H X) : act (𝟙 X) u = u := H.cl_val_eq u

theorem act_comp (f : X ⟶ Y) (g : Y ⟶ Z) (u : H Z) :
    act (f ≫ g) u = act f (act g u) := by
  rw [act_def g, act_cl f (by rw [d_pull, u.d_val, map_zero])]
  rfl

theorem pure_act (f : X ⟶ Y) {u : H Y} (h : Pure n u.val) : Pure n (act f u).val :=
  (h.pull f).on_cl

end TopologyByExample.CellLike
