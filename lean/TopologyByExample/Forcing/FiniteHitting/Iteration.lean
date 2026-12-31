/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Possible
public import TopologyByExample.Forcing.FiniteHitting.Step
import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# Preservation of tests by finite support iterations

The iterands have countably many ground tests for each new infinite set.
If an early stage has an enumeration supplying tests, the same enumeration
continues to supply tests at every later stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting Forcing.Book Forcing.ProperPreservation

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} [Book.Ccc B]
  {G : Set ZFSet.{u}} {α β R F : ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)

/-- At a limit stage, bound tests for the decreasing chain of approximations. -/
theorem tested_limit (hα : B.Index α) (hβ : B.Index β) (ha : α ∈ β) (hl : IsLim β)
    (h : Tested (St hG hα) R F)
    (ih : ∀ δ, ∀ hd : δ ∈ β, α ∈ δ → Tested (St hG (B.index_of_mem hβ hd)) R F) :
    Tested (St hG hβ) R F := by
  have hs := B.subset_of_mem hβ ha
  have he := isGenExt_quot hG hα hβ hs
  have hR := he.subset_model h.reals
  have hF := he.subset_model h.enum
  refine ⟨hR, hF, fun A hA hi ↦ ?_⟩
  obtain ⟨D, hD, ht⟩ := he.exists_table hA
  let J := ZFSet.sep (fun δ ↦ α ∈ δ) β
  let W := earlier (U.frame.conds β) (gs (G := G) hβ) D
  have hJ : J ∈ St hG hβ := by
    have hαM := B.index_mem hα
    exact ground_subset hG hβ (sep_mem_of_definable (by zfdef) (B.index_mem hβ))
  have hW : DefTerm (St hG hβ) (fun ρ ↦ W (ρ 0)) :=
    earlier_def (ground_subset hG hβ (U.frame.conds_mem (B.index_mem hβ))) (gs_mem hG hβ)
      (he.subset_model hD)
  have hw (δ) (hd : δ ∈ β) :
      W δ = possible (quot G (B.index_of_mem hβ hd) β) D :=
    earlier_eq hG hβ _ (B.subset_of_mem hβ hd) D
  have hanti (δ) (hd : δ ∈ β) (ξ) (hx : ξ ∈ β) (h : ξ ∈ δ) : W δ ⊆ W ξ := by
    rw [hw δ hd, hw ξ hx]
    exact possible_anti hG hβ _ _ (B.subset_of_mem hβ hd)
      (B.subset_of_mem (B.index_of_mem hβ hd) h) D
  have hc : ∀ δ ∈ J, ∀ ξ ∈ J, W δ ⊆ W ξ ∨ W ξ ⊆ W δ := by
    intro δ hδ ξ hξ
    have hd := (ZFSet.mem_sep.mp hδ).1
    have hx := (ZFSet.mem_sep.mp hξ).1
    have ho := B.index_ordinal hβ
    rcases (ho.mem hd).mem_trichotomous (ho.mem hx) with h | rfl | h
    · exact .inr (hanti ξ hx δ hd h)
    · exact .inl fun _ h ↦ h
    · exact .inl (hanti δ hd ξ hx h)
  have he' : ∀ δ ∈ J, ∃ η ∈ aleph1In (St hG hβ), Tests R F η (W δ) := by
    intro δ hδ
    obtain ⟨hd, had⟩ := ZFSet.mem_sep.mp hδ
    have hδ' := B.index_of_mem hβ hd
    rw [hw δ hd, aleph1_st hG hβ, ← aleph1_st hG hδ']
    exact (ih δ hd had).test _ (possible_mem (quot_mem hG hδ' hβ)
      (st_mono hG hδ' hα (B.subset_of_mem hδ' had) hD))
      (possible_infinite hG hα hβ hδ' (B.subset_of_mem hβ hd) hi ht)
  obtain ⟨η, hη, hb⟩ := tests_chain hR hF hJ hW (fun _ _ _ h ↦ (mem_possible.mp h).1) hc he'
  refine ⟨η, hη, fun X hX hp ↦ hits_limit hG hα hβ ha hl hD ht (trans h.reals hX) ?_⟩
  intro δ hd had
  rw [← hw δ hd]
  exact hb δ (ZFSet.mem_sep.mpr ⟨hd, had⟩) X hX hp

omit [Book.Ccc B] in
/-- At each step the evaluated forcing admits countably many tests. -/
def StepTests : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∃ hg : B.Good β,
    HasTests (St hG (B.index_lt hβ))
      (U.frame.stagePoset B.mem B.func (B.index_lt hβ) (name_mem_label (B := B) hβ) hg
        (res_gen hG (B.index_lt hβ))) tailRows ∅

/-- Tests from any stage persist through the rest of the iteration. -/
theorem tested_stages (ht : StepTests hG) (hα : B.Index α) (h : Tested (St hG hα) R F)
    (hβ : B.Index β) (hs : α ⊆ β) : Tested (St hG hβ) R F := by
  induction β using ZFSet.inductionOn with
  | _ β ih =>
  have ho := B.index_ordinal hβ
  have ha : α ∈ β ∨ α = β := by
    rcases (B.index_ordinal hα).mem_trichotomous ho with h | h | h
    · exact .inl h
    · exact .inr h
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  rcases ha with ha | rfl
  · rcases isLim_or_succ ho with hl | ⟨δ, hd, rfl⟩
    · exact tested_limit hG hα hβ ha hl h fun δ hd had ↦
        ih δ hd _ (B.subset_of_mem (B.index_of_mem hβ hd) had)
    · have hδ := B.index_subset hβ hd
      have hsub : α ⊆ δ := by
        rcases ZFSet.mem_insert_iff.mp ha with rfl | had
        · exact fun _ h ↦ h
        · exact B.subset_of_mem (B.index_lt hδ) had
      obtain ⟨hg, hq⟩ := ht δ hδ
      have he := isGenExt_step hG hδ hg
      rw [rel_eq] at he
      exact (ih δ hd (B.index_lt hδ) hsub).step he hq
  · exact h

end TopologyByExample.FiniteHitting
