/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.KernelMaps

/-!
# Unitary actions from invariant kernels

A group acting on the indices of a positive kernel acts unitarily
on the Hilbert realization whenever the action preserves the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach

universe u v w z

namespace PositiveKernel

variable {X : Type u} {Y : Type v} {Z : Type w}
  {K : PositiveKernel X} {L : PositiveKernel Y} {M : PositiveKernel Z}

/-- Induced isometries respect composition. -/
theorem map_comp (f : X → Y) (g : Y → Z)
    (hf : ∀ x y, L.gram (f x) (f y) = K.gram x y)
    (hg : ∀ x y, M.gram (g x) (g y) = L.gram x y)
    {h : X → Z} (hh : ∀ x y, M.gram (h x) (h y) = K.gram x y)
    (he : ∀ x, h x = g (f x)) (v : K.Space) :
    map h hh v = map g hg (map f hf v) := by
  have e : (map h hh).toContinuousLinearMap =
      (map g hg).toContinuousLinearMap.comp (map f hf).toContinuousLinearMap := by
    apply K.ext_on_vectors
    intro x
    simp only [LinearIsometry.coe_toContinuousLinearMap, ContinuousLinearMap.comp_apply,
      map_vector, he]
  exact DFunLike.congr_fun e v

theorem map_id (f : X → X) (hf : ∀ x y, K.gram (f x) (f y) = K.gram x y)
    (he : ∀ x, f x = x) (v : K.Space) : map f hf v = v := by
  have e : (map f hf).toContinuousLinearMap = ContinuousLinearMap.id ℂ K.Space := by
    apply K.ext_on_vectors
    intro x
    simp [he]
  exact DFunLike.congr_fun e v

variable {G : Type*} [Group G] (K) (a : G → X → X)
  (h1 : ∀ x, a 1 x = x) (hm : ∀ g h x, a (g * h) x = a g (a h x))
  (hi : ∀ g x y, K.gram (a g x) (a g y) = K.gram x y)

include h1 hm in
theorem surjective_map (g : G) : Surjective (map (a g) (hi g)) := by
  intro v
  refine ⟨map (a g⁻¹) (hi _) v, ?_⟩
  rw [← map_comp _ _ _ _ (hi _) (hm g g⁻¹), mul_inv_cancel, map_id _ _ h1]

/-- The unitary representation obtained by moving kernel vectors. -/
def representation (h1 : ∀ x, a 1 x = x)
    (hm : ∀ g h x, a (g * h) x = a g (a h x))
    (hi : ∀ g x y, K.gram (a g x) (a g y) = K.gram x y) :
    G →* K.Space ≃ₗᵢ[ℂ] K.Space where
  toFun g := LinearIsometryEquiv.ofSurjective _ (surjective_map K a h1 hm hi g)
  map_one' := LinearIsometryEquiv.ext (map_id _ (hi 1) h1)
  map_mul' g h := LinearIsometryEquiv.ext
    (map_comp _ _ (hi h) (hi g) (hi _) (hm g h))

@[simp]
theorem representation_vector (g : G) (x : X) :
    representation K a h1 hm hi g (K.vector x) = K.vector (a g x) :=
  map_vector (a g) (hi g) x

end PositiveKernel

end TopologyByExample.Banach
