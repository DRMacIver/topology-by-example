/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Walks
import Mathlib.Tactic

/-!
# Walks between charts

Let `φ` and `ψ` be maps of a compact metric space to the unit interval which agree at two points,
where they have the values `0` and `1`. If the fibres of `ψ` are small enough then `φ` is close to
the composition of `ψ` and a walk, up to a scaling of the intervals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Walks

variable {M N : ℕ} {g : ℝ → ℝ}

theorem Walk.pos_length (h : Walk M N g) (hN : 0 < N) : 0 < M := by
  by_contra! h0
  obtain rfl : M = 0 := by omega
  have h1 := h.last
  rw [Nat.cast_zero, h.zero] at h1
  exact hN.ne (by exact_mod_cast h1)

theorem Walk.mem_Icc (h : Walk M N g) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) M) : g t ∈ Icc (0 : ℝ) N := by
  have hN : (0 : ℝ) ≤ N := N.cast_nonneg
  have hnat : ∀ i ≤ M, 0 ≤ g i ∧ g i ≤ N := by
    intro i hi
    rcases Nat.eq_zero_or_pos i with rfl | h0
    · rw [Nat.cast_zero, h.zero]
      exact ⟨le_rfl, hN⟩
    · rcases hi.eq_or_lt with rfl | hi
      · rw [h.last]
        exact ⟨hN, le_rfl⟩
      · exact ⟨(h.pos i h0 hi).1.le, (h.pos i h0 hi).2.le⟩
  rcases ht.2.eq_or_lt with rfl | hlt
  · exact hnat M le_rfl
  · have hi : ⌊t⌋₊ < M := (Nat.floor_lt ht.1).2 hlt
    obtain ⟨s, hs, h1⟩ := h.step _ hi
    have h2 := Nat.floor_le ht.1
    have h3 := (Nat.lt_floor_add_one t).le
    have h4 := h1 t h2 h3
    have h5 := h1 (⌊t⌋₊ + 1) (by linarith) le_rfl
    have h6 := hnat _ hi.le
    have h7 := hnat _ hi
    push_cast at h7
    rcases hs with rfl | rfl <;> constructor <;> linarith [h6.1, h6.2, h7.1, h7.2]

/-- Interpolation of a sequence with steps `1` and `-1` is a walk. -/
theorem exists_walk (w : ℕ → ℤ) (h0 : w 0 = 0) (hM : w M = N)
    (hs : ∀ i < M, w (i + 1) = w i + 1 ∨ w (i + 1) = w i - 1)
    (hp : ∀ i, 0 < i → i < M → 0 < w i ∧ w i < N) :
    ∃ g : ℝ → ℝ, Walk M N g ∧ ∀ i : ℕ, g i = w i := by
  let g : ℝ → ℝ := fun t ↦ w ⌊t⌋₊ + (w (⌊t⌋₊ + 1) - w ⌊t⌋₊) * (t - ⌊t⌋₊)
  have hg : ∀ i : ℕ, g i = w i := fun i ↦ by simp [g]
  refine ⟨g, ⟨?_, ?_, fun i hi ↦ ⟨w (i + 1) - w i, ?_, fun t h1 h2 ↦ ?_⟩, fun i h1 h2 ↦ ?_⟩, hg⟩
  · have := hg 0
    rwa [h0, Nat.cast_zero, Int.cast_zero] at this
  · rw [hg, hM]
    simp
  · rcases hs i hi with h | h <;> rw [h] <;> push_cast
    · exact .inl (by ring)
    · exact .inr (by ring)
  · rcases h2.eq_or_lt with rfl | h2
    · have := hg (i + 1)
      push_cast at this
      rw [this, hg]
      ring
    · have h3 : ⌊t⌋₊ = i := (Nat.floor_eq_iff (i.cast_nonneg.trans h1)).2 ⟨h1, h2⟩
      rw [hg]
      simp only [g, h3]
  · rw [hg]
    exact ⟨by exact_mod_cast (hp i h1 h2).1, by exact_mod_cast (hp i h1 h2).2⟩

