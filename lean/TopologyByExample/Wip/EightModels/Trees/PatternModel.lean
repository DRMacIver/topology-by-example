/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.PatternChain
public import TopologyByExample.Forcing.Layer016
public import TopologyByExample.Forcing.RestrictedMartin.Covers
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RestrictedMartin.ClosedChain
import TopologyByExample.Wip.EightModels.Trees.Poset

/-!
# A model with a coherent family of patterns

Every countable transitive model `M` of CH has an extension `W` with a coherent family `T` of
patterns from `κ` to a given countable set. The model `W` has the same countable sequences of
elements of `M` and the same cardinals `ℵₙ`, and it satisfies CH. If a poset of `M` is ccc then it
is still ccc in `W`, and so is its product with `T`.

* `hasCCC_prod_patterns`: the product of a ccc poset of the ground model with the patterns is ccc.
* `hasCCC_patterns`: the patterns are ccc.
* `exists_patternModel`: the model `W`.

The model is taken from notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels

variable {M : CTM.{u}} {κ S : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hS : S ∈ M.carrier}
  {H : Set ZFSet.{u}} {Z : ForcingPoset M.carrier}

/-- **The product of a ccc poset of the ground model with the patterns is ccc.** -/
theorem hasCCC_prod_patterns (hSc : IsCountableIn M.carrier S) (hne : S.Nonempty)
    (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) (hZ : HasCCC M.carrier Z) :
    HasCCC (M.extend _ hH).carrier (prodPoset (Z.lift (subset_genericExtension _ hH.one_mem))
      (extensionPoset (M.extend _ hH).carrier _ (isPatternsIn_genericSet hH hne).mem
        (empty_mem_genericSet hH))) := by
  have hpat := isPatternsIn_genericSet hH hne
  have hle {q p : ZFSet.{u}} :=
    extensionPoset_le_iff (q := q) (p := p) hpat.mem (empty_mem_genericSet hH)
  have hEP := extensionPoset_P hpat.mem (empty_mem_genericSet hH)
  intro A hA ⟨hAP, hAi⟩
  have hAT : A ⊆ ZFSet.prod Z.P (genericSet (patternForcing M.carrier κ S hκ hS) H) := by
    rw [← hEP]
    exact hAP
  refine isCountableIn_of_patterns hSc hne hH hZ hA hAT fun z t z' t' ha ha' ⟨y, hy, h1, h2⟩ hf ↦ ?_
  have ht := (ZFSet.pair_mem_prod.mp (hAT ha)).2
  have ht' := (ZFSet.pair_mem_prod.mp (hAT ha')).2
  have hu := hpat.union t ht t' ht' hf
  by_contra hne'
  refine hAi _ ha _ ha' hne' ⟨ZFSet.pair y (t ∪ t'), ZFSet.pair_mem_prod.mpr ⟨hy, hEP.symm ▸ hu⟩,
    prodPoset_le_iff.mpr ⟨h1, hle.mpr ⟨hu, ht, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩⟩,
    prodPoset_le_iff.mpr ⟨h2, hle.mpr ⟨hu, ht', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩⟩

/-- **The patterns are ccc.** -/
theorem hasCCC_patterns (hSc : IsCountableIn M.carrier S) (hne : S.Nonempty)
    (hH : IsGeneric (patternForcing M.carrier κ S hκ hS) H) :
    HasCCC (M.extend _ hH).carrier (extensionPoset (M.extend _ hH).carrier _
      (isPatternsIn_genericSet hH hne).mem (empty_mem_genericSet hH)) := by
  have hpat := isPatternsIn_genericSet hH hne
  have hle {q p : ZFSet.{u}} :=
    extensionPoset_le_iff (q := q) (p := p) hpat.mem (empty_mem_genericSet hH)
  have hEP := extensionPoset_P hpat.mem (empty_mem_genericSet hH)
  have h1 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem _)
  have h1' : ({∅} : ZFSet.{u}) ∈ (M.extend _ hH).carrier := singleton_mem (empty_mem _)
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  -- take the product with a poset with one element
  have hZP := extensionPoset_P h1 h0
  have hZ : HasCCC M.carrier (extensionPoset M.carrier {∅} h1 h0) := fun B hB hBi ↦ by
    refine CccPrecaliber.isCountableIn_of_finite hB ((Set.finite_singleton ∅).subset fun b hb ↦ ?_)
    have := hBi.1 hb
    rw [hZP] at this
    exact ZFSet.mem_singleton.mp this
  intro A hA ⟨hAP, hAi⟩
  rw [hEP] at hAP
  have hAA := prod_mem h1' hA
  have hc := isCountableIn_of_patterns hSc hne hH hZ hAA (fun a ha ↦ by
    obtain ⟨z, hz, t, ht, rfl⟩ := ZFSet.mem_prod.mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨hZP.symm ▸ hz, hAP ht⟩) fun z t z' t' ha ha' _ hf ↦ by
      obtain ⟨hz, ht⟩ := ZFSet.pair_mem_prod.mp ha
      obtain ⟨hz', ht'⟩ := ZFSet.pair_mem_prod.mp ha'
      have hu := hpat.union t (hAP ht) t' (hAP ht') hf
      rw [ZFSet.mem_singleton.mp hz, ZFSet.mem_singleton.mp hz']
      by_contra hne'
      exact hAi t ht t' ht' (fun h ↦ hne' (h ▸ rfl)) ⟨t ∪ t', hEP.symm ▸ hu,
        hle.mpr ⟨hu, hAP ht, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
        hle.mpr ⟨hu, hAP ht', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
  refine CccPrecaliber.isCountableIn_of_injective hA hAA hc (R := fun b a ↦ b = ZFSet.pair ∅ a)
    (by zfdef) (fun a ha ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨h0, ha⟩, rfl⟩) fun b _ a _ a' _ h h' ↦ ?_
  exact (ZFSet.pair_inj.mp (h.symm.trans h')).2

/-- **A model with a coherent family of patterns.** Over every countable transitive model of CH
there is a model with the same countable sequences and the same cardinals `ℵₙ`, with a coherent
family of patterns from `κ` to the countable set `S` whose products with ccc posets of the ground
model are ccc. -/
theorem exists_patternModel (M : CTM.{u}) (hCH : CHIn M.carrier) {κ S : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hS : S ∈ M.carrier) (hSc : IsCountableIn M.carrier S)
    (hne : S.Nonempty) : ∃ (W : CTM.{u}) (h : OmegaCovers M.carrier W.carrier) (T : ZFSet.{u}),
      CHIn W.carrier ∧ (∀ n : ℕ, alephNatIn W.carrier n = alephNatIn M.carrier n) ∧
      IsPatternsIn W.carrier κ T ∧ (∀ t ∈ T, t ∈ M.carrier ∧ t ⊆ ZFSet.prod κ S) ∧
      (∀ ξ ∈ κ, ∀ g ∈ S, ({ZFSet.pair ξ g} : ZFSet.{u}) ∈ T) ∧
      ∀ Z : ForcingPoset M.carrier, HasCCC M.carrier Z → HasCCC W.carrier (Z.lift h.subset) ∧
        ∀ A ∈ W.carrier, A ⊆ ZFSet.prod Z.P T →
          (∀ z t z' t', ZFSet.pair z t ∈ A → ZFSet.pair z' t' ∈ A → Z.Compat z z' →
            IsFunction (t ∪ t') → ZFSet.pair z t = ZFSet.pair z' t') →
          IsCountableIn W.carrier A := by
  have hcl := isCountablyClosedIn_patternForcing hκ hS
  have hcc := hasAleph2CC_patternForcing hCH hκ hS hSc
  obtain ⟨H, hH, -⟩ := exists_generic M (patternForcing M.carrier κ S hκ hS)
    (ForcingPoset.one_mem_P _)
  refine ⟨M.extend _ hH, .of_countablyClosed M hcl hcc hH, _,
    countablyClosed_preserves_chIn M _ hcl hH hCH,
    aleph2CC_and_countablyClosed_preserves_alephNat M _ hcl hcc hH,
    isPatternsIn_genericSet hH hne, fun t ht ↦ ?_,
    fun ξ hξ g hg ↦ singleton_mem_genericSet hH hξ hg,
    fun Z hZ ↦ ⟨hcl.hasCCC_lift hH hZ, fun A hA hAT ↦
      isCountableIn_of_patterns hSc hne hH hZ hA hAT⟩⟩
  have := (mem_partials hκ hS).mp (mem_partials_of_mem hH ((mem_genericSet hH.subset).mp ht))
  exact ⟨this.1, this.2.1⟩

end TopologyByExample.EightModels.Trees
