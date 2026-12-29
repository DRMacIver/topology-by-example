/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Ladders
import all TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Ladders
import all TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Ladders

/-!
# Adjacent labelled intervals from club guesses

To meet an unbounded set, guess a club of its limit points. Each guessed
endpoint above all earlier endpoints leaves enough room in its block for
a point of the given set. This uses the interval construction of
`ConnectedEfimov.adjScheme_of_axL`.

The original construction was written by Claude Opus (Anthropic's AI model) working under the
direction of Deklan Webster. This file was written by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

open Set Function Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.LabelledEfimov

open EfimovResolution ConnectedEfimov

open Order

/-- Guessing clubs by countable families suffices for adjacent labelled blocks. -/
public theorem scheme_of_clubs (h : ∃ G : OmegaOne → ℕ → Set OmegaOne, ∀ A : Set OmegaOne,
    IsClub A → ∃ C : Set OmegaOne, IsClub C ∧ ∀ b ∈ C,
      ∃ k, G b k ⊆ A ∧ ∀ a < b, ∃ t ∈ G b k, a < t ∧ t < b) :
    ∃ G : Scheme, Adjacent G := by
  classical
  obtain ⟨G, hG⟩ := h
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
  · intro U hU
    choose f hf hlt using not_bddAbove_iff.mp hU
    let : IsRegularCardinalOrder OmegaOne := ⟨by
      change typeLT (ω₁ : Ordinal.{0}).ToType ≤ (Order.cof (ω₁ : Ordinal.{0}).ToType).ord
      rw [Ordinal.type_toType, Ordinal.cof_toType, Cardinal.cof_omega_one]
      simp⟩
    have hd : IsClub {b : OmegaOne | ∀ a < b, f a < b} :=
      IsClub.diag cof_ne fun a ↦ isClub_Ioi (f a)
    obtain ⟨C, hC, hg⟩ := hG _ hd
    refine ⟨_, hC.inter_Ioi ⊥, fun b hb ↦ ?_⟩
    obtain ⟨k, hk, hk'⟩ := hg b hb.1
    refine ⟨k + 1, fun m hm ↦ ?_⟩
    let n := Nat.pair k m
    have hreach : Reaches b (G b n.unpair.1) := by
      rw [show n.unpair.1 = k by simp [n]]
      exact hk'
    obtain ⟨hmem, hprev⟩ := hh b n hb.2 hreach
    rw [show n.unpair.1 = k by simp [n]] at hmem
    have hmn : m ≤ n := Nat.right_le_pair k m
    have hn : (Finset.range n).Nonempty := ⟨0, Finset.mem_range.mpr (by omega)⟩
    let a := (Finset.range n).sup' hn (r b)
    have har : a < r b n := by
      simp only [a, Finset.sup'_lt_iff]
      exact fun i hi ↦ hprev i (Finset.mem_range.mp hi)
    have hfa : f a < r b n := hk hmem a har
    refine ⟨n, hmn, ?_, f a, hf a, ?_⟩
    · rw [label, show n = Nat.pair k m from rfl, Nat.unpair_pair, max_eq_right (by omega)]
    rw [show B b n = _ from ite_eq_left hb.2]
    refine ⟨cut_mem.mpr hfa.le, fun h ↦ ?_⟩
    obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp h
    exact (hlt a).not_ge ((cut_mem.mp ha).trans
      (Finset.le_sup' (r b) (Finset.mem_range.mpr hi)))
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

end TopologyByExample.OpenProblems.Resolved.LabelledEfimov
