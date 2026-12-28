/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.LadderRows.Hits
public import TopologyByExample.Forcing.MixedRows.Construction
import TopologyByExample.Forcing.LadderRows.Collapse
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.LadderRows.Stationary
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate

/-!
# Models with ladder uniformisation

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, fix a ladder system on a stationary
set of indices disjoint from another stationary set. The countable support iteration of length
`ω₂` mixes uniformisation with one or two posets satisfying the isomorphism condition. These
posets preserve Souslin trees and systems with hits of some common width. The first adds
reals. One can either retain a Souslin tree
of the ground model or destroy all Souslin trees at cofinally many stages. Finally an optional
collapse of `2^ℵ₁` adds no sequences of length `ω₁`, so uniformisation persists along with
the ground model countably compact dense system.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel ProperIteration ProperPreservation RowHitting UniverseProfile
  PartitionForcing.Different SubOstaszewski

variable {M : CTM.{u}} {E L T : ZFSet.{u}} {A B : CSIterSpec M (aleph2In M.carrier)}
  {tree : Bool}

/-- The choice of the remaining odd stages decides Souslin's hypothesis. -/
theorem System.mixedTwo_tree (S : System M.carrier E L) (hM : DiamondIn M.carrier)
    (hA : Supplies A PreservesSouslin) (hB : Supplies B PreservesSouslin)
    (hTM : T ∈ M.carrier) (hT : IsStationaryIn M.carrier T) (hd : ∀ δ ∈ T, δ ∉ E)
    (hAll : CHStages (S.mixedTwo tree A B)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (S.mixedTwo tree A B) (ZFSet.mem_insert _ _)) G) :
    tree ↔ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  cases tree
  · refine iff_of_false Bool.false_ne_true (hAll.not_existsBinarySouslinTreeIn hG ?_)
    intro α hα
    obtain ⟨β, hβ, hαβ, h⟩ := (supplies_treePoset_destroys A.κ_mem A.κ_ord).cofinally_not_limitSucc
      (A := S.spec A.κ_mem A.κ_ord) (C := limitMix A B) α hα
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ h hβ _ hK
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  · obtain ⟨W, hW, hWS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM
    refine iff_of_true rfl ⟨W, subset_genericExtension _ hG.one_mem hW,
      souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦ ?_) hW hWS _
        (ZFSet.mem_insert _ _) G hG⟩
    have hS := S.supplies_preservesSouslin A.κ_mem A.κ_ord hd
    exact PartitionPromise.alternate_stage
      (Φ := fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier →
        IsStationaryIn N.carrier T → PreservesSouslin N Q)
      ((supplies_limitMix hA hB).mono fun _ _ h _ _ ↦ h) (supplies_limitSuccMix hS hS) hγ hK
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hγ) hK)
      (hT.extend hTM (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hγ)) hK)
      H hH W (subset_genericExtension _ hK.one_mem hW)

end TopologyByExample.Forcing.LadderPoset

namespace TopologyByExample.Forcing.MixedRows

open TransitiveModel ProperIteration UniverseProfile LadderPoset SubOstaszewski

variable {s b d c n P Q : Bool} {J : CTM.{u} → Prop}

/-- Use the odd stages for ladder uniformisation, optionally destroying
all Souslin trees. The compact dense system survives both choices. -/
theorem Construction.ladder_with (h : Construction s b d c n P Q J) (power tree : Bool) :
    ∃ N : CTM.{u}, (withoutQSet power tree s b d c n P Q).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ J N := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨A, B, w, ha, hr⟩ := h M hM.ch
  obtain ⟨E, L, l, T, S, hL, hl, hE, hTM, hT, hd⟩ := exists_ground hM.diamond
  have hAll := S.mixedTwo_tame tree hM.ch ha.picLeft ha.picRight hTM hT hd
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (S.mixedTwo tree A B)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hG ha.real.cofinally_limit
  have ht := S.mixedTwo_tree hM.diamond ha.treesLeft ha.treesRight hTM hT hd hAll hG
  let C := S.spec A.κ_mem A.κ_ord
  let F := limitSuccMix C (if tree then C else TreePoset.iterSpec M A.κ_mem A.κ_ord)
  have hf : TotalStages F := by
    refine supplies_limitSuccMix (S.supplies_totallyProper _ _) ?_
    split
    · exact S.supplies_totallyProper _ _
    · exact supplies_treePoset_totallyProper _ _
  have hR := hr F hf hAll G hG
  obtain ⟨N, hN, hWN, hh⟩ := hR.values.exists_withoutQSet hc
    (hAll.not_powerAleph1EqContinuumIn hG (hM.large rfl)) ht power
  have := (M.extend _ hG).model
  exact ⟨N, hh, hN.continuumEqAleph2In hc,
    hWN.ladderUniformisationIn (ladderUniformisationIn_last hAll
      (S.supplies_uniformisesStep _ _).cofinally_limitSucc S.index_mem hl hE hL hG),
    (hWN.existsHitSystemIn ha.width (existsHitSystemIn_iteration ha.width hM.diamond hAll.proper
      (S.mixedTwo_keepsHit ha.hitsLeft ha.hitsRight hTM hT hd hAll) hG)).existsCompactDenseSystemIn
        ha.width, hR.extra N hN.sameReals⟩

/-- Ladder uniformisation and a compact dense system with the prescribed profile. -/
theorem Construction.ladder (h : Construction.{u} s b d c n P Q) (power tree : Bool) :
    ∃ N : CTM.{u}, (withoutQSet power tree s b d c n P Q).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨N, hN, hc, hl, hd, -⟩ := h.ladder_with power tree
  exact ⟨N, hN, hc, hl, hd⟩

end TopologyByExample.Forcing.MixedRows
