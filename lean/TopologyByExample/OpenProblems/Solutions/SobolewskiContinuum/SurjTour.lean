/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Defs

/-!
# A weakly chainable uniquely arcwise connected continuum: a closed tour of the 5-od

A continuous closed path `tour : ℝ → ℝ⁴` which, on `[0, 10]`, starts and ends at
`Q = (1, -1, 2, 0)` and runs from `Q` to the centre `O`, out and back along each of the arms to
`A`, `C`, `D`, `B`, and back to `Q`; its image of `[0, 10]` is exactly the 5-od `fiveOd`. It is
used to cover the 5-od by a page of the chainable booklet in the map onto the agents' model of
Sobolewski's continuum (M. Sobolewski, Fund. Math. 228 (2015), 81–86, read in full).
The polygonal 5-od and this path are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

/-- Clamp to `[0, 1]`. -/
noncomputable def clamp01 (x : ℝ) : ℝ := max 0 (min 1 x)

/-- The displacement from `O` of the point of parameter `u ∈ [0, 1]` on the polygonal arm
`O → m → e`. -/
noncomputable def armV (m e : E4) (u : ℝ) : E4 :=
  clamp01 (2 * u) • (m - ptO) + clamp01 (2 * u - 1) • (e - m)

/-- The tent of half-width `1` around `c`. -/
noncomputable def tri (c t : ℝ) : ℝ := max 0 (1 - |t - c|)

/-- The parameter on the arm to `Q`: `1 - t` on `[0, 1]`, `t - 9` on `[9, 10]`. -/
noncomputable def triQ (t : ℝ) : ℝ := max 0 (1 - t) + max 0 (t - 9)

/-- The closed tour of the 5-od. -/
noncomputable def tour (t : ℝ) : E4 :=
  ptO + armV (1, -2, 2, 0) (1, -1, 2, 0) (triQ t) + armV (1, -2, 1, 0) (1, -1, 1, 0) (tri 2 t) +
    armV (1, -2, -1, 0) (1, -1, -1, 0) (tri 4 t) + armV (0, -3, 0, 0) (0, -1, 0, 0) (tri 6 t) +
    armV (2, -3, 0, 0) (2, -1, 0, 0) (tri 8 t)

/-- The tour is continuous. -/
theorem continuous_tour : Continuous tour := by
  unfold tour armV tri triQ clamp01; fun_prop

/-- The arm parametrisation starts at `O`. -/
theorem armV_zero (m e : E4) : armV m e 0 = 0 := by
  simp [armV, clamp01]

/-- The arm parametrisation ends at the end point of the arm. -/
theorem arm_one (m e : E4) : ptO + armV m e 1 = e := by
  simp only [armV, clamp01]; norm_num

