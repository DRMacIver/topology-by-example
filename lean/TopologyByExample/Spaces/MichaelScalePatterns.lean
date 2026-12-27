/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleScale
public import Mathlib.Data.Finset.Sort

/-!
# Prescribing finite patterns at the beginning of scale enumerations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets

/-- The support and length of a finite binary pattern. Support above the length
is allowed and has no effect on the prescribed initial segment. -/
abbrev Pattern := Finset ℕ × ℕ

namespace Pattern

variable (p : Pattern)

/-- Above this height, continue with a stretched copy of the old enumeration. -/
def height := max (p.1.sup id) p.2

/-- Put the chosen finite set first, then resume above it. -/
def stamp (f : ℕ → ℕ) (n : ℕ) := if h : n < p.1.card then
    p.1.orderEmbOfFin rfl ⟨n, h⟩ else 2 * ((n + 1) * (f n + 1) + p.height) + 1

theorem strict {f : ℕ → ℕ} (hf : StrictMono f) : StrictMono (p.stamp f) := by
  intro i j hij
  unfold stamp
  split_ifs with hi hj hj
  · exact (p.1.orderEmbOfFin rfl).strictMono (show (⟨i, hi⟩ : Fin p.1.card) < ⟨j, hj⟩ from hij)
  · have h : p.1.orderEmbOfFin rfl ⟨i, hi⟩ ≤ p.height :=
      (Finset.le_sup (f := id) (p.1.orderEmbOfFin_mem rfl _)).trans (le_max_left _ _)
    omega
  · omega
  · have h : (i + 1) * (f i + 1) < (j + 1) * (f j + 1) :=
      lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right (Nat.succ_lt_succ hij) (Nat.succ_pos _))
        (Nat.mul_le_mul_left _ (Nat.succ_le_succ (hf hij).le))
    omega

/-- Each stretched row eventually dominates its source. -/
theorem above (f : ℕ → ℕ) : f ≤ᶠ[atTop] p.stamp f := by
  filter_upwards [eventually_ge_atTop p.1.card] with n hn
  rw [stamp, dite_eq_right hn.not_gt, Nat.add_mul, one_mul]
  omega

/-- The growing multiplier absorbs the two fixed offsets. -/
theorem grows (q : Pattern) {f g : ℕ → ℕ} (h : ∀ᶠ n in atTop, f n < g n) :
    ∀ᶠ n in atTop, p.stamp f n < q.stamp g n := by
  filter_upwards [h, eventually_ge_atTop p.1.card, eventually_ge_atTop q.1.card,
    eventually_ge_atTop p.height] with n hn hi hj ht
  rw [stamp, stamp, dite_eq_right hi.not_gt, dite_eq_right hj.not_gt]
  have hu : (n + 1) * (f n + 1 + 1) ≤ (n + 1) * (g n + 1) :=
    Nat.mul_le_mul_left (n + 1) (Nat.succ_le_succ hn)
  rw [Nat.mul_succ (n + 1) (f n + 1)] at hu
  omega

/-- The code below the cutoff is the prescribed pattern. -/
theorem realizes (f : ℕ → ℕ) {k : ℕ} (hk : k < p.2) :
    rangeCode (p.stamp f) k = true ↔ k ∈ p.1 := by
  classical
  simp only [rangeCode, decide_eq_true_eq]
  constructor
  · rintro ⟨n, rfl⟩
    by_cases h : n < p.1.card
    · rw [stamp, dite_eq_left h]
      exact p.1.orderEmbOfFin_mem rfl _
    rw [stamp, dite_eq_right h] at hk
    have : p.2 ≤ p.height := le_max_right _ _
    omega
  intro h
  rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ rfl] at h
  obtain ⟨i, rfl⟩ := h
  exact ⟨i.val, dite_eq_left i.isLt⟩

end Pattern

end TopologyByExample.MichaelScale
