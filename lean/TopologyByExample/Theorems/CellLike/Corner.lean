/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Parametric

/-!
# The pushout product of two inclusions

The union of the two given parts of a product is again
a subcomplex. Gluing into a function space also glues
families parametrized by any simplicial set.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open SSet.Subcomplex

variable {A B C X Y Z : SSet.{0}} {e : A ⟶ B} {d : X ⟶ Y}

namespace Corner

variable (e d)

/-- The union of the images in the product of codomains. -/
abbrev shape : (B ⊗ Y).Subcomplex :=
  (SSet.Subcomplex.range e).unionProd (SSet.Subcomplex.range d)

/-- Inclusion of the part lying over the domain of the second map. -/
abbrev left : B ⊗ X ⟶ (shape e d : SSet.{0}) :=
  B ◁ toRange d ≫ unionProd.ι₁ _ _

/-- Inclusion of the part lying over the domain of the first map. -/
abbrev right : A ⊗ Y ⟶ (shape e d : SSet.{0}) :=
  toRange e ▷ Y ≫ unionProd.ι₂ _ _

theorem left_ι : left e d ≫ (shape e d).ι = B ◁ d := rfl

theorem right_ι : right e d ≫ (shape e d).ι = e ▷ Y := rfl

variable [Mono e] [Mono d]

theorem pushout : IsPushout (e ▷ X) (A ◁ d) (left e d) (right e d) :=
  (unionProd.isPushout (SSet.Subcomplex.range e) (SSet.Subcomplex.range d)).of_iso'
    ((asIso (toRange e)) ⊗ᵢ (asIso (toRange d)))
    (whiskerLeftIso B (asIso (toRange d))) (whiskerRightIso (asIso (toRange e)) Y)
    (Iso.refl _) rfl rfl rfl rfl

variable {e d}

open MonoidalClosed in
theorem glue (u : C ⊗ (B ⊗ X) ⟶ Z) (v : C ⊗ (A ⊗ Y) ⟶ Z)
    (h : C ◁ (e ▷ X) ≫ u = C ◁ (A ◁ d) ≫ v) :
    ∃ w : C ⊗ (shape e d : SSet.{0}) ⟶ Z,
      C ◁ left e d ≫ w = u ∧ C ◁ right e d ≫ w = v := by
  have he := congrArg MonoidalClosed.curry h
  rw [curry_natural_left, curry_natural_left] at he
  refine ⟨MonoidalClosed.uncurry ((pushout e d).desc _ _ he), ?_, ?_⟩
  · rw [← uncurry_natural_left, (pushout e d).inl_desc, MonoidalClosed.uncurry_curry]
  · rw [← uncurry_natural_left, (pushout e d).inr_desc, MonoidalClosed.uncurry_curry]

open MonoidalClosed in
theorem ext {u v : C ⊗ (shape e d : SSet.{0}) ⟶ Z}
    (hl : C ◁ left e d ≫ u = C ◁ left e d ≫ v)
    (hr : C ◁ right e d ≫ u = C ◁ right e d ≫ v) : u = v := by
  apply MonoidalClosed.curry_injective
  apply (pushout e d).hom_ext
  · rw [← curry_natural_left, ← curry_natural_left, hl]
  · rw [← curry_natural_left, ← curry_natural_left, hr]

end Corner

end TopologyByExample.CellLike
