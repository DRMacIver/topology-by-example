/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Presentation
public import TopologyByExample.Forcing.Boolean.Algebra.Binary
public import TopologyByExample.Forcing.Boolean.Embedding.Coproduct

/-!
# Why the forcing product is different

Independent axes give distinct complete embeddings. These force the
failure of a binary coproduct at their source and of a binary product
at their target, in the same category as the regular open functor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory CategoryTheory.Limits

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}

theorem axes_ne {a : P.Values} (ha : a ≠ ⊥) (ha' : a ≠ ⊤) :
    (regularOpen M).map (prodInl P P) ≠ (regularOpen M).map (prodInr P P) :=
  fun he => prod_axes_ne ha ha' (congrArg ForcingAlgebra.hom he)

theorem axes_obstruction {a : P.Values} (ha : a ≠ ⊥) (ha' : a ≠ ⊤) :
    let A := (regularOpen M).obj P
    let B := (regularOpen M).obj (prodPoset P P)
    (¬ HasBinaryCoproduct A A) ∧ ¬ HasBinaryProduct B B :=
  ⟨ForcingAlgebra.no_self_coproduct (axes_ne ha ha'),
    ForcingAlgebra.no_self_product (axes_ne ha ha')⟩

end ForcingPoset

end TopologyByExample.Forcing
