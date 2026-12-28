/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Relations
public import TopologyByExample.Forcing.Cichon.Diagram.Clopens
public import TopologyByExample.Forcing.Boolean.Tukey

/-!
# From null inclusion to localization

Group a null code two positions at a time. A slalom of width n + 1 for
the grouped data specifies at most 2(n + 1) small clopens. Their union is
a valid n-th entry of a null code once n is large, and eventual capture
of the grouped data implies inclusion of the corresponding limsups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

open MeasureTheory Set
open Filter hiding map_inf

namespace TopologyByExample.Forcing.Cichon

open Preparation Preparation.Random Point

private def groupPairs (x : ℕ → ℕ) (n : ℕ) := Nat.pair (x (2 * n)) (x (2 * n + 1))

private def pairRegion (n k : ℕ) :=
  region (piece (2 * n) k.unpair.1).val ∪ region (piece (2 * n + 1) k.unpair.2).val

private def combined (n j : ℕ) : Set Bits :=
  ⋃ k ∈ (slalom n j).val, pairRegion n k

private theorem pair_measure (n k : ℕ) :
    μ.real (pairRegion n k) ≤ 2 * (2⁻¹ : ℝ) ^ (2 * n) := by
  rw [two_mul]
  refine (measureReal_union_le _ _).trans (add_le_add (piece_bound _ _) ?_)
  exact (piece_bound _ _).trans
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ _))

private theorem coefficient {n : ℕ} (h : 3 ≤ n) : (n + 1) * 2 ≤ 2 ^ n := by
  induction n, h using Nat.le_induction with
  | base => decide
  | succ n _ ih => rw [pow_succ]; omega

private theorem combined_measure {n : ℕ} (hn : 3 ≤ n) (j : ℕ) :
    μ.real (combined n j) ≤ (2⁻¹ : ℝ) ^ n := by
  refine (measureReal_biUnion_finset_le _ _).trans ?_
  refine (Finset.sum_le_sum fun k (_ : k ∈ (slalom n j).val) ↦ pair_measure n k).trans ?_
  rw [Finset.sum_const, nsmul_eq_mul, ← mul_assoc]
  have h : ((slalom n j).val.card : ℝ) * 2 ≤ 2 ^ n := by
    exact_mod_cast (Nat.mul_le_mul_right 2 (slalom n j).property).trans (coefficient hn)
  refine (mul_le_mul_of_nonneg_right h (by positivity)).trans ?_
  rw [two_mul, pow_add, ← mul_assoc, inv_pow, mul_inv_cancel₀ (by positivity), one_mul]

private theorem exists_combiner :
    ∃ g : ℕ → ℕ → ℕ, ∀ n j, 3 ≤ n → region (piece n (g n j)).val = combined n j := by
  have h (n j : ℕ) : ∃ k, 3 ≤ n → region (piece n k).val = combined n j := by
    by_cases hn : 3 ≤ n
    · have hc : IsClopen (combined n j) := isClopen_biUnion_finset fun _ _ ↦
        (region_clopen _).union (region_clopen _)
      obtain ⟨k, hk⟩ := exists_piece n _ hc (combined_measure hn j)
      exact ⟨k, fun _ ↦ hk⟩
    · exact ⟨0, fun h ↦ (hn h).elim⟩
  choose g hg using h
  exact ⟨g, hg⟩

private theorem combined_visits {g : ℕ → ℕ → ℕ}
    (hg : ∀ n j, 3 ≤ n → region (piece n (g n j)).val = combined n j)
    {x z : ℕ → ℕ} {y : Bits} (h : Localized (groupPairs x) z) (hy : Visits x y) :
    Visits (fun n ↦ g n (z n)) y := by
  obtain ⟨N, hN⟩ := h
  intro k
  obtain ⟨m, hm, hmy⟩ := hy (2 * (k + N + 3))
  let n := m / 2
  have hn : k ≤ n ∧ N ≤ n ∧ 3 ≤ n := by unfold n; omega
  refine ⟨n, hn.1, ?_⟩
  rw [hg n (z n) hn.2.2]
  refine mem_iUnion₂.mpr ⟨groupPairs x n, hN n hn.2.1, ?_⟩
  unfold pairRegion groupPairs
  rw [Nat.unpair_pair]
  rcases (show m = 2 * n ∨ m = 2 * n + 1 by unfold n; omega) with he | he
  · exact Or.inl (he ▸ hmy)
  · exact Or.inr (he ▸ hmy)

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- Bounding null codes under inclusion reduces to localizing Baire reals.
The reduction compares Boolean values on every condition. -/
theorem subNull_tukey_localization :
    BooleanRelation.Tukey (@subNull B _) (@rel B _ 0) := by
  obtain ⟨g, hg⟩ := exists_combiner
  have hpair (x : RealName B) : ∃ a : RealName B,
      ∀ᶠ w in evaluations B, real w a = groupPairs (real w x) := by
    apply real_name
    intro n
    exact (readable_read (x (2 * n))).bind
      (fun i w ↦ Nat.pair i (read w (x (2 * n + 1))))
      fun i ↦ (readable_read _).map (Nat.pair i)
  have hcode (z : RealName B) : ∃ b : RealName B,
      ∀ᶠ w in evaluations B, real w b = fun n ↦ g n (real w z n) :=
    real_name fun n ↦ (readable_read (z n)).map (g n)
  choose F hF using hpair
  choose G hG using hcode
  refine ⟨F, G, fun x z ↦ le_iInf fun y ↦ le_himp_iff.mpr (le_of_eventually ?_)⟩
  filter_upwards [hF x, hG z, eventually_localized (F x) z,
    eventually_visits x y, eventually_visits (G z) y] with w hx hz hl hu hv h
  rw [map_inf] at h
  rw [hx] at hl
  rw [hz] at hv
  exact hv.mpr (combined_visits hg (hl.mp h.1) (hu.mp h.2))

end TopologyByExample.Forcing.Cichon
