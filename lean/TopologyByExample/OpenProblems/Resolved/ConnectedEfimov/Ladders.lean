/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Ladders
import all TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Ladders

/-!
# Labelled interval partitions with adjacent blocks

A variant of `EfimovResolution.scheme_of_axL` in which, below every limit stage, the endpoints
of the blocks increase strictly. Then an ordinal and its successor lie in the same block or in
consecutive blocks, and the labels of consecutive blocks differ by at most one, since
`label n = ⌊√n⌋`.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Order OnePoint Function
open scoped Cardinal Ordinal

namespace TopologyByExample.ConnectedEfimov

open EfimovResolution Forcing

noncomputable section

/-- The label of a block is the integer square root of its index. -/
public theorem label_eq_sqrt (n : ℕ) : label n = Nat.sqrt n := by
  have h1 := Nat.sqrt_le_add n
  unfold label Nat.unpair
  dsimp only
  split_ifs with hs
  · exact max_eq_right hs.le
  · exact max_eq_left (by omega)

/-- Consecutive blocks have equal or consecutive labels. -/
public theorem label_succ (n : ℕ) : label (n + 1) = label n ∨ label (n + 1) = label n + 1 := by
  rw [label_eq_sqrt, label_eq_sqrt]
  have h1 : Nat.sqrt (n + 1) ≤ Nat.sqrt n + 1 := Nat.sqrt_succ_le_succ_sqrt n
  have h2 : Nat.sqrt n ≤ Nat.sqrt (n + 1) := Nat.sqrt_le_sqrt (Nat.le_succ n)
  omega

private theorem endpoints' (b : OmegaOne) (G : ℕ → Set OmegaOne) :
    ∃ r : ℕ → OmegaOne, (∀ n, ⊥ < b → r n < b) ∧
      (∀ a < b, ∃ n, a ≤ r n) ∧
      (∀ n, ⊥ < b → Reaches b (G n.unpair.1) →
        r n ∈ G n.unpair.1 ∧ ∀ i < n, r i < r n) ∧
      (IsSuccLimit b → StrictMono r) := by
  by_cases hb : ⊥ < b
  · obtain ⟨e, he⟩ := (OmegaOne.countable_Iio b).exists_eq_range ⟨⊥, hb⟩
    have step (n : ℕ) (a : Iio b) :
        ∃ t : Iio b, e n ≤ t.val ∧ a ≤ t ∧ (IsSuccLimit b → a < t) ∧
          (Reaches b (G n.unpair.1) → t.val ∈ G n.unpair.1 ∧ a < t) := by
      have hm : max (e n) a.val < b :=
        max_lt (show e n ∈ Iio b from he.symm ▸ mem_range_self n) a.property
      by_cases h : Reaches b (G n.unpair.1)
      · obtain ⟨t, ht, hlt, htb⟩ := h _ hm
        obtain ⟨het, hat⟩ := max_lt_iff.mp hlt
        exact ⟨⟨t, htb⟩, het.le, hat.le, fun _ ↦ hat, fun _ ↦ ⟨ht, hat⟩⟩
      by_cases hl : IsSuccLimit b
      · have hlt := lt_succ (max (e n) a.val)
        refine ⟨⟨succ (max (e n) a.val), hl.succ_lt hm⟩, ((le_max_left _ _).trans hlt.le),
          ((le_max_right (e n) a.val).trans hlt.le), fun _ ↦ ?_, fun h' ↦ (h h').elim⟩
        exact (le_max_right (e n) a.val).trans_lt hlt
      exact ⟨⟨_, hm⟩, le_max_left _ _, le_max_right (e n) a.val, fun h' ↦ (hl h').elim,
        fun h' ↦ (h h').elim⟩
    choose f hf using step
    let s : ℕ → Iio b := Nat.rec ⟨⊥, hb⟩ f
    have hmono : Monotone s := monotone_nat_of_le_succ fun i ↦ (hf i (s i)).2.1
    refine ⟨fun n ↦ (s (n+1)).val, fun n _ ↦ (s (n+1)).property, ?_, ?_, ?_⟩
    · intro a ha
      obtain ⟨n, rfl⟩ := show a ∈ range e from he ▸ (show a ∈ Iio b from ha)
      exact ⟨n, (hf n (s n)).1⟩
    · intro n _ h
      obtain ⟨ht, hlt⟩ := (hf n (s n)).2.2.2 h
      exact ⟨ht, fun i hi ↦ lt_of_le_of_lt (hmono hi) hlt⟩
    · intro hl
      have hs : StrictMono s := strictMono_nat_of_lt_succ fun i ↦ (hf i (s i)).2.2.1 hl
      exact fun i j hij ↦ hs (Nat.succ_lt_succ hij)
  exact ⟨fun _ ↦ ⊥, fun _ h ↦ (hb h).elim, fun a ha ↦ (hb (bot_le.trans_lt ha)).elim,
    fun _ h ↦ (hb h).elim, fun h ↦ (hb h.bot_lt).elim⟩

/-- An ordinal below a limit stage and its successor lie in the same or consecutive blocks. -/
@[expose] public def Adjacent (G : Scheme) : Prop :=
  ∀ ⦃b : OmegaOne⦄, IsSuccLimit b → ∀ ⦃a : OmegaOne⦄ ⦃n m : ℕ⦄,
    (a : Height) ∈ G.block b n → ((succ a : OmegaOne) : Height) ∈ G.block b m → m = n ∨ m = n + 1

