/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Choosing fresh coordinates

Embed `ω₁ × ω₁` in the index set. Each row has uncountably many choices, so
one can avoid a prescribed countable set in that row. Choices in different
rows are automatically distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

/-- Select distinct coordinates from an uncountable set, avoiding a countable
exceptional set specified separately at each countable ordinal. -/
theorem exists_local_injection_avoiding {I S : ZFSet.{u}} (hI : I ∈ V)
    (hbig : ¬ IsCountableIn V I) (hS : S ∈ V) (hf : ZFSet.IsFunc W (cntSubsetsIn V I) S) :
    ∃ j ∈ V, IsInjection W I j ∧ ∀ a ∈ W, apply j a ∉ apply S a := by
  have hW : W ∈ V := aleph1In_mem
  have hr := hasInjectionIn_refl hW
  obtain ⟨e, he, hi⟩ := hasInjectionIn_trans (prod_mem hW hW) hW hI
    (smallIn_prod hW hW hr hr) (hasInjectionIn_aleph1_of_not_isCountableIn hI hbig)
  let R (a i : ZFSet.{u}) := (∃ b ∈ W, ZFSet.pair (ZFSet.pair a b) i ∈ e) ∧ i ∉ apply S a
  have hR : Definable2 V R := by unfold R; zfdef
  have hex (a) (ha : a ∈ W) : ∃ i ∈ I, R a i := by
    have hA := trans hW ha
    obtain ⟨hs, -, hc⟩ := (mem_cntSubsetsIn hI).mp (apply_mem_codomain hf ha)
    by_contra hn
    have h (b) (hb : b ∈ W) : ∃ i ∈ apply S a, ZFSet.pair (ZFSet.pair a b) i ∈ e := by
      have hab := ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      have hp := pair_apply_mem_of_isFunc hi.1 hab
      exact ⟨_, by_contra fun h ↦ hn ⟨_, apply_mem_codomain hi.1 hab, ⟨b, hb, hp⟩, h⟩, hp⟩
    obtain ⟨f, hm, hfn, hp⟩ := exists_selector_of_definable hW hs (by zfdef) h
    refine not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn hW hs
      ⟨f, hm, isInjection_of_apply_inj hfn ?_⟩ hc)
    intro b hb c hC heq
    exact (ZFSet.pair_inj.mp (hi.eq_of_pair_mem (hp b hb) (heq.symm ▸ hp c hC))).2
  obtain ⟨j, hj, hjf, hp⟩ := exists_selector_of_definable hW hI hR hex
  refine ⟨j, hj, isInjection_of_apply_inj hjf ?_, fun a ha ↦ (hp a ha).2⟩
  intro a ha b hb heq
  obtain ⟨_, -, h⟩ := (hp a ha).1
  obtain ⟨_, -, h'⟩ := (hp b hb).1
  exact (ZFSet.pair_inj.mp (hi.eq_of_pair_mem h (heq.symm ▸ h'))).1

end TopologyByExample.Forcing
