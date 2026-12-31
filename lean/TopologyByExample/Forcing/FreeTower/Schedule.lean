/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Schedule
public import TopologyByExample.Forcing.FreeBook.Schedules
public import TopologyByExample.Forcing.FreeTower.Rule
import TopologyByExample.Forcing.FilledTowers.Good

/-!
# Interleaving the permutation tower and the free set orders

Use the tower on the non-successor ordinals. Immediately after each of these ordinals
use the two prescribed rules, then treat all the current tables at each further successor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel MixedTower

variable {M : CTM.{u}} {B : Book M} {D : Code.{u}} {A : ZFSet.{u}} {L R : Book.Rule M}

/-- The name selected by the iteration follows the rule on some input. -/
def Uses (B : Book M) (L : Book.Rule M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∃ F ∈ fsNicePreorders M.carrier, L B F (apply B.f α) α hα

/-- The rule is followed cofinally often. -/
def Late (B : Book M) (L : Book.Rule M) : Prop :=
  ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ Uses B L hα

/-- The possibilities at the intermediate stages of the iteration. -/
def Stages (B : Book M) (D : Code.{u}) (A : ZFSet.{u}) (L R : Book.Rule M) : Prop :=
  ∀ α, ∀ hα : α ∈ aleph2In M.carrier, α ∉ D.T →
    Uses B (rule A) hα ∨ Uses B L hα ∨ Uses B R hα

theorem Stages.good (h : Stages B D A L R) (ok : D.Ok M.carrier) (ht : MixedTower.IsTower D B)
    (hl : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, Uses B L hα → B.Good α)
    (hr : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, Uses B R hα → B.Good α) :
    ∀ α ∈ aleph2In M.carrier, B.Good α := by
  intro α hα
  by_cases ha : α ∈ D.T
  · exact MixedTower.good ok ht ha
  rcases h α hα ha with ⟨_, -, hf⟩ | hL | hR
  exacts [FreeTower.good hf, hl α hα hL, hr α hα hR]

theorem Late.companions (h : Late B (rule A)) (hA : FreeBook.Lists M A) :
    B.SchedulesCompanions FreeBook.Carries := by
  refine hA.companions fun γ hγ ↦ ?_
  obtain ⟨α, hα, hγα, _, -, hu⟩ := h γ hγ
  refine ⟨α, hα, hγα, fun G hg ↦ ?_⟩
  obtain ⟨U, -, ht, hc, he⟩ := hu G hg
  exact ⟨U, ht, hc, or_iff_not_imp_left.mpr fun hn ↦ ⟨hn, he⟩⟩

private def after (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ α ∈ T, β = insert α α) (aleph2In V)

private theorem after_mem (ha : A ∈ M.carrier) : after M.carrier A ∈ M.carrier :=
  sep_mem_of_definable (by zfdef) aleph2In_mem

private theorem mem_after_iff {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    insert α α ∈ after M.carrier A ↔ α ∈ A := by
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨succ_mem_aleph2In hα, α, h, rfl⟩⟩
  obtain ⟨β, hβ, he⟩ := (ZFSet.mem_sep.mp h).2
  exact insert_self_inj he ▸ hβ

/-- Schedule two companion rules and the prepared tables, all on successor stages. -/
theorem exists_schedule (hc : CHIn M.carrier) (ha : A ∈ M.carrier) (hl : FreeBook.Lists M A)
    (hv : FreeBook.Available M A) (ok : D.Ok M.carrier) (hd : D.T = limitStages M.carrier)
    (hL : L.Followable) (hR : R.Followable) :
    ∃ B : Book M, MixedTower.IsTower D B ∧ B.SchedulesCompanions FreeBook.Carries ∧
      Late B L ∧ Late B R ∧ Stages B D A L R := by
  have h1 := after_mem (M := M) limitStages_mem
  have h2 := after_mem (M := M) h1
  obtain ⟨B, ht, h⟩ := exists_default_book ok (hL.on_stages
    (hR.on_stages (followable hc ha hv) h2) h1)
  have hs {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :=
    h _ (succ_mem_aleph2In hα) (hd.symm ▸ insert_notMem_limitStages _)
  refine ⟨B, ht, Late.companions ?_ hl, ?_, ?_, fun α hα hn ↦ ?_⟩
  · intro γ hγ
    obtain ⟨δ, hδ, hγδ⟩ := exists_limitStage_above hγ
    have hu := succ_mem_aleph2In (limitStages_subset hδ)
    have hw := succ_mem_aleph2In hu
    obtain ⟨F, hF, -, hr⟩ := hs hw
    refine ⟨_, succ_mem_aleph2In hw, ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hγδ)), F, hF,
      (hr fun h ↦ insert_notMem_limitStages _ ((mem_after_iff hw).mp h)).2 ?_⟩
    exact fun h ↦ insert_notMem_limitStages _ ((mem_after_iff hu).mp ((mem_after_iff hw).mp h))
  · intro γ hγ
    obtain ⟨δ, hδ, hγδ⟩ := exists_limitStage_above hγ
    obtain ⟨F, hF, hy, -⟩ := hs (limitStages_subset hδ)
    exact ⟨_, succ_mem_aleph2In (limitStages_subset hδ), ZFSet.mem_insert_of_mem _ hγδ,
      F, hF, hy ((mem_after_iff (limitStages_subset hδ)).mpr hδ)⟩
  · intro γ hγ
    obtain ⟨δ, hδ, hγδ⟩ := exists_limitStage_above hγ
    have hu := succ_mem_aleph2In (limitStages_subset hδ)
    obtain ⟨F, hF, -, hr⟩ := hs hu
    exact ⟨_, succ_mem_aleph2In hu, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hγδ),
      F, hF, (hr fun h ↦ insert_notMem_limitStages _ ((mem_after_iff hu).mp h)).1
        ((mem_after_iff hu).mpr ((mem_after_iff (limitStages_subset hδ)).mpr hδ))⟩
  · obtain ⟨F, hF, hy, hn⟩ := h α hα hn
    by_cases h1 : α ∈ after M.carrier (limitStages M.carrier)
    · exact .inr (.inl ⟨F, hF, hy h1⟩)
    by_cases h2 : α ∈ after M.carrier (after M.carrier (limitStages M.carrier))
    · exact .inr (.inr ⟨F, hF, (hn h1).1 h2⟩)
    exact .inl ⟨F, hF, (hn h1).2 h2⟩

end TopologyByExample.Forcing.FreeTower
