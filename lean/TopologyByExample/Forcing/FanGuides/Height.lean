/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Delays

/-!
# Using the tests below a successful height

The letter test makes the even positions enumerate all countable ordinals
below the height. Once the height exceeds ω this also covers every member
of the original countable family of dense sets. The singleton table ensures
eventual prediction of the given reading.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.FanIteration.Decode

open TransitiveModel UniverseCode Filter
open _root_.TopologyByExample.Capturing.Guided
open OrdinalCombinatorics (OmegaOne)
open scoped Finset

variable {H γ b v : ZFSet.{0}} {δ : OmegaOne}
variable {D : ℕ → Path → ℕ → Prop} {Φ : Path → ℕ → Finset ℕ}

theorem test_at (hb : Through A (W.enc δ) b) (hd : ∀ j, Dense (D j))
    (ht : ∀ a ∈ W.enc δ, ∃ n ∈ ZFSet.omega, ZFSet.pair a (apply b n) ∈ tests D)
    {a : OmegaOne} (ha : a < δ) :
    (∃ i, path b (2 * i) = a) ∧ ∃ m, D (number (W.enc a)) (path b) m := by
  obtain ⟨l, hl, h⟩ := ht _ (ord_mem_ord.mpr ha)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
  rw [← path_word hb n] at h
  exact pass_test hd h

theorem passes (hb : Through A (W.enc δ) b) (hd : ∀ j, Dense (D j))
    (ht : ∀ a ∈ W.enc δ, ∃ n ∈ ZFSet.omega, ZFSet.pair a (apply b n) ∈ tests D)
    (hδ : limitIndex < δ) (j : ℕ) : ∃ n, D j (path b) n := by
  have hm : zfNat j ∈ W.enc limitIndex := by rw [enc_limitIndex]; exact zfNat_mem_omega j
  obtain ⟨a, ha, he⟩ := mem_ord.mp hm
  have h := (test_at hb hd ht (ha.trans hδ)).2
  rwa [he, number_nat] at h

theorem predicted (hb : Through A (W.enc δ) b) (hf : Local Φ)
    (hm : ∀ p n, Φ p n ⊆ Finset.range n)
    (hc : ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
      apply (reading Φ) (apply b n) ⊆ apply v n) :
    ∀ᶠ n in atTop, Φ (path b) n ∈ choices v n := by
  obtain ⟨m, hm', hx⟩ := hc
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm'
  filter_upwards [eventually_ge_atTop k] with n hn
  have h := hx _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
  rw [← path_word hb n, apply_reading hf] at h
  exact mem_choices.mpr ⟨hm _ _, h (ZFSet.mem_singleton.mpr rfl)⟩

theorem valid (hH : Majorants U A H) (hg : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ)
    (hl : ∀ a ∈ W.enc δ, ∃ d ∈ W.enc δ, a ∈ d)
    (hb : Through A (W.enc δ) b) (hr : Rates U H cost γ b v)
    (hd : ∀ j, Dense (D j))
    (ht : ∀ a ∈ W.enc δ, ∃ n ∈ ZFSet.omega, ZFSet.pair a (apply b n) ∈ tests D) :
    Valid (fun a ↦ major H a 0) (prediction γ b v) δ := by
  refine ⟨fun a ha ↦ ?_, fun i ↦ path_below hb _, fun _ ha ↦ (test_at hb hd ht ha).1,
    grows hg hb hr, fun n ↦ card_choices (delay_few hg hb hr n).2, delay hH hg hb hr⟩
  obtain ⟨x, hx, ha'⟩ := hl _ (ord_mem_ord.mpr ha)
  obtain ⟨d, hd', rfl⟩ := mem_ord.mp hx
  exact ⟨d, hd', ord_mem_ord.mp ha'⟩

end TopologyByExample.Forcing.FanIteration.Decode