/-- The arm parametrisation lands in the arm. -/
theorem arm_mem {m e : E4} {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    ptO + armV m e u ∈ segment ℝ e m ∪ segment ℝ m ptO := by
  obtain ⟨h0, h1⟩ := hu
  rcases le_total u (1 / 2) with h | h
  · right
    have e1 : clamp01 (2 * u) = 2 * u := by
      rw [clamp01, min_eq_right (by linarith), max_eq_right (by linarith)]
    have e2 : clamp01 (2 * u - 1) = 0 := by
      rw [clamp01, min_eq_right (by linarith), max_eq_left (by linarith)]
    rw [segment_symm, segment_eq_image']
    exact ⟨2 * u, ⟨by linarith, by linarith⟩, by simp [armV, e1, e2]⟩
  · left
    have e1 : clamp01 (2 * u) = 1 := by
      rw [clamp01, min_eq_left (by linarith), max_eq_right (by linarith)]
    have e2 : clamp01 (2 * u - 1) = 2 * u - 1 := by
      rw [clamp01, min_eq_right (by linarith), max_eq_right (by linarith)]
    rw [segment_symm, segment_eq_image']
    refine ⟨2 * u - 1, ⟨by linarith, by linarith⟩, ?_⟩
    simp only [armV, e1, e2, one_smul]
    abel

/-- Every point of the arm is reached by the arm parametrisation. -/
theorem arm_surj {m e x : E4} (hx : x ∈ segment ℝ e m ∪ segment ℝ m ptO) :
    ∃ u ∈ Icc (0 : ℝ) 1, ptO + armV m e u = x := by
  rcases hx with hx | hx
  · rw [segment_symm, segment_eq_image'] at hx
    obtain ⟨θ, ⟨h0, h1⟩, rfl⟩ := hx
    refine ⟨(1 + θ) / 2, ⟨by linarith, by linarith⟩, ?_⟩
    have e1 : clamp01 (2 * ((1 + θ) / 2)) = 1 := by
      rw [clamp01, min_eq_left (by linarith), max_eq_right (by linarith)]
    have e2 : clamp01 (2 * ((1 + θ) / 2) - 1) = θ := by
      rw [clamp01, min_eq_right (by linarith), max_eq_right (by linarith)]; ring
    simp only [armV, e1, e2, one_smul]
    abel
  · rw [segment_symm, segment_eq_image'] at hx
    obtain ⟨θ, ⟨h0, h1⟩, rfl⟩ := hx
    refine ⟨θ / 2, ⟨by linarith, by linarith⟩, ?_⟩
    have e1 : clamp01 (2 * (θ / 2)) = θ := by
      rw [clamp01, min_eq_right (by linarith), max_eq_right (by linarith)]; ring
    have e2 : clamp01 (2 * (θ / 2) - 1) = 0 := by
      rw [clamp01, min_eq_right (by linarith), max_eq_left (by linarith)]
    simp [armV, e1, e2]

/-- The tent vanishes at distance at least `1` from its centre. -/
theorem tri_of_le {c t : ℝ} (h : 1 ≤ |t - c|) : tri c t = 0 :=
  max_eq_left (by linarith)

/-- The tent takes values in `[0, 1]`. -/
theorem tri_mem (c t : ℝ) : tri c t ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (by linarith [abs_nonneg (t - c)])⟩

/-- The rising side of the tent. -/
theorem tri_eq {c u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) : tri c (c - 1 + u) = u := by
  rw [tri, show c - 1 + u - c = -(1 - u) by ring, abs_neg, abs_of_nonneg (by linarith [hu.2]),
    sub_sub_cancel, max_eq_right hu.1]

/-- The parameter on the arm to `Q` vanishes on `[1, 9]`. -/
theorem triQ_of {t : ℝ} (h1 : 1 ≤ t) (h9 : t ≤ 9) : triQ t = 0 := by
  rw [triQ, max_eq_left (by linarith), max_eq_left (by linarith), add_zero]

private theorem one_le_abs_sub {t c : ℝ} (h : t + 1 ≤ c ∨ c + 1 ≤ t) : 1 ≤ |t - c| := by
  rcases h with h | h
  · rw [abs_sub_comm, abs_of_nonneg (by linarith)]; linarith
  · rw [abs_of_nonneg (by linarith)]; linarith

/-- On `[0, 1]` and `[9, 10]` the tour runs along the arm to `Q`. -/
theorem tour_eq_Q {t : ℝ} (h : t ≤ 1 ∨ 9 ≤ t) :
    tour t = ptO + armV (1, -2, 2, 0) (1, -1, 2, 0) (triQ t) := by
  have h2 : tri 2 t = 0 := tri_of_le (one_le_abs_sub (by rcases h with h | h <;> [left; right] <;>
    linarith))
  have h4 : tri 4 t = 0 := tri_of_le (one_le_abs_sub (by rcases h with h | h <;> [left; right] <;>
    linarith))
  have h6 : tri 6 t = 0 := tri_of_le (one_le_abs_sub (by rcases h with h | h <;> [left; right] <;>
    linarith))
  have h8 : tri 8 t = 0 := tri_of_le (one_le_abs_sub (by rcases h with h | h <;> [left; right] <;>
    linarith))
  simp [tour, h2, h4, h6, h8, armV_zero]

/-- On `[1, 3]` the tour runs out and back along the arm to `A`. -/
theorem tour_eq_A {t : ℝ} (h1 : 1 ≤ t) (h3 : t ≤ 3) :
    tour t = ptO + armV (1, -2, 1, 0) (1, -1, 1, 0) (tri 2 t) := by
  simp [tour, triQ_of h1 (by linarith),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 4 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 6 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 8 ∨ _)), armV_zero]

/-- On `[3, 5]` the tour runs out and back along the arm to `C`. -/
theorem tour_eq_C {t : ℝ} (h1 : 3 ≤ t) (h3 : t ≤ 5) :
    tour t = ptO + armV (1, -2, -1, 0) (1, -1, -1, 0) (tri 4 t) := by
  simp [tour, triQ_of (by linarith : 1 ≤ t) (by linarith),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 6 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 8 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 2 + 1 ≤ t)), armV_zero]

/-- On `[5, 7]` the tour runs out and back along the arm to `D`. -/
theorem tour_eq_D {t : ℝ} (h1 : 5 ≤ t) (h3 : t ≤ 7) :
    tour t = ptO + armV (0, -3, 0, 0) (0, -1, 0, 0) (tri 6 t) := by
  simp [tour, triQ_of (by linarith : 1 ≤ t) (by linarith),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 4 + 1 ≤ t)),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 8 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 2 + 1 ≤ t)), armV_zero]

