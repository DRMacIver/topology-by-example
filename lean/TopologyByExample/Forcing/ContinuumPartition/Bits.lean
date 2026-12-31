/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Patch

/-!
# Separating two coordinates by one bit

A finite word may be extended at any unused position. At a position missed
by both words, add opposite bits to separate the two coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q i j n b w : ZFSet.{u}} {hk : κ ∈ M}

theorem total_word (hp : p ∈ (poset hk).P) (i : ZFSet.{u}) : apply p i ∈ words M := by
  by_cases hi : i ∈ dom p
  · exact value hp hi
  rw [apply_eq_empty_of_notMem_dom hi]
  exact empty_mem_finPartialFunsIn omega_mem zfNat_two_mem

theorem insert_word (hw : w ∈ words M) (hn : n ∈ omega) (hb : b ∈ zfNat 2)
    (h : n ∉ dom w) : insert (pair n b) w ∈ words M := by
  obtain ⟨hm, hs, hf, hc⟩ := (mem_finPartialFunsIn omega_mem zfNat_two_mem).mp hw
  have hnm := trans (omega_mem (M := M)) hn
  refine (mem_finPartialFunsIn omega_mem zfNat_two_mem).mpr
    ⟨insert_mem (pair_mem hnm (trans zfNat_two_mem hb)) hm, fun z hz ↦ ?_,
      isFunction_insert_pair hf h, ?_⟩
  · rcases mem_insert_iff.mp hz with rfl | hz
    · exact pair_mem_prod.mpr ⟨hn, hb⟩
    exact hs hz
  rw [dom_insert_pair]
  exact isFiniteIn_insert hnm (dom_mem hm) hc

theorem singleton_dom (i w : ZFSet.{u}) : dom {pair i w} = {i} := by
  ext z
  simp [mem_dom, pair_inj]

theorem singleton_patch (hk : κ ∈ M) (hi : i ∈ κ) (hw : w ∈ words M) :
    {pair i w} ∈ patches M κ := by
  refine (mem_finPartialFunsIn hk words_mem).mpr
    ⟨singleton_mem (pair_mem (trans hk hi) (trans words_mem hw)), fun z hz ↦ ?_, ?_, ?_⟩
  · obtain rfl := mem_singleton.mp hz
    exact pair_mem_prod.mpr ⟨hi, hw⟩
  · exact ⟨fun z hz ↦ ⟨i, w, mem_singleton.mp hz⟩, fun x u v hu hv ↦
      (pair_inj.mp ((mem_singleton.mp hu).trans (mem_singleton.mp hv).symm)).2⟩
  rw [singleton_dom]
  exact ((mem_finSubsetsIn hk).mp (singleton_mem_finSubsetsIn hk hi)).2.2

theorem extend_bit (hp : p ∈ (poset hk).P) (hi : i ∈ κ) (hn : n ∈ omega)
    (hb : b ∈ zfNat 2) (h : n ∉ dom (apply p i)) :
    ∃ q ∈ (poset hk).P, (poset hk).Le q p ∧ i ∈ dom q ∧ pair n b ∈ apply q i ∧
      ∀ j, j ≠ i → apply q j = apply p j := by
  let w := insert (pair n b) (apply p i)
  let s : ZFSet.{u} := {pair i w}
  have hs : s ∈ patches M κ :=
    singleton_patch hk hi (insert_word (total_word hp i) hn hb h)
  have ht := patch_is_cond hk hs
  have hd : dom s = {i} := singleton_dom i w
  have ha : apply s i = w := apply_eq_of_mem (func ht) (mem_singleton.mpr rfl)
  have hsi : i ∈ dom s := hd.symm ▸ mem_singleton.mpr rfl
  refine ⟨_, patch_cond hp ht, le_patch_of_fits hp hs ?_,
    finSeqs_subset_dom_of_subset (sub_patch _ _) hsi, ?_, fun j hji ↦ ?_⟩
  · intro j _ hj
    obtain rfl := mem_singleton.mp (hd ▸ hj)
    rw [ha]
    exact fun _ hz ↦ mem_insert_iff.mpr (.inr hz)
  · rw [patch_at hp ht hsi, ha]
    exact mem_insert _ _
  have hj : j ∉ dom s := fun h ↦ hji (mem_singleton.mp (hd ▸ h))
  by_cases hjp : j ∈ dom p
  · exact patch_off hp ht hjp hj
  rw [apply_eq_empty_of_notMem_dom hjp, apply_eq_empty_of_notMem_dom]
  rw [dom_patch, mem_union]
  exact fun h ↦ h.elim hjp hj

/-- The bit assigned by a condition. -/
def Bit (p i n b : ZFSet.{u}) : Prop :=
  i ∈ dom p ∧ pair n b ∈ apply p i

theorem Bit.mono (h : Bit p i n b) (hle : (poset hk).Le q p) : Bit q i n b :=
  have he := ((le_poset hk).mp hle).2.2
  ⟨he.1 h.1, he.2.1 i h.1 h.2⟩

theorem separate (hp : p ∈ (poset hk).P) (hi : i ∈ κ) (hj : j ∈ κ) (hne : i ≠ j) :
    ∃ q ∈ (poset hk).P, (poset hk).Le q p ∧
      ∃ n ∈ omega, Bit q i n (zfNat 1) ∧ Bit q j n (zfNat 0) := by
  have hf (i) : Set.Finite {n | n ∈ dom (apply p i)} :=
    ((mem_finPartialFunsIn omega_mem zfNat_two_mem).mp (total_word hp i)).2.2.2.finite
  obtain ⟨n, hn, hni, hnj⟩ : ∃ n ∈ omega, n ∉ dom (apply p i) ∧ n ∉ dom (apply p j) := by
    by_contra! h
    refine Set.infinite_range_of_injective zfNat_injective
      (((hf i).union (hf j)).subset ?_)
    rintro _ ⟨n, rfl⟩
    exact or_iff_not_imp_left.mpr (h _ (zfNat_mem_omega n))
  obtain ⟨r, hr, hrp, hri, hbit, he⟩ := extend_bit hp hi hn zfNat_one_mem_two hni
  obtain ⟨q, hq, hqr, hqj, hbit', -⟩ := extend_bit hr hj hn zfNat_zero_mem_two
    (by rw [he j hne.symm]; exact hnj)
  exact ⟨q, hq, hqr.trans hrp, n, hn, Bit.mono ⟨hri, hbit⟩ hqr, hqj, hbit'⟩

end TopologyByExample.Forcing.CohenPseudoProduct
