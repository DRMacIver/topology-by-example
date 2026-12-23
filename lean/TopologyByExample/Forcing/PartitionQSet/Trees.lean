/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.PartitionQSet.Preserve
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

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

/-- The iterand for a decoded tree preserves lines. -/
theorem preservesLines_treeStage {N : CTM.{u}} {X w k c g : ZFSet.{u}} {hX : X ∈ N.carrier}
    {hw : w ∈ N.carrier} {hk : k ∈ N.carrier} {hc : c ∈ N.carrier} {hg : g ∈ N.carrier}
    (C Ω B Y : ZFSet.{u}) :
    PreservesLines N.carrier (treeStage N.carrier hX hw hk hc hg) C Ω B Y := by
  by_cases h : BoundedQSet.IsTask N.carrier w (treeOf N.carrier X w k c g)
  · rw [treeStage_tree h]
    exact preservesLines_of_totallyProper (totallyProper_souslinTree _ h.2)
  · rw [treeStage_one h]
    exact preservesLines_of_single (fun _ hp ↦ ZFSet.mem_singleton.mp hp) C Ω B Y

/-- The iteration of the decoded trees supplies forcings which preserve lines. -/
theorem supplies_tree_preservesLines (M : CTM.{u}) {k b : ZFSet.{u}} (hk : k ∈ M.carrier)
    (hb : b ∈ M.carrier) (C Ω B Y : ZFSet.{u}) :
    Supplies (treeSpec M hk hb) fun N Q ↦ PreservesLines N.carrier Q C Ω B Y :=
  (treeData M hk).supplies_spec hb fun _ hN _ _ hc hg ↦
    preservesLines_treeStage (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
      (hc := hc) (hg := hg) C Ω B Y

end TopologyByExample.Forcing.PartitionQSet
