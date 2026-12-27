/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ExtensionLaws

/-!
# Extension into function spaces

Express a map from a product into a function space by moving
the function variable to the last position in the source.
This lets us combine parameters in extension problems.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open MonoidalClosed

variable {A B X Y K L Z : SSet.{0}}

/-- The simplicial mapping space. -/
abbrev Maps (K Z : SSet.{0}) : SSet.{0} := (ihom K).obj Z

/-- Precomposition in the simplicial mapping space. -/
abbrev restrictMap (d : K ⟶ L) (Z : SSet.{0}) : Maps L Z ⟶ Maps K Z := (pre d).app Z

/-- Uncurry with the extra variable at the far right. -/
def expandMap (f : B ⊗ Y ⟶ Maps L Z) : B ⊗ (Y ⊗ L) ⟶ Z :=
  (α_ B Y L).inv ≫ (β_ (B ⊗ Y) L).hom ≫ MonoidalClosed.uncurry f

/-- Inverse to expansion of a map. -/
def collectMap (f : B ⊗ (Y ⊗ L) ⟶ Z) : B ⊗ Y ⟶ Maps L Z :=
  MonoidalClosed.curry ((β_ L (B ⊗ Y)).hom ≫ (α_ B Y L).hom ≫ f)

theorem expand_collect (f : B ⊗ (Y ⊗ L) ⟶ Z) : expandMap (collectMap f) = f := by
  rw [expandMap, collectMap, MonoidalClosed.uncurry_curry]
  rfl

theorem collect_expand (f : B ⊗ Y ⟶ Maps L Z) : collectMap (expandMap f) = f := by
  change MonoidalClosed.curry (MonoidalClosed.uncurry f) = _
  rw [MonoidalClosed.curry_uncurry]

theorem expand_injective : Injective (expandMap (B := B) (Y := Y) (L := L) (Z := Z)) :=
  LeftInverse.injective collect_expand

theorem expand_left (f : B ⊗ Y ⟶ Maps L Z) (e : A ⟶ B) :
    expandMap (e ▷ Y ≫ f) = e ▷ (Y ⊗ L) ≫ expandMap f := by
  rw [expandMap, uncurry_natural_left]
  rfl

theorem expand_middle (f : B ⊗ Y ⟶ Maps L Z) (d : X ⟶ Y) :
    expandMap (B ◁ d ≫ f) = B ◁ (d ▷ L) ≫ expandMap f := by
  rw [expandMap, uncurry_natural_left]
  rfl

theorem expand_right (f : B ⊗ Y ⟶ Maps L Z) (d : K ⟶ L) :
    expandMap (f ≫ restrictMap d Z) = B ◁ (Y ◁ d) ≫ expandMap f := by
  rw [expandMap, restrictMap, uncurry_pre_app]
  rfl

theorem mono_prod_right (d : X ⟶ Y) [Mono d] (L : SSet.{0}) : Mono (d ▷ L) := by
  rw [NatTrans.mono_iff_mono_app]
  intro n
  rw [mono_iff_injective]
  intro x y h
  have h₂ := congrArg Prod.snd h
  exact Prod.ext ((mono_iff_injective (d.app n)).mp inferInstance (congrArg Prod.fst h))
    h₂

theorem Good.power {e : A ⟶ B} (h : Good Z e) (K : SSet.{0}) : Good (Maps K Z) e := by
  intro X Y d _ u v he
  let := mono_prod_right d K
  have ht := congrArg expandMap he
  rw [expand_left, expand_middle] at ht
  obtain ⟨w, hu, hv⟩ := h (d ▷ K) _ _ ht
  refine ⟨collectMap w, expand_injective ?_, expand_injective ?_⟩
  · rw [expand_middle, expand_collect, hu]
  · rw [expand_left, expand_collect, hv]

end TopologyByExample.CellLike
