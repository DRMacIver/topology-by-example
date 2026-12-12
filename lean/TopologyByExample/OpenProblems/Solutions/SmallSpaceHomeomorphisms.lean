/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Homeomorphisms of some small spaces

Helpers for the open problems about homeomorphism groups of small spaces:

* `OpenExtension.homeomorphCongr`: a homeomorphism `X ≃ₜ Y` extends to the open extensions, fixing
  the new point;
* `ModifiedFort.equivCongr`: a bijection `X ≃ Y` together with a permutation of the two new points
  is a homeomorphism of modified Fort spaces (their topology does not depend on any topology of
  `X`);
* `homeomorphOfDiscrete`: every permutation of a discrete space is a homeomorphism;
* `finitelyManyOrbitsSpace_of_reps`: a space is in finitely many homeomorphism orbits as soon as
  some finite family of points meets every orbit.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

open TopologyByExample

section OpenExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The bijection of open extensions induced by a bijection of the underlying types. -/
def openExtensionEquiv (e : X ≃ Y) : OpenExtension X ≃ OpenExtension Y :=
  Equiv.optionCongr e

/-- The bijection induced by a homeomorphism is continuous. -/
theorem continuous_openExtensionEquiv (e : X ≃ₜ Y) :
    Continuous (openExtensionEquiv e.toEquiv) := by
  refine ⟨fun s hs ↦ ⟨?_, fun hp ↦ ?_⟩⟩
  · have : OpenExtension.some ⁻¹' (openExtensionEquiv e.toEquiv ⁻¹' s) =
        e ⁻¹' (OpenExtension.some ⁻¹' s) := rfl
    rw [this]
    exact hs.1.preimage e.continuous
  · have hs' := hs.2 hp
    rw [hs', preimage_univ]

/-- A homeomorphism `X ≃ₜ Y` extends to a homeomorphism of the open extensions fixing the new
point. -/
def openExtensionHomeomorph (e : X ≃ₜ Y) : OpenExtension X ≃ₜ OpenExtension Y where
  toEquiv := openExtensionEquiv e.toEquiv
  continuous_toFun := continuous_openExtensionEquiv e
  continuous_invFun := continuous_openExtensionEquiv e.symm

@[simp]
theorem openExtensionHomeomorph_point (e : X ≃ₜ Y) :
    openExtensionHomeomorph e OpenExtension.point = OpenExtension.point :=
  rfl

@[simp]
theorem openExtensionHomeomorph_some (e : X ≃ₜ Y) (x : X) :
    openExtensionHomeomorph e (OpenExtension.some x) = OpenExtension.some (e x) :=
  rfl

end OpenExtension

section ModifiedFort

variable {X Y : Type*}

/-- The bijection of modified Fort spaces induced by a bijection of the underlying types and a
permutation of the two new points. -/
def modifiedFortEquiv (e : X ≃ Y) (σ : Bool ≃ Bool) : ModifiedFort X ≃ ModifiedFort Y :=
  Equiv.sumCongr e σ

/-- The bijection induced by a bijection and a permutation of the new points is continuous. -/
theorem continuous_modifiedFortEquiv (e : X ≃ Y) (σ : Bool ≃ Bool) :
    Continuous (modifiedFortEquiv e σ) := by
  refine ⟨fun s hs b hb ↦ ?_⟩
  have hfin := hs (σ b) hb
  have : (ModifiedFort.some ⁻¹' (modifiedFortEquiv e σ ⁻¹' s))ᶜ =
      e ⁻¹' (ModifiedFort.some ⁻¹' s)ᶜ := rfl
  rw [this]
  exact hfin.preimage e.injective.injOn

/-- A bijection of the underlying types together with a permutation of the two new points is a
homeomorphism of modified Fort spaces. -/
def modifiedFortHomeomorph (e : X ≃ Y) (σ : Bool ≃ Bool) : ModifiedFort X ≃ₜ ModifiedFort Y where
  toEquiv := modifiedFortEquiv e σ
  continuous_toFun := continuous_modifiedFortEquiv e σ
  continuous_invFun := continuous_modifiedFortEquiv e.symm σ.symm

