/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Corner

/-!
# A parameter on the right of a pushout product

Use symmetry of products to transfer the parameterized
gluing lemma to a final parameter.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Corner

variable {A B C X Y Z : SSet.{0}} {e : A ⟶ B} {d : X ⟶ Y} [Mono e] [Mono d]

theorem glue_last (u : (B ⊗ X) ⊗ C ⟶ Z) (v : (A ⊗ Y) ⊗ C ⟶ Z)
    (h : (e ▷ X) ▷ C ≫ u = (A ◁ d) ▷ C ≫ v) :
    ∃ w : (shape e d : SSet.{0}) ⊗ C ⟶ Z,
      left e d ▷ C ≫ w = u ∧ right e d ▷ C ≫ w = v := by
  obtain ⟨w, hw, hw'⟩ := glue (e := e) (d := d)
    ((β_ C _).hom ≫ u) ((β_ C _).hom ≫ v) (congrArg (fun t ↦ (β_ C (A ⊗ X)).hom ≫ t) h)
  refine ⟨(β_ _ _).hom ≫ w, ?_, ?_⟩
  · exact congrArg (fun t ↦ (β_ _ C).hom ≫ t) hw
  · exact congrArg (fun t ↦ (β_ _ C).hom ≫ t) hw'

theorem ext_last {u v : (shape e d : SSet.{0}) ⊗ C ⟶ Z}
    (hl : left e d ▷ C ≫ u = left e d ▷ C ≫ v)
    (hr : right e d ▷ C ≫ u = right e d ▷ C ≫ v) : u = v := by
  have he : (β_ C _).hom ≫ u = (β_ C _).hom ≫ v := by
    apply Corner.ext
    · exact congrArg (fun t ↦ (β_ C _).hom ≫ t) hl
    · exact congrArg (fun t ↦ (β_ C _).hom ≫ t) hr
  exact (cancel_epi _).mp he

end Corner

end TopologyByExample.CellLike
