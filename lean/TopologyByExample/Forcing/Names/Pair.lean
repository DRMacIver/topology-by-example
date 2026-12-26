/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Valuation

/-!
# Names for ordered pairs

The name of an ordered pair built from two names, with its value and its membership in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Ordered pair name `opairName one σ τ` evaluating to `ZFSet.pair (val G σ) (val G τ)`. -/
def opairName (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  upairName one (upairName one σ σ) (upairName one σ τ)

theorem isName_opairName {P one σ τ : ZFSet.{u}} (hone : one ∈ P)
    (hσ : IsName P σ) (hτ : IsName P τ) : IsName P (opairName one σ τ) :=
  isName_upairName hone (isName_upairName hone hσ hσ) (isName_upairName hone hσ hτ)

theorem opairName_mem {one σ τ : ZFSet.{u}} (hone : one ∈ M) (hσ : σ ∈ M) (hτ : τ ∈ M) :
    opairName one σ τ ∈ M :=
  TransitiveModel.upair_mem
    (TransitiveModel.pair_mem
      (TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ hone)
        (TransitiveModel.pair_mem hσ hone)) hone)
    (TransitiveModel.pair_mem
      (TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ hone)
        (TransitiveModel.pair_mem hτ hone)) hone)

theorem val_opairName {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (hone : one ∈ G) :
    val G (opairName one σ τ) = ZFSet.pair (val G σ) (val G τ) := by
  unfold opairName
  rw [val_upairName hone, val_upairName hone, val_upairName hone, ZFSet.pair_eq_singleton]
  rfl

end TopologyByExample.Forcing
