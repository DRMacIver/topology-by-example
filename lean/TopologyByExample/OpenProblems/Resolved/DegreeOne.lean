/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GoodMaps
import TopologyByExample.OpenProblems.Resolved.WordMaps
import Mathlib.Tactic

/-!
# Maps of degree one are good

Each map of the circle which is homotopic to the identity is, up to a rotation, a uniform limit of
maps which are given by words of up and down steps. As these are good, maps of compact spaces with
nested subcontinua can be lifted approximately through every map of degree one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set hiding up
open Function Topology

namespace TopologyByExample.OpenProblems.Resolved.GoodMaps

open CircleLogs CyclicWords

theorem sum_blocks (l : List (ℕ × ℕ)) :
    (blocks l).sum = ((l.map Prod.fst).sum : ℝ) - ((l.map Prod.snd).sum : ℝ) := by
  induction l with
  | nil => simp [blocks]
  | cons p l ih =>
    have h : blocks (p :: l) = up p.1 ++ down p.2 ++ blocks l := by simp [blocks]
    rw [h, List.sum_append, ih]
    simp [up, down]
    ring

theorem sum_snd_le {l : List (ℕ × ℕ)} {n : ℕ} (hn : 1 < n) (h : (blocks l).sum = 2 * n) :
    (l.map Prod.snd).sum + 2 ≤ (l.map Prod.fst).sum := by
  rw [sum_blocks] at h
  have h1 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have h2 : ((l.map Prod.snd).sum : ℝ) + 2 ≤ (l.map Prod.fst).sum := by linarith
  exact_mod_cast h2

theorem abs_le_of_mem_blocks {l : List (ℕ × ℕ)} {x : ℝ} (hx : x ∈ blocks l) : |x| ≤ 1 := by
  obtain ⟨p, -, hp⟩ := List.mem_flatMap.1 hx
  rcases List.mem_append.1 hp with h | h <;> rw [List.eq_of_mem_replicate h] <;> simp

/-- Two steps which change the height by `2 d`. -/
def double (d : ℤ) : ℕ × ℕ := if d = 1 then (2, 0) else if d = -1 then (0, 2) else (1, 1)

/-- The word of a sequence of heights. -/
noncomputable def heightWord (u : ℕ → ℤ) (n : ℕ) : List ℝ :=
  blocks ((List.range n).map fun i ↦ double (u (i + 1) - u i))

theorem heightWord_succ (u : ℕ → ℤ) (n : ℕ) : heightWord u (n + 1) =
    heightWord u n ++ blocks [double (u (n + 1) - u n)] := by
  simp [heightWord, List.range_succ, blocks]

theorem length_double (d : ℤ) : (blocks [double d]).length = 2 := by
  unfold double
  split_ifs <;> simp [blocks, up, down]

theorem sum_double {d : ℤ} (hd : |d| ≤ 1) : (blocks [double d]).sum = 2 * d := by
  rw [abs_le] at hd
  obtain rfl | rfl | rfl : d = -1 ∨ d = 0 ∨ d = 1 := by omega
  all_goals norm_num [double, blocks, up, down]

theorem length_heightWord (u : ℕ → ℤ) (n : ℕ) : (heightWord u n).length = 2 * n := by
  induction n with
  | zero => simp [heightWord, blocks]
  | succ n ih =>
    rw [heightWord_succ, List.length_append, ih, length_double]
    ring

theorem sum_heightWord {u : ℕ → ℤ} {m : ℕ} (hu : ∀ i < m, |u (i + 1) - u i| ≤ 1) {n : ℕ}
    (hn : n ≤ m) : (heightWord u n).sum = 2 * u n - 2 * u 0 := by
  induction n with
  | zero => simp [heightWord, blocks]
  | succ n ih =>
    rw [heightWord_succ, List.sum_append, ih (by omega), sum_double (hu n (by omega))]
    push_cast
    ring

theorem path_heightWord {u : ℕ → ℤ} {m : ℕ} (hu : ∀ i < m, |u (i + 1) - u i| ≤ 1) {i : ℕ}
    (hi : i ≤ m) : path (heightWord u m) (2 * i) = 2 * u i - 2 * u 0 := by
  rw [← sum_heightWord hu hi]
  clear hu
  induction m, hi using Nat.le_induction with
  | base => exact path_of_ge _ (by rw [length_heightWord]; push_cast; exact le_rfl)
  | succ m hm ih =>
    rw [heightWord_succ, path_append, ih, path_of_nonpos _ (by
      rw [length_heightWord]
      have : (i : ℝ) ≤ m := by exact_mod_cast hm
      push_cast
      linarith), add_zero]

