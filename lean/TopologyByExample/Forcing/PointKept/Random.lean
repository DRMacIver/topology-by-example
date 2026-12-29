/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Cover
public import TopologyByExample.Forcing.StringMeasure.Points
import TopologyByExample.Forcing.MeasuredQSet.States

/-!
# Random points avoid narrow lists

For lists of strings of length `k m`, narrowness implies that the weight is eventually
at most `2⁻ᵐ`. Thus a point passing every test of finite weight avoids these lists.
This implication is needed only in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.PointKept

open PartitionTight CreatureQSet Encodable RandomGuess MeasuredQSet Filter
open scoped ENNReal

private theorem light {e : ℕ} {a : ℕ → ℕ} (ha : ∀ m, IsTest Num.k e m (a m)) :
    ∀ᶠ m in atTop, weight (listSet (a m)) ≤ 2⁻¹ ^ m := by
  classical
  have hn := (narrow_two_pow 1).mul (narrow_maxWidth e)
  filter_upwards [hn.eventually_pow_le 0] with m hm
  obtain ⟨t, ht, -, hl, hw⟩ := ha m
  have he : listSet (a m) = {s | s ∈ t.toFinset} := by
    ext s
    change _ ↔ s ∈ t.toFinset
    rw [List.mem_toFinset]
    exact ⟨fun ⟨u, hu, hs⟩ ↦ encode_injective (hu.trans ht.symm) ▸ hs,
      fun hs ↦ ⟨t, ht, hs⟩⟩
  have hc : 2 ^ m * t.toFinset.card ≤ 2 ^ Num.k m := by
    simp only [pow_zero, pow_one] at hm
    refine (Nat.mul_le_mul (Nat.pow_le_pow_right two_pos (by omega : m ≤ m + 2))
      ((List.toFinset_card_le _).trans (le_maxWidth hw))).trans (hm.trans ?_)
    exact (Nat.le_self_pow (by decide : 4 ≠ 0) _).trans_eq (Num.s'_pow _)
  rw [he, weight_level_eq (k := Num.k m) fun z hz ↦ hl z (List.mem_toFinset.mp hz)]
  rw [← ENNReal.mul_le_mul_iff_right (a := (2 : ℝ≥0∞) ^ m) (by simp) (by simp),
    ← mul_pow, ENNReal.mul_inv_cancel (by simp) (by simp), one_pow, ← mul_assoc]
  refine (mul_le_mul_left (show (2 : ℝ≥0∞) ^ m * t.toFinset.card ≤ 2 ^ Num.k m from
    by exact_mod_cast hc) _).trans_eq ?_
  rw [← mul_pow, ENNReal.mul_inv_cancel (by simp) (by simp), one_pow]

/-- All arithmetical sequences of narrow tests are avoided by a point passing the
arithmetical sets of finite weight. -/
theorem covers_of_passes {𝒩 : Set (Set ℕ)} {x : ℕ → Bool} (h𝒩 : ArithClosed 𝒩)
    (hx : ∀ T : Set Str, Ar 𝒩 (fun s ↦ s ∈ T) → weight T ≠ ∞ → Passes x T) :
    Covers 𝒩 Num.k x := by
  intro e a ha ht
  obtain ⟨r, hr⟩ := eventually_atTop.mp (light ht)
  let T := {s | ∃ m, r ≤ m ∧ s ∈ listSet (a m)}
  have hT : Ar 𝒩 (fun s ↦ s ∈ T) := by
    obtain ⟨E, hE, he⟩ : ∃ E : ℕ × ℕ → Prop, Ar 𝒩 E ∧ ∀ m n, a m = n ↔ E (m, n) :=
      ⟨_, ha, fun _ _ ↦ Iff.rfl⟩
    have ht' (s : Str) : s ∈ T ↔ ∃ m, r ≤ m ∧ ∃ l : List Str, E (m, encode l) ∧ s ∈ l := by
      simp [T, listSet, ← he, eq_comm]
    simp only [ht']
    arith h𝒩 [hE]
  have hw : weight T ≠ ∞ := by
    let F (_ m : ℕ) := if r ≤ m then listSet (a m) else ∅
    have he : T = {s | ∃ i m, i ≤ m ∧ s ∈ F i m} := by
      ext s
      simp only [T, F, Set.mem_ofPred_eq, Set.mem_ite_empty_right]
      exact ⟨fun ⟨m, hm⟩ ↦ ⟨0, m, Nat.zero_le m, hm⟩, fun ⟨_, m, _, hm⟩ ↦ ⟨m, hm⟩⟩
    rw [he]
    refine weight_diagonal_ne_top fun i m ↦ ?_
    dsimp only [F]
    split_ifs with h
    · exact hr m h
    · simp [weight]
  obtain ⟨n, hn⟩ := hx T hT hw
  filter_upwards [eventually_ge_atTop n, eventually_ge_atTop r, eventually_pow_le_k 1]
    with m hm hmr hk
  rintro ⟨s, hs, he⟩
  have hl : s.length = Num.k m := by
    obtain ⟨t, ht', -, h, -⟩ := ht m
    obtain ⟨u, hu, hsu⟩ := hs
    exact h s (encode_injective (hu.trans ht'.symm) ▸ hsu)
  rw [pow_one] at hk
  exact hn s.length (by omega) ⟨m, hmr, he ▸ hs⟩

end TopologyByExample.Forcing.PointKept