/-- Doubling of a sequence with steps `1`, `0` and `-1` to a walk. -/
theorem exists_walk_double {m n : ℕ} (hm : 2 ≤ m) (u : ℕ → ℤ) (h0 : u 0 = 0)
    (hu : u m = n) (hs : ∀ j < m, |u (j + 1) - u j| ≤ 1)
    (hp : ∀ j, 0 < j → j < m → 1 ≤ u j ∧ u j + 1 ≤ n) :
    ∃ g : ℝ → ℝ, Walk (2 * m) (2 * n) g ∧ ∀ j : ℕ, g (2 * j) = 2 * u j := by
  let w : ℕ → ℤ := fun i ↦ 2 * u (i / 2) +
    if i % 2 = 0 then 0 else if u (i / 2) ≤ u (i / 2 + 1) then 1 else -1
  have he : ∀ j, w (2 * j) = 2 * u j := fun j ↦ by
    simp only [w, Nat.mul_div_cancel_left j two_pos, Nat.mul_mod_right, ite_true, add_zero]
  have ho : ∀ j, w (2 * j + 1) = 2 * u j + if u j ≤ u (j + 1) then 1 else -1 := fun j ↦ by
    have h1 : (2 * j + 1) / 2 = j := by omega
    have h2 : ¬ (2 * j + 1) % 2 = 0 := by omega
    simp only [w, h1, h2, ite_false]
  have hsteps : ∀ i < 2 * m, w (i + 1) = w i + 1 ∨ w (i + 1) = w i - 1 := fun i hi ↦ by
    obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' i
    · rw [ho, he]
      split_ifs
      · exact .inl rfl
      · exact .inr rfl
    · have h1 := abs_le.1 (hs j (by omega))
      rw [show 2 * j + 1 + 1 = 2 * (j + 1) by ring, he, ho]
      split_ifs with h
      · rcases h.eq_or_lt with h | h
        · exact .inr (by omega)
        · exact .inl (by omega)
      · exact .inr (by omega)
  have hposs : ∀ i, 0 < i → i < 2 * m → 0 < w i ∧ w i < ((2 * n : ℕ) : ℤ) := fun i h1 h2 ↦ by
    push_cast
    obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' i
    · have := hp j (by omega) (by omega)
      rw [he]
      omega
    · rw [ho]
      rcases Nat.eq_zero_or_pos j with rfl | hj
      · have := hp 1 one_pos (by omega)
        rw [h0, zero_add, ite_eq_left (by omega)]
        omega
      · have := hp j hj (by omega)
        split_ifs <;> omega
  obtain ⟨g, hg, hgw⟩ := exists_walk (M := 2 * m) (N := 2 * n) w (by
    have := he 0
    rwa [mul_zero, h0, mul_zero] at this) (by rw [he, hu]; push_cast; rfl) hsteps hposs
  refine ⟨g, hg, fun j ↦ ?_⟩
  have := hgw (2 * j)
  rw [he] at this
  exact_mod_cast this

variable {P : Type*} [MetricSpace P] [CompactSpace P]

/-- A map with small fibres does not identify distant points approximately. -/
theorem exists_radius {ψ : P → ℝ} (hψ : Continuous ψ) {ε : ℝ}
    (h : ∀ x y, ψ x = ψ y → dist x y < ε) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ x y, |ψ x - ψ y| ≤ ρ → dist x y < ε := by
  let B : Set (P × P) := {z | ε ≤ dist z.1 z.2}
  have hB : IsCompact B := (isClosed_le continuous_const continuous_dist).isCompact
  obtain ⟨ρ, hρ, h1⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ∀ z ∈ B, ρ < |ψ z.1 - ψ z.2| := by
    rcases B.eq_empty_or_nonempty with hBe | hBe
    · exact ⟨1, one_pos, fun z hz ↦ (hBe ▸ hz : z ∈ (∅ : Set _)).elim⟩
    · obtain ⟨z, hz, hzm⟩ := hB.exists_isMinOn hBe
        (f := fun z ↦ |ψ z.1 - ψ z.2|) (by fun_prop)
      have hpos : 0 < |ψ z.1 - ψ z.2| :=
        abs_pos.2 (sub_ne_zero.2 fun he ↦ (h _ _ he).not_ge hz)
      exact ⟨_, half_pos hpos, fun w hw ↦ (half_lt_self hpos).trans_le (hzm hw)⟩
  refine ⟨ρ, hρ, fun x y hxy ↦ ?_⟩
  by_contra! hd
  exact (h1 (x, y) hd).not_ge hxy

