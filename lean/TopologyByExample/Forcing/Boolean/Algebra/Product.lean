/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Presentation
public import TopologyByExample.Forcing.Boolean.Algebra.Pullback
public import TopologyByExample.Forcing.Boolean.Embedding.Product
public import TopologyByExample.Forcing.Boolean.Reflector.Initial

/-!
# Correctness of the forcing product

The two axes of a product are correct over the trivial forcing. They
have only two common truth values in the completed product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory BooleanForcing

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P Q : ForcingPoset M)

theorem product_correct :
    ForcingAlgebra.Correct ((regularOpen M).map P.fromInitial)
      ((regularOpen M).map Q.fromInitial) ((regularOpen M).map (prodInl P Q))
      ((regularOpen M).map (prodInr P Q)) := by
  constructor
  · constructor
    rw [← Functor.map_comp, ← Functor.map_comp]
    exact congrArg (regularOpen M).map
      ((fromInitial_unique _).trans (fromInitial_unique _).symm)
  · intro a b h
    have ha : a ≠ ⊥ := fun e => h (by simp [e])
    have hb : b ≠ ⊥ := fun e => h (by simp [e])
    exact prod_rectangle_ne_bot ha hb

theorem product_pullback :
    IsPullback ((regularOpen M).map P.fromInitial) ((regularOpen M).map Q.fromInitial)
      ((regularOpen M).map (prodInl P Q)) ((regularOpen M).map (prodInr P Q)) :=
  (P.product_correct Q).isPullback

end ForcingPoset

end TopologyByExample.Forcing
