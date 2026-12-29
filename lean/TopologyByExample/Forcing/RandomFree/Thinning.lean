/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Numbering
import TopologyByExample.Forcing.HereditaryRows.Limits

/-!
# Thinning a sequence of conditions to a common root

After passing to a cofinal set, the selected point sets have a common
root and the remaining points eventually exceed every fixed countable
ordinal. We retain a common numbering bound for the promises and a
common slot bound for the assignments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T θ q J : ZFSet.{u}}

/-- Data of a thinned sequence. The indices lie in `K` and the common root is `a`. -/
structure Uniform (V : Set ZFSet.{u}) [TransitiveModel V] (T q K a m n e : ZFSet.{u}) : Prop where
  /-- The root is contained in each point set. -/
  root : ∀ ξ ∈ K, a ⊆ fst (apply q ξ)
  /-- Points outside the root eventually escape every countable bound. -/
  high : ∀ γ ∈ aleph1In V, ∃ δ ∈ aleph1In V, ∀ ξ ∈ K, δ ∈ ξ →
    ∀ x ∈ fst (apply q ξ), x ∉ a → γ ∈ x
  /-- Upper bound on the slots for old assignments. -/
  slots : m ∈ ZFSet.omega
  /-- Upper bound on the numbers of promises. -/
  length : n ∈ ZFSet.omega
  /-- The selector of numberings belongs to the model. -/
  mem : e ∈ V
  /-- Old assignments use only early slots. -/
  early : ∀ ξ ∈ K, Respects V T (fst (apply q ξ)) (snd (apply q ξ)) m
  /-- A numbering of the promises at each index. -/
  numbers : ∀ ξ ∈ K, Numbers (snd (apply q ξ)) n (apply e ξ)

/-- Obtain uniform data on a cofinal set of indices. -/
theorem thin (ht : T ∈ V) (hq : q ∈ V) (hf : ZFSet.IsFunc W (conditions V T θ) q)
    (hj : J ∈ V) (hs : J ⊆ W) (hc : IsCofinalAleph1In V J) :
    ∃ K ∈ V, K ⊆ J ∧ IsCofinalAleph1In V K ∧ ∃ a m n e, Uniform V T q K a m n e := by
  have hw := aleph1In_mem (M := V)
  have hd : Definable2 V (fun ξ s ↦ s = fst (apply q ξ)) :=
    DefinablePred.eq' (.var 1) (defTerm_fst (.apply (.const hq) (.var 0)))
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hj (finSubsetsIn_mem hw) hd
    fun _ hx ↦ ⟨_, (label (apply_mem_codomain hf (hs hx))).1, rfl⟩
  have hpair (ξ) (hξ : ξ ∈ J) : ZFSet.pair ξ (fst (apply q ξ)) ∈ g := by
    rw [← he ξ hξ]
    exact pair_apply_mem (isFunction_of_isFunc hgf) (by rwa [dom_eq_of_isFunc hgf])
  obtain ⟨I, hi, his, hic, a, -, ha, hh⟩ := exists_root hj hs hc hg (fun ξ hξ ↦ by
    have h := (label (apply_mem_codomain hf (hs hξ))).1
    exact ⟨_, mem_of_mem_finSubsetsIn hw h, hpair ξ hξ, (mem_finSubsetsIn_iff hw).mp h⟩)
    (isFunction_of_isFunc hgf).2
  obtain ⟨K, hk, hks, hkc, m, hm, n, hn, e, he, hu⟩ := uniform_numbers ht hq hf hi
    (fun _ h ↦ hs (his h)) hic
  refine ⟨K, hk, fun _ h ↦ his (hks h), hkc, a, m, n, e, fun ξ hx ↦
    ha ξ (hks hx) _ (hpair ξ (his (hks hx))), ?_, hm, hn, he,
      fun ξ hx ↦ (hu ξ hx).1, fun ξ hx ↦ (hu ξ hx).2⟩
  intro γ hγ
  obtain ⟨δ, hδ, hb⟩ := hh γ hγ
  exact ⟨δ, hδ, fun ξ hx h ↦ hb ξ (hks hx) h _ (hpair ξ (his (hks hx)))⟩

end TopologyByExample.Forcing.RandomFree
