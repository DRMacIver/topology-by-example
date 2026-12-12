/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SpikeRadii

/-!
# Shrinking spikes at a countable family of marked points

At each step we cut the previous coordinates down to zero in a ball
and put one new spike on its inner part. At most one coordinate is
positive at a time. Each coordinate converges away from its own center.

A later ball avoids all earlier spheres corresponding to the first few
rational thresholds. Thus whether an earlier coordinate reaches such a
threshold is constant on the ball. This permits an exact boundary value
when the new spike cuts that coordinate down through the threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.Conj5Spikes

namespace Schedule

variable {X ι : Type*} [MetricSpace X] {e : ι → X} (s : Schedule e)

/-- The center of a modification. -/
def center (n : ℕ) := e (s.idx n)

/-- Relative distance from the center, in units of the stage radius. -/
def rad (n : ℕ) (x : X) : ℝ := dist x (s.center n) / s.r n

variable [DecidableEq ι]

/-- At distance at least three radii nothing changes. At two radii
all coordinates vanish. Inside one radius the new coordinate is one. -/
def stage : ℕ → ι → X → ℝ
  | 0 => fun _ _ ↦ 0
  | n + 1 => fun i x ↦ max (min (stage n i x) (max 0 (s.rad n x - 2)))
      (if i = s.idx n then max 0 (min 1 (2 - s.rad n x)) else 0)

theorem continuous_stage (n : ℕ) (i : ι) : Continuous (s.stage n i) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    have hc : Continuous (s.rad n) :=
      (continuous_id.dist continuous_const).div_const _
    simp only [stage]
    split <;> fun_prop

theorem bounds (n : ℕ) (i : ι) (x : X) : s.stage n i x ∈ Icc (0 : ℝ) 1 := by
  induction n with
  | zero => simp [stage]
  | succ n ih =>
    rw [stage]
    exact ⟨le_max_of_le_left (le_min ih.1 (le_max_left ..)),
      max_le (min_le_of_left_le ih.2) (by split <;> simp)⟩

theorem outer {n : ℕ} {x : X} (i : ι) (h : 2 ≤ s.rad n x) :
    s.stage (n + 1) i x = min (s.stage n i x) (s.rad n x - 2) := by
  have hh := (s.bounds n i x).1
  have h₁ := sub_nonneg.mpr h
  have h₂ : min 1 (2 - s.rad n x) ≤ 0 := min_le_of_right_le (sub_nonpos.mpr h)
  simp [stage, max_eq_left h₂, max_eq_right h₁, max_eq_left (le_min hh h₁)]

theorem inner {n : ℕ} {x : X} (i : ι) (h : s.rad n x ≤ 2) :
    s.stage (n + 1) i x = if i = s.idx n then min 1 (2 - s.rad n x) else 0 := by
  have hh := (s.bounds n i x).1
  have h₁ := sub_nonpos.mpr h
  have h₂ : 0 ≤ min 1 (2 - s.rad n x) := le_min zero_le_one (sub_nonneg.mpr h)
  simp only [stage, max_eq_left h₁, min_eq_right hh, max_eq_right h₂]
  split <;> simp [max_eq_right h₂]

theorem outside {n : ℕ} {x : X} (i : ι) (h : 3 * s.r n ≤ dist x (s.center n)) :
    s.stage (n + 1) i x = s.stage n i x := by
  have hd : 3 ≤ s.rad n x := (le_div_iff₀ (s.rpos n)).mpr h
  rw [s.outer i (by linarith), min_eq_left (by linarith [(s.bounds n i x).2])]

theorem sparse (n : ℕ) (i j : ι) (x : X) (hi : 0 < s.stage n i x)
    (hj : 0 < s.stage n j x) : i = j := by
  induction n with
  | zero => simp [stage] at hi
  | succ n ih =>
    rcases le_total 2 (s.rad n x) with h | h
    · rw [s.outer i h, lt_min_iff] at hi
      rw [s.outer j h, lt_min_iff] at hj
      exact ih hi.1 hj.1
    · rw [s.inner i h] at hi
      rw [s.inner j h] at hj
      split at hi <;> split at hj <;> simp_all

omit [DecidableEq ι] in
theorem radial_lt {n : ℕ} {x : X} {d : ℝ} :
    s.rad n x < d ↔ dist x (s.center n) < d * s.r n := div_lt_iff₀ (s.rpos n)