@[simp]
theorem modifiedFortHomeomorph_some (e : X ≃ Y) (σ : Bool ≃ Bool) (x : X) :
    modifiedFortHomeomorph e σ (ModifiedFort.some x) = ModifiedFort.some (e x) :=
  rfl

@[simp]
theorem modifiedFortHomeomorph_infty (e : X ≃ Y) (σ : Bool ≃ Bool) (b : Bool) :
    modifiedFortHomeomorph e σ (ModifiedFort.infty b) = ModifiedFort.infty (σ b) :=
  rfl

end ModifiedFort

/-- Every permutation of a discrete space is a homeomorphism. -/
def homeomorphOfDiscrete {X : Type*} [TopologicalSpace X] [DiscreteTopology X] (e : X ≃ X) :
    X ≃ₜ X where
  toEquiv := e
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

@[simp]
theorem homeomorphOfDiscrete_apply {X : Type*} [TopologicalSpace X] [DiscreteTopology X]
    (e : X ≃ X) (x : X) : homeomorphOfDiscrete e x = e x :=
  rfl

/-- If a finite family of points meets every homeomorphism orbit, there are finitely many
orbits. -/
theorem finitelyManyOrbitsSpace_of_reps {X : Type*} [TopologicalSpace X] {α : Type*} [Finite α]
    (r : α → X) (h : ∀ x : X, ∃ a, ∃ g : X ≃ₜ X, g (r a) = x) : FinitelyManyOrbitsSpace X := by
  refine ⟨Finite.of_surjective (fun a ↦ Quotient.mk (homeoOrbitSetoid X) (r a)) ?_⟩
  intro q
  induction q using Quotient.ind with
  | _ x =>
    obtain ⟨a, g, hg⟩ := h x
    exact ⟨a, Quotient.sound ⟨g, hg⟩⟩

section EitherOr

/-- The discrete real line. -/
abbrev DiscreteReal : Type := WithDiscreteTopology ℝ

/-- A bijection of `ℝ`, transported to the discrete real line. -/
def discreteRealEquiv (e : ℝ ≃ ℝ) : DiscreteReal ≃ DiscreteReal :=
  (WithTopology.equiv ℝ ⊥).trans (e.trans (WithTopology.equiv ℝ ⊥).symm)

@[simp]
theorem discreteRealEquiv_symm_apply (e : ℝ ≃ ℝ) (x : ℝ) :
    discreteRealEquiv e ((WithTopology.equiv ℝ ⊥).symm x) =
      (WithTopology.equiv ℝ ⊥).symm (e x) := by
  simp [discreteRealEquiv]

/-- The homeomorphism of `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool` induced by a
permutation of the discrete reals (extended by fixing the new point) and a permutation of
`Bool`. -/
def eitherOrHomeomorph (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) :
    OpenExtension DiscreteReal ⊕ Bool ≃ₜ OpenExtension DiscreteReal ⊕ Bool :=
  Homeomorph.sumCongr (openExtensionHomeomorph (homeomorphOfDiscrete e)) (homeomorphOfDiscrete σ)

@[simp]
theorem eitherOrHomeomorph_inl_some (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool)
    (x : DiscreteReal) :
    eitherOrHomeomorph e σ (Sum.inl (OpenExtension.some x)) = Sum.inl (OpenExtension.some (e x)) :=
  rfl

@[simp]
theorem eitherOrHomeomorph_inl_point (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) :
    eitherOrHomeomorph e σ (Sum.inl OpenExtension.point) = Sum.inl OpenExtension.point :=
  rfl

@[simp]
theorem eitherOrHomeomorph_inr (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) (b : Bool) :
    eitherOrHomeomorph e σ (Sum.inr b) = Sum.inr (σ b) :=
  rfl

end EitherOr

end TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms
