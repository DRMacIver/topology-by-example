/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.ForestValues
public import TopologyByExample.Forcing.ForestSystems.PowerGround
public import TopologyByExample.Forcing.ForestSystems.FinalModel
public import TopologyByExample.Forcing.LadderRows.Ground
public import TopologyByExample.Forcing.LadderRows.Last
public import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact L-spaces and ladder uniformisation without Souslin trees

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

open ProperIteration ProperPreservation RowHitting UniverseProfile LadderPoset
  PartitionForcing.Different PartitionPromise Approximation

variable {M : CTM.{u}} {L S : ZFSet.{u}} {A F : CSIterSpec M (aleph2In M.carrier)}

/-- Both choices of the partition coordinate have the same forest and ladder stages.
Only the forcing at limit stages changes. -/
theorem exists_forestMix_model (hground : IsGround M.carrier true)
    (h : IsGroundNodes M.carrier S) (hs : IsSplittingNodes M.carrier S)
    (hf : SuppliesForest F) (hpic : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hreal : Supplies A AddsReal) (hb : Supplies A GivesBounding)
    (ht : Supplies A KeepsTight) (P : Bool)
    (hpart : ∀ {E L : ZFSet.{u}} (D : System M.carrier E L),
      CHStages (forestMix D A (wideAt M) F) →
      ∀ G, ∀ hg : IsGeneric (csIterPoset M (forestMix D A (wideAt M) F)
        (ZFSet.mem_insert _ _)) G, P ↔ ClosedPartitionIn (M.extend _ hg).carrier)
    (power : Bool) :
    ∃ N : CTM.{u}, (withoutQSet power false true false false false true false P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      CompactLSpaceIn N.carrier := by
  obtain ⟨E, L, l, T, D, hL, hl, hE, hTM, hT, hd⟩ := LadderPoset.exists_ground hground.diamond
  let X := forestMix D A (wideAt M) F
  have ha : CHStages X := forestMix_chStages D hf hground.ch hpic
    (supplies_wide_isPicIn M _ _) hTM hT hd
  obtain ⟨G, hg, -⟩ := exists_generic M (csIterPoset M X (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hbound := forestMix_bounding D hf ha hg hb (supplies_wide_givesBounding M _ _)
  have hval := forestMix_values D hground.ch ha hg hbound (hpart D ha _ hg)
  have hc := ha.continuumEqAleph2In hg hreal.cofinally_limit
  have hU := ladderUniformisationIn_last ha
    (D.supplies_uniformisesStep _ _).cofinally_limitSucc D.index_mem hl hE hL hg
  exact exists_uniformity_noTree_compactLSpace hground h ha hg hval hc
    (forestMix_noTree D hf ha hg) hU hbound (forestMix_tightAt D hf ha hg h hs ht
      (supplies_wide_keepsTight _ _) hTM hT hd) power

assert_standard_axioms exists_forestMix_model

end TopologyByExample.Forcing.CompactLSpaces
