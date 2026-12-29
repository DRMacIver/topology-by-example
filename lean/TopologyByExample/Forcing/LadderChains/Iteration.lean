/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Iteration
public import TopologyByExample.Forcing.LadderChains.Book
public import TopologyByExample.Forcing.LadderChains.Fusion
public import TopologyByExample.Forcing.PointChains.Iteration

/-!
# Ladder and point stages in one iteration without new reals

Use the designated limits for individual point families. Every other
limit starts a pair of stages for a far relation. At double successors
uniformise the ladder colourings of the current model. Heights outside
the stationary support of the ladder system suffice for both fusion
and the chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.LadderChains

open TransitiveModel ProperIteration NoNewReals CompactPoints.Cells LadderPoset
open PointProduct.Single (eligible pointChoice)

variable {M : CTM.{u}} {b I E L T : ZFSet.{u}}
  (S : System M.carrier E L) (hb : b ∈ M.carrier) (hI : I ∈ M.carrier)

/-- The point stages and the small ladder order use disjoint parts of the schedule. -/
@[expose] def iteration : CSIterSpec M (aleph2In M.carrier) :=
  mix (mix (pointChoice M hb).orders.spec (partners hb) hI) S.smallSpec
    (slots_mem aleph2In_mem)

/-- All stages satisfy the isomorphism condition on a common stationary set. -/
theorem stages (hCH : CHIn M.carrier) (ht : T ∈ M.carrier) (hT : IsStationaryIn M.carrier T)
    (hd : ∀ δ ∈ T, δ ∉ E) : CHStages (iteration S hb hI) := by
  have hp : Supplies (iteration S hb hI) (PicStep M T) :=
    supplies_mix _ (picStep_of_isPicIn (supplies_mix _
      ((eligible hb).mono fun _ _ h ↦ h.proper.1) (partners_pic hb)) T) (S.smallSpec_picStep hd)
  have ha : PicAt (iteration S hb hI) T ∅ :=
    ⟨fun β hβ G hG ↦ (hp.stage β hβ G hG).1, ht, hT, empty_mem _,
      fun β hβ G hG ↦ (hp.stage β hβ G hG).2⟩
  exact ha.chStages hCH

/-- Every initial segment has small conditions, including the full iteration. -/
theorem small (ha : CHStages (iteration S hb hI)) :
    ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      (csIterPoset M (iteration S hb hI) hα).P ⊆ PartitionForcing.Small M.carrier :=
  Iterand.small_conditions_of_stage _ ha.aleph2CC (.mix _
    (.mix _ (pointChoice M hb).orders.names_small (partners_small hb))
    (FarRelationRows.copyChoice _).orders.names_small)

private theorem top :
    TopName (iteration S hb hI) (ZFSet.prod (aleph2In M.carrier) {∅}) := by
  refine .constant (empty_mem _) fun i hi ↦ ?_
  rw [csIterStageQ_Qone]
  by_cases hs : i ∈ slots (aleph2In M.carrier)
  · by_cases h : i ∈ I <;>
      simp only [iteration, mix, hs, h, ite_true, ite_false, partners_one]
    rfl
  simp only [iteration, mix, hs, ite_false]
  rfl

/-- Fusion at all stages preserves the countable subsets of ground sets. -/
theorem noNew (hlim : ∀ i ∈ I, IsLimitOrdinal i) (ha : CHStages (iteration S hb hI))
    (hg : GCHIn M.carrier) (hT : IsStationaryIn M.carrier T) (hd : ∀ δ ∈ T, δ ∉ E)
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    NoNew (csIterPoset M (iteration S hb hI) hα) := by
  let A := iteration S hb hI
  obtain ⟨_, hf⟩ := S.fusion ha hg (small S hb hI ha _ _) hT hd (top S hb hI)
    fun {_} ht i hi ↦ by
      by_cases hs : i ∈ slots (aleph2In M.carrier)
      · by_cases h : i ∈ I
        · have hm : SameStage A (pointChoice M hb).orders.spec i :=
            .trans (.mix_left _ hs) (.mix_left _ h)
          have hq (G) (hG : IsGeneric (before A hi) G) := hm.stage (eligible hb) hi hG
          exact .inr ⟨fun G hG ↦ (hq G hG).chainMasters, fun _ _ ↦
            .inr ⟨pairStage_limit (hlim i h), extendsFiltersWith ht hi ha.proper
              (PointProduct.Single.common (fun _ hG ↦ aleph1_stage ha.proper _ hG) hq)⟩⟩
        exact .inr (partners_step hb ha.proper ht hi (ZFSet.mem_sep.mp hs).2
          (.trans (.mix_left _ hs) (.mix_right _ h)))
      exact .inl (.mix_right _ hs)
  exact hf.noNew hα

/-- Every double successor serves the ladder system. -/
theorem cofinally_uniformises (ha : CHStages (iteration S hb hI)) (hg : GCHIn M.carrier) :
    Cofinally (iteration S hb hI) fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → UniformisesStep E L N Q := by
  intro α hα
  have hl := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2
  have hβ := hl _ (hl α hα)
  exact ⟨_, hβ, fun _ hx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hx),
    fun hβ _ hG _ ↦ S.uniformisesStep_of_smallSpec ha hg (small S hb hI ha _ _)
      (.mix_right _ (double_succ_not_mem_slots (isOrdinal_aleph2In.mem hα))) hβ hG⟩

end TopologyByExample.Forcing.LadderChains