omit [DecidableEq ι] in
theorem radial_eq {n : ℕ} {x : X} {d : ℝ} :
    s.rad n x = d ↔ dist x (s.center n) = d * s.r n := div_eq_iff (s.rpos n).ne'

theorem threshold (n k : ℕ) (i : ι) (x : X) :
    s.q k ≤ s.stage (n + 1) i x ↔
      (s.q k ≤ s.stage n i x ∧ 2 + s.q k ≤ s.rad n x) ∨
      (i = s.idx n ∧ s.rad n x ≤ 2 - s.q k) := by
  have hp := s.qpos k
  rcases le_total 2 (s.rad n x) with h | h
  · rw [s.outer i h, le_min_iff, or_iff_left (by rintro ⟨_, hx⟩; linarith)]
    exact and_congr_right fun _ ↦ by constructor <;> intro <;> linarith
  · rw [s.inner i h, or_iff_right (by rintro ⟨_, hx⟩; linarith)]
    split
    · simp only [le_min_iff, (s.qlt k).le, true_and, *]
      constructor <;> intro <;> linarith
    · simp_all [not_le.mpr hp]

omit [DecidableEq ι] in
private theorem side_of_ball {m n k : ℕ} (hm : m < n) (hk : k ≤ n)
    {d : ℝ} (hd : d = 1 ∨ d = 2 ∨ d = 2 + s.q k ∨ d = 2 - s.q k)
    {x : X} (hx : dist x (s.center n) ≤ 3 * s.r n) :
    (s.rad m x < d ∧ s.rad m (s.center n) < d) ∨
      (d < s.rad m x ∧ d < s.rad m (s.center n)) := by
  have hgap : 3 * s.r n < |dist (s.center n) (s.center m) - d * s.r m| :=
    s.gap m n k hm hk d hd
  have hl := (abs_le.mp ((abs_dist_sub_le x (s.center n) (s.center m)).trans hx))
  have hp := s.rpos n
  simp only [rad, div_lt_iff₀ (s.rpos m), lt_div_iff₀ (s.rpos m)]
  rcases lt_abs.mp hgap with h | h
  · right; constructor <;> linarith
  · left; constructor <;> linarith

/-- Earlier threshold decisions do not vary on the new closed ball. -/
theorem constant_on_ball {n k : ℕ} (hk : k ≤ n) (i : ι)
    {x y : X} (hx : dist x (s.center n) ≤ 3 * s.r n)
    (hy : dist y (s.center n) ≤ 3 * s.r n) :
    s.q k ≤ s.stage n i x ↔ s.q k ≤ s.stage n i y := by
  have aux {m : ℕ} (hm : m ≤ n) : s.q k ≤ s.stage m i x ↔ s.q k ≤ s.stage m i y := by
    induction m with
    | zero => rfl
    | succ m ih =>
      have h : m < n := hm
      have h₁ : 2 + s.q k ≤ s.rad m x ↔ 2 + s.q k ≤ s.rad m y := by
        have hd : 2 + s.q k = 1 ∨ 2 + s.q k = 2 ∨ 2 + s.q k = 2 + s.q k ∨
            2 + s.q k = 2 - s.q k := .inr (.inr (.inl rfl))
        rcases s.side_of_ball h hk hd hx with h | h <;>
          rcases s.side_of_ball (show m < n from hm) hk hd hy with h' | h' <;>
          constructor <;> intro <;> linarith
      have h₂ : s.rad m x ≤ 2 - s.q k ↔ s.rad m y ≤ 2 - s.q k := by
        have hd : 2 - s.q k = 1 ∨ 2 - s.q k = 2 ∨ 2 - s.q k = 2 + s.q k ∨
            2 - s.q k = 2 - s.q k := .inr (.inr (.inr rfl))
        rcases s.side_of_ball h hk hd hx with h | h <;>
          rcases s.side_of_ball (show m < n from hm) hk hd hy with h' | h' <;>
          constructor <;> intro <;> linarith
      rw [s.threshold, s.threshold, ih h.le, h₁, h₂]
  exact aux le_rfl

