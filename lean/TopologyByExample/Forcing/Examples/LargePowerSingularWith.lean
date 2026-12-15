/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularAbsolute

/-!
# A strengthened splitting property for the first forcing extension

A finite tuple can carry several conditions of an auxiliary forcing.
If tuples with compatible labels never match unless equal, their projection
has size at most ℵ₁. This property descends to ordinary richness after
forcing with the auxiliary order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- No distinct matching tuples with compatible labels. -/
def Bad (H R C P L N n S : ZFSet.{u}) : Prop :=
  ∀ x, ∀ q ∈ P, ZFSet.pair x q ∈ S →
  ∀ y, ∀ r ∈ P, ZFSet.pair y r ∈ S →
    (∃ t ∈ P, ZFSet.pair t q ∈ L ∧ ZFSet.pair t r ∈ L) →
    Match H R C N n x y → x = y

/-- Richness with auxiliary forcing labels. -/
def RichWith (M : Set ZFSet.{u}) [TransitiveModel M] (A H R C P L : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ N ∈ ZFSet.omega, ∀ S ∈ M,
    S ⊆ ZFSet.prod (TransitiveModel.funsIn M n A) P →
    Bad H R C P L N n S → HasInjectionIn M (dom S) H

end TopologyByExample.Forcing.Singular
