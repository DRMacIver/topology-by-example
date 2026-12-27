/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tree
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

/-- Forcing with a Souslin tree is totally proper. -/
theorem totallyProper_souslinTree {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}}
    (hS : S ∈ V) (hT : IsBinarySouslinTreeIn V S) :
    TotallyProper V (b3SouslinTreePoset S hS hT) := by
  intro θ hθ hr h1 hp N hn hP hl t ht htN
  have hle (s t : ZFSet.{u}) := b3SouslinTreePoset_le_iff hS hT (s := s) (t := t)
  obtain ⟨y, -, hyt, -, hy⟩ := isProperIn_of_hasCCC _ (b3SouslinTreePoset_hasCCC S hS hT)
    θ hθ hr h1 hp N hn hP hl t ht htN
  have hNV : N ∈ V := hn.1
  obtain ⟨z, hz, hyz, h⟩ := hT.exists_settling hS hNV hn.2.1
    (P := fun D x ↦ ∃ d ∈ D, d ∈ N ∧ d ⊆ x) (by zfdef)
    (fun _ _ _ _ _ _ hyz ⟨d, hd, hdN, h⟩ ↦ ⟨d, hd, hdN, fun _ hz ↦ hyz (h hz)⟩) hyt.mem_left
  have hzy := (hle z y).mpr ⟨hz, hyt.mem_left, hyz⟩
  refine ⟨z, hzy.trans hyt, fun D hD hs hden ↦ ?_⟩
  rcases h D hD with ⟨d, hd, hdN, hdz⟩ | h
  · exact ⟨d, hd, hdN, (hle z d).mpr ⟨hz, hs hd, hdz⟩⟩
  · obtain ⟨d, hd, v, hv, hvz, hvd⟩ := hy D hD hs hden z hzy
    obtain ⟨hd, hdN⟩ := ZFSet.mem_inter.mp hd
    exact (h v hv ((hle _ _).mp hvz).2.2 ⟨d, hd, hdN, ((hle _ _).mp hvd).2.2⟩).elim

/-- The iterand for a decoded tree is totally proper. -/
theorem totallyProper_treeStage {N : Set ZFSet.{u}} [TransitiveModel N] {X w k c g : ZFSet.{u}}
    {hX : X ∈ N} {hw : w ∈ N} {hk : k ∈ N} {hc : c ∈ N} {hg : g ∈ N} :
    TotallyProper N (treeStage N hX hw hk hc hg) := by
  by_cases h : BoundedQSet.IsTask N w (treeOf N X w k c g)
  · rw [treeStage_tree h]
    exact totallyProper_souslinTree _ h.2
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
