/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Possible
public import TopologyByExample.Forcing.Nonmeagre.Step
import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# Tests for finite measures through a finite support iteration

At a limit stage, the sets of possible entries in the earlier quotients
form a decreasing chain of supersets of the given good set. They are
therefore good themselves. We bound tests for a countable coinitial
subfamily inside the limit model. Finite support then gives an actual
hit from hits in all the quotients, as in `FiniteHitting.Iteration`.

At a successor stage the tests need only apply to sets of measure codes
from the early stage. Their membership in the family of such sets
persists because the underlying reals still belong to the later model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel IndependentSplitting Book SummableLaver LevelHitting

open FiniteHitting (earlier earlier_def earlier_eq possible possible_mem possible_anti
  mem_possible countable_coinitial hits_limit)

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {α β R F : ZFSet.{u}}

section Limit

variable {U : BookFrame M} {B : Book M U} [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)

/-- The possible entries of a decision table supply a uniform test at a limit stage. -/
theorem tested_limit (hα : B.Index α) (hβ : B.Index β) (ha : α ∈ β) (hl : IsLim β)
    (h : Tested (St hG hα) R F)
    (ih : ∀ δ, ∀ hd : δ ∈ β, α ∈ δ → Tested (St hG (B.index_of_mem hβ hd)) R F) :
    Tested (St hG hβ) R F := by
  have he := isGenExt_quot hG hα hβ (B.subset_of_mem hβ ha)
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
  have hw (δ) (hd : δ ∈ β) : W δ = possible (quot G (B.index_of_mem hβ hd) β) D :=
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
  obtain ⟨I, hI, hcount, hIJ, hmin⟩ := countable_coinitial hJ hW
    (fun _ _ _ hi ↦ (mem_possible.mp hi).1) hc
  obtain ⟨η, hη, hb⟩ := tests_bound hR hF hI hcount hW fun δ hδ hg ↦ by
    obtain ⟨hd, had⟩ := ZFSet.mem_sep.mp (hIJ hδ)
    have hδ' := B.index_of_mem hβ hd
    rw [hw δ hd] at hg ⊢
    rw [aleph1_st hG hβ, ← aleph1_st hG hδ']
    exact (ih δ hd had).test _ (possible_mem (quot_mem hG hδ' hβ)
      (st_mono hG hδ' hα (B.subset_of_mem hδ' had) hD)) hg
  refine ⟨η, hη, fun X hX hp ↦ hits_limit hG hα hβ ha hl hD ht (trans h.reals hX) ?_⟩
  intro δ hd had
  rw [← hw δ hd]
  obtain ⟨ξ, hξ, hs⟩ := hmin δ (ZFSet.mem_sep.mpr ⟨hd, had⟩)
  have hg : Good (W ξ) := by
    have hx := (ZFSet.mem_sep.mp (hIJ hξ)).1
    rw [hw ξ hx]
    obtain ⟨-, b, hω, hm⟩ := hi
    refine ⟨ZFSet.sep_subset, b, hω, fun m hm' ↦ ?_⟩
    obtain ⟨i, hi, hmi, hiA⟩ := hm m hm'
    obtain ⟨p, hp, hpi⟩ := (ht.mem_iff i (omega_subset_aleph1In hi)).mp hiA
    have he' := isGenExt_quot hG (B.index_of_mem hβ hx) hβ (B.subset_of_mem hβ hx)
    exact ⟨i, hi, hmi, mem_possible.mpr ⟨hi, p, he'.subset p hp, hpi⟩⟩
  obtain ⟨i, hi, hiX⟩ := hb ξ hξ hg X hX hp
  exact ⟨i, hs hi, hiX⟩

end Limit

variable {B : Book M} (hG : IsGeneric (B.poset B.index_top) G)

/-- Every evaluated iterand has countably many tests for the family of measure
codes in its ground model. -/
def StepTests : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∃ hg : B.Good β,
    HasLevelTests (St hG (B.index_lt hβ))
      (fsStagePoset M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ) hg.1
        (res_gen hG (B.index_lt hβ))) measureRows (hitFamily (St hG (B.index_lt hβ)))

/-- The enumeration at an early stage continues to test all good sets. -/
theorem tested_stages (ht : StepTests hG) (hα : B.Index α)
    (h : Tested (St hG hα) (hitFamily (St hG hα)) F)
    (hβ : B.Index β) (hs : α ⊆ β) : Tested (St hG hβ) (hitFamily (St hG hα)) F := by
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
      refine (ih δ hd (B.index_lt hδ) hsub).step he ?_ hq
      intro X hX
      obtain ⟨a, ha, rfl⟩ := mem_hitFamily.mp hX
      exact mem_hitFamily.mpr ⟨a, st_mono hG (B.index_lt hδ) hα hsub ha, rfl⟩
  · exact h

end TopologyByExample.Forcing.Nonmeagre