/-- A chart is close to the composition of a walk and any chart with small fibres. -/
theorem exists_walk_chart {φ : P → ℝ} (hφ : Continuous φ) (hφI : ∀ x, φ x ∈ Icc (0 : ℝ) 1)
    {a b : P} (ha : φ a = 0) (hb : φ b = 1) {n : ℕ} (hn : 2 ≤ n) :
    ∃ η : ℝ, 0 < η ∧ ∀ ψ : P → ℝ, Continuous ψ → (∀ x, ψ x ∈ Icc (0 : ℝ) 1) →
      (∀ t ∈ Icc (0 : ℝ) 1, ∃ x, ψ x = t) → ψ a = 0 → ψ b = 1 →
      (∀ x y, ψ x = ψ y → dist x y < η) → ∃ (M : ℕ) (g : ℝ → ℝ), Walk M (2 * n) g ∧
        ∀ x, |g (M * ψ x) - (2 * n : ℕ) * φ x| ≤ 10 := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  obtain ⟨η, hη, hφη⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hφ) (1 / (2 * n)) (by positivity)
  refine ⟨η, hη, fun ψ hψ hψI hψs hψa hψb hψη ↦ ?_⟩
  obtain ⟨ρ, hρ, hψρ⟩ := exists_radius hψ hψη
  obtain ⟨m, hm⟩ := exists_nat_gt (max 2 (1 / ρ))
  have hm2 : 2 ≤ m := by exact_mod_cast ((le_max_left _ _).trans_lt hm).le
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hmρ : 1 / (m : ℝ) ≤ ρ := by
    rw [div_le_iff₀ hm0, mul_comm, ← div_le_iff₀ hρ]
    exact ((le_max_right _ _).trans_lt hm).le
  have hclose : ∀ x y, |ψ x - ψ y| ≤ 1 / m → |n * φ x - n * φ y| < 1 / 2 := fun x y h ↦ by
    have h1 := hφη (hψρ x y (h.trans hmρ))
    rw [Real.dist_eq] at h1
    rw [← mul_sub, abs_mul, abs_of_pos hn0]
    calc (n : ℝ) * |φ x - φ y| < n * (1 / (2 * n)) := by gcongr
      _ = 1 / 2 := by field_simp
  have hx : ∀ j : ℕ, ∃ x, j ≤ m → ψ x = j / m := fun j ↦ by
    by_cases hj : j ≤ m
    · obtain ⟨x, hx⟩ := hψs (j / m) ⟨by positivity, (div_le_one hm0).2 (by exact_mod_cast hj)⟩
      exact ⟨x, fun _ ↦ hx⟩
    · exact ⟨a, fun h ↦ (hj h).elim⟩
  choose x hx using hx
  have hv0 : ∀ j, 0 ≤ (n : ℝ) * φ (x j) := fun j ↦ mul_nonneg hn0.le (hφI _).1
  have hvn : ∀ j, (n : ℝ) * φ (x j) ≤ n := fun j ↦ mul_le_of_le_one_right hn0.le (hφI _).2
  have hstep : ∀ j < m, |n * φ (x (j + 1)) - n * φ (x j)| < 1 / 2 := fun j hj ↦ by
    refine hclose _ _ ?_
    rw [hx _ hj, hx _ hj.le, ← sub_div, Nat.cast_add_one, add_sub_cancel_left,
      abs_of_pos (by positivity)]
  have hfirst : (n : ℝ) * φ (x 0) < 1 / 2 := by
    have := hclose (x 0) a (by rw [hx 0 (Nat.zero_le _), hψa]; simp)
    rw [ha, mul_zero, sub_zero] at this
    exact (le_abs_self _).trans_lt this
  have hlast : (n : ℝ) - 1 / 2 < n * φ (x m) := by
    have := hclose (x m) b (by rw [hx m le_rfl, hψb, div_self hm0.ne']; simp)
    rw [hb, mul_one] at this
    linarith [(abs_lt.1 this).1]
  let c : ℕ → ℤ := fun j ↦ ⌊(n : ℝ) * φ (x j)⌋
  have hc1 : ∀ j, (c j : ℝ) ≤ n * φ (x j) := fun j ↦ Int.floor_le _
  have hc2 : ∀ j, (n : ℝ) * φ (x j) < c j + 1 := fun j ↦ Int.lt_floor_add_one _
  let u : ℕ → ℤ := fun j ↦ if j = 0 then 0 else if j = m then n else max 1 (min ((n : ℤ) - 1) (c j))
  have hu0 : u 0 = 0 := rfl
  have hum : u m = n := by simp [u, show m ≠ 0 by omega]
  have humid : ∀ j, 0 < j → j < m → u j = max 1 (min ((n : ℤ) - 1) (c j)) := fun j h1 h2 ↦ by
    simp [u, h1.ne', h2.ne]
  have hsteps : ∀ j < m, |u (j + 1) - u j| ≤ 1 := fun j hj ↦ by
    have h1 := abs_lt.1 (hstep j hj)
    have h2 : c (j + 1) ≤ c j + 1 := by
      have : (c (j + 1) : ℝ) < c j + 1 + 1 := by linarith [hc1 (j + 1), hc2 j]
      have : c (j + 1) < c j + 1 + 1 := by exact_mod_cast this
      omega
    have h3 : c j ≤ c (j + 1) + 1 := by
      have : (c j : ℝ) < c (j + 1) + 1 + 1 := by linarith [hc1 j, hc2 (j + 1)]
      have : c j < c (j + 1) + 1 + 1 := by exact_mod_cast this
      omega
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [hu0, humid 1 one_pos (by omega)]
      have h4 : c 1 ≤ 1 := by
        have : (c (0 + 1) : ℝ) < 1 + 1 := by linarith [hc1 (0 + 1)]
        have : c 1 < 1 + 1 := by exact_mod_cast this
        omega
      rw [abs_le]
      omega
    · rcases Nat.lt_or_ge (j + 1) m with hjm | hjm
      · rw [humid _ (by omega) hjm, humid _ hj0 hj, abs_le]
        omega
      · obtain rfl : j + 1 = m := by omega
        rw [hum, humid _ hj0 hj]
        have h4 : (n : ℤ) - 1 ≤ c j := by
          have : (n : ℝ) - 1 < c j + 1 := by linarith [hc2 j]
          have : (n : ℤ) - 1 < c j + 1 := by exact_mod_cast this
          omega
        rw [abs_le]
        omega
  have hposs : ∀ j, 0 < j → j < m → 1 ≤ u j ∧ u j + 1 ≤ n := fun j h1 h2 ↦ by
    rw [humid j h1 h2]
    omega
  obtain ⟨g, hg, hgu⟩ := exists_walk_double hm2 u hu0 hum hsteps hposs
  refine ⟨2 * m, g, hg, fun y ↦ ?_⟩
  have hy := hψI y
  have h1 : 0 ≤ m * ψ y := mul_nonneg hm0.le hy.1
  let j := ⌊m * ψ y⌋₊
  have hj : (j : ℝ) ≤ m * ψ y := Nat.floor_le h1
  have hj' : m * ψ y < j + 1 := Nat.lt_floor_add_one _
  have hjm : j ≤ m := by
    have : (j : ℝ) ≤ m := hj.trans (mul_le_of_le_one_right hm0.le hy.2)
    exact_mod_cast this
  have h2 := hclose y (x j) (by
    rw [hx j hjm, abs_of_nonneg (by rw [sub_nonneg, div_le_iff₀ hm0]; linarith),
      sub_le_iff_le_add, ← add_div, le_div_iff₀ hm0]
    linarith)
  have h3 := hg.abs_le (s := (2 * m : ℕ) * ψ y) (t := 2 * j) (by
      push_cast
      constructor <;> nlinarith [hy.2]) (by
      push_cast
      constructor
      · positivity
      · have : (j : ℝ) ≤ m := by exact_mod_cast hjm
        linarith)
  rw [hgu] at h3
  have h4 : |((2 * m : ℕ) : ℝ) * ψ y - 2 * j| ≤ 2 := by
    push_cast
    rw [abs_le]
    constructor <;> linarith
  have h5 : |(u j : ℝ) - n * φ (x j)| ≤ 2 := by
    rcases Nat.eq_zero_or_pos j with h0 | h0
    · rw [h0, hu0, abs_le]
      push_cast
      constructor <;> linarith [hv0 0]
    · rcases hjm.eq_or_lt with h6 | h6
      · rw [h6, hum, abs_le]
        push_cast
        constructor <;> linarith [hvn m]
      · rw [humid j h0 h6]
        have h7 : (max 1 (min ((n : ℤ) - 1) (c j)) : ℤ) ≤ c j + 1 := by
          have : 0 ≤ c j := Int.floor_nonneg.2 (hv0 j)
          omega
        have h8 : c j - 1 ≤ max 1 (min ((n : ℤ) - 1) (c j)) := by
          have : c j ≤ n := by exact_mod_cast (hc1 j).trans (hvn j)
          omega
        have h7' : ((max 1 (min ((n : ℤ) - 1) (c j)) : ℤ) : ℝ) ≤ c j + 1 := by exact_mod_cast h7
        have h8' : (c j : ℝ) - 1 ≤ (max 1 (min ((n : ℤ) - 1) (c j)) : ℤ) := by exact_mod_cast h8
        rw [abs_le]
        constructor <;> linarith [hc1 j, hc2 j]
  rw [abs_le] at h3 h4 h5 ⊢
  rw [abs_lt] at h2
  push_cast at h3 h4 ⊢
  have h6 := h3.1
  have h7 := h3.2
  have h8 : |2 * (m : ℝ) * ψ y - 2 * j| ≤ 2 := abs_le.2 h4
  constructor <;> linarith [h5.1, h5.2, h2.1, h2.2]

end TopologyByExample.OpenProblems.Resolved.Walks
