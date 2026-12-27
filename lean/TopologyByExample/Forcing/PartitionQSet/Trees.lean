/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.FarRelationRows.TotallyProper
public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.PartitionQSet.Preserve
import TopologyByExample.Forcing.PartitionTight.TotallyProper

/-!
# Souslin trees preserve lines

Forcing with a Souslin tree is totally proper: below each node there is a node which is generic for
a given countable submodel, and above this node there is one which decides which nodes of the
submodel belong to the generic branch. So Souslin trees have the one-step preservation property for
lines.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet ProperIteration
open RowHitting (TotallyProper)

/-- The iterand for a decoded tree is totally proper. -/
theorem totallyProper_treeStage {N : Set ZFSet.{u}} [TransitiveModel N] {X w k c g : ZFSet.{u}}
    {hX : X ∈ N} {hw : w ∈ N} {hk : k ∈ N} {hc : c ∈ N} {hg : g ∈ N} :
    TotallyProper N (treeStage N hX hw hk hc hg) := by
  by_cases h : BoundedQSet.IsTask N w (treeOf N X w k c g)
  · rw [treeStage_tree h]
    exact FarRelationRows.totallyProper_souslinTree _ h.2
  · rw [treeStage_one h]
    exact RowHitting.totallyProper_onePoint _

/-- The iterands for decoded trees are totally proper. -/
theorem supplies_tree_totallyProper (M : CTM.{u}) {k b : ZFSet.{u}} (hk : k ∈ M.carrier)
    (hb : b ∈ M.carrier) : Supplies (treeSpec M hk hb) fun N Q ↦ TotallyProper N.carrier Q :=
  (treeData M hk).supplies_spec hb fun _ hN _ _ hc hg ↦
    totallyProper_treeStage (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
      (hc := hc) (hg := hg)

/-- The iteration of the decoded trees supplies forcings which preserve lines. -/
theorem supplies_tree_preservesLines (M : CTM.{u}) {k b : ZFSet.{u}} (hk : k ∈ M.carrier)
    (hb : b ∈ M.carrier) (C Ω B Y : ZFSet.{u}) :
    Supplies (treeSpec M hk hb) fun N Q ↦ PreservesLines N.carrier Q C Ω B Y :=
  (supplies_tree_totallyProper M hk hb).mono fun _ _ h ↦ preservesLines_of_totallyProper h

end TopologyByExample.Forcing.PartitionQSet
