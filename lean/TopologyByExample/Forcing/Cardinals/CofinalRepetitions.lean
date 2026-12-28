/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Enumerations of length `ω₂` with cofinal repetitions

In a transitive model, each set of size at most `ℵ₂` has an enumeration of length `ω₂` in which
every element occurs at arbitrarily late places. It is read off from an injection of the product of
the set with `ω₂` into `ω₂`.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under the
direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A e a i : ZFSet.{u}}

/-- If `e` is an injection of `A × ω₂` into `ω₂`, then for each `a ∈ A` the values `e(a, k)` are
unbounded in `ω₂`. -/
theorem exists_subset_apply_pair (hA : A ∈ V) (he : e ∈ V)
    (hin : IsInjection (ZFSet.prod A (aleph2In V)) (aleph2In V) e)
    (ha : a ∈ A) (hi : i ∈ aleph2In V) :
    ∃ k ∈ aleph2In V, i ⊆ apply e (ZFSet.pair a k) := by
  by_contra! h
  have hi' := trans aleph2In_mem hi
  have ha' := trans hA ha
  have hd : Definable2 V (fun k j ↦ j = apply e (ZFSet.pair a k)) := by zfdef
  obtain ⟨d, hd, hf, hu⟩ := exists_selector_of_definable aleph2In_mem hi' hd fun k hk ↦ by
    have hj := apply_mem_codomain hin.1 (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
    exact ⟨_, ((isOrdinal_aleph2In.mem hj).mem_or_subset
      (isOrdinal_aleph2In.mem hi)).resolve_right (h k hk), rfl⟩
  apply not_hasInjectionIn_aleph2In_aleph1In (M := V)
  refine hasInjectionIn_trans aleph2In_mem hi' aleph1In_mem ⟨d, hd, isInjection_of_apply_inj hf ?_⟩
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi)
  intro k hk l hl heq
  rw [hu k hk, hu l hl] at heq
  exact (ZFSet.pair_inj.mp (hin.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
    (ZFSet.pair_mem_prod.mpr ⟨ha, hl⟩) heq)).2

/-- A set of size at most `ℵ₂` has an enumeration of length `ω₂` in which each element occurs
cofinally often. -/
theorem exists_cofinal_repetitions (hA : A ∈ V) (hsize : HasInjectionIn V A (aleph2In V)) :
    ∃ b ∈ V, ∀ a ∈ A, ∀ i ∈ aleph2In V, ∃ j ∈ aleph2In V, i ⊆ j ∧ apply b j = a := by
  have h₂ := aleph2In_mem (M := V)
  obtain ⟨e, he, hin⟩ := hasInjectionIn_trans (prod_mem hA h₂) (prod_mem h₂ h₂) h₂
    (hasInjectionIn_prod_map hA h₂ h₂ h₂ hsize (hasInjectionIn_of_subset h₂ fun _ h ↦ h))
    (hasInjectionIn_card_prod_self h₂ (isCardinalIn_alephNatIn 2) (omega_subset_alephNatIn 2))
  let R (j a : ZFSet.{u}) := ∃ k ∈ aleph2In V, apply e (ZFSet.pair a k) = j
  have hd : Definable2 V R := by unfold R; zfdef
  let b := ZFSet.pairSep R (aleph2In V) A
  have hb : IsFunction b := by
    constructor
    · intro z hz
      obtain ⟨j, _, a, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨j, a, rfl⟩
    intro j a c ha hc
    obtain ⟨-, ha, k, hk, h₁⟩ := pair_mem_pairSep.mp ha
    obtain ⟨-, hc, l, hl, h₂⟩ := pair_mem_pairSep.mp hc
    exact (ZFSet.pair_inj.mp (hin.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hc, hl⟩) (h₁.trans h₂.symm))).1
  refine ⟨b, pairSep_mem hd h₂ hA, fun a ha i hi ↦ ?_⟩
  obtain ⟨k, hk, hij⟩ := exists_subset_apply_pair hA he hin ha hi
  have hj := apply_mem_codomain hin.1 (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
  exact ⟨_, hj, hij, apply_eq_of_mem hb (pair_mem_pairSep.mpr ⟨hj, ha, k, hk, rfl⟩)⟩

end TopologyByExample.Forcing
