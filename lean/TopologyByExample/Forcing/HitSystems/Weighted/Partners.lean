/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Instance
public import TopologyByExample.Forcing.GradedFull.SmallSpec
public import TopologyByExample.Forcing.HitSystems.Weighted.Steps
public import TopologyByExample.Forcing.MeasuredQSet.Params
public import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.BoundedQSet.Mixed
import TopologyByExample.Forcing.HitSystems.Generic
import TopologyByExample.Forcing.HitSystems.Weighted.Creature
import TopologyByExample.Forcing.HitSystems.Weighted.Laver
import TopologyByExample.Forcing.HitSystems.Weighted.Mathias
import TopologyByExample.Forcing.HitSystems.Weighted.Tree

/-!
# Weighted hits for the four kinds of stage

Laver and Mathias forcing preserve weighted hits directly. The splitting tasks
use the thinning property of the system of labels. For the small poset destroying
Souslin trees, lift the generic to the poset of all conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel ProperIteration CreatureModel CreatureQSet
open PartitionForcing PartitionForcing.Different PartitionForcing.SmallTrees

variable {M : CTM.{u}}

theorem supplies_laver_keeps : Supplies (laverIterSpec M) (Keeps M) :=
  supplies_laver.mono fun _ _ h ↦ h ▸ fun _ _ hT hd hf _ hH ↦ isWeightedIn_laver hT hd hf hH

theorem supplies_mathias_keeps : Supplies (mathiasIterSpec M) (Keeps M) :=
  supplies_mathias.mono fun _ _ h ↦ h ▸ fun _ _ hT hd hf _ hH ↦ isWeightedIn_mathias hT hd hf hH

theorem supplies_smallTree_keeps : Supplies (smallTreeSpec M) (Keeps M) := by
  refine (supplies_smallTree M).mono fun N Q h hw ↦ ?_
  rw [h, hw, codedAt_aleph1]
  intro T hT hd hf H hH
  obtain ⟨G, hG, he⟩ := isThinning_codedPoset.exists_extend hH
  exact (congrArg (fun W : CTM.{u} ↦ IsWeightedIn W.carrier T) he).mp
    (isWeightedIn_treePoset hT hd hf hG)

theorem supplies_fullDescribed_keeps {D : Params M.carrier} {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (ht : D.sys.Thins) : Supplies ((fullDescribed D).spec hb) (Keeps M) :=
  (fullDescribed D).supplies_spec hb fun N hN _ _ hc hg _ _ hZ hs hf _ hH ↦
    Params.poset_isWeightedIn N hN omega_mem (BoundedQSet.target_mem (hN aleph1In_mem) hc hg)
      ht hZ hs hf hH


end TopologyByExample.Forcing.SubOstaszewski.Weighted
