/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Schedule
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.FormulaMeta.Apply
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Model.Ordinals

/-!
# Choosing the inputs of an iteration rule

At a successor choose a pair of names, the first an input for the second.
It is enough to record the second during recursion. Once the book is complete,
choose witnesses to the rule one last time, now in a single list in the
ground model. This makes the input at each successor available for later use.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel MixedTower

variable {M : CTM.{u}} {B : Book M} {D : Code.{u}} {L : Book.Rule M}

private theorem exists_inputs (hl : Book.IsRule L)
    (h : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, α ∉ limitStages M.carrier →
      ∃ F₀ ∈ fsNicePreorders M.carrier, L B F₀ (apply B.f α) α hα) :
    ∃ raw ∈ M.carrier, ∀ α, ∀ hα : α ∈ aleph2In M.carrier, α ∉ limitStages M.carrier →
      apply raw (ZFSet.sUnion α) ∈ fsNicePreorders M.carrier ∧
        L B (apply raw (ZFSet.sUnion α)) (apply B.f α) α hα := by
  obtain ⟨P, hp, hs⟩ := hl
  let l := wfRecGraph (fsIterStep M.carrier B.f) (insert (aleph2In M.carrier) (aleph2In M.carrier))
  have hm : l ∈ M.carrier := fsIterLe_graph_mem B.mem B.func
  have hb := B.mem
  have he {α} (hα : α ∈ aleph2In M.carrier) : apply l α = fsIterLe M.carrier B.f α :=
    apply_eq_of_mem (isFunction_wfRecGraph _ _)
      (mem_wfRecGraph.mpr ⟨_, ZFSet.mem_insert_of_mem _ hα, rfl⟩)
  let Q (γ F₀ : ZFSet.{u}) := P F₀ (insert γ γ) (apply l (insert γ γ)) (apply B.f (insert γ γ))
  have hq : Definable2 M.carrier Q := by
    unfold Q Definable2
    zfapp hp <;> zfdef
  obtain ⟨raw, hr, hf, hr'⟩ := exists_selector_of_definable aleph2In_mem fsNicePreorders_mem hq
    fun γ hγ ↦ by
      have hα := isLimitOrdinal_aleph2In.2.2 _ hγ
      obtain ⟨F₀, hF₀, h⟩ := h _ hα (insert_notMem_limitStages _)
      refine ⟨_, hF₀, ?_⟩
      unfold Q
      rw [he hα]
      exact (hs B _ hF₀ _ (apply_mem_codomain B.func hα) _ hα).mpr h
  refine ⟨_, hr, fun α hα hn ↦ ?_⟩
  obtain ⟨γ, hγ, rfl⟩ := exists_eq_of_notMem_limitStages hα hn
  have hw := isOrdinal_aleph2In.isTransitive _ hα hγ
  rw [sUnion_insert_self (isOrdinal_aleph2In.mem hw)]
  have ht := hr' _ hw
  unfold Q at ht
  rw [he hα] at ht
  have hm := apply_mem_codomain hf hw
  exact ⟨hm, (hs B _ hm _ (apply_mem_codomain B.func hα) _ hα).mp ht⟩

/-- An iteration choosing both the input and the output of a rule at each successor. -/
theorem exists_book_with_inputs (ok : D.Ok M.carrier) (ht : D.T = limitStages M.carrier)
    (hl : Book.IsRule L) (hex : ∀ (B : Book M) α (hα : α ∈ aleph2In M.carrier),
      ∃ F₀ ∈ fsNicePreorders M.carrier, ∃ F ∈ fsNicePreorders M.carrier, L B F₀ F α hα) :
    ∃ B : Book M, IsTower D B ∧ ∃ raw ∈ M.carrier,
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, α ∉ D.T →
        apply raw (ZFSet.sUnion α) ∈ fsNicePreorders M.carrier ∧
          L B (apply raw (ZFSet.sUnion α)) (apply B.f α) α hα := by
  have hu : Book.Rule.Followable fun B _ F α hα ↦
      ∃ F₀ ∈ fsNicePreorders M.carrier, L B F₀ F α hα := by
    refine ⟨?_, fun B _ _ α hα ↦ ?_⟩
    · obtain ⟨P, hp, hs⟩ := hl
      refine ⟨fun _ α l F ↦ ∃ F₀ ∈ fsNicePreorders M.carrier, P F₀ α l F, ?_,
        fun B _ _ F hF α hα ↦ exists_congr fun F₀ ↦ and_congr_right fun hF₀ ↦
          hs B F₀ hF₀ F hF α hα⟩
      exact (DefinablePred.bex_const trans fsNicePreorders_mem
        (hp.reindex (fun | 0 => 0 | n + 1 => n + 2))).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨G, hg, F, hf, h⟩ := hex B α hα
    exact ⟨F, hf, G, hg, h⟩
  obtain ⟨B, hb, h⟩ := exists_default_book ok hu
  refine ⟨B, hb, ?_⟩
  rw [ht] at h ⊢
  exact exists_inputs hl fun α hα hn ↦ (h α hα hn).choose_spec.2

end TopologyByExample.Forcing.FreeTower
