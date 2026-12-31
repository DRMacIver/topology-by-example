/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Extension

/-!
# Conjugacy of extensions

Two split embeddings of the same finite-dimensional vector space in
a common ambient space have isomorphic complementary kernels. A change
of basis matching the two splittings conjugates all their extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

namespace Split

variable {V A : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup A] [NormedSpace ℂ A] [FiniteDimensional ℂ A]
  (s : Split V A)

/-- Coordinates in a split summand and the kernel of its projection. -/
def coordinates : (V × LinearMap.ker s.p) ≃ₗ[ℂ] A := by
  let f := s.i.coprod (LinearMap.ker s.p).subtype
  refine LinearEquiv.ofBijective f ⟨?_, ?_⟩
  · apply (injective_iff_map_eq_zero f).mpr
    rintro ⟨v, x⟩ h
    change s.i v + x.val = 0 at h
    have he := congrArg s.p h
    rw [map_add, map_zero, s.left, LinearMap.mem_ker.mp x.property, add_zero] at he
    rw [he, map_zero, zero_add] at h
    exact Prod.ext he (Subtype.ext h)
  · intro x
    have he : x - s.i (s.p x) ∈ LinearMap.ker s.p := by
      rw [LinearMap.mem_ker, map_sub, s.left, sub_self]
    exact ⟨(s.p x, ⟨_, he⟩), add_sub_cancel _ _⟩

omit [FiniteDimensional ℂ V] [FiniteDimensional ℂ A] in
theorem coordinates_apply (v : V) (y : LinearMap.ker s.p) :
    s.coordinates (v, y) = s.i v + y.val := rfl

omit [FiniteDimensional ℂ V] [FiniteDimensional ℂ A] in
theorem coordinates_fst (v : V) (y : LinearMap.ker s.p) :
    s.p (s.coordinates (v, y)) = v := by
  rw [coordinates_apply, map_add, s.left, LinearMap.mem_ker.mp y.property, add_zero]

theorem change_basis (t : Split V A) :
    ∃ e : A ≃ₗ[ℂ] A, (∀ v, e (t.i v) = s.i v) ∧ ∀ x, s.p (e x) = t.p x := by
  have hd : Module.finrank ℂ (LinearMap.ker t.p) = Module.finrank ℂ (LinearMap.ker s.p) := by
    have he := t.coordinates.finrank_eq.trans s.coordinates.finrank_eq.symm
    rw [Module.finrank_prod, Module.finrank_prod] at he
    exact Nat.add_left_cancel he
  let k : LinearMap.ker t.p ≃ₗ[ℂ] LinearMap.ker s.p := LinearEquiv.ofFinrankEq _ _ hd
  let e := t.coordinates.symm.trans (((LinearEquiv.refl ℂ V).prodCongr k).trans s.coordinates)
  have he (v : V) (y : LinearMap.ker t.p) :
      e (t.coordinates (v, y)) = s.coordinates (v, k y) := by
    unfold e
    rw [LinearEquiv.trans_apply, LinearEquiv.symm_apply_apply]
    rfl
  refine ⟨e, ?_, ?_⟩
  · intro v
    simpa only [coordinates_apply, map_zero, Submodule.coe_zero, add_zero] using he v 0
  · intro x
    obtain ⟨⟨v, y⟩, rfl⟩ := t.coordinates.surjective x
    rw [he, coordinates_fst, coordinates_fst]

theorem conjugate (t : Split V A) :
    ∃ B : General A, ∀ g : General V, s.extend g = B * t.extend g * B⁻¹ := by
  obtain ⟨e, he, hp⟩ := s.change_basis t
  let B := General.ofLinear e.toLinearMap e.injective
  refine ⟨B, fun g ↦ ?_⟩
  rw [eq_mul_inv_iff_mul_eq]
  refine General.ext fun x ↦ ?_
  change s.replace g.val (e x) = e (t.replace g.val x)
  rw [replace, replace, map_add, he, hp]

end Split

end TopologyByExample.SpecialTwo
