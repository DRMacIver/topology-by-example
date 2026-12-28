/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Basic
public import Mathlib.CategoryTheory.Limits.Shapes.BinaryProducts.BinaryProducts

/-!
# Obstructions to binary limits and colimits

A pair of distinct embeddings rules out the self-coproduct of their
source and the self-product of their target. The diagonal mediators
would have to identify the two legs of the putative universal cone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory CategoryTheory.Limits

namespace ForcingAlgebra

variable {A B : ForcingAlgebra.{u}} {f g : A ⟶ B}

theorem no_self_coproduct (h : f ≠ g) : ¬ HasBinaryCoproduct A A := by
  intro he
  have e : coprod.inl (X := A) (Y := A) = coprod.inr := by
    apply (cancel_mono (coprod.desc (𝟙 A) (𝟙 A))).mp
    rw [coprod.inl_desc, coprod.inr_desc]
  apply h
  exact (coprod.inl_desc f g).symm.trans
    ((congrArg (· ≫ coprod.desc f g) e).trans (coprod.inr_desc f g))

theorem no_self_product (h : f ≠ g) : ¬ HasBinaryProduct B B := by
  intro he
  let d := prod.lift (𝟙 B) (𝟙 B)
  have e : prod.fst (X := B) (Y := B) ≫ d = 𝟙 _ := by
    apply (cancel_mono (prod.fst (X := B) (Y := B))).mp
    rw [Category.assoc, prod.lift_fst, Category.comp_id, Category.id_comp]
  have k : prod.fst (X := B) (Y := B) = prod.snd := calc
    _ = prod.fst ≫ d ≫ prod.snd := by rw [prod.lift_snd, Category.comp_id]
    _ = _ := by rw [← Category.assoc, e, Category.id_comp]
  apply h
  exact (prod.lift_fst f g).symm.trans
    ((congrArg (prod.lift f g ≫ ·) k).trans (prod.lift_snd f g))

end ForcingAlgebra

end TopologyByExample.Forcing