/-- All maps of degree one are good. -/
public theorem DegOne.good {g : Circle → Circle} (hg : DegOne g) : Good g := by
  refine good_of_approx hg fun r hr ↦ ?_
  obtain ⟨p, hp, h⟩ := hg
  have hpi := Real.two_pi_pos
  let c : ℝ := p (wrap 1 0) / (2 * Real.pi)
  let Q : ℝ → ℝ := fun t ↦ t + p (wrap 1 t) / (2 * Real.pi) - c
  have hQ : Continuous Q := by fun_prop
  have hQ0 : Q 0 = 0 := by
    change 0 + p (wrap 1 0) / (2 * Real.pi) - p (wrap 1 0) / (2 * Real.pi) = 0
    ring
  have hQ1 : Q 1 = 1 := by
    change 1 + p (wrap 1 1) / (2 * Real.pi) - p (wrap 1 0) / (2 * Real.pi) = 1
    rw [show wrap 1 1 = wrap 1 0 by rw [← wrap_add one_ne_zero 0, zero_add]]
    ring
  have hgQ : ∀ t, g (wrap 1 t) = wrap 1 (Q t) * wrap 1 c := fun t ↦ by
    rw [h, wrap_mul]
    unfold wrap
    rw [← Circle.exp_add]
    congr 1
    change _ = 2 * Real.pi * ((t + p (wrap 1 t) / (2 * Real.pi) - c + c) / 1)
    unfold wrap
    field_simp
    ring
  -- the heights
  obtain ⟨N, hN⟩ := exists_nat_gt (max 1 (6 * Real.pi / r))
  have hN1 : (1 : ℝ) < N := (le_max_left _ _).trans_lt hN
  have hN0 : (0 : ℝ) < N := by linarith
  have hNr : 6 * Real.pi / N ≤ r := by
    have := ((le_max_right _ _).trans_lt hN).le
    rw [div_le_iff₀ hr] at this
    rw [div_le_iff₀ hN0]
    linarith
  obtain ⟨δ, hδ, hQδ⟩ := Metric.uniformContinuousOn_iff.1
    (isCompact_Icc.uniformContinuousOn_of_continuous (s := Icc (0 : ℝ) 1) hQ.continuousOn)
    (1 / N) (by positivity)
  obtain ⟨m, hm⟩ := exists_nat_gt (1 / δ)
  have hm0 : (0 : ℝ) < m := (by positivity : 0 < 1 / δ).trans hm
  have hmδ : 1 / (m : ℝ) < δ := by
    rw [div_lt_iff₀ hδ] at hm
    rw [div_lt_iff₀ hm0]
    linarith
  have hosc : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, |s - t| ≤ 1 / m →
      |N * Q s - N * Q t| < 1 := fun s hs t ht hst ↦ by
    have h1 : |Q s - Q t| < 1 / N := hQδ s hs t ht (hst.trans_lt hmδ)
    rw [← mul_sub, abs_mul, abs_of_pos hN0]
    rwa [lt_div_iff₀ hN0, mul_comm] at h1
  have hmem : ∀ i ≤ m, (i / m : ℝ) ∈ Icc (0 : ℝ) 1 := fun i hi ↦
    ⟨by positivity, (div_le_one hm0).2 (by exact_mod_cast hi)⟩
  let u : ℕ → ℤ := fun i ↦ ⌊N * Q (i / m)⌋
  have hu : ∀ i < m, |u (i + 1) - u i| ≤ 1 := fun i hi ↦ by
    have h1 := hosc _ (hmem (i + 1) hi) _ (hmem i hi.le) (by
      rw [← sub_div, Nat.cast_succ, add_sub_cancel_left, abs_of_pos (by positivity)])
    rw [abs_lt] at h1
    have h2 : (u (i + 1) : ℝ) ≤ _ := Int.floor_le (N * Q ((i + 1 : ℕ) / m))
    have h3 : (u i : ℝ) ≤ _ := Int.floor_le (N * Q (i / m))
    have h4 : _ < (u (i + 1) : ℝ) + 1 := Int.lt_floor_add_one (N * Q ((i + 1 : ℕ) / m))
    have h5 : _ < (u i : ℝ) + 1 := Int.lt_floor_add_one (N * Q (i / m))
    have h6 : ((u (i + 1) - u i : ℤ) : ℝ) < 2 := by push_cast; linarith [h1.2]
    have h7 : (-2 : ℝ) < ((u (i + 1) - u i : ℤ) : ℝ) := by push_cast; linarith [h1.1]
    have h8 : u (i + 1) - u i < 2 := by exact_mod_cast h6
    have h9 : -2 < u (i + 1) - u i := by exact_mod_cast h7
    rw [abs_le]
    omega
  have hu0 : u 0 = 0 := by
    change ⌊N * Q ((0 : ℕ) / m)⌋ = 0
    rw [Nat.cast_zero, zero_div, hQ0, mul_zero, Int.floor_zero]
  have hum : u m = N := by
    change ⌊N * Q (m / m)⌋ = N
    rw [div_self hm0.ne', hQ1, mul_one, Int.floor_natCast]
  -- the word
  let w := heightWord u m
  have hw : w = blocks ((List.range m).map fun i ↦ double (u (i + 1) - u i)) := rfl
  have hws : w.sum = 2 * N := by
    have := sum_heightWord hu le_rfl
    rw [hum, hu0] at this
    simpa using this
  have hwl : (w.length : ℝ) = 2 * m := by
    rw [length_heightWord]
    push_cast
    ring
  have hgood : GoodWord w := by
    refine stable_goodWord.blocks (fun n hn ↦ goodWord_up hn) _ _ rfl (sum_snd_le (n := N) ?_ hws)
    exact_mod_cast hN1
  obtain ⟨-, g', hg', hgg⟩ := hgood
  refine ⟨_, (good_mul_right (wrap 1 c)).comp hgg, fun z ↦ ?_⟩
  obtain ⟨t, ht0, ht1, rfl⟩ := exists_wrap one_pos z 0
  rw [zero_add] at ht1
  have e1 : wrap 1 t = wrap w.length (2 * m * t) := by
    rw [hwl]
    unfold wrap
    congr 1
    field_simp
  have e2 : wrap 1 (Q t) = wrap w.sum (2 * N * Q t) := by
    rw [hws]
    unfold wrap
    congr 1
    field_simp
  rw [hgQ, comp_apply, e1, hg'.eq _ (by
    rw [hwl]
    exact ⟨by positivity, by nlinarith⟩), e2]
  have h1 : ∀ a b : Circle, dist (a * wrap 1 c) (b * wrap 1 c) = dist a b := fun a b ↦ by
    rw [CircleLogs.dist_eq_norm_sub, CircleLogs.dist_eq_norm_sub, Circle.coe_mul,
      Circle.coe_mul, ← sub_mul, norm_mul, Circle.norm_coe, mul_one]
  rw [h1, hws]
  refine (dist_wrap_le (by positivity) _ _).trans (le_trans ?_ hNr)
  have h2 : |path w (2 * m * t) - 2 * N * Q t| ≤ 6 := by
    let i := ⌊m * t⌋₊
    have hi1 : (i : ℝ) ≤ m * t := Nat.floor_le (by positivity)
    have hi2 : m * t < i + 1 := Nat.lt_floor_add_one _
    have him : i ≤ m := by
      have : (i : ℝ) < m := by nlinarith
      exact_mod_cast this.le
    have h3 := path_heightWord hu him
    rw [hu0, Int.cast_zero, mul_zero, sub_zero] at h3
    have h4 := abs_path_sub_le (w := w) (fun x hx ↦ abs_le_of_mem_blocks hx)
      (s := 2 * i) (t := 2 * m * t) (by linarith)
    have h5 := hosc t ⟨ht0, ht1.le⟩ _ (hmem i him) (by
      rw [abs_le]
      constructor
      · have : (i / m : ℝ) ≤ t := (div_le_iff₀ hm0).2 (by linarith)
        have : 0 < 1 / (m : ℝ) := by positivity
        linarith
      · have : t ≤ (i + 1) / m := (le_div_iff₀ hm0).2 (by linarith)
        rw [add_div] at this
        linarith)
    have h6 : (u i : ℝ) ≤ _ := Int.floor_le (N * Q (i / m))
    have h7 : _ < (u i : ℝ) + 1 := Int.lt_floor_add_one (N * Q (i / m))
    rw [h3] at h4
    rw [abs_le] at h4 ⊢
    rw [abs_lt] at h5
    constructor <;> linarith [h4.1, h4.2, h5.1, h5.2]
  calc 2 * Real.pi / (2 * N) * |path w (2 * m * t) - 2 * N * Q t|
      ≤ 2 * Real.pi / (2 * N) * 6 := mul_le_mul_of_nonneg_left h2 (by positivity)
    _ = 6 * Real.pi / N := by field_simp

end TopologyByExample.OpenProblems.Resolved.GoodMaps
