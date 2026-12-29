/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Subdivision.Finite
public import TopologyByExample.Theorems.PL.Subdivision.Gluing

/-!
# Barycentric subdivision of arbitrary weak realizations

For every simplicial complex the weak realization of its face order is homeomorphic to
the weak realization of the complex. Any two flags lie in a common finite restriction,
where subdivision is injective. Every point lifts from the finite restriction to its
support. The maps in both directions are continuous on all finite restrictions, so the
result holds without local finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Function

variable {V W : Type*} {K : PreAbstractSimplicialComplex V} {L : PreAbstractSimplicialComplex W}

namespace Subdivision

/-- The unique point with the interpolated coordinates. -/
def interpolate (K : PreAbstractSimplicialComplex V) (x : OrderSpace K.faces) :
    WeakRealization K :=
  (exists_interpolation K x).choose

theorem interpolate_weight (x : OrderSpace K.faces) (i : V) :
    (interpolate K x).weight i = weight x i :=
  (exists_interpolation K x).choose_spec i

theorem interpolate_flagMap (s : Finset V) (x : OrderSpace (part K s).faces) :
    interpolate K (flagMap K s x) = partMap K s (partEquiv K s x) := by
  exact WeakRealization.ext fun i ↦
    (interpolate_weight _ i).trans (partMap_partEquiv_weight K s x i).symm

theorem interpolate_injective (K : PreAbstractSimplicialComplex V) :
    Injective (interpolate K) := by
  intro x y h
  obtain ⟨s, ⟨x, rfl⟩, ⟨y, rfl⟩⟩ := exists_common_restriction K x y
  rw [interpolate_flagMap, interpolate_flagMap] at h
  exact congrArg _ ((partEquiv K s).injective ((isClosedEmbedding_partMap K s).injective h))

theorem interpolate_surjective (K : PreAbstractSimplicialComplex V) :
    Surjective (interpolate K) := by
  intro y
  let s := y.support
  obtain ⟨z, hz⟩ := (mem_range_partMap K s y).mpr (Finset.Subset.refl _)
  refine ⟨flagMap K s ((partEquiv K s).symm z), ?_⟩
  rw [interpolate_flagMap, Homeomorph.apply_symm_apply, hz]

theorem continuous_interpolate (K : PreAbstractSimplicialComplex V) :
    Continuous (interpolate K) := by
  refine continuous_iff_flagMap.mpr fun s ↦ ?_
  exact ((isClosedEmbedding_partMap K s).continuous.comp (partEquiv K s).continuous).congr
    fun x ↦ (interpolate_flagMap s x).symm

theorem continuous_leftInverse {g : WeakRealization K → OrderSpace K.faces}
    (hg : LeftInverse g (interpolate K)) : Continuous g := by
  refine continuous_iff_partMap.mpr fun s ↦ ?_
  refine ((isClosedEmbedding_flagMap K s).continuous.comp (partEquiv K s).symm.continuous).congr
    fun y ↦ ?_
  have he := hg (flagMap K s ((partEquiv K s).symm y))
  rw [interpolate_flagMap, Homeomorph.apply_symm_apply] at he
  exact he.symm

end Subdivision

open Subdivision

/-- Barycentric subdivision preserves the weak realization of an arbitrary complex. -/
def weakSubdivisionHomeomorph (K : PreAbstractSimplicialComplex V) :
    OrderSpace K.faces ≃ₜ WeakRealization K := by
  let e := Equiv.ofBijective _ (show Bijective (interpolate K) from
    ⟨interpolate_injective K, interpolate_surjective K⟩)
  exact ⟨e, continuous_interpolate K, continuous_leftInverse e.left_inv⟩

open Classical in
/-- The subdivision homeomorphism distributes each face weight uniformly over its vertices. -/
theorem weakSubdivisionHomeomorph_weight (x : OrderSpace K.faces) (i : V) :
    (weakSubdivisionHomeomorph K x).weight i =
      ∑ p ∈ x.support, x.weight p * ((if i ∈ p.val then 1 else 0) / p.val.card) :=
  interpolate_weight x i

/-- The support of the interpolated point is the union of the faces of its positive flag. -/
theorem support_weakSubdivisionHomeomorph (x : OrderSpace K.faces) :
    (weakSubdivisionHomeomorph K x).support = labels x.support := by
  ext i
  rw [WeakRealization.mem_support_iff_pos, weakSubdivisionHomeomorph_weight]
  exact weight_pos x i

/-- Subdivision is natural for injective simplicial maps between arbitrary complexes. -/
theorem weakSubdivisionHomeomorph_map (e : V ↪ W) (h : ∀ s ∈ K, s.map e ∈ L)
    (x : OrderSpace K.faces) :
    weakSubdivisionHomeomorph L (OrderSpace.map (faceMap e h) x) =
      WeakRealization.map e h (weakSubdivisionHomeomorph K x) := by
  refine WeakRealization.ext fun j ↦ ?_
  by_cases hj : j ∈ range e
  · obtain ⟨i, rfl⟩ := hj
    rw [WeakRealization.map_weight, weakSubdivisionHomeomorph_weight,
      weakSubdivisionHomeomorph_weight]
    exact weight_map e h x i
  rw [WeakRealization.map_weight_off e h _ hj, weakSubdivisionHomeomorph_weight]
  exact weight_map_off e h x hj

/-- On a finite complex the two subdivision homeomorphisms agree via the coordinate models. -/
theorem weakSubdivisionHomeomorph_finite [Fintype V] [Fintype K.faces]
    (x : OrderSpace K.faces) :
    WeakRealization.finiteHomeomorph K (weakSubdivisionHomeomorph K x) =
      subdivisionHomeomorph K (OrderSpace.finiteHomeomorph K.faces x) := by
  have he : weakSubdivisionHomeomorph K x = finiteEquiv K x :=
    WeakRealization.ext fun i ↦ (interpolate_weight x i).trans (finiteEquiv_weight K x i).symm
  rw [he, finiteEquiv, Homeomorph.trans_apply, Homeomorph.trans_apply,
    Homeomorph.apply_symm_apply]

end TopologyByExample.PL