/-- The value on a designated sphere stays fixed permanently. -/
theorem stable {n k : ℕ} (hk : k ≤ n) {d : ℝ}
    (hd : d = 1 ∨ d = 2 ∨ d = 2 + s.q k ∨ d = 2 - s.q k)
    {x : X} (hx : s.rad n x = d) (i : ι) {m : ℕ} (hm : n < m) :
    s.stage m i x = s.stage (n + 1) i x := by
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    have h : 3 * s.r m ≤ dist x (s.center m) := by
      by_contra! h
      rcases s.side_of_ball (show n < m from hm) (hk.trans (Nat.le_of_lt hm)) hd h.le with a | a
      · exact a.1.ne hx
      · exact a.1.ne hx.symm
    rw [s.outside i h, ih]

/-- Away from a given marked point its coordinate is locally eventually
nonincreasing. -/
theorem decreases {i : ι} {x : X} (hx : x ≠ e i) :
    ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, ∀ m ≥ n, s.stage m i y ≤ s.stage n i y := by
  have hl : Tendsto (fun n ↦ 3 * s.r n) atTop (𝓝 0) := by
    simpa using s.lim.const_mul 3
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hl.eventually
    (gt_mem_nhds (half_pos (dist_pos.mpr hx))))
  refine ⟨N, ?_⟩
  filter_upwards [((continuous_id.dist (continuous_const (y := e i))).continuousAt
    (lt_mem_nhds (show dist x (e i) / 2 < dist x (e i) from half_lt_self (dist_pos.mpr hx))))]
    with y hy n hn m hm
  induction m, hm using Nat.le_induction with
  | base => exact le_rfl
  | succ m hm ih =>
    by_cases he : i = s.idx m
    · have hd : 3 * s.r m ≤ dist y (s.center m) := by
        rw [center, ← he]
        exact le_of_lt ((hN m (hn.trans hm)).trans hy)
      rw [s.outside i hd]
      exact ih
    · simp only [stage, ite_eq_right he]
      exact max_le (min_le_of_left_le ih) (s.bounds n i y).1

/-- Limiting coordinate, used only off its center. -/
def value (i : ι) (x : X) : ℝ := limUnder atTop fun n ↦ s.stage n i x

theorem tends {i : ι} {x : X} (hx : x ≠ e i) :
    Tendsto (fun n ↦ s.stage n i x) atTop (𝓝 (s.value i x)) := by
  obtain ⟨N, hN⟩ := s.decreases hx
  have ha : Antitone (fun n ↦ s.stage (n + N) i x) :=
    fun _ _ h ↦ hN.self_of_nhds _ (Nat.le_add_left ..) _ (Nat.add_le_add_right h _)
  have hb : BddBelow (range fun n ↦ s.stage (n + N) i x) := by
    refine ⟨0, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (s.bounds _ _ _).1
  exact tendsto_nhds_limUnder ⟨_, (tendsto_add_atTop_iff_nat N).mp
    (tendsto_atTop_ciInf ha hb)⟩

theorem value_bounds {i : ι} {x : X} (hx : x ≠ e i) : s.value i x ∈ Icc (0 : ℝ) 1 :=
  isClosed_Icc.mem_of_tendsto (s.tends hx) (Eventually.of_forall fun n ↦ s.bounds n i x)

theorem upper {i : ι} {x : X} (hx : x ≠ e i) {b : ℝ} (h : s.value i x < b) :
    ∀ᶠ y in 𝓝 x, s.value i y < b := by
  obtain ⟨N, hN⟩ := s.decreases hx
  obtain ⟨n, hn, hb⟩ := ((eventually_ge_atTop N).and
    ((s.tends hx).eventually (gt_mem_nhds h))).exists
  filter_upwards [hN, (s.continuous_stage n i).continuousAt (gt_mem_nhds hb),
    isOpen_ne.mem_nhds hx] with y hy hyb hyi
  exact lt_of_le_of_lt (le_of_tendsto (s.tends hyi) (eventually_atTop.mpr
    ⟨n, hy n hn⟩)) hyb

theorem value_stable {n k : ℕ} (hk : k ≤ n) {d : ℝ}
    (hd : d = 1 ∨ d = 2 ∨ d = 2 + s.q k ∨ d = 2 - s.q k)
    {x : X} (hx : s.rad n x = d) (i : ι) : s.value i x = s.stage (n + 1) i x :=
  tendsto_nhds_unique (s.tends (by
    rintro rfl
    exact s.miss _ n k d hd ((s.radial_eq).mp hx)))
    (tendsto_const_nhds.congr' ((eventually_gt_atTop n).mono fun _ h ↦
      (s.stable hk hd hx i h).symm))

end Schedule

end TopologyByExample.Conj5Spikes
