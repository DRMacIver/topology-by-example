/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Module.Projective
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Linear extension along a map

A linear map of vector spaces factors through another map
if it vanishes on the kernel of that map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CellLike

theorem linear_factor {K U V W : Type*} [Field K]
    [AddCommGroup U] [Module K U] [AddCommGroup V] [Module K V]
    [AddCommGroup W] [Module K W] (f : U →ₗ[K] V) (g : U →ₗ[K] W)
    (h : ∀ x, f x = 0 → g x = 0) : ∃ a : V →ₗ[K] W, ∀ x, a (f x) = g x := by
  obtain ⟨r, hr⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨a, ha⟩ := (g.comp r).exists_extend
  refine ⟨a, fun x ↦ ?_⟩
  have hx : a (f x) = g (r (f.rangeRestrict x)) :=
    LinearMap.congr_fun ha (f.rangeRestrict x)
  rw [hx]
  apply sub_eq_zero.mp
  rw [← map_sub]
  apply h
  rw [map_sub]
  exact sub_eq_zero.mpr (congrArg (fun y : LinearMap.range f ↦ y.val)
    (LinearMap.congr_fun hr (f.rangeRestrict x)))

end TopologyByExample.CellLike
