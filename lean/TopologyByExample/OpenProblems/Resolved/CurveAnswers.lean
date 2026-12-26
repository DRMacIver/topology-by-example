/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CurveMoves
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Operators.Sum

/-!
# Curves with dense set matching

We answer two catalogue questions with the curve of a sequence of finite graphs. This curve is a
compact metrizable space of dimension one. It is countable dense homogeneous and has no countable
dispersion set. Its sum with a circle is also countable dense homogeneous, but it is not
homogeneous, since the circle has a countable dispersion set.

The curve plays the role of the Menger curve, for which these properties go back to Anderson. Here
they are proved directly from the finite graphs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.GraphCurve

/-- There is a compact Polish space of dimension at most one that is countable dense homogeneous
and has no countable dispersion set. -/
theorem op11605 : FrontierMined.PolishObstructionRowMUA11605 :=
  ⟨Curve, inferInstance, inferInstance, inferInstance, not_hasCountableDispersionSet,
    inferInstance, inferInstance, dimAtMostOne⟩

private theorem not_isOpen_singleton {X : Type*} [TopologicalSpace X] [T1Space X]
    [ConnectedSpace X] [Nontrivial X] (x : X) : ¬ IsOpen ({x} : Set X) := by
  intro h
  obtain ⟨y, hy⟩ := exists_ne x
  have h1 : ({x} : Set X) = univ := IsClopen.eq_univ ⟨isClosed_singleton, h⟩ ⟨x, rfl⟩
  exact hy (h1.symm.subset (mem_univ y))

private theorem not_homogeneous : ¬ HomogeneousSpace (Circle ⊕ Curve) := by
  intro h
  obtain ⟨e, he⟩ := h.out (Sum.inl 1) (Sum.inr (Classical.arbitrary Curve))
  have hl : IsPreconnected (range (Sum.inl : Circle → Circle ⊕ Curve)) :=
    isPreconnected_range continuous_inl
  have hr : IsPreconnected (range (Sum.inr : Curve → Circle ⊕ Curve)) :=
    isPreconnected_range continuous_inr
  have h1 : e '' range Sum.inl ⊆ range Sum.inr :=
    (hl.image e e.continuous.continuousOn).subset_isClopen isClopen_range_inr
      ⟨_, ⟨_, ⟨1, rfl⟩, he⟩, ⟨_, rfl⟩⟩
  have h2 : e.symm '' range Sum.inr ⊆ range Sum.inl :=
    (hr.image e.symm e.symm.continuous.continuousOn).subset_isClopen isClopen_range_inl
      ⟨_, ⟨_, ⟨_, rfl⟩, (e.symm_apply_eq.mpr he.symm)⟩, ⟨1, rfl⟩⟩
  have h3 : e '' range Sum.inl = range Sum.inr := by
    refine h1.antisymm fun y hy ↦ ⟨e.symm y, h2 (mem_image_of_mem _ hy), e.apply_symm_apply y⟩
  let f : Circle ≃ₜ Curve :=
    ((IsEmbedding.inl (X := Circle) (Y := Curve)).toHomeomorph.trans (e.image _)).trans
      ((Homeomorph.setCongr h3).trans
        (IsEmbedding.inr (X := Circle) (Y := Curve)).toHomeomorph.symm)
  have := PolishSpaces.circle_hasCountableDispersionSet
  exact not_hasCountableDispersionSet (hasCountableDispersionSet_of_homeomorph f this)

/-- There is a locally connected compact metrizable space of dimension at most one without
isolated points that is countable dense homogeneous but not homogeneous. -/
theorem op11632 : FrontierMined.PolishObstructionRowMUA11632 := by
  have := PolishSpaces.circle_countableDenseHomogeneous
  refine ⟨Circle ⊕ Curve, inferInstance, inferInstance, inferInstance, ?_, inferInstance, ?_,
    not_homogeneous, PolishSpaces.sum_countableDenseHomogeneous,
    PolishSpaces.sum_dimAtMostOne_iff.mpr ⟨PolishSpaces.circle_dimAtMostOne, dimAtMostOne⟩⟩
  · exact locallyConnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  rintro ⟨x | x, hx⟩
  · have : Nontrivial Circle := by
      refine ⟨1, Circle.exp Real.pi, fun h ↦ ?_⟩
      have h1 := congrArg (fun z : Circle ↦ (z : ℂ).re) h
      norm_num [Circle.coe_exp, Complex.exp_pi_mul_I] at h1
    refine not_isOpen_singleton x ?_
    have := hx.preimage (continuous_inl (X := Circle) (Y := Curve))
    rwa [← image_singleton, Sum.inl_injective.preimage_image] at this
  · refine not_isOpen_singleton x ?_
    have := hx.preimage (continuous_inr (X := Circle) (Y := Curve))
    rwa [← image_singleton, Sum.inr_injective.preimage_image] at this

end TopologyByExample.OpenProblems.Resolved.GraphCurve
