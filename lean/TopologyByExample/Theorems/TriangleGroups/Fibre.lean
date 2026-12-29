/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.Algebra.Group.Prod

/-!
# Perfect fibre products over a common quotient

A criterion for the fibre product to be perfect uses the relative
commutator on just one of the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup

namespace TopologyByExample.TriangleGroups

variable {L R G : Type*} [Group L] [Group R] [Group G]

/-- The subgroup whose two labels coincide. -/
@[expose] def fibre (f : L →* G) (g : R →* G) : Subgroup (L × R) where
  carrier := { x | f x.1 = g x.2 }
  one_mem' := by simp
  mul_mem' {x y} hx hy := show f (x.1 * y.1) = g (x.2 * y.2) by rw [map_mul, map_mul, hx, hy]
  inv_mem' {x} hx := show f x.1⁻¹ = g x.2⁻¹ by rw [map_inv, map_inv, hx]

namespace fibre

variable {f : L →* G} {g : R →* G}

/-- First projection on the fibre product. -/
@[expose] def left (f : L →* G) (g : R →* G) : fibre f g →* L :=
  (MonoidHom.fst L R).comp (fibre f g).subtype

/-- Second projection on the fibre product. -/
@[expose] def right (f : L →* G) (g : R →* G) : fibre f g →* R :=
  (MonoidHom.snd L R).comp (fibre f g).subtype

theorem agree (x : fibre f g) : f (left f g x) = g (right f g x) := x.property

@[ext] theorem ext {x y : fibre f g}
    (hl : left f g x = left f g y) (hr : right f g x = right f g y) : x = y :=
  Subtype.ext (Prod.ext hl hr)

theorem left_surj (h : f.range ≤ g.range) : Function.Surjective (left f g) := by
  intro x
  obtain ⟨y, hy⟩ := h (show f x ∈ f.range from ⟨x, rfl⟩)
  exact ⟨⟨(x, y), hy.symm⟩, rfl⟩

theorem right_surj (h : g.range ≤ f.range) : Function.Surjective (right f g) := by
  intro y
  obtain ⟨x, hx⟩ := h (show g y ∈ g.range from ⟨y, rfl⟩)
  exact ⟨⟨(x, y), hx⟩, rfl⟩

theorem left_map_ker : (right f g).ker.map (left f g) = f.ker := by
  apply le_antisymm
  · rintro _ ⟨x, hx, rfl⟩
    rw [MonoidHom.mem_ker, agree, MonoidHom.mem_ker.mp hx, map_one]
  intro x hx
  exact ⟨⟨(x, 1), (MonoidHom.mem_ker.mp hx).trans (map_one g).symm⟩, rfl, rfl⟩

theorem right_map_ker : (left f g).ker.map (right f g) = g.ker := by
  apply le_antisymm
  · rintro _ ⟨x, hx, rfl⟩
    rw [MonoidHom.mem_ker, ← agree, MonoidHom.mem_ker.mp hx, map_one]
  intro y hy
  exact ⟨⟨(1, y), (map_one f).trans (MonoidHom.mem_ker.mp hy).symm⟩, rfl, rfl⟩

theorem ker_commute {x y : fibre f g}
    (hx : x ∈ (left f g).ker) (hy : y ∈ (right f g).ker) : Commute x y := by
  apply ext
  · rw [map_mul, map_mul, MonoidHom.mem_ker.mp hx, mul_one, one_mul]
  · rw [map_mul, map_mul, MonoidHom.mem_ker.mp hy, mul_one, one_mul]


/-- Perfectness from the relative commutator at the first projection. -/
theorem perfect [Group.IsPerfect R] (h : f.range = g.range)
    (he : ⁅(⊤ : Subgroup L), f.ker⁆ = f.ker) : Group.IsPerfect (fibre f g) := by
  let K := (right f g).ker
  have hl := left_surj h.le
  have hr := right_surj h.ge
  have hk : ⁅(⊤ : Subgroup (fibre f g)), K⁆.map (left f g) = f.ker := by
    rw [map_commutator, Subgroup.map_top, MonoidHom.range_eq_top_of_surjective _ hl,
      show K.map (left f g) = _ from left_map_ker, he]
  have hh : K ≤ commutator (fibre f g) := by
    intro x hx
    have hm : left f g x ∈ f.ker := left_map_ker (f := f) (g := g) ▸
      (show left f g x ∈ (right f g).ker.map (left f g) from ⟨x, hx, rfl⟩)
    obtain ⟨y, hy, hlxy⟩ := (show left f g x ∈ ⁅(⊤ : Subgroup (fibre f g)), K⁆.map
      (left f g) by rwa [hk])
    have hyK : y ∈ K := commutator_le_right _ K hy
    have heq := ext hlxy ((MonoidHom.mem_ker.mp hyK).trans (MonoidHom.mem_ker.mp hx).symm)
    rw [← heq]
    exact commutator_mono le_rfl le_top hy
  rw [Group.isPerfect_def, eq_top_iff]
  intro x _
  have hm : right f g x ∈ (commutator (fibre f g)).map (right f g) := by
    rw [map_commutator_of_surjective hr, Group.IsPerfect.commutator_eq_top]
    exact mem_top _
  obtain ⟨y, hy, heq⟩ := hm
  have hx : x * y⁻¹ ∈ K := MonoidHom.mem_ker.mpr (by rw [map_mul, map_inv, heq, mul_inv_cancel])
  simpa using mul_mem (hh hx) hy

end fibre

end TopologyByExample.TriangleGroups
