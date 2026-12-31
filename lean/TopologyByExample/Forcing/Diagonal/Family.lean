/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Diagonal.Tests
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A countable cover for the Cantor reals fixed by a map

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Diagonal

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {g x k : ZFSet.{u}}

local notation "ω₀" => ZFSet.omega

theorem family (hg : g ∈ V) (hf : ZFSet.IsFunc ω₀ ω₀ g)
    (hm : ∃ l ∈ ω₀, ∀ n ∈ ω₀, l ∈ n → apply g n ≠ n) :
    ∃ ℱ ∈ V, IsCountableIn V ℱ ∧ (∀ T ∈ ℱ, IsNowhereDenseTree T) ∧
      ∀ k ∈ ω₀, tests g k ∈ ℱ := by
  have h1 : zfNat.{u} 1 ∈ V := zfNat_mem 1
  have hr : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  let B (k T : ZFSet.{u}) := ∀ s ∈ rndBinSeqs, s ∈ T ↔
    ∀ n ∈ dom s, ∀ m ∈ dom s, k ∈ n → ZFSet.pair n m ∈ g →
      (ZFSet.pair n (zfNat 1) ∈ s ↔ ZFSet.pair m (zfNat 1) ∈ s)
  have hb : Definable2 V B := by unfold B; zfdef
  obtain ⟨f, hF, hff, he⟩ := exists_selector_of_definable omega_mem (powersetIn_mem hr) hb (by
    intro k hk
    exact ⟨tests g k, (mem_powersetIn hr).mpr ⟨tests_mem hg (trans omega_mem hk), ZFSet.sep_subset⟩,
      fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩)
  have hval (k) (hk : k ∈ ω₀) : apply f k = tests g k := by
    have hsub := ((mem_powersetIn hr).mp (apply_mem_codomain hff hk)).2
    exact ZFSet.ext fun s ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr
        ⟨hsub h, (he k hk s (hsub h)).mp h⟩, fun h ↦
      (he k hk s (ZFSet.sep_subset h)).mpr (ZFSet.mem_sep.mp h).2⟩
  refine ⟨ran f, ran_mem hF, isCountableIn_ran_of_isFunc_omega hF hff, fun T ht ↦ ?_,
    fun k hk ↦ (hval k hk) ▸ apply_mem_ran_of_isFunc hff hk⟩
  obtain ⟨k, hk⟩ := mem_ran.mp ht
  have h := (ZFSet.pair_mem_prod.mp (hff.1 hk)).1
  rw [← (pair_mem_iff_apply_eq hff h).mp hk, hval k h]
  exact nowhere_dense hf hm h

theorem in_body (hx : x ∈ cantorRealsIn V) (hf : ZFSet.IsFunc ω₀ ω₀ g)
    (h : ∀ n ∈ ω₀, k ∈ n → (ZFSet.pair n (zfNat 1) ∈ x ↔
      ZFSet.pair (apply g n) (zfNat 1) ∈ x)) :
    InTreeBody x (tests g k) := by
  obtain ⟨-, hxf⟩ := mem_cantorRealsIn.mp hx
  intro s hs hsx
  obtain ⟨l, hl, hsf⟩ := mem_finSeqs.mp hs
  have he (n) (hn : n ∈ dom s) :
      ZFSet.pair n (zfNat 1) ∈ s ↔ ZFSet.pair n (zfNat 1) ∈ x := by
    obtain ⟨b, hb⟩ := mem_dom.mp hn
    refine ⟨fun ht ↦ hsx ht, fun ht ↦ ?_⟩
    have eq := (apply_eq_of_mem (isFunction_of_isFunc hxf) (hsx hb)).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hxf) ht)
    exact eq ▸ hb
  refine ZFSet.mem_sep.mpr ⟨hs, fun n hn m hm hkn hnm ↦ ?_⟩
  have hn' : n ∈ ω₀ := isOrdinal_omega.isTransitive _ hl (dom_eq_of_isFunc hsf ▸ hn)
  rw [he n hn, he m hm, ← (pair_mem_iff_apply_eq hf hn').mp hnm]
  exact h n hn' hkn

end TopologyByExample.Forcing.Diagonal