/-- Constructibility supplies a system of labelled clopen blocks with adjacent blocks. -/
public theorem adjScheme_of_axL (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ G : Scheme, Adjacent G := by
  classical
  obtain ⟨G, hG⟩ := guesses_of_axL hL
  choose r hr hc hh hsm using fun b ↦ endpoints' b (G b)
  let B (b : OmegaOne) (n : ℕ) : Set Height :=
    if ⊥ < b then cut (r b n) \ ⋃ i ∈ Iio n, cut (r b i) else ∅
  have pos {b n} (h : (B b n).Nonempty) : ⊥ < b := by
    by_contra hn
    rw [show B b n = ∅ from ite_eq_right hn] at h
    exact not_nonempty_empty h
  have desc {b n t} (h : t ∈ B b n) : t ∈ cut (r b n) \ ⋃ i ∈ Iio n, cut (r b i) := by
    rwa [show B b n = _ from ite_eq_left (pos ⟨t, h⟩)] at h
  refine ⟨⟨B, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · intro b n
    by_cases hb : ⊥ < b
    · rw [show B b n = _ from ite_eq_left hb]
      exact ⟨(cut_clopen _).isClosed.sdiff
          (isOpen_biUnion fun i _ ↦ (cut_clopen _).isOpen),
        (cut_clopen _).isOpen.sdiff
          ((finite_Iio _).isClosed_biUnion fun i _ ↦ (cut_clopen _).isClosed)⟩
    rw [show B b n = ∅ from ite_eq_right hb]
    exact isClopen_empty
  · intro b n m t hn hm
    exact le_antisymm (le_of_not_gt fun h ↦ (desc hn).2 (mem_iUnion₂.mpr ⟨m, h, (desc hm).1⟩))
      (le_of_not_gt fun h ↦ (desc hm).2 (mem_iUnion₂.mpr ⟨n, h, (desc hn).1⟩))
  · intro b n h
    exact ⟨r b n, hr b n (pos h), fun _ hx ↦ (desc hx).1⟩
  · intro a b hab
    obtain ⟨n, hn, hmin⟩ := wellFounded_lt.has_min {n | a ≤ r b n} (hc b a hab)
    refine ⟨n, ?_⟩
    rw [show B b n = _ from ite_eq_left (bot_le.trans_lt hab)]
    refine ⟨cut_mem.mpr hn, fun h ↦ ?_⟩
    obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp h
    exact hmin _ (cut_mem.mp ha) hi
  · intro A hA
    obtain ⟨C, hC, hg⟩ := hG A
    choose f hf hlt using not_bddAbove_iff.mp hA
    let : IsRegularCardinalOrder OmegaOne := ⟨by
      change typeLT (ω₁ : Ordinal.{0}).ToType ≤ (Order.cof (ω₁ : Ordinal.{0}).ToType).ord
      rw [Ordinal.type_toType, Ordinal.cof_toType, Cardinal.cof_omega_one]
      simp⟩
    have hd : IsClub {b : OmegaOne | ∀ a < b, f a < b} :=
      IsClub.diag cof_ne fun a ↦ isClub_Ioi (f a)
    refine ⟨_, (hC.inter cof_ne hd).inter_Ioi ⊥, fun b hb ↦ ?_⟩
    obtain ⟨k, hk⟩ := hg b hb.1.1
    refine ⟨k, fun m hm ↦ ?_⟩
    have hreach : Reaches b (G b (Nat.pair k m).unpair.1) := by
      rw [Nat.unpair_pair, hk]
      exact fun a ha ↦ ⟨f a, ⟨hf a, hb.1.2 a ha⟩, hlt a, hb.1.2 a ha⟩
    obtain ⟨hmem, hprev⟩ := hh b (Nat.pair k m) hb.2 hreach
    rw [Nat.unpair_pair, hk] at hmem
    refine ⟨Nat.pair k m, Nat.right_le_pair k m, ?_, _, hmem.1, ?_⟩
    · rw [label, Nat.unpair_pair, max_eq_right hm]
    rw [show B b (Nat.pair k m) = _ from ite_eq_left hb.2]
    refine ⟨cut_mem.mpr le_rfl, fun h ↦ ?_⟩
    obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp h
    exact (hprev i hi).not_ge (cut_mem.mp ha)
  · intro b hl a n m hn hm
    have hs := hsm b hl
    have hn' := desc hn
    have hm' := desc hm
    have hanr : a ≤ r b n := cut_mem.mp hn'.1
    have hsa : succ a ≤ r b m := cut_mem.mp hm'.1
    have hnm : n ≤ m := by
      by_contra hlt
      exact hn'.2 (mem_iUnion₂.mpr ⟨m, not_le.1 hlt, cut_mem.mpr ((le_succ a).trans hsa)⟩)
    have hmn : m ≤ n + 1 := by
      by_contra hlt
      have hle : r b (n + 1) ≤ a := by
        by_contra hgt
        exact hm'.2 (mem_iUnion₂.mpr ⟨n + 1, not_le.1 hlt,
          cut_mem.mpr (succ_le_of_lt (not_le.1 hgt))⟩)
      exact (hs (Nat.lt_succ_self n)).not_ge (hle.trans hanr)
    omega

end

end TopologyByExample.ConnectedEfimov
