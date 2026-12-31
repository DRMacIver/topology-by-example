/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Iteration.Choice
public import TopologyByExample.Forcing.CompactChains.Schedule

/-!
# Paired stages with the joint closure requirement

At the limits and at all unassigned stages we use a countably closed
preparatory order. The choice may depend on the fixed compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Schedule

open TransitiveModel ProperIteration NoNewReals CompactPoints.Cells

variable {M : CTM.{u}} {T : Space.{u}} {b β : ZFSet.{u}}
  (hT : T.Internal M.carrier) (hb : b ∈ M.carrier)

/-- The nonlimit indices at which the two-model fusion argument is available. -/
@[expose] def pointStages (κ : ZFSet.{u}) : ZFSet.{u} :=
  slots κ \ limits κ

theorem pointStages_mem {V : Set ZFSet.{u}} [TransitiveModel V] {κ : ZFSet.{u}} (hκ : κ ∈ V) :
    pointStages κ ∈ V :=
  sdiff_mem (slots_mem hκ) (limits_mem hκ)

/-- A rule for the preparatory stages. -/
structure PreparationRule (M : CTM.{u}) where
  /-- The selected orders use the same underlying set as the point orders. -/
  rule : NamedOrder.Choice M (NamedOrder.pairs (PartitionForcing.Small M.carrier))
  supplies : Supplies rule.orders.spec fun N Q ↦
    IsCountablyClosedIn N.carrier Q ∧ IsPicIn N.carrier Q

/-- The unrestricted rule, preparing any available list. -/
@[expose] def unrestricted : PreparationRule M :=
  ⟨firstScheme.choice M hb, supplies_first hb⟩

variable (P : PreparationRule M)

/-- The iteration over the fixed space. -/
@[expose] def iteration : CSIterSpec M (aleph2In M.carrier) :=
  mix (choice hT hb).orders.spec P.rule.orders.spec
    (pointStages_mem aleph2In_mem)

theorem first (hβ : β ∈ limits (aleph2In M.carrier)) :
    SameStage (iteration hT hb P) P.rule.orders.spec β :=
  .mix_right _ fun h ↦ (ZFSet.mem_sdiff.mp h).2 hβ

theorem second (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β) :
    SameStage (iteration hT hb P) (choice hT hb).orders.spec (insert β β) := by
  have hm := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 _ hβ
  refine .mix_left _ (ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_sep.mpr ⟨hm, pairStage_succ hl⟩, ?_⟩)
  exact fun h ↦ ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))

theorem pic : AllPic (iteration hT hb P) :=
  allPic_mix _ ((supplies_choice hT hb).mono fun _ _ h ↦ h.eligible.proper.1)
    (P.supplies.mono fun _ _ h ↦ h.2)

theorem small (hCH : CHIn M.carrier) :
    ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      (csIterPoset M (iteration hT hb P) hα).P ⊆ PartitionForcing.Small M.carrier :=
  Iterand.small_conditions_of_stage _ ((pic hT hb P).aleph2CC hCH)
    (.mix _ (choice hT hb).orders.names_small P.rule.orders.names_small)

/-- Each iterand is countably closed or is a coded copy of a point order satisfying
the joint closure condition. -/
theorem supplies : Supplies (iteration hT hb P) fun N Q ↦
    IsCountablyClosedIn N.carrier Q ∨
      ∃ A : Presentation Q, Joint N.carrier T A.R A.k A.I := by
  refine supplies_mix _ ((supplies_choice hT hb).mono ?_)
    (P.supplies.mono fun _ _ h ↦ .inl h.1)
  intro N Q h
  rcases h with h | h
  · exact .inr h
  refine .inl fun f hf _ ↦ ⟨_, Q.one_mem_P, fun n hn ↦ ?_⟩
  have ht := apply_mem_codomain ((mem_funsIn omega_mem Q.P_mem).mp hf).2 hn
  rw [(h _ ht).trans (h _ Q.one_mem_P).symm]
  exact .refl Q.one_mem_P

end TopologyByExample.Forcing.Tracked.Schedule
