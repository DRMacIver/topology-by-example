/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Prepare
public import TopologyByExample.Forcing.CompactPoints.FreeStage
public import TopologyByExample.Forcing.ThinSets.Formula
public import TopologyByExample.Forcing.ProperModels.Reals

/-!
# Reserving three stages after each guess

At a stage without a largest predecessor prepare the free sequence request.
At its successor fulfil it. At the next stage use the same guess for a
thin set. Each of these orders is totally proper and respects the ground
clopen algebra. The remaining stages can add reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel ProperIteration StageReflect NamedOrder FarRelationRows CompactPoints

variable {M : CTM.{u}} {A : Boundary.{u}} (B : FarRelationRows.Book M) (hr : A.Ready M.carrier)
  (P : CSIterSpec M (aleph2In M.carrier))

/-- The request for a thin set on the diagonal of the decoded relation. -/
def thin : Request.{u} := Request.ordinary ThinSets.pure_codedWitness

/-- Use the current guess. -/
abbrev first : Choice M (Pairs M) :=
  free.prepare.choice B hr (s := fun β ↦ insert β β) (fun _ h ↦ insert_mem h h)
    (PureDelta0.isSucc 1 0).toDefinablePred

/-- Use the preceding guess. -/
abbrev second : Choice M (Pairs M) :=
  free.choice B hr (s := id) (fun _ h ↦ h) (PureDelta0.eq 0 1).toDefinablePred

/-- Use the guess two stages back. -/
abbrev third : Choice M (Pairs M) :=
  thin.choice B hr (s := ZFSet.sUnion) (fun _ h ↦ sUnion_mem h)
    (PureDelta0.isSUnion 1 0).toDefinablePred

/-- The three stages for each guess, with `P` at the remaining stages. -/
def iteration : CSIterSpec M (aleph2In M.carrier) :=
  mix (first B hr).orders.spec (mix (second B hr).orders.spec
    (mix (third B hr).orders.spec P thirds_mem) nexts_mem) limits_mem

namespace Iteration

theorem pic (hp : Supplies P fun N Q ↦ IsPicIn N.carrier Q) : AllPic (iteration B hr P) :=
  allPic_mix _ ((free.prepare.good B hr _ _).mono fun _ _ h ↦ h.1)
    (supplies_mix _ ((free.good B hr _ _).mono fun _ _ h ↦ h.1)
      (supplies_mix _ ((thin.good B hr _ _).mono fun _ _ h ↦ h.1) hp))

theorem small (hp : Supplies P fun N Q ↦ IsPicIn N.carrier Q)
    (hs : Iterand.HasSmallNames P) (hc : CHIn M.carrier) :
    (full (iteration B hr P)).P ⊆ PartitionForcing.Small M.carrier :=
  Iterand.small_conditions_of_stage _ ((pic B hr P hp).aleph2CC hc)
    (.mix _ (first B hr).orders.names_small (.mix _ (second B hr).orders.names_small
      (.mix _ (third B hr).orders.names_small hs))) _ (ZFSet.mem_insert _ _)

theorem step (hp : Supplies P A.Step) : Supplies (iteration B hr P) A.Step :=
  supplies_mix _ (free.prepare.step B hr _ _)
    (supplies_mix _ (free.step B hr _ _) (supplies_mix _ (thin.step B hr _ _) hp))

theorem cofinally {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies P Φ) : Cofinally (iteration B hr P) Φ := by
  intro α hα
  obtain ⟨β, hβ, hs, h₁, h₂, h₃⟩ := exists_free_stage hα
  have ht : SameStage (iteration B hr P) P β :=
    .trans (.mix_right _ h₁) (.trans (.mix_right _ h₂) (.mix_right _ h₃))
  exact ⟨β, hβ, hs, fun hβ _ hK ↦ ht.stage h hβ hK⟩

variable {α : ZFSet.{u}}

theorem chosen_first (hl : α ∈ limits M) :
    ChosenAt (iteration B hr P) α (first B hr) :=
  chosenAt_of_sameStage (.mix_left _ hl)

theorem chosen_second (hl : α ∈ limits M) :
    ChosenAt (iteration B hr P) (insert α α) (second B hr) :=
  chosenAt_of_sameStage (.trans (.mix_right _ succ_notMem_limits)
    (.mix_left _ ((succ_mem_nexts (insert_self_mem_aleph2In (ZFSet.sep_subset hl))).mpr
      (ZFSet.mem_sep.mp hl).2)))

theorem chosen_third (hl : α ∈ limits M) :
    ChosenAt (iteration B hr P) (insert (insert α α) (insert α α)) (third B hr) := by
  have h₂ := insert_self_mem_aleph2In (insert_self_mem_aleph2In (ZFSet.sep_subset hl))
  exact chosenAt_of_sameStage (.trans (.mix_right _ succ_notMem_limits)
    (.trans (.mix_right _ fun ha ↦ noLast_succ _ ((succ_mem_nexts h₂).mp ha))
      (.mix_left _ ((succ_succ_mem_thirds h₂).mpr (ZFSet.mem_sep.mp hl).2))))

theorem keeps_first (hl : α ∈ limits M) : KeepsRealsAt (iteration B hr P) α :=
  (chosen_first B hr P hl).keepsRealsAt ((free.prepare.good B hr _ _).mono fun _ _ h ↦ h.2)

theorem keeps_second (hl : α ∈ limits M) : KeepsRealsAt (iteration B hr P) (insert α α) :=
  (chosen_second B hr P hl).keepsRealsAt ((free.good B hr _ _).mono fun _ _ h ↦ h.2)

end Iteration

end TopologyByExample.Forcing.Tracked.Boundary
