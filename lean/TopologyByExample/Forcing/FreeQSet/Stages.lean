/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Iteration
public import TopologyByExample.Forcing.FreeQSet.Order
import TopologyByExample.Forcing.FreeHechler.Iteration
import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.MixedIteration.CccOrder
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# Verification of the iterands

The ground order is ccc in the empty extension. At each subsequent stage
the order is a presentation of one of three ccc orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {R₀ T D J α : ZFSet.{u}}

/-- Reading the rule at any nonzero stage. -/
theorem Follows.step (h : Follows B R₀ T D J) (hα : α ∈ aleph2In M.carrier) (hn : α ≠ ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    (apply J α = ∅ ∧ Free (M.extend _ hG).carrier (B.rel hα G)
      (B.listed (B.index_lt hα) (apply D α) G)) ∨
    (apply J α ≠ ∅ ∧ ∃ e ∈ (M.extend _ hG).carrier, Copy (M.extend _ hG).carrier
      (target (M.extend _ hG).carrier T (genericSet (B.poset (B.index_lt hα)) G)
        (B.listed (B.index_lt hα) (apply D α) G)) (B.rel hα G) e) := by
  obtain ⟨h₀, -⟩ | ⟨-, h⟩ := h α hα G hG
  · exact (hn h₀).elim
  rwa [eval_eq hα _ hG] at h

private theorem Follows.first (h : Follows B R₀ T D J) : First B R₀ := by
  intro h₀ G hG
  obtain ⟨-, h⟩ | ⟨hn, -⟩ := h _ h₀ G hG
  exacts [h, (hn rfl).elim]

private theorem Follows.later (h : Follows B R₀ T D J) (hs : Start M R₀ T)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) D)
    (hα : α ∈ aleph2In M.carrier) (hn : α ≠ ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    Book.FreeStage (M.extend _ hG).carrier (B.rel hα G) ∨
    (∃ e ∈ (M.extend _ hG).carrier,
      Hechler.IsCopy (M.extend _ hG).carrier (B.rel hα G) (aleph1In M.carrier) e) ∨
    QStage (M.extend _ hG).carrier T (genericSet (B.poset (B.index_lt hα)) G) (B.rel hα G) := by
  rcases h.step hα hn hG with ⟨-, ⟨ht, h⟩ | ⟨-, h⟩⟩ | ⟨-, h⟩
  · exact .inl ⟨_, ht, h⟩
  · rw [B.aleph1_stage (B.index_lt hα) hG] at h
    exact .inr (.inl h)
  have ht := target_mem (V := (M.extend _ hG).carrier) (B.subset_ext _ hG hs.table)
    (genericSet_mem_genericExtension _ hG.toIsFilter)
    (B.listed_mem (B.index_lt hα) (apply_mem_codomain hf hα) hG)
  refine .inr (.inr ⟨_, ht, ZFSet.sep_subset, fun x hx hn ↦ ?_, h⟩)
  by_contra he
  exact hn (ZFSet.mem_sep.mpr ⟨hx, fun ⟨ξ, hξ, _, h⟩ ↦ he ⟨ξ, hξ, h⟩⟩)

private theorem Follows.preorder (h : Follows B R₀ T D J) (hs : Start M R₀ T)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) D)
    (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    StageRule.IsCountablePreorder (M.extend _ hG).carrier (B.rel hα G) := by
  have hw := B.aleph1_stage (B.index_lt hα) hG
  by_cases hn : α = ∅
  · subst α
    rw [h.first hα G hG]
    constructor
    · rw [hw]
      exact hs.order.refl
    · rw [hw]
      exact hs.order.top
    · rw [hw]
      exact hs.order.trans
    rw [hw]
    intro A hA hsub ha
    exact (hs.order.countable A (Book.no_new_zero hG aleph1In_mem hA hsub) hsub ha).in_larger_model
      (B.subset_ext _ hG)
  rcases h.later hs hf hα hn hG with ⟨S, ⟨-, ht⟩, e, he, hc⟩ | ⟨e, he, hc⟩ |
      ⟨Y, hy, -, -, e, he, hc⟩
  · exact ⟨fun _ ↦ hc.refl, fun _ ↦ hc.le_zero, fun _ hi _ hj _ hk ↦ hc.trans hi hj hk,
      fun _ hA hs ↦ hc.countable_antichain ht he hA hs⟩
  · rw [← hw] at hc
    exact hc.isCountablePreorder he
  exact hc.isCountablePreorder hy he

theorem Follows.stages (h : Follows B R₀ T D J) (hs : Start M R₀ T)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) D) :
    Stages B R₀ T := by
  refine ⟨fun α hα ↦ (B.good_iff hα).mpr ?_, h.first, fun α hα h₀ _ hG ↦
    h.later hs hf hα (fun he ↦ ZFSet.notMem_empty _ (he ▸ h₀)) hG⟩
  intro G hG
  have hp := h.preorder hs hf hα hG
  have hr : B.rel hα G ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
    B.rel_subset hα G
  rw [← B.aleph1_stage (B.index_lt hα) hG] at hr ⊢
  refine ⟨hp.refl, hp.top, fun _ _ _ hij hjk ↦ ?_, hp.countable⟩
  obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hr hij)
  exact hp.trans _ hi _ hj _ (ZFSet.pair_mem_prod.mp (hr hjk)).2 hij hjk

end TopologyByExample.Forcing.FreeQSet
