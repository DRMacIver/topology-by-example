/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialSet.CategoryWithFibrations
public import Mathlib.CategoryTheory.Monoidal.Closed.FunctorToTypes
public import TopologyByExample.Theorems.CellLike.Prism

/-!
# Parametric extension problems

A map has the parametric extension property into a target if
maps from its domain extend for arbitrary simplicial parameters,
relative to parameters where an extension is already given.
By currying it suffices to test parameter simplices relative
to their boundaries.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A B C X Y Z : SSet.{0}} {e : A ⟶ B} {d : X ⟶ Y}

/-- Compatible maps on the two prescribed parts of a product extend. -/
def ExtendPair (Z : SSet.{0}) (e : A ⟶ B) (d : X ⟶ Y) : Prop :=
  ∀ (u : B ⊗ X ⟶ Z) (v : A ⊗ Y ⟶ Z), e ▷ X ≫ u = A ◁ d ≫ v →
    ∃ w : B ⊗ Y ⟶ Z, B ◁ d ≫ w = u ∧ e ▷ Y ≫ w = v

/-- Parametric extension relative to any parameter inclusion. -/
def Good (Z : SSet.{0}) (e : A ⟶ B) : Prop :=
  ∀ ⦃X Y : SSet.{0}⦄ (d : X ⟶ Y) [Mono d], ExtendPair Z e d

theorem ExtendPair.symm (h : ExtendPair Z e d) : ExtendPair Z d e := by
  intro u v he
  obtain ⟨w, hw, hw'⟩ := h ((β_ B X).hom ≫ v) ((β_ A Y).hom ≫ u)
    (show (β_ A X).hom ≫ (X ◁ e ≫ v) = (β_ A X).hom ≫ (d ▷ A ≫ u) by rw [he])
  refine ⟨(β_ Y B).hom ≫ w, ?_, ?_⟩
  · exact congrArg (fun t ↦ (β_ Y A).hom ≫ t) hw'
  · exact congrArg (fun t ↦ (β_ X B).hom ≫ t) hw

open MonoidalClosed in
theorem extendPair_iff_lifting :
    ExtendPair Z e d ↔ HasLiftingProperty d ((pre e).app Z) := by
  constructor
  · intro h
    constructor
    intro u v sq
    have he := congrArg MonoidalClosed.uncurry sq.w
    rw [uncurry_pre_app, uncurry_natural_left] at he
    obtain ⟨w, hu, hv⟩ := h _ _ he
    refine ⟨⟨⟨MonoidalClosed.curry w, ?_, ?_⟩⟩⟩
    · rw [← curry_natural_left, hu, curry_uncurry]
    · rw [curry_pre_app, hv, curry_uncurry]
  · intro h u v he
    have sq : CommSq (MonoidalClosed.curry u) d ((pre e).app Z) (MonoidalClosed.curry v) :=
      ⟨by rw [curry_pre_app, he, curry_natural_left]⟩
    refine ⟨MonoidalClosed.uncurry sq.lift, ?_, ?_⟩
    · rw [← uncurry_natural_left, sq.fac_left, uncurry_curry]
    · rw [← uncurry_pre_app, sq.fac_right, uncurry_curry]

theorem Good.boundary (h : ∀ p, ExtendPair Z (SSet.boundary p).ι e) : Good Z e := by
  have he : (MorphismProperty.monomorphisms SSet.{0}).rlp ((MonoidalClosed.pre e).app Z) := by
    rw [SSet.rlp_monomorphisms]
    rintro _ _ _ ⟨n⟩
    exact extendPair_iff_lifting.mp (h n).symm
  intro X Y d hd
  exact extendPair_iff_lifting.mpr (he d hd)

end TopologyByExample.CellLike
