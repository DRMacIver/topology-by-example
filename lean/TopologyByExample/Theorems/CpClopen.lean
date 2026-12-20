/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolRestriction
public import Mathlib.Topology.Sets.Closeds

/-!
# The image in the cube of clopen sets

A clopen coordinate distinguishes two points exactly when the corresponding
set contains one and misses the other. We use the subspace topology on the
image of the coordinate map. For zero-dimensional T₀ targets pullback along
this map preserves the pointwise function space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem zeroDimensional_of_inducing {ι : Type*} [ZeroDimensionalSpace Y]
    {f : X → ι → Y} (hf : IsInducing f) : ZeroDimensionalSpace X := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (hf.isTopologicalBasis (isTopologicalBasis_pi fun _ ↦ isTopologicalBasis_isClopen))
  rintro _ ⟨_, ⟨s, U, hu, rfl⟩, rfl⟩
  rw [Set.pi_def]
  exact (isClopen_biInter_finset fun i hi ↦
    (IsClopen.preimage (hu i hi) (continuous_apply i))).preimage hf.continuous

/-- The pointwise topology is zero-dimensional whenever the target is. -/
theorem zeroDimensional (hy : ZeroDimensionalSpace Y) :
    ZeroDimensionalSpace (PointwiseFunctionSpace X Y) :=
  zeroDimensional_of_inducing isEmbedding_toFun.isInducing

/-- Membership in all clopen sets, read as a point of a Boolean cube. -/
@[expose] def clopenCode (x : X) (U : Clopens X) : Bool := (U : Set X).boolIndicator x

/-- The clopen image with the subspace topology of the cube. -/
abbrev ClopenImage (X : Type*) [TopologicalSpace X] :=
  ↥(range (clopenCode (X := X)))

/-- The continuous map identifying points with the same clopen neighbourhoods. -/
@[expose] def toClopenImage (X : Type*) [TopologicalSpace X] : C(X, ClopenImage X) where
  toFun := Set.rangeFactorization clopenCode
  continuous_toFun := (continuous_pi (fun U : Clopens X ↦
    (continuous_boolIndicator_iff_isClopen _).mpr U.isClopen)).subtype_mk (fun x ↦ mem_range_self x)

/-- Every point of the clopen image is represented by a point of the domain. -/
theorem surjective_toClopenImage : Function.Surjective (toClopenImage X) :=
  Set.rangeFactorization_surjective

/-- The subspace topology on the clopen image is zero-dimensional. -/
theorem zeroDimensional_clopenImage (X : Type*) [TopologicalSpace X] :
    ZeroDimensionalSpace (ClopenImage X) :=
  zeroDimensional_of_inducing IsInducing.subtypeVal

/-- Every clopen set comes from one coordinate on the clopen image. -/
theorem clopenImage_preimage {U : Set X} (hu : IsClopen U) :
    ∃ V : Set (ClopenImage X), IsClopen V ∧ toClopenImage X ⁻¹' V = U := by
  let i : Clopens X := ⟨U, hu⟩
  let c (q : ClopenImage X) := q.val i
  have hc : Continuous c := (continuous_apply i).comp continuous_subtypeVal
  exact ⟨c ⁻¹' {true}, (isClopen_discrete _).preimage hc, preimage_boolIndicator_true U⟩

/-- Clopen codes detect the values of continuous functions into totally
separated spaces. -/
theorem eq_of_toClopenImage_eq [TotallySeparatedSpace Y] {x y : X}
    (he : toClopenImage X x = toClopenImage X y) {f : X → Y} (hf : Continuous f) :
    f x = f y := by
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated h
  obtain ⟨V, _, hv⟩ := clopenImage_preimage (hu.preimage hf)
  have hx' : x ∈ toClopenImage X ⁻¹' V := hv.symm.subset hx
  have hy' : toClopenImage X y ∈ V := he ▸ (show toClopenImage X x ∈ V from hx')
  exact hy (hv.subset (show y ∈ toClopenImage X ⁻¹' V from hy'))

/-- A zero-dimensional T₀ space is homeomorphic to its clopen image. -/
theorem isEmbedding_toClopenImage [ZeroDimensionalSpace X] [T0Space X] :
    IsEmbedding (toClopenImage X) := by
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp ((toClopenImage X).continuous.tendsto x)) ?_,
    fun _ _ he ↦ eq_of_toClopenImage_eq he continuous_id⟩
  intro N hn
  obtain ⟨U, ⟨hu, hx⟩, hs⟩ := (nhds_basis_isClopen x).mem_iff.mp hn
  obtain ⟨V, hv, he⟩ := clopenImage_preimage hu
  exact mem_comap.mpr ⟨V, hv.isOpen.mem_nhds (he.symm.subset hx), he.subset.trans hs⟩

/-- Pullback along the clopen image map is onto for zero-dimensional T₀ targets. -/
theorem surjective_precomp_toClopenImage [ZeroDimensionalSpace Y] [T0Space Y] :
    Function.Surjective (precomp (Y := Y) (toClopenImage X)) := by
  intro f
  obtain ⟨r, hr⟩ := (surjective_toClopenImage (X := X)).hasRightInverse
  have hc : Continuous (f.toFun ∘ r) := by
    apply isTopologicalBasis_isClopen.continuous_iff.mpr
    intro U hu
    obtain ⟨V, hv, he⟩ := clopenImage_preimage
      (IsClopen.preimage hu f.toContinuousMap.continuous)
    change toClopenImage X ⁻¹' V = f.toFun ⁻¹' U at he
    rw [preimage_comp, ← he, ← preimage_comp, hr.comp_eq_id, preimage_id]
    exact hv.isOpen
  refine ⟨⟨⟨f.toFun ∘ r, hc⟩⟩, isEmbedding_toFun.injective (funext fun x ↦ ?_)⟩
  exact eq_of_toClopenImage_eq (hr (toClopenImage X x)) f.toContinuousMap.continuous

/-- Passing to the clopen image preserves the pointwise function space
for zero-dimensional T₀ targets, in particular for the discrete two-point space. -/
def clopenImageHomeomorph (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [ZeroDimensionalSpace Y] [T0Space Y] :
    PointwiseFunctionSpace (ClopenImage X) Y ≃ₜ PointwiseFunctionSpace X Y :=
  (isEmbedding_precomp _ surjective_toClopenImage).toHomeomorphOfSurjective
    surjective_precomp_toClopenImage

/-- The canonical map onto the clopen image and the induced pullback for
zero-dimensional T₀ targets. -/
theorem clopenImage_reflection (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [ZeroDimensionalSpace Y] [T0Space Y] :
    ZeroDimensionalSpace (ClopenImage X) ∧ T2Space (ClopenImage X) ∧
      Function.Surjective (toClopenImage X) ∧
      (ZeroDimensionalSpace X → T0Space X → IsHomeomorph (toClopenImage X)) ∧
      IsHomeomorph (precomp (Y := Y) (toClopenImage X)) :=
  ⟨zeroDimensional_clopenImage X, inferInstance, surjective_toClopenImage,
    fun _ _ ↦ isHomeomorph_iff_isEmbedding_surjective.mpr
      ⟨isEmbedding_toClopenImage, surjective_toClopenImage⟩,
    (clopenImageHomeomorph X Y).isHomeomorph⟩

end TopologyByExample.PointwiseFunctionSpace
