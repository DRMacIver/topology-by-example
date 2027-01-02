/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeUnique
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ArrayNames
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Rows
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# The uniform formula for reading product conditions

The order on codes, including the default value, is first order in the table.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode

open Forcing Forcing.TransitiveModel Atoms

open Forcing.FormulaMeta
open Forcing.TreePoset (Uniform)

private theorem uniform_has : Uniform.{u} fun _ _ ρ ↦ Has (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Has
  uform_auto

private theorem uniform_graph : Uniform.{u} fun _ _ ρ ↦ Graph (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Graph
  uform_auto [uniform_has]

private theorem uniform_names : Uniform.{u} fun _ _ ρ ↦ Names (ρ 0) (ρ 1) (ρ 2) := by
  unfold Names
  uform_auto [uniform_graph, uniform_has]

private theorem uniform_leaf : Uniform.{u} fun V _ ρ ↦ Leaf V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Leaf
  uform_auto [uniform_names]

private theorem uniform_slot : Uniform.{u} fun V _ ρ ↦ Slot V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Slot Match
  uform_auto [uniform_leaf]

private theorem uniform_item :
    Uniform.{u} fun V _ ρ ↦ Item V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Item label mark
  uform_auto [uniform_slot]

private theorem uniform_valid :
    Uniform.{u} fun V _ ρ ↦ Valid V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Valid Match
  uform_auto [uniform_item, Factor.uniform_legal]

theorem uniform_value :
    Uniform.{u} fun V _ ρ ↦ Value V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Value
  uform_auto [uniform_valid]

/-- The order in a product after evaluation. -/
def Pull (V : Set ZFSet.{u}) [TransitiveModel V] (d L g T W R : ZFSet.{u}) : Prop :=
  ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R ↔
    ∃ p ∈ V, ∃ q ∈ V, Value V d L g T x p ∧ Value V d L g T y q ∧
      Factor.OrderEntry V L T (ZFSet.pair p q)

theorem uniform_pull :
    Uniform.{u} fun V _ ρ ↦ Pull V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Pull
  uform_auto [uniform_value, Factor.uniform_entry]

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode
