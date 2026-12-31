/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Rule
import TopologyByExample.Forcing.FreeQSet.Order
import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# Choosing the iterands

Every proper initial extension satisfies CH, so every request has a solution.
The rule can be applied before any assumptions on the particular first generic
sequence, since the set of reals excluded from promises is always defined.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel FreePoset IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {R₀ T D J : ZFSet.{u}}

/-- The prescribed rule is satisfied in all generic extensions by proper prefixes. -/
@[expose] def Follows (B : Book M) (R₀ T D J : ZFSet.{u}) : Prop :=
  ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
    Rule (M.extend _ hG).carrier (B.rel hα G) (genericSet (B.poset (B.index_lt hα)) G) α R₀ T D J

private theorem exists_free {V : Set ZFSet.{u}} [TransitiveModel V] (hc : CHIn V) (S : ZFSet.{u}) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Free V R S := by
  by_cases h : S ≠ ∅ ∧ Thin V S
  · obtain ⟨R, hr, hs, h'⟩ := h.2.exists_isCopy hc
    exact ⟨R, hr, hs, .inl ⟨h, h'⟩⟩
  obtain ⟨R, hr, hs, h'⟩ := Hechler.exists_isCopy hc
  exact ⟨R, hr, hs, .inr ⟨h, h'⟩⟩

/-- Evaluating a relation uses only the filter and the unchanged first uncountable ordinal. -/
theorem eval_eq {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (F : ZFSet.{u})
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    fsEvalRel (M.extend _ hG).carrier F (genericSet (B.poset (B.index_lt hα)) G) =
      B.listed (B.index_lt hα) F G := by
  unfold Book.listed fsEvalRel
  rw [B.aleph1_stage (B.index_lt hα) hG]

private theorem Start.choice (hs : Start M R₀ T) (hc : CHIn M.carrier)
    (hd : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) D) (J : ZFSet.{u})
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    ∃ R ∈ (M.extend _ hG).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      Rule (M.extend _ hG).carrier R (genericSet (B.poset (B.index_lt hα)) G) α R₀ T D J := by
  have he := B.subset_ext _ hG
  by_cases h : α = ∅
  · exact ⟨R₀, he hs.mem, hs.sub, .inl ⟨h, rfl⟩⟩
  have hch := B.chIn_stage hc hα hG
  unfold Rule
  rw [eval_eq hα _ hG, ← B.aleph1_stage (B.index_lt hα) hG]
  by_cases hj : apply J α = ∅
  · obtain ⟨R, hr, hr', h'⟩ := exists_free hch (B.listed (B.index_lt hα) (apply D α) G)
    exact ⟨R, hr, hr', .inr ⟨h, .inl ⟨hj, h'⟩⟩⟩
  have ht := target_mem (V := (M.extend _ hG).carrier) (he hs.table)
    (genericSet_mem_genericExtension _ hG.toIsFilter)
    (B.listed_mem (B.index_lt hα) (apply_mem_codomain hd hα) hG)
  obtain ⟨R, hr, hr', h'⟩ := exists_copy hch ht ZFSet.sep_subset
  exact ⟨R, hr, hr', .inr ⟨h, .inr ⟨hj, h'⟩⟩⟩

theorem Start.exists_book (hs : Start M R₀ T) (hc : CHIn M.carrier)
    (hd : D ∈ M.carrier) (hf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) D)
    (hj : J ∈ M.carrier) : ∃ B : Book M, Follows B R₀ T D J := by
  obtain ⟨Ψ, hΨ, hspec⟩ := exists_rule.{u}
  obtain ⟨B, hB⟩ := exists_generic_book M hΨ
    (pair_mem (pair_mem hs.mem hs.table) (pair_mem hd hj)) fun B α hα G hG ↦ by
      have he := B.subset_ext _ hG
      obtain ⟨R, hr, hsub, h⟩ := hs.choice hc hf J hα hG
      rw [← B.aleph1_stage (B.index_lt hα) hG] at hsub ⊢
      exact ⟨R, hr, hsub, (hspec (M.extend _ hG).carrier _ _ _ _ _ _ _ hr
        (genericSet_mem_genericExtension _ hG.toIsFilter) (he (trans aleph2In_mem hα))
        (he hs.mem) (he hs.table) (he hd) (he hj)).mpr h⟩
  refine ⟨B, fun α hα G hG ↦ ?_⟩
  have he := B.subset_ext _ hG
  have h := hB α hα G hG
  rw [← B.aleph1_stage (B.index_lt hα) hG] at h
  exact (hspec (M.extend _ hG).carrier _ _ _ _ _ _ _ (B.rel_mem_ext hα hG)
    (genericSet_mem_genericExtension _ hG.toIsFilter) (he (trans aleph2In_mem hα))
    (he hs.mem) (he hs.table) (he hd) (he hj)).mp h

end TopologyByExample.Forcing.FreeQSet
