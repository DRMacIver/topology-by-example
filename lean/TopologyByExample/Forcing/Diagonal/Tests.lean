/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.OrbitTree.Flip
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Nowhere dense tests for nontriviality

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Diagonal

open TransitiveModel SouslinPair OrbitTree

variable {V : Set ZFSet.{u}} [TransitiveModel V] {g k x s : ZFSet.{u}}

local notation "ω₀" => ZFSet.omega

/-- Finite sequences which give no counterexample beyond the bound `k`. -/
@[expose] def tests (g k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∀ n ∈ dom s, ∀ m ∈ dom s, k ∈ n → ZFSet.pair n m ∈ g →
    (ZFSet.pair n (zfNat 1) ∈ s ↔ ZFSet.pair m (zfNat 1) ∈ s)) rndBinSeqs

theorem tests_mem (hg : g ∈ V) (hk : k ∈ V) : tests g k ∈ V := by
  have h1 : zfNat.{u} 1 ∈ V := zfNat_mem 1
  exact sep_mem_of_definable (by zfdef) rndBinSeqs_mem

/-- If a map moves all sufficiently large integers, the reals it fixes on any
given tail form a nowhere dense set. Flip one fresh moved bit if necessary. -/
theorem nowhere_dense (hf : ZFSet.IsFunc ω₀ ω₀ g)
    (hm : ∃ l ∈ ω₀, ∀ n ∈ ω₀, l ∈ n → apply g n ≠ n) (hk : k ∈ ω₀) :
    IsNowhereDenseTree (tests g k) := by
  refine ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩
  obtain ⟨α, hα, hs'⟩ := mem_finSeqs.mp hs
  obtain ⟨l, hl, hl'⟩ := hm
  obtain ⟨n, hn, hb⟩ := exists_omega_bound_finite (T := {k, l, α}) (by simp)
    (by simp [hk, hl, hα])
  let m := apply g n
  have hmn : m ≠ n := hl' n hn (hb l (by simp))
  have hnm : m ∈ ω₀ := apply_mem_codomain hf hn
  obtain ⟨r, hr, hr'⟩ := exists_omega_bound_finite (T := {n, m}) (by simp) (by simp [hn, hnm])
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr (by decide)
  obtain ⟨t, ht, hst, hrt, -⟩ := extend_const_mem_rndBinSeqs hs h1 r
  by_cases h : t ∈ tests g k
  · have hnt := hrt (hr' n (by simp))
    have hmt := hrt (hr' m (by simp))
    have hkn := hb k (by simp)
    have hpair := pair_apply_mem_of_isFunc hf hn
    have he := (ZFSet.mem_sep.mp h).2 n hnt m hmt hkn hpair
    obtain ⟨β, hβ, ht'⟩ := mem_finSeqs.mp ht
    have hsf : flip {n} s = s := flip_fixed hs' (by
      intro i hi hi'
      obtain rfl := ZFSet.mem_singleton.mp hi'
      exact ZFSet.mem_asymm (hb α (by simp)) hi)
    refine ⟨flip {n} t, mem_finSeqs.mpr ⟨_, dom_eq_of_isFunc ht' ▸ hβ, bin_flip _ _⟩,
      hsf ▸ flip_mono hs' ht' hst {n}, fun h' ↦ ?_⟩
    have he' := (ZFSet.mem_sep.mp h').2 n (by rwa [dom_flip]) m (by rwa [dom_flip]) hkn hpair
    rw [one_flip hnt, iff_true_intro (ZFSet.mem_singleton.mpr rfl), true_iff,
      fixed_bit ht' (fun e ↦ hmn (ZFSet.mem_singleton.mp e)) h1] at he'
    exact iff_not_self (he.trans he'.symm)
  exact ⟨t, ht, hst, h⟩

end TopologyByExample.Forcing.Diagonal
