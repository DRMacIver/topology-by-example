/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Steps

/-!
# A large entry among n + 1 chosen columns

The phases from a common step cannot both lie near a pole. Pigeonholing the n frequencies
then shows at least one of n + 1 columns has value at least one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (count)

variable {n : ℕ}

private theorem spacing {s u v d : ℝ} {k : ℤ} (hs : s ∈ stepInterval n)
    (hd : -gap n < d) (hd' : d < gap n) {i j : Fin (n + 1)} (hij : i < j)
    (he : v - u = (j.val - (i.val : ℝ)) * s + d + k)
    (hu : Int.fract u < gap n) (hv : Int.fract v < gap n) : False := by
  have hpos : 0 < s := lt_trans (by linarith [gap_pos n]) hs.1
  have hle : 1 ≤ (j.val : ℝ) - i.val := by
    rw [le_sub_iff_add_le, add_comm]
    exact_mod_cast (show i.val + 1 ≤ j.val from hij)
  have hle' : (j.val : ℝ) - i.val ≤ n :=
    (sub_le_self _ (by positivity)).trans (by exact_mod_cast Nat.le_of_lt_succ j.isLt)
  have hlo : 4 * gap n < (j.val - (i.val : ℝ)) * s :=
    hs.1.trans_le (le_mul_of_one_le_left hpos.le hle)
  have hhi : (j.val - (i.val : ℝ)) * s < 1 - 3 * gap n := by
    refine (mul_le_mul_of_nonneg_right hle' hpos.le).trans_lt ?_
    have hh := (lt_div_iff₀ (show 0 < (n + 1 : ℝ) by positivity)).mp hs.2
    linarith [hs.1]
  have hn := Int.fract_nonneg u
  have hn' := Int.fract_nonneg v
  unfold Int.fract at hu hv hn hn'
  have ha : 0 < ⌊v⌋ - ⌊u⌋ - k := by
    exact_mod_cast (show (0 : ℝ) < ⌊v⌋ - (⌊u⌋ : ℝ) - k by linarith [gap_pos n])
  have hb : ⌊v⌋ - ⌊u⌋ - k < 1 := by
    exact_mod_cast (show ⌊v⌋ - (⌊u⌋ : ℝ) - k < 1 by linarith [gap_pos n])
  omega

theorem large_entry {a : Ω} {p : ℕ} {b : Fin (n + 1) → Ω}
    (hab : ∀ j, a < b j)
    (hp : ∀ r : Fin n, ∃ m : ℤ, freq n a r * p - m ∈ stepInterval n)
    (hq : ∀ i j, phase n (b i) - phase n (b j) < gap n)
    (he : ∀ i, count a (b i) = count a (b 0) + i.val * p) :
    ∃ i, 1 ≤ column n (b i) a := by
  by_contra! hs
  choose f hf using fun i ↦ small_phase (hab i) (hs i)
  have hneq (i j) (hij : i < j) (h : f i = f j) : False := by
    obtain ⟨m, hm⟩ := hp (f j)
    have hi := hf i
    rw [h] at hi
    refine spacing (k := ((j.val : ℤ) - i.val) * m) hm
      (show -gap n < phase n (b j) - phase n (b i) by linarith [hq i j])
      (hq j i) hij ?_ hi (hf j)
    unfold angle
    rw [he i, he j]
    push_cast
    ring
  obtain ⟨i, j, hne, h⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by simp)
  rcases hne.lt_or_gt with hlt | hlt
  · exact hneq i j hlt h
  · exact hneq j i hlt h.symm

end TopologyByExample.PengWuPowers
