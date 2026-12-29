/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Exists
public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
public import TopologyByExample.Forcing.MixedIteration.Reserve

/-!
# Reserving the tower stages

At non-successor ordinals use the tower rule. On the intervening stages,
schedule names with a specified property and also visit a second rule
cofinally often on each input.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel

variable {M : CTM.{u}} {D : Code.{u}}

/-- Use the tower order at this stage, independently of the proposed name. -/
def towerRule (D : Code.{u}) : Book.Rule M := fun B _ F β hβ ↦
  ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
    ∀ a ∈ aleph1In M.carrier, ∀ b ∈ aleph1In M.carrier,
      ZFSet.pair a b ∈ B.listed (B.index_lt hβ) F K ↔ Rel D K β a b

theorem followable_tower (ok : D.Ok M.carrier) : (towerRule (M := M) D).Followable := by
  refine (ok.valid.followable ok.T_mem (fun T β ↦ β ∩ T)
    (FormulaMeta.term_inter (.var 1) (.var 0))).congr fun B _ _ F _ β hβ ↦ ?_
  simp only [towerRule, Tower.Presentation.Rel, Tower.Presentation.Act, ZFSet.mem_inter, and_assoc]
  rfl

/-- A mixed tower with a prescribed rule at each free stage. -/
theorem exists_default_book (ok : D.Ok M.carrier) {L : Book.Rule M} (hL : L.Followable) :
    ∃ B : Book M, IsTower D B ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier, α ∉ D.T →
      ∃ F₀ ∈ fsNicePreorders M.carrier, L B F₀ (apply B.f α) α hα := by
  obtain ⟨B, hb⟩ := ((followable_tower ok).on_stages hL ok.T_mem).exists_book
  exact ⟨B, fun α ht hα ↦ (hb α hα).choose_spec.2.1 ht, fun α hα hn ↦
    let ⟨F₀, hf, h⟩ := hb α hα
    ⟨F₀, hf, h.2 hn⟩⟩

/-- Interleave a test for retaining proposed names with a pair of rules at
the free stages, reserving the non-successors for the tower. -/
theorem exists_scheduled_pair (hGCH : GCHIn M.carrier)
    (ok : D.Ok M.carrier) (hT : D.T = limitStages M.carrier)
    {U L R : Book.Rule M} (hU : Book.IsRule U) (hL : L.Followable) (hR : R.Followable) :
    ∃ B : Book M, IsTower D B ∧ B.Visits (U.keep L) ∧ B.Visits L ∧ B.Visits R ∧
      ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T →
        ∃ F ∈ fsNicePreorders M.carrier,
          U B F (apply B.f β) β hβ ∨ L B F (apply B.f β) β hβ ∨ R B F (apply B.f β) β hβ := by
  obtain ⟨raw, hr, hrf⟩ := Book.exists_list M
  obtain ⟨B, hv, hw, ha, hl, -, hs⟩ := Book.exists_keeping_reserved_pair
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    (followable_tower ok) hr hrf hL hR hU true
  refine ⟨B, fun β ht hβ ↦ hl β hβ ?_, ha rfl, hv, hw, fun β hβ ht ↦ ?_⟩
  · exact fun γ hγ he ↦ (ZFSet.mem_sep.mp (hT ▸ ht : β ∈ limitStages M.carrier)).2 ⟨γ, hγ, he⟩
  · obtain ⟨γ, hγ, he⟩ := exists_eq_of_notMem_limitStages hβ (hT ▸ ht)
    obtain ⟨F, hF, h⟩ := hs β hβ fun hn ↦ hn γ hγ he
    exact ⟨F, hF, h.imp_left And.right⟩

/-- Interleave a test for retaining proposed names with a given rule at
the free stages, reserving the non-successors for the tower. -/
theorem exists_scheduled (hGCH : GCHIn M.carrier)
    (ok : D.Ok M.carrier) (hT : D.T = limitStages M.carrier)
    {U L : Book.Rule M} (hU : Book.IsRule U) (hL : L.Followable) :
    ∃ B : Book M, IsTower D B ∧ B.Visits (U.keep L) ∧ B.Visits L ∧
      ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T →
        ∃ F ∈ fsNicePreorders M.carrier,
          U B F (apply B.f β) β hβ ∨ L B F (apply B.f β) β hβ := by
  obtain ⟨B, ht, hu, hl, -, hb⟩ := exists_scheduled_pair hGCH ok hT hU hL hL
  refine ⟨B, ht, hu, hl, fun β hβ hn ↦ ?_⟩
  obtain ⟨F, hF, h⟩ := hb β hβ hn
  exact ⟨F, hF, h.imp_right or_self_iff.mp⟩

/-- Follow a single rule on every free stage, visiting every proposed
name cofinally often. The input name may affect the chosen order. -/
theorem exists_visiting (hGCH : GCHIn M.carrier)
    (ok : D.Ok M.carrier) (hT : D.T = limitStages M.carrier)
    {L : Book.Rule M} (hL : L.Followable) :
    ∃ B : Book M, IsTower D B ∧ B.Visits L ∧
      ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T →
        ∃ F ∈ fsNicePreorders M.carrier, L B F (apply B.f β) β hβ := by
  obtain ⟨B, ht, -, hv, hB⟩ := exists_scheduled hGCH ok hT hL.isRule hL
  refine ⟨B, ht, hv, fun β hβ hn ↦ ?_⟩
  obtain ⟨F, hF, h⟩ := hB β hβ hn
  exact ⟨F, hF, or_self_iff.mp h⟩

/-- Schedule the acceptable names cofinally often, leaving unused free
stages inactive. Only active free stages must satisfy the test. -/
theorem exists_active_book (hGCH : GCHIn M.carrier)
    (ok : D.Ok M.carrier) (hT : D.T = limitStages M.carrier)
    {U : Book.Rule M} (hU : Book.IsRule U) :
    ∃ B : Book M, IsTower D B ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → B.Good β →
        ∃ F ∈ fsNicePreorders M.carrier, U B F (apply B.f β) β hβ) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier,
        (∀ α, ∀ hα : α ∈ aleph2In M.carrier, γ ∈ α → U B F F α hα) →
        ∃ α ∈ aleph2In M.carrier, γ ∈ α ∧ apply B.f α = F := by
  have h0 := emptyRelationName_mem (M := M.carrier)
  let L : Book.Rule M := fun _ _ F _ _ ↦ F = emptyRelationName M.carrier
  have hL : L.Followable :=
    ⟨⟨fun _ _ _ F ↦ F = emptyRelationName M.carrier,
      DefinablePred.eq_const (trans fsNicePreorders_mem h0) 3, fun _ _ _ _ _ _ _ ↦ Iff.rfl⟩,
     fun _ _ _ _ _ ↦ ⟨_, h0, rfl⟩⟩
  obtain ⟨B, ht, hr, -, hb⟩ := exists_scheduled hGCH ok hT hU hL
  refine ⟨B, ht, fun β hβ hn hg ↦ ?_, hr.returns⟩
  obtain ⟨F, hF, h | h⟩ := hb β hβ hn
  · exact ⟨F, hF, h⟩
  let P := B.poset (B.index_lt hβ)
  exact (not_fsIsPreorder_emptyRelationName P.one_mem_P (P.le_refl ∅ P.one_mem_P)
    (h ▸ hg.1)).elim

end TopologyByExample.Forcing.MixedTower
