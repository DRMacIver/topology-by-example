/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoinChains.Fusion
public import TopologyByExample.Forcing.CompactChains.Last.Compact
public import TopologyByExample.Forcing.CompactChains.Last.Splitting
public import TopologyByExample.Forcing.PointChains.Last
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.NoNewReals.GCH

/-!
# Three point principles with cofinally many free bits

Combine the single and paired lists of names with copies of the
countably closed matrix order. The resulting iteration admits uniform
extensions of filters at every height. Its last model satisfies GCH
and the three point principles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoinChains

open TransitiveModel ProperIteration NoNewReals
open CompactPoints.Cells (Paired succ_not_mem_limits)
open PointProduct.Single (free_of_sites)

/-- A point iteration with small conditions, uniform filter extensions
and cofinally many coordinates admitting a choice of either bit. -/
theorem exists_iteration {M : CTM.{u}} (hg : GCHIn M.carrier) :
    ∃ (A : CSIterSpec M (aleph2In M.carrier)) (o : ZFSet.{u}), CHStages A ∧
      (∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
        (csIterPoset M A hα).P ⊆ PartitionForcing.Small M.carrier) ∧
      ChainIter A o ∧ (∀ θ K c (hc : c ∈ aleph2In M.carrier), ExtendsAt A o θ K hc) ∧
      Cofinally A (fun _ Q ↦ ∃ R, Bits Q R) ∧
      ∀ G (hG : IsGeneric (full A) G), GCHIn (M.extend _ hG).carrier ∧
        PointFamiliesFreeIn (M.extend _ hG).carrier ∧
        SplittingFarHasFreeSequenceIn (M.extend _ hG).carrier ∧
        SeqCompactPointsFullIn (M.extend _ hG).carrier := by
  obtain ⟨b, hb, I, hI, hlim, hb₁, hb₂⟩ := LadderChains.exists_book hg
  let A := iteration hb hI
  let S := emptySystem M.carrier
  have hCH := gchIn_implies_chIn hg
  have hs : IsStationaryIn M.carrier (aleph1In M.carrier) := by
    refine ⟨fun _ h ↦ h, fun C _ hc ↦ ?_⟩
    obtain ⟨β, hβ, -⟩ := hc.2.1 ∅ zero_mem_aleph1
    exact ⟨β, hc.1 hβ, hβ⟩
  have ha : CHStages A := LadderChains.stages S hb hI hCH aleph1In_mem hs
    fun _ _ ↦ ZFSet.notMem_empty _
  have hsm := LadderChains.small S hb hI ha
  obtain ⟨o, hc, he⟩ := uniform hb hI ha hg hlim
  refine ⟨A, o, ha, hsm, hc, he, cofinally_bits hb hI ha hg, fun G hG ↦ ?_⟩
  have hf := hc.fusion_of_steps fun c h θ K ↦ he θ K c h
  have hn {α} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) := hf.noNew hα
  let P : Paired hb A := .ofOrders hb (fun i ↦ IsLimitOrdinal i ∧ i ∉ I)
    (fun _ ↦ ha) (fun _ ↦ hsm) hn
    (fun hβ h ↦ .trans (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ, pairStage_limit h.1⟩))
      (.trans (.mix_right _ h.2) (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ, h.1⟩))))
    (fun {β} hβ h ↦ by
      have hβ' := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 β hβ
      have hnot : insert β β ∉ I := fun hi ↦
        succ_not_mem_limits (ZFSet.mem_sep.mpr ⟨hβ', hlim _ hi⟩)
      exact .trans (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ', pairStage_succ h.1⟩))
        (.trans (.mix_right _ hnot) (.mix_right _ succ_not_mem_limits)))
  refine ⟨(hn _).gchIn_of_small hG hg ha.aleph2CC (hsm _ _),
    free_of_sites hCH hb₁ ha (hn _) hsm hG hb ?_,
    P.splitting hCH hb₂ hG, P.compact hCH hb₂ hG⟩
  exact fun i hi h ↦ .trans (.mix_left _ (ZFSet.mem_sep.mpr ⟨hi, pairStage_limit (hlim i h)⟩))
    (.mix_left _ h)

assert_standard_axioms exists_iteration

end TopologyByExample.Forcing.CoinChains
