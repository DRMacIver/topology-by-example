/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoinChains.Decisions
public import TopologyByExample.Forcing.LadderChains.Iteration

/-!
# Uniform extension at all heights of the point iteration

Use the empty ladder system at coordinates outside the slots reserved
for point families. Countable closure of the order in the copy allows
the same table of parameters at all heights. At every double successor
the order has a table of free bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoinChains

open TransitiveModel ProperIteration NoNewReals CompactPoints.Cells
open PointProduct.Single (eligible pointChoice)

variable {M : CTM.{u}} {b I : ZFSet.{u}} (hb : b ∈ M.carrier) (hI : I ∈ M.carrier)

/-- Use the ladder schedule with no guessing constraints. -/
abbrev iteration : CSIterSpec M (aleph2In M.carrier) :=
  LadderChains.iteration (emptySystem M.carrier) hb hI

local notation "κ" => aleph2In M.carrier

private theorem top : TopName (iteration hb hI) (ZFSet.prod κ {∅}) := by
  refine .constant (empty_mem _) fun i hi ↦ ?_
  rw [csIterStageQ_Qone]
  by_cases hs : i ∈ slots κ
  · by_cases h : i ∈ I <;>
      simp only [iteration, LadderChains.iteration, mix, hs, h, ite_true, ite_false, partners_one]
    rfl
  simp only [iteration, LadderChains.iteration, mix, hs, ite_false]
  rfl

variable (ha : CHStages (iteration hb hI)) (hg : GCHIn M.carrier)

include ha hg

private theorem free {i : ZFSet.{u}} (hi : i ∈ κ) (hs : i ∉ slots κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (before (iteration hb hI) hi) G) :
    let Q := (csIterStageQ M (iteration hb hI) hi).eval hG
    IsCountablyClosedIn (M.extend _ hG).carrier Q ∧ ∃ R, Bits Q R := by
  let S := emptySystem M.carrier
  have hsm := LadderChains.small S hb hI ha
  obtain ⟨π, C⟩ := S.isCopy_of_smallSpec ha hg (hsm _ _) (.mix_right _ hs) hi hG
  exact ⟨closed C, exists_bits C⟩

/-- No height restrictions are needed for extending the filters at any coordinate. -/
theorem uniform (hlim : ∀ i ∈ I, IsLimitOrdinal i) :
    ∃ o, ChainIter (iteration hb hI) o ∧
      ∀ θ K c (hc : c ∈ κ), ExtendsAt (iteration hb hI) o θ K hc := by
  let A := iteration hb hI
  have ht := top hb hI
  have step (i) (hi : i ∈ κ) :
      (∀ G (hG : IsGeneric (before A hi) G), ChainMasters ((csIterStageQ M A hi).eval hG)) ∧
      ∀ θ K, ExtendsAt A (ZFSet.prod κ {∅}) θ K hi := by
    by_cases hs : i ∈ slots κ
    · by_cases h : i ∈ I
      · have hm : SameStage A (pointChoice M hb).orders.spec i :=
          .trans (.mix_left _ hs) (.mix_left _ h)
        have hq (G) (hG : IsGeneric (before A hi) G) := hm.stage (eligible hb) hi hG
        exact ⟨fun G hG ↦ (hq G hG).chainMasters, fun _ _ ↦
          .inr ⟨pairStage_limit (hlim i h), extendsFiltersWith ht hi ha.proper
            (PointProduct.Single.common (fun _ hG ↦ aleph1_stage ha.proper _ hG) hq)⟩⟩
      exact partners_step hb ha.proper ht hi (ZFSet.mem_sep.mp hs).2
        (.trans (.mix_left _ hs) (.mix_right _ h))
    have hc (G) (hG : IsGeneric (before A hi) G) := (free hb hI ha hg hi hs hG).1
    exact ⟨fun G hG ↦ Closed.chainMasters (hc G hG),
      fun _ _ ↦ .inl (ExtendsFiltersWith.single (extendsFiltersWith ht hi ha.proper
        (Closed.common (fun _ hG ↦ aleph1_stage ha.proper _ hG) hc Eq)))⟩
  exact ⟨_, ⟨ht, ha.proper, fun i hi G hG ↦
    ChainMasters.withParams ((step i hi).1 G hG)⟩, fun θ K i hi ↦ (step i hi).2 θ K⟩

/-- Every double successor admits a table of free bits. -/
theorem cofinally_bits : Cofinally (iteration hb hI) (fun _ Q ↦ ∃ R, Bits Q R) := by
  intro α hα
  have hl := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2
  exact ⟨_, hl _ (hl α hα), fun _ hx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hx),
    fun hβ _ hG ↦ (free hb hI ha hg hβ
      (double_succ_not_mem_slots (isOrdinal_aleph2In.mem hα)) hG).2⟩

end TopologyByExample.Forcing.CoinChains
