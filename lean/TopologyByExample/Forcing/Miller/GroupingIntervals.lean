/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer009

/-!
# Tests by finite intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerGrouping

open TransitiveModel

/-- The set contains intervals prescribed by f arbitrarily far out. -/
def Intervals (f a : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧
    ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply f n → i ∈ a

end TopologyByExample.Forcing.MillerGrouping
