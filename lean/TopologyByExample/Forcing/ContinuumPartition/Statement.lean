/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.WeakCompact

/-!
# The continuum partition principle in a transitive model

An ordinal of size continuum witnesses the arithmetic bounds and the
partition relation. An arbitrary set encodes a colouring via the ordered
pairs that belong to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet TransitiveModel

/-- Either an uncountable set omits every forward edge of the relation,
or some cofinal set has a common later neighbour for each countable subfamily. -/
def PartitionAtIn (M : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ∀ T ∈ M, (∃ S ∈ M, S ⊆ κ ∧ ¬ IsCountableIn M S ∧
    ∀ i ∈ S, ∀ j ∈ S, i ∈ j → pair i j ∉ T) ∨
    ∃ S ∈ M, StrictlyCofinalIn κ S ∧
      ∀ D ∈ M, D ⊆ S → IsCountableIn M D → ∃ j ∈ κ, ∀ i ∈ D, i ∈ j ∧ pair i j ∈ T

/-- The continuum partition principle using an ordinal as index set. -/
def ContinuumPartitionIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ κ ∈ M, IsOrdinal κ ∧ HasInjectionIn M κ (powersetIn M omega) ∧
    HasInjectionIn M (powersetIn M omega) κ ∧
    (∀ i ∈ κ, HasInjectionIn M (powersetIn M i) κ) ∧ PartitionAtIn M κ

end TopologyByExample.Forcing
