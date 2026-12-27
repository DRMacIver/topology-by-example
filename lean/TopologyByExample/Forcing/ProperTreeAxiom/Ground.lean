/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.ProperTreeAxiom.SmallForcing
import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.Cohen.ClubGuessing
import TopologyByExample.Forcing.Cohen.NSVTower
import TopologyByExample.Forcing.Collapse.ToAlephOne
import TopologyByExample.Forcing.CountablyClosed.Diamond
import TopologyByExample.Forcing.CountablyClosed.DiamondNames
import TopologyByExample.Forcing.CountablyClosed.Models
import TopologyByExample.Forcing.Iteration.CS.ExtendGeneric
import TopologyByExample.Forcing.LargeCardinals.StageClosure
import TopologyByExample.Forcing.LargeCardinals.UltrapowerSets
import TopologyByExample.Forcing.LargeCardinals.UltrapowerSubsets
import TopologyByExample.Forcing.Names.MixTwo
import TopologyByExample.Forcing.Names.PairFormula
import TopologyByExample.Forcing.ProperForcingAxiom.Collapses
import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
import TopologyByExample.Forcing.ProperForcingAxiom.Graph
import TopologyByExample.Forcing.ProperForcingAxiom.Holds
import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
import TopologyByExample.Forcing.ProperForcingAxiom.Lift
import TopologyByExample.Forcing.ProperForcingAxiom.MixNames
import TopologyByExample.Forcing.ProperForcingAxiom.Powers
import TopologyByExample.Forcing.ProperForcingAxiom.Reflection
import TopologyByExample.Forcing.ProperForcingAxiom.Size
import TopologyByExample.Forcing.ProperForcingAxiom.StageFormulas
import TopologyByExample.Forcing.ProperForcingAxiom.Stages
import TopologyByExample.Forcing.ProperForcingAxiom.Ultrapower
import TopologyByExample.Forcing.ProperForcingAxiom.UltrapowerProper

/-!
# A supercompact cardinal and a coherent Souslin tree

Let `κ` be a supercompact cardinal in a countable transitive model. The poset of countable partial
functions from `ω₁` to `2` has size less than `κ`, so that `κ` is supercompact in its extension. The
diamond principle holds there, and so there is a Souslin tree whose nodes of the same level differ
at finitely many places only.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

/-- Elements of `V_κ` have size less than `κ` if `κ` is supercompact. -/
theorem exists_hasInjectionIn_of_mem_vStageIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ y : ZFSet.{u}} (hSC : IsSupercompactIn M κ) (hy : y ∈ vStageIn M κ) :
    ∃ γ ∈ κ, HasInjectionIn M y γ := by
  have hκ := hSC.1
  have ho := hSC.2.2.1.1.1
  obtain ⟨hyM, hr⟩ := (mem_vStageIn_iff hκ ho).mp hy
  let α : ZFSet.{u} := y.rank.toZFSet
  have hα : α ∈ κ := by
    rw [← ho.toZFSet_rank_eq]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hr
  have hαM : α ∈ M := trans hκ hα
  have hαo := ho.mem hα
  obtain ⟨γ, hγ, hi⟩ := exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  refine ⟨γ, hγ, hasInjectionIn_trans hyM (vStageIn_mem hαM) (trans hκ hγ)
    (hasInjectionIn_of_subset hyM fun z hz ↦ (mem_vStageIn_iff hαM hαo).mpr ⟨trans hyM hz, ?_⟩) hi⟩
  rw [show α.rank = y.rank from Ordinal.rank_toZFSet _]
  exact ZFSet.rank_lt_of_mem hz

/-- **A ground model.** A countable transitive model with a supercompact cardinal `κ` has a generic
extension by a countably closed poset in which `κ` is supercompact, the diamond principle holds,
and there is a coherent Souslin tree. -/
theorem exists_supercompact_coherent_souslin (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      IsCountablyClosedIn M.carrier P ∧ IsSupercompactIn (M.extend P hG).carrier κ ∧
      DiamondIn (M.extend P hG).carrier ∧
      ∃ W ∈ (M.extend P hG).carrier, IsBinarySouslinTreeIn (M.extend P hG).carrier W ∧
        Coherent W := by
  have hκ := hSC.1
  have hω := hSC.2.1
  have hc := hSC.2.2.1.1
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  let P := addOmega1Poset M.carrier (zfNat 1) h1
  have hV {x} (hx : x ∈ κ) : x ∈ vStageIn M.carrier κ :=
    (mem_vStageIn_iff hκ hc.1).mpr ⟨trans hκ hx, ZFSet.rank_lt_of_mem hx⟩
  have hn (n : ℕ) : zfNat.{u} n ∈ κ := hc.1.isTransitive.mem_trans (zfNat_mem_omega n) hω
  have hp := prod_mem_vStageIn hκ hω hc (prod_mem_vStageIn hκ hω hc (hV (hn 1))
    (hV (aleph1In_mem_of_isSupercompactIn hSC))) (hV (hn 2))
  have hP : P.P ∈ vStageIn M.carrier κ :=
    subset_mem_vStageIn hκ hc P.P_mem (fun p hp' ↦
      let h := (mem_addOmega1Poset_P h1).mp hp'
      (mem_powersetIn ((mem_vStageIn_iff hκ hc.1).mp hp).1).mpr ⟨h.1, h.2.1⟩)
      (powersetIn_mem_vStageIn hκ hω hc hp)
  obtain ⟨γ, hγ, hi⟩ := exists_hasInjectionIn_of_mem_vStageIn hSC hP
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hD := addOmega1Poset_forces_diamondIn M h1 (zfNat_mem_iff.mpr Nat.zero_lt_one) hG
  obtain ⟨W, hW, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  exact ⟨P, G, hG, addOmega1Poset_isCountablyClosed h1,
    isSupercompactIn_extend_of_small hSC P hγ hi hG, hD, W, hW, hT, coherent_of_merging hW hT hm⟩

end TopologyByExample.Forcing
