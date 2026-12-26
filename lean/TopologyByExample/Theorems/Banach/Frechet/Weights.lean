/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Control
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic.Linarith

/-!
# Choosing a stage from finite prefixes

Weighted sums of the prefix tests give continuous scores. A positive score
certifies that the current prefix suffices, and doubling makes the first
threshold crossing a locally bounded choice of stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Banach.Frechet

variable {A : Type*} [MetricSpace A]
variable {E : Type*} [MetricSpace E]

/-- A continuous family of scores for the accuracy required at each point. -/
structure Control (U : Set ((A × (ℕ → E)) × A × (ℕ → E))) where
  /-- Score depending on the parameter and the initial n coordinates. -/
  w : ℕ → A × (ℕ → E) → ℝ
  cont : ∀ n, Continuous (w n)
  nonneg : ∀ n x, 0 ≤ w n x
  double : ∀ n x, 2 * w n x ≤ w (n + 1) x
  large : ∀ x, ∃ n, 1 < w n x
  agree : ∀ n x y, prefixOf n y = prefixOf n x → w n y = w n x
  close : ∀ n x y, 0 < w n x → prefixOf n y = prefixOf n x → (x, y) ∈ U

omit [MetricSpace A] [MetricSpace E] in
theorem prefixOf_eq_of_le {x y : A × (ℕ → E)} {i n : ℕ} (hi : i ≤ n)
    (he : prefixOf n y = prefixOf n x) : prefixOf i y = prefixOf i x :=
  have he₁ := congrArg Prod.fst he
  Prod.ext he₁ <| funext fun j ↦
    congrFun (congrArg Prod.snd he) ⟨j.val, j.isLt.trans_le hi⟩

namespace Control

variable {U : Set ((A × (ℕ → E)) × A × (ℕ → E))}

/-- A neighbourhood of the diagonal admits control by finite prefixes. -/
theorem nonempty (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) : Nonempty (Control U) := by
  obtain ⟨f, hf, hn, hp, hm⟩ := exists_prefix_tests ho hd
  let s (n : ℕ) (x : A × (ℕ → E)) := ∑ i ∈ Finset.range (n + 1), f i (prefixOf i x)
  have hs (n x) : 0 ≤ s n x := Finset.sum_nonneg fun _ _ ↦ hn _ _
  have hle (n x) : s n x ≤ s (n + 1) x := by
    unfold s
    rw [Finset.sum_range_succ _ (n + 1)]
    exact le_add_of_nonneg_right (hn _ _)
  refine ⟨⟨fun n x ↦ 2 ^ n * s n x, fun n ↦ ?_, fun n x ↦ ?_,
    fun n x ↦ ?_, fun x ↦ ?_, fun n x y h ↦ ?_, fun n x y h he ↦ ?_⟩⟩
  · exact continuous_const.mul (continuous_finsetSum _ fun i _ ↦
      (hf i).comp (continuous_prefixOf i))
  · exact mul_nonneg (by positivity) (hs n x)
  · rw [← mul_assoc, ← pow_succ']
    exact mul_le_mul_of_nonneg_left (hle n x) (by positivity)
  · obtain ⟨i, hi⟩ := hp x
    obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (1 / f i (prefixOf i x))
      (show (1 : ℝ) < 2 by norm_num)
    let n := max i k
    have hb : 1 < 2 ^ n * f i (prefixOf i x) := (div_lt_iff₀ hi).mp
      (hk.trans_le (pow_le_pow_right₀ (by norm_num) (le_max_right i k)))
    have ht : f i (prefixOf i x) ≤ s n x := Finset.single_le_sum
      (f := fun j ↦ f j (prefixOf j x)) (fun _ _ ↦ hn _ _)
      (Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_left i k)))
    exact ⟨n, hb.trans_le (mul_le_mul_of_nonneg_left ht (by positivity))⟩
  · apply congrArg (2 ^ n * ·)
    exact Finset.sum_congr rfl fun i hi ↦ congrArg (f i)
      (prefixOf_eq_of_le (Nat.le_of_lt_succ (Finset.mem_range.mp hi)) h)
  · by_contra hxy
    have hz : s n x = 0 := by
      apply Finset.sum_eq_zero
      intro i hi
      refine le_antisymm (le_of_not_gt fun hpos ↦ hxy (hm i x y hpos ?_)) (hn _ _)
      exact prefixOf_eq_of_le (Nat.le_of_lt_succ (Finset.mem_range.mp hi)) he
    simp [hz] at h

theorem mono (c : Control U) (x : A × (ℕ → E)) : Monotone fun n ↦ c.w n x :=
  monotone_nat_of_le_succ fun n ↦ (by linarith [c.double n x, c.nonneg n x])

end Control

end TopologyByExample.Banach.Frechet
