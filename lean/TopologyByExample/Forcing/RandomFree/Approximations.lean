/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import TopologyByExample.Forcing.RandomFree.Columns

/-!
# Approximated relations as ultrafilter limits

Take the internal ultrafilter limit of a sequence of approximated
relations. Finite subsets of the limit occur together on an
ultrafilter-large set, so the limit is approximated. In the other
direction, each finite assignment avoiding the limit works for
almost all terms of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T U K d s a m : ZFSet.{u}} {𝒰 : Ultrafilter ZFSet.{u}}
  {P : ZFSet.{u} → ZFSet.{u} → Prop}

local notation "A" => ZFSet.prod W ZFSet.omega

/-- Limits of approximated relations are approximated. Missing entries of the
limit are eventually absent. The sequence may use different witnesses for the
approximations at different indices. -/
theorem exists_limit (hu : IsUniformUltrafilterIn V U) (he : ∀ X ∈ U, ∀ᶠ ξ in 𝒰, ξ ∈ X)
    (hk : K ∈ U) (hp : Definable2 V P)
    (h : ∀ ξ ∈ K, ∃ c, Approximated V T c ∧ ∀ z ∈ A, P ξ z → z ∈ c) :
    ∃ d, Approximated V T d ∧ ∀ z ∈ A, z ∉ d → ∀ᶠ ξ in 𝒰, ¬ P ξ z := by
  have hw := aleph1In_mem (M := V)
  have ha := prod_mem hw omega_mem
  have hv := hu.mem
  let d := ZFSet.sep (fun z ↦ ∃ X ∈ U, ∀ ξ ∈ X, P ξ z) A
  have hd : d ∈ V := sep_mem_of_definable (by zfdef [hp]) ha
  refine ⟨d, ⟨hd, ZFSet.sep_subset, ?_⟩, ?_⟩
  · intro s hs hs'
    have hh : ∀ᶠ ξ in 𝒰, ∀ z ∈ s, P ξ z := by
      refine (eventually_all_finite (finite_of_mem_finSubsetsIn ha hs)).mpr fun z hz ↦ ?_
      obtain ⟨-, X, hx, ht⟩ := ZFSet.mem_sep.mp (hs' hz)
      exact (he _ hx).mono ht
    obtain ⟨ξ, hξ, ht⟩ := ((he _ hk).and hh).exists
    obtain ⟨c, hc, hsub⟩ := h ξ hξ
    exact hc.2.2 s hs fun z hz ↦ hsub z (subset_of_mem_finSubsetsIn ha hs hz) (ht z hz)
  · intro z hz hn
    have hzv := trans ha hz
    have hm : ZFSet.sep (fun ξ ↦ P ξ z) W ∈ V := sep_mem_of_definable (by zfdef [hp]) hw
    rcases hu.ultra _ hm ZFSet.sep_subset with h | h
    · exact (hn (ZFSet.mem_sep.mpr ⟨hz, _, h, fun _ hx ↦ (ZFSet.mem_sep.mp hx).2⟩)).elim
    · exact (he _ h).mono fun ξ hx hξ ↦
        (ZFSet.mem_sdiff.mp hx).2 (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hx).1, hξ⟩)

/-- A finite assignment avoiding the limit eventually avoids all the approximants. -/
theorem Fits.eventually (hs : s ∈ finSubsetsIn V W) (hf : Fits s d a m ZFSet.omega)
    (h : ∀ z ∈ A, z ∉ d → ∀ᶠ ξ in 𝒰, ¬ P ξ z) :
    ∀ᶠ ξ in 𝒰, ∀ c : ZFSet.{u}, (∀ z ∈ c, P ξ z) → Fits s c a m ZFSet.omega := by
  obtain ⟨f, hf⟩ := hf
  obtain ⟨hss, hsf⟩ := (mem_finSubsetsIn_iff aleph1In_mem).mp hs
  have hh : ∀ᶠ ξ in 𝒰, ∀ x ∈ s, x ∉ a → ¬ P ξ (ZFSet.pair x (zfNat (f x))) := by
    refine (eventually_all_finite hsf).mpr fun x hx ↦ ?_
    by_cases ha : x ∈ a
    · exact Eventually.of_forall fun _ hn ↦ (hn ha).elim
    · exact (h _ (ZFSet.pair_mem_prod.mpr ⟨hss hx, zfNat_mem_omega _⟩)
        (hf x hx ha).2.2.1).mono fun _ h _ ↦ h
  refine hh.mono fun ξ hx c hc ↦ ⟨f, fun x hs ha ↦ ?_⟩
  obtain ⟨hl, hu, -, hi⟩ := hf x hs ha
  exact ⟨hl, hu, fun h ↦ hx x hs ha (hc _ h), hi⟩

end TopologyByExample.Forcing.RandomFree
