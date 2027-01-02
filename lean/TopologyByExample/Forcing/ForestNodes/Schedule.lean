/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Rule
public import TopologyByExample.Forcing.TraceForest.NoTree
public import TopologyByExample.Forcing.FreeTower.Schedule
public import TopologyByExample.Forcing.PnRows.CentredStep
public import TopologyByExample.Forcing.TreeCentred.Iteration
import TopologyByExample.Forcing.Iteration.Iterand.Mix
import TopologyByExample.Forcing.IndependentSplitting.GenericBook
import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.PnRows.Thin

/-!
# Mixing common specialisation with centred orders

At limit ordinals use the numbered forest rule. At successor ordinals alternate two companion
rules. Each rule is used cofinally often. Once the companion orders are known to be σ-centred,
the iteration preserves the node system.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel FreeTower ProperIteration MixedTower GenericLSpace
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {A ρ S α : ZFSet.{u}} {B : Book M} {L R : Book.Rule M}

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier

/-- The selected order at this stage is σ-centred in every prefix extension. -/
def CentredAt (B : Book M) {α : ZFSet.{u}} (hα : α ∈ κ) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    IsCentredOrder (M.extend _ hK).carrier W (B.rel hα K)

/-- Three cofinal classes of stages. The two companion rules may coincide. -/
structure ForestSchedule (B : Book M) (A ρ : ZFSet.{u}) (L R : Book.Rule M) : Prop where
  listing : ρ ∈ M.carrier
  finite : IsFiniteListing W ρ
  special : TraceForest.CofinalSpecial B A
  left : Late B L
  right : Late B R
  step : ∀ α, ∀ hα : α ∈ κ, Uses B (forestRule A ρ) hα ∨ Uses B L hα ∨ Uses B R hα

/-- Reserve the limit ordinals for specialisation and alternate the companion rules on
the successors. -/
theorem exists_forestSchedule (h : TraceForest.Ground M A) (hl : L.Followable)
    (hr : R.Followable) :
    ∃ B : Book M, ∃ ρ, ForestSchedule B A ρ L R := by
  obtain ⟨ρ, hρ, hf⟩ := exists_finiteListing M.carrier
  obtain ⟨B, hb⟩ := ((followable_forest h hρ hf).on_stages
    (hl.on_stages hr (evens_mem aleph2In_mem)) limitStages_mem).exists_book
  refine ⟨B, ρ, hρ, hf, fun γ hγ ↦ ?_, fun γ hγ ↦ ?_, fun γ hγ ↦ ?_, fun α hα ↦ ?_⟩
  · obtain ⟨α, ha, hγα⟩ := exists_limitStage_above hγ
    have hα := limitStages_subset ha
    exact ⟨α, hα, hγα, fun K hK ↦ ((hb α hα).choose_spec.2.1 ha K hK).1⟩
  · obtain ⟨α, ha, hs, ho⟩ := (exists_even_odd (succ_mem_aleph2In hγ)).2
    have hα := succ_mem_aleph2In ha
    obtain ⟨F, hF, -, h⟩ := hb _ hα
    exact ⟨_, hα, ZFSet.mem_insert_of_mem _ (hs (ZFSet.mem_insert _ _)), F, hF,
      (h (insert_notMem_limitStages _)).1 ((succ_mem_evens ha hα).mpr ho)⟩
  · obtain ⟨α, ha, hs, he⟩ := (exists_even_odd (succ_mem_aleph2In hγ)).1
    have hα := succ_mem_aleph2In ha
    obtain ⟨F, hF, -, h⟩ := hb _ hα
    exact ⟨_, hα, ZFSet.mem_insert_of_mem _ (hs (ZFSet.mem_insert _ _)), F, hF,
      (h (insert_notMem_limitStages _)).2 fun hx ↦ (succ_mem_evens ha hα).mp hx he⟩
  obtain ⟨F, hF, ht, h⟩ := hb α hα
  by_cases ha : α ∈ limitStages M.carrier
  · exact .inl ⟨F, hF, ht ha⟩
  by_cases he : α ∈ evens κ
  · exact .inr (.inl ⟨F, hF, (h ha).1 he⟩)
  exact .inr (.inr ⟨F, hF, (h ha).2 he⟩)

theorem CentredAt.good {hα : α ∈ κ} (h : CentredAt B hα) : B.Good α :=
  (B.good_iff hα).mpr fun K hK ↦ (h K hK).isCccOrder

theorem forest_good {hα : α ∈ κ} (h : Uses B (forestRule A ρ) hα) :
    B.Good α := by
  refine (B.good_iff hα).mpr fun K hK ↦ ?_
  have hc := (h.choose_spec.2 K hK).1.1
  rwa [B.aleph1_stage _ hK] at hc

theorem forest_traces {hα : α ∈ κ} (h : Uses B (forestRule A ρ) hα)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    CountableTraces W (B.rel hα K) := by
  have ht := (h.choose_spec.2 K hK).1.2.1
  rwa [B.aleph1_stage _ hK] at ht

/-- The witness for covered nodes is in the very same extension in which the cofinal
specialisations eliminate Souslin trees. -/
theorem ForestSchedule.covered (h : ForestSchedule B A ρ L R)
    (hS : IsGroundNodes M.carrier S) (hs : IsSplittingNodes M.carrier S)
    (hc : CatchesTasks M.carrier S)
    (hcentred : ∀ α, ∀ hα : α ∈ κ, Uses B L hα ∨ Uses B R hα → CentredAt B hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    CoveredNodesIn (M.extend _ hG).carrier := by
  have ht := isThinning_nodeClass hS hs hc
  refine B.coveredNodesIn B.index_top (HasCentred.iterate hS ?_ B.index_top) hS hG
  intro α hα hp
  rcases h.step α hα with h' | h'
  · exact hp.next_of_forest B hα ht h.listing h.finite fun K hK ↦ (h'.choose_spec.2 K hK).2
  exact hp.next_of_centredOrder B hα (hcentred α hα h')

end TopologyByExample.Forcing.PnRows
