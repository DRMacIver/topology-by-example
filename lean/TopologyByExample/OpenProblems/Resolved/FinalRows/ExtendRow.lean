/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Row

/-!
# Extending the graph and adding tests

Any finite bit pattern can be prescribed on a fresh row. A missing entry
on an active row can be filled immediately. A new promise exempts exactly
the rows already in use.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B p a t r s y U : ZFSet.{u}} {hy : Y ∈ V}

theorem Good.add_row (h : Good V Y F B) (hy : Y ∈ V) (hr : r ∈ aleph1In V)
    (hnew : ¬ Active F r) (hs : s ∈ patterns V Y) :
    ∃ G, Good V Y G B ∧ F ⊆ G ∧ Contains G r s := by
  have hrm := trans aleph1In_mem hr
  obtain ⟨t, hm, hsub, hf, hc, hst, hall⟩ := h.solve hy hs
  have hj (x) (hx : x ∈ dom t) : ZFSet.pair r x ∈ ZFSet.prod (aleph1In V) Y := by
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hr, (ZFSet.pair_mem_prod.mp (hsub hb)).1⟩
  have ho (x) (_ : x ∈ dom t) : ZFSet.pair r x ∉ dom F :=
    fun hh ↦ hnew (active_of_dom (mem_dom.mpr ⟨x, hh⟩))
  have hd : Definable2 V fun x z ↦ z = move (ZFSet.pair r) x := by
    unfold move
    zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
      first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h
  obtain ⟨G, hw, hg⟩ := h.write hm hc hsub hf hd hj
    (fun _ _ _ _ he ↦ (ZFSet.pair_inj.mp he).2) ho hy
  exact ⟨G, hg (h.row_valid hy hw hall), hw.sub, hw.contains hst⟩

theorem fresh_row (hp : p ∈ (order hy).P) (hs : s ∈ patterns V Y) :
    ∃ q, (order hy).Le q p ∧ ∃ r ∈ aleph1In V, Contains (fst q) r s := by
  obtain ⟨r, hr, hne⟩ : ∃ r ∈ aleph1In V, ¬ Active (fst p) r := by
    by_contra! h
    obtain ⟨hm, -, hc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp (good hp).rows
    exact not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem hm
      (fun _ hi ↦ (good hp).active_iff.mp (h _ hi)) hc)
  obtain ⟨G, hg, hsub, hhit⟩ := (good hp).add_row hy hr hne hs
  refine ⟨_, le_iff.mpr ⟨hg.mem hy, hp, ?_⟩, r, hr, ?_⟩
  · rw [fst_pair, snd_pair]
    exact ⟨hsub, subset_rfl⟩
  rwa [fst_pair]

theorem zero_bit : (∅ : ZFSet.{u}) ∈ zfNat 2 :=
  zfNat_mem_iff.mpr (show 0 < 2 by decide)

theorem Good.activate (h : Good V Y F B) (hy : Y ∈ V) (hr : r ∈ aleph1In V)
    (hnew : ¬ Active F r) (hmem : y ∈ Y) :
    ∃ G, Good V Y G B ∧ F ⊆ G ∧ ZFSet.pair (ZFSet.pair r y) ∅ ∈ G := by
  let q : ZFSet.{u} := insert (ZFSet.pair y ∅) ∅
  have hym := trans hy hmem
  have hq : q ∈ patterns V Y := by
    refine (mem_patterns hy).mpr ⟨insert_mem (pair_mem hym (empty_mem V)) (empty_mem V),
      fun z hz ↦ ?_, isFunction_insert_pair isFunction_empty (by rw [dom_empty]; simp), ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | he
      · exact ZFSet.pair_mem_prod.mpr ⟨hmem, zero_bit⟩
      exact (ZFSet.notMem_empty _ he).elim
    rw [dom_insert_pair, dom_empty]
    exact isFiniteIn_insert hym (empty_mem V) isFiniteIn_empty
  obtain ⟨G, hg, hsub, hqg⟩ := h.add_row hy hr hnew hq
  refine ⟨_, hg, hsub, ?_⟩
  simpa only [fst_pair, snd_pair] using hqg _ (ZFSet.mem_insert (ZFSet.pair y ∅) ∅)