/-- On `[7, 9]` the tour runs out and back along the arm to `B`. -/
theorem tour_eq_B {t : ℝ} (h1 : 7 ≤ t) (h3 : t ≤ 9) :
    tour t = ptO + armV (2, -3, 0, 0) (2, -1, 0, 0) (tri 8 t) := by
  simp [tour, triQ_of (by linarith : 1 ≤ t) h3,
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 4 + 1 ≤ t)),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 6 + 1 ≤ t)),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 2 + 1 ≤ t)), armV_zero]

/-- The tour starts at `Q`. -/
theorem tour_zero : tour 0 = (1, -1, 2, 0) := by
  rw [tour_eq_Q (Or.inl zero_le_one), show triQ 0 = 1 by norm_num [triQ], arm_one]

/-- The tour ends at `Q`. -/
theorem tour_ten : tour 10 = (1, -1, 2, 0) := by
  rw [tour_eq_Q (Or.inr (by norm_num)), show triQ 10 = 1 by norm_num [triQ], arm_one]

/-- On `[0, 10]` the tour stays in the 5-od. -/
theorem tour_mem {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 10) : tour t ∈ fiveOd := by
  obtain ⟨h0, h10⟩ := ht
  by_cases hQ : t ≤ 1 ∨ 9 ≤ t
  · rw [tour_eq_Q hQ]
    refine Or.inr (arm_mem ?_)
    rcases hQ with h | h
    · rw [triQ, max_eq_right (by linarith), max_eq_left (by linarith)]
      constructor <;> linarith
    · rw [triQ, max_eq_left (by linarith), max_eq_right (by linarith)]
      constructor <;> linarith
  push Not at hQ
  obtain ⟨h1, h9⟩ := hQ
  rcases le_total t 3 with h3 | h3
  · rw [tour_eq_A h1.le h3]; exact Or.inl (Or.inl (Or.inl (Or.inl (arm_mem (tri_mem _ _)))))
  rcases le_total t 5 with h5 | h5
  · rw [tour_eq_C h3 h5]; exact Or.inl (Or.inl (Or.inr (arm_mem (tri_mem _ _))))
  rcases le_total t 7 with h7 | h7
  · rw [tour_eq_D h5 h7]; exact Or.inl (Or.inr (arm_mem (tri_mem _ _)))
  · rw [tour_eq_B h7 h9.le]; exact Or.inl (Or.inl (Or.inl (Or.inr (arm_mem (tri_mem _ _)))))

/-- Every point of the 5-od is on the tour. -/
theorem tour_surj {x : E4} (hx : x ∈ fiveOd) : ∃ t ∈ Icc (0 : ℝ) 10, tour t = x := by
  rcases hx with ((((hx | hx) | hx) | hx) | hx)
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨2 - 1 + u, ⟨by linarith [hu.1], by linarith [hu.2]⟩, ?_⟩
    rw [tour_eq_A (by linarith [hu.1]) (by linarith [hu.2]), tri_eq hu]
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨8 - 1 + u, ⟨by linarith [hu.1], by linarith [hu.2]⟩, ?_⟩
    rw [tour_eq_B (by linarith [hu.1]) (by linarith [hu.2]), tri_eq hu]
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨4 - 1 + u, ⟨by linarith [hu.1], by linarith [hu.2]⟩, ?_⟩
    rw [tour_eq_C (by linarith [hu.1]) (by linarith [hu.2]), tri_eq hu]
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨6 - 1 + u, ⟨by linarith [hu.1], by linarith [hu.2]⟩, ?_⟩
    rw [tour_eq_D (by linarith [hu.1]) (by linarith [hu.2]), tri_eq hu]
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨1 - u, ⟨by linarith [hu.2], by linarith [hu.1]⟩, ?_⟩
    rw [tour_eq_Q (Or.inl (by linarith [hu.1]))]
    congr 2
    rw [triQ, max_eq_right (by linarith [hu.1]), max_eq_left (by linarith [hu.1])]
    ring

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj
