/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Basic
public import TopologyByExample.Forcing.AlphaModels.LevelMeasures
public import TopologyByExample.Forcing.Model.Sections

/-!
# Sets of tests for the finite measures

The early stage will supply, for each countable list of tests, a member
of the given family whose associated set of measure codes meets all
the tests. The family itself need only belong to the final model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel

open PartitionTight SummableLaver

/-- A set of codes meeting every row of a single level. -/
def Good (W : ZFSet.{u}) : Prop :=
  W ⊆ ZFSet.omega ∧ ∃ b ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, ZFSet.pair b (ZFSet.pair m i) ∈ measureRows ∧ i ∈ W

/-- A single member of the family suffices for the good rows of any given table in `V`. -/
def Catches (V : Set ZFSet.{u}) (K : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ ZFSet.prod ZFSet.omega ZFSet.omega →
    ∃ a : Set ℕ, natSet a ∈ K ∧ ∀ n ∈ ZFSet.omega, Good (natSection D n) →
      ∃ i ∈ natSection D n, i ∈ natSet (hit a)

end TopologyByExample.Forcing.Nonmeagre