theorem Good.fill (h : Good V Y F B) (hy : Y ∈ V) (hr : r ∈ aleph1In V)
    (ha : Active F r) (hmem : y ∈ Y) (ho : ZFSet.pair r y ∉ dom F) :
    Good V Y (insert (ZFSet.pair (ZFSet.pair r y) ∅) F) B := by
  have hm := pair_mem (trans aleph1In_mem hr) (trans hy hmem)
  refine ⟨insert_mem (pair_mem hm (empty_mem V)) h.fm, fun z hz ↦ ?_,
    isFunction_insert_pair h.fn ho, ?_, h.bm, h.bp, h.bc, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hmem⟩, zero_bit⟩
    exact h.sub hz'
  · rw [dom_insert_pair]
    exact isCountableIn_insert hm (dom_mem h.fm) h.fc
  intro b hb a h₁ h₂ k hk
  have he : Eligible F b a := by
    apply h₂.mono
    rintro i ⟨z, hz, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · rwa [fst_pair, fst_pair]
    exact ⟨_, hz', rfl⟩
  obtain ⟨n, hn, hkn, hh⟩ := h.valid b hb a h₁ he k hk
  exact ⟨n, hn, hkn, hh.mono fun _ hx ↦ ZFSet.mem_insert_iff.mpr (Or.inr hx)⟩

theorem coordinate (hp : p ∈ (order hy).P) (hr : r ∈ aleph1In V) (hmem : y ∈ Y) :
    ∃ q, (order hy).Le q p ∧ ZFSet.pair r y ∈ dom (fst q) := by
  by_cases ho : ZFSet.pair r y ∈ dom (fst p)
  · exact ⟨_, (order hy).le_refl _ hp, ho⟩
  by_cases ha : Active (fst p) r
  · have hg := (good hp).fill hy hr ha hmem ho
    refine ⟨_, le_iff.mpr ⟨hg.mem hy, hp, ?_⟩, ?_⟩
    · rw [fst_pair, snd_pair]
      exact ⟨fun _ hx ↦ ZFSet.mem_insert_iff.mpr (Or.inr hx), subset_rfl⟩
    rw [fst_pair, dom_insert_pair]
    exact ZFSet.mem_insert _ _
  obtain ⟨G, hg, hsub, he⟩ := (good hp).activate hy hr ha hmem
  refine ⟨_, le_iff.mpr ⟨hg.mem hy, hp, ?_⟩, ?_⟩
  · rw [fst_pair, snd_pair]
    exact ⟨hsub, subset_rfl⟩
  rw [fst_pair]
  exact mem_dom.mpr ⟨_, he⟩

theorem promise (hp : p ∈ (order hy).P)
    (hu : U ∈ cntSubsetsIn V (lists V (patterns V Y))) :
    ∃ q, (order hy).Le q p ∧ ∃ E ∈ cntSubsetsIn V (aleph1In V), ZFSet.pair E U ∈ snd q := by
  have h := good hp
  let b := ZFSet.pair (dom (dom (fst p))) U
  have hb : b ∈ promises V Y := ZFSet.pair_mem_prod.mpr ⟨h.rows, hu⟩
  have hm := trans (promises_mem hy) hb
  have hg : Good V Y (fst p) (insert b (snd p)) := by
    refine ⟨h.fm, h.sub, h.fn, h.fc, insert_mem hm h.bm, fun z hz ↦ ?_,
      isCountableIn_insert hm h.bm h.bc, fun z hz a ha he k hk ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hb
      exact h.bp hz'
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      refine ⟨_, zfNat_mem_omega (m + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self m), fun x hx ↦ ?_⟩
      have hn := (he x hx).2.1
      rw [show fst b = dom (dom (fst p)) from fst_pair] at hn
      exact (hn (h.active_iff.mp (he x hx).1)).elim
    exact h.valid z hz' a ha he k hk
  refine ⟨_, le_iff.mpr ⟨hg.mem hy, hp, ?_⟩, _, h.rows, ?_⟩
  · rw [fst_pair, snd_pair]
    exact ⟨subset_rfl, fun _ hx ↦ ZFSet.mem_insert_iff.mpr (Or.inr hx)⟩
  rw [snd_pair]
  exact ZFSet.mem_insert _ _

end TopologyByExample.Forcing.FinalRows
