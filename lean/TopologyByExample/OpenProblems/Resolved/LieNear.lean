/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer069
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# One-parameter subgroups and first-order comparison

Let `G` be a group with an escape length that satisfies the local estimates `Control`. Functions
of a small positive parameter are compared up to an error of smaller order than the parameter.
Two one-parameter subgroups that agree in this sense are equal, and for all one-parameter subgroups
`X` and `Y` there is a one-parameter subgroup that agrees with `s ↦ X s * Y s` to first order. The
estimates follow Tao, *Hilbert's Fifth Problem and Related Topics*, section 1.5.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace TopologyByExample.OpenProblems.Resolved.LieGroups

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A continuous one-parameter subgroup. -/
@[ext]
structure OneParam (G : Type) [Group G] [TopologicalSpace G] where
  /-- The function. -/
  toFun : ℝ → G
  /-- Continuity. -/
  continuous' : Continuous toFun
  /-- Additivity. -/
  map_add' : ∀ s t, toFun (s + t) = toFun s * toFun t

namespace OneParam

instance : CoeFun (OneParam G) fun _ ↦ ℝ → G := ⟨toFun⟩

variable (X Y : OneParam G)

theorem continuous : Continuous X := X.continuous'

theorem map_add (s t : ℝ) : X (s + t) = X s * X t := X.map_add' s t

theorem map_zero : X 0 = 1 := root_zero X.map_add

theorem map_neg (s : ℝ) : X (-s) = (X s)⁻¹ :=
  (inv_eq_of_mul_eq_one_right (by rw [← map_add, add_neg_cancel, map_zero])).symm

theorem map_nat (n : ℕ) (s : ℝ) : X (n * s) = X s ^ n := by
  induction n with
  | zero => simp [map_zero]
  | succ n ih =>
    rw [pow_succ, ← ih, ← map_add]
    push_cast
    ring_nf

theorem map_div {n : ℕ} (hn : 0 < n) (s : ℝ) : X (s / n) ^ n = X s := by
  rw [← map_nat]
  congr 1
  field_simp

theorem ext' {X Y : OneParam G} (h : ∀ s, X s = Y s) : X = Y := OneParam.ext (funext h)

end OneParam

namespace Control

variable {L : EscapeLength G} (D : Flat.Control L)

/-- The constant of the growth of powers. -/
noncomputable def growth : ℝ := 4 / D.r + 1

theorem growth_pos : 0 < growth D := by
  have := D.rpos
  unfold growth
  positivity

theorem escape_of_segments (v : G) (n m : ℕ) (hn : 0 < n)
    (h : m * L (v ^ n) + n * L v ≤ D.r) : (n * m : ℝ) * L v ≤ 1 := by
  have h1 : ((n * m : ℕ) : ℝ) * L v ≤ 1 := by
    refine D.escape v _ fun j hj ↦ ?_
    have he : v ^ j = (v ^ n) ^ (j / n) * v ^ (j % n) := by
      rw [← pow_mul, ← pow_add, Nat.div_add_mod]
    rw [he]
    refine (L.mul _ _).trans (le_trans ?_ h)
    refine add_le_add ?_ ?_
    · exact (length_pow L.one L.mul _ _).trans (mul_le_mul_of_nonneg_right
        (Nat.cast_le.mpr (Nat.div_le_of_le_mul hj)) (L.nonneg _))
    · exact (length_pow L.one L.mul _ _).trans (mul_le_mul_of_nonneg_right
        (Nat.cast_le.mpr (Nat.mod_lt _ hn).le) (L.nonneg _))
  exact_mod_cast h1

/-- The length of a power is comparable to the expected value as long as the latter is small. -/
theorem grow {x : G} {n : ℕ} (hx : n * L x ≤ D.r / 2) : n * L x ≤ growth D * L (x ^ n) := by
  have hr := D.rpos
  have h0 := L.nonneg (x ^ n)
  have h1 : 0 ≤ (n : ℝ) * L x := mul_nonneg (Nat.cast_nonneg _) (L.nonneg _)
  have h2 : 0 < 4 / D.r := by positivity
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [L.one]
  have key (m : ℕ) (hm : m * L (x ^ n) ≤ D.r / 2) : m * (n * L x) ≤ 1 := by
    have := escape_of_segments D x n m hn (by linarith)
    linarith
  unfold growth
  rcases h0.eq_or_lt with h | h
  · rcases h1.eq_or_lt with h3 | h3
    · rw [← h3, ← h, mul_zero]
    · obtain ⟨m, hm⟩ := exists_nat_gt (1 / (n * L x))
      rw [div_lt_iff₀ h3] at hm
      exact absurd (key m (by rw [← h, mul_zero]; positivity)) (not_le.2 hm)
  · by_cases h3 : L (x ^ n) ≤ D.r / 2
    · set q := D.r / 2 / L (x ^ n) with hq
      have h4 : 1 ≤ q := (one_le_div h).2 h3
      have h5 := Nat.floor_le (show 0 ≤ q by linarith)
      have h6 := Nat.lt_floor_add_one q
      have h7 : (1 : ℝ) ≤ ⌊q⌋₊ := by exact_mod_cast Nat.one_le_floor_iff _ |>.2 h4
      have h8 := key ⌊q⌋₊ ((le_div_iff₀ h).1 h5)
      have h9 : q / 2 * (n * L x) ≤ 1 :=
        (mul_le_mul_of_nonneg_right (by linarith) h1).trans h8
      have h10 : q / 2 * (4 / D.r * L (x ^ n)) = 1 := by
        rw [hq]
        field_simp
        norm_num
      have h11 : 0 < q / 2 := by linarith
      have h12 : n * L x ≤ 4 / D.r * L (x ^ n) := le_of_mul_le_mul_left (h9.trans h10.ge) h11
      linarith
    · have h13 : 0 < 4 / D.r * L (x ^ n) := by positivity
      linarith

end Control

/-- Two functions agree to first order at zero. -/
def Near (L : EscapeLength G) (p q : ℝ → G) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ s in 𝓝[>] (0 : ℝ), L (p s * (q s)⁻¹) ≤ ε * s

/-- A function has at most linear growth at zero. -/
def Big (L : EscapeLength G) (p : ℝ → G) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ᶠ s in 𝓝[>] (0 : ℝ), L (p s) ≤ c * s

theorem eventually_pos : ∀ᶠ s in 𝓝[>] (0 : ℝ), 0 < s := self_mem_nhdsWithin

theorem eventually_small {c : ℝ} (c' : ℝ) (hc : 0 < c) : ∀ᶠ s in 𝓝[>] (0 : ℝ), c' * s ≤ c := by
  have h : Tendsto (fun s : ℝ ↦ c' * s) (𝓝[>] 0) (𝓝 0) := by
    have : Tendsto (fun s : ℝ ↦ c' * s) (𝓝 0) (𝓝 (c' * 0)) :=
      (continuous_const.mul continuous_id).tendsto 0
    rw [mul_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  exact (h.eventually (gt_mem_nhds hc)).mono fun _ h ↦ h.le

section Near

variable {L : EscapeLength G} {p p' q q' m : ℝ → G}

theorem Near.refl (p : ℝ → G) : Near L p p := fun ε hε ↦ by
  filter_upwards [eventually_pos] with s hs
  rw [mul_inv_cancel, L.one]
  positivity

theorem Near.symm (h : Near L p q) : Near L q p := fun ε hε ↦ by
  filter_upwards [h ε hε] with s hs
  rw [← L.inv]
  simpa using hs

theorem Near.trans (h : Near L p q) (h' : Near L q m) : Near L p m := fun ε hε ↦ by
  filter_upwards [h _ (half_pos hε), h' _ (half_pos hε)] with s hs hs'
  have he : p s * (m s)⁻¹ = p s * (q s)⁻¹ * (q s * (m s)⁻¹) := by group
  rw [he]
  exact (L.mul _ _).trans (by linarith)

theorem Near.of_eq (h : ∀ s, 0 < s → p s = q s) : Near L p q := fun ε hε ↦ by
  filter_upwards [eventually_pos] with s hs
  rw [h s hs, mul_inv_cancel, L.one]
  positivity

theorem Near.scale (h : Near L p q) {c : ℝ} (hc : 0 < c) :
    Near L (fun s ↦ p (c * s)) (fun s ↦ q (c * s)) := fun ε hε ↦ by
  have ht : Tendsto (fun s : ℝ ↦ c * s) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Tendsto (fun s : ℝ ↦ c * s) (𝓝 0) (𝓝 (c * 0)) :=
        (continuous_const.mul continuous_id).tendsto 0
      rw [mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [eventually_pos] with s hs
      exact mul_pos hc hs
  filter_upwards [ht.eventually (h (ε / c) (by positivity))] with s hs
  refine hs.trans_eq ?_
  field_simp

theorem Big.small (h : Big L p) {r : ℝ} (hr : 0 < r) : ∀ᶠ s in 𝓝[>] (0 : ℝ), L (p s) ≤ r := by
  obtain ⟨c, _, h⟩ := h
  filter_upwards [h, eventually_small c hr] with s h1 h2
  exact h1.trans h2

theorem Big.mul (h : Big L p) (h' : Big L q) : Big L (fun s ↦ p s * q s) := by
  obtain ⟨c, hc, h⟩ := h
  obtain ⟨c', hc', h'⟩ := h'
  refine ⟨c + c', by positivity, ?_⟩
  filter_upwards [h, h'] with s h1 h2
  exact (L.mul _ _).trans (by linarith)

theorem Big.inv (h : Big L p) : Big L (fun s ↦ (p s)⁻¹) := by
  obtain ⟨c, hc, h⟩ := h
  exact ⟨c, hc, by simpa only [L.inv] using h⟩

theorem Big.near (h : Big L p) (h' : Near L q p) : Big L q := by
  obtain ⟨c, hc, h⟩ := h
  refine ⟨c + 1, by positivity, ?_⟩
  filter_upwards [h, h' 1 one_pos] with s h1 h2
  have he : q s = q s * (p s)⁻¹ * p s := by group
  rw [he]
  exact (L.mul _ _).trans (by linarith)

variable (D : Flat.Control L)

include D in
theorem Near.mul (h : Near L p q) (h' : Near L p' q') (hp : Big L p) :
    Near L (fun s ↦ p s * p' s) (fun s ↦ q s * q' s) := fun ε hε ↦ by
  have hK := D.kpos
  filter_upwards [h _ (half_pos hε), h' (ε / 2 / D.K) (by positivity), hp.small D.rpos]
    with s h1 h2 h3
  have he : p s * p' s * (q s * q' s)⁻¹ =
      p s * (p' s * (q' s)⁻¹) * (p s)⁻¹ * (p s * (q s)⁻¹) := by group
  rw [he]
  have h4 := (D.conj _ (p' s * (q' s)⁻¹) h3).trans (mul_le_mul_of_nonneg_left h2 hK.le)
  have h5 : D.K * (ε / 2 / D.K * s) = ε / 2 * s := by field_simp
  exact (L.mul _ _).trans (by linarith)

include D in
theorem Near.inv (h : Near L p q) (hp : Big L p) :
    Near L (fun s ↦ (p s)⁻¹) (fun s ↦ (q s)⁻¹) := fun ε hε ↦ by
  have hK := D.kpos
  filter_upwards [h.symm (ε / D.K) (by positivity), hp.small D.rpos] with s h1 h2
  have he : (p s)⁻¹ * ((q s)⁻¹)⁻¹ = (p s)⁻¹ * (q s * (p s)⁻¹) * ((p s)⁻¹)⁻¹ := by group
  rw [he]
  have h4 := (D.conj (p s)⁻¹ (q s * (p s)⁻¹) (by rwa [L.inv])).trans
    (mul_le_mul_of_nonneg_left h1 hK.le)
  refine h4.trans_eq ?_
  field_simp

include D in
theorem Big.comm (hp : Big L p) (hq : Big L q) :
    Near L (fun s ↦ p s * q s) (fun s ↦ q s * p s) := fun ε hε ↦ by
  have hC := D.cpos
  have h1 := hp.small D.rpos
  have h2 := hq.small D.rpos
  obtain ⟨c, hc, h⟩ := hp
  obtain ⟨c', hc', h'⟩ := hq
  filter_upwards [h, h', h1, h2, eventually_pos, eventually_small (D.C * c * c') hε]
    with s h h' h1 h2 hs h3
  have he : p s * q s * (q s * p s)⁻¹ = p s * q s * (p s)⁻¹ * (q s)⁻¹ := by group
  rw [he]
  refine (D.comm _ _ h1 h2).trans ?_
  calc D.C * L (p s) * L (q s) ≤ D.C * (c * s) * (c' * s) := by
        gcongr
        exact L.nonneg _
    _ = D.C * c * c' * s * s := by ring
    _ ≤ ε * s := by gcongr

theorem Near.conj (h : Near L p q) (g : G) :
    Near L (fun s ↦ g * p s * g⁻¹) (fun s ↦ g * q s * g⁻¹) := fun ε hε ↦ by
  obtain ⟨C, hC, h1⟩ := L.conj {g} isCompact_singleton
  filter_upwards [h (ε / C) (by positivity)] with s h2
  have he : g * p s * g⁻¹ * (g * q s * g⁻¹)⁻¹ = g * (p s * (q s)⁻¹) * g⁻¹ := by group
  rw [he]
  refine (h1 g rfl _).trans ((mul_le_mul_of_nonneg_left h2 hC.le).trans_eq ?_)
  field_simp

end Near

namespace OneParam

variable {L : EscapeLength G}

theorem length_mul_le (X : OneParam G) {c : ℝ} {s₀ : ℝ} (hs₀ : 0 < s₀)
    (h : ∀ s, 0 < s → s ≤ s₀ → L (X s) ≤ c * s) (s : ℝ) : L (X s) ≤ c * |s| := by
  have h1 (s : ℝ) (hs : 0 < s) : L (X s) ≤ c * s := by
    obtain ⟨n, hn⟩ := exists_nat_gt (s / s₀)
    have hn0 : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) hn
    have h2 := h (s / n) (by positivity) (by
      rw [div_lt_iff₀ hs₀] at hn
      rw [div_le_iff₀ hn0]
      linarith)
    rw [← X.map_div (by exact_mod_cast hn0 : 0 < n) s]
    refine (length_pow L.one L.mul _ n).trans ((mul_le_mul_of_nonneg_left h2 hn0.le).trans_eq ?_)
    field_simp
  rcases lt_trichotomy s 0 with hs | rfl | hs
  · have := h1 (-s) (by linarith)
    rw [X.map_neg, L.inv] at this
    rwa [abs_of_neg hs]
  · rw [X.map_zero, L.one, abs_zero, mul_zero]
  · rw [abs_of_pos hs]
    exact h1 s hs

/-- A one-parameter subgroup has finite speed. -/
theorem exists_speed (D : Flat.Control L) (X : OneParam G) :
    ∃ c : ℝ, 0 < c ∧ ∀ s, L (X s) ≤ c * |s| := by
  have h1 : ∀ᶠ s in 𝓝 (0 : ℝ), L (X s) < D.r := by
    have : Continuous fun s ↦ L (X s) := L.continuous.comp X.continuous
    refine this.continuousAt.eventually (gt_mem_nhds ?_)
    change L (X 0) < D.r
    rw [X.map_zero, L.one]
    exact D.rpos
  obtain ⟨s₀, hs₀, h1⟩ := Metric.eventually_nhds_iff.1 h1
  refine ⟨4 / s₀, by positivity, X.length_mul_le (half_pos hs₀) fun s hs hss ↦ ?_⟩
  set q := s₀ / 2 / s with hq
  have h2 : 1 ≤ q := (one_le_div hs).2 hss
  have h3 := Nat.floor_le (show 0 ≤ q by linarith)
  have h4 := Nat.lt_floor_add_one q
  have h5 : (1 : ℝ) ≤ ⌊q⌋₊ := by exact_mod_cast (Nat.one_le_floor_iff _).2 h2
  have h6 : ⌊q⌋₊ * L (X s) ≤ 1 := by
    refine D.escape _ _ fun j hj ↦ ?_
    rw [← X.map_nat]
    refine (h1 ?_).le
    have h7 : (j : ℝ) ≤ q := (Nat.cast_le.2 hj).trans h3
    have h8 : j * s ≤ s₀ / 2 := (le_div_iff₀ hs).1 h7
    rw [dist_zero_right, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    linarith
  have h9 : q / 2 * L (X s) ≤ 1 :=
    (mul_le_mul_of_nonneg_right (by linarith) (L.nonneg _)).trans h6
  have h10 : q / 2 * (4 / s₀ * s) = 1 := by
    rw [hq]
    field_simp
    norm_num
  exact le_of_mul_le_mul_left (h9.trans h10.ge) (by linarith)

theorem big (D : Flat.Control L) (X : OneParam G) : Big L X := by
  obtain ⟨c, hc, h⟩ := X.exists_speed D
  refine ⟨c, hc, ?_⟩
  filter_upwards [eventually_pos] with s hs
  simpa only [abs_of_pos hs] using h s

/-- One-parameter subgroups that agree to first order are equal. -/
theorem eq_of_near {X Y : OneParam G} (h : Near L X Y) : X = Y := by
  have key (t : ℝ) (ht : 0 < t) : X t = Y t := by
    obtain ⟨C, hC, h1⟩ := L.conj (X '' Icc 0 t) (isCompact_Icc.image X.continuous)
    by_contra hne
    have h2 := L.pos (X t * (Y t)⁻¹) fun he ↦ hne (mul_inv_eq_one.1 he)
    set η := L (X t * (Y t)⁻¹)
    obtain ⟨s₀, hs₀, h3⟩ := (mem_nhdsGT_iff_exists_Ioc_subset).1 (h (η / 2 / (C * t))
      (by positivity))
    obtain ⟨n, hn⟩ := exists_nat_gt (t / s₀)
    have hn0 : (0 : ℝ) < n := lt_of_le_of_lt (by have := mem_Ioi.1 hs₀; positivity) hn
    have h4 : L (X (t / n) * (Y (t / n))⁻¹) ≤ η / 2 / (C * t) * (t / n) := h3 ⟨by positivity, by
      rw [div_lt_iff₀ hs₀] at hn
      rw [div_le_iff₀ hn0]
      linarith⟩
    have h5 (m : ℕ) (hm : m ≤ n) :
        L (X (t / n) ^ m * (Y (t / n) ^ m)⁻¹) ≤ m * (C * (η / 2 / (C * t) * (t / n))) := by
      induction m with
      | zero => simp [L.one]
      | succ m ih =>
        have he : X (t / n) ^ (m + 1) * (Y (t / n) ^ (m + 1))⁻¹ =
            X (t / n) ^ m * (X (t / n) * (Y (t / n))⁻¹) * (X (t / n) ^ m)⁻¹ *
              (X (t / n) ^ m * (Y (t / n) ^ m)⁻¹) := by
          rw [pow_succ, pow_succ]
          group
        rw [he]
        have h6 : X (t / n) ^ m ∈ X '' Icc 0 t := by
          refine ⟨m * (t / n), ⟨by positivity, ?_⟩, X.map_nat _ _⟩
          have h7 : (m : ℝ) ≤ n := by exact_mod_cast (Nat.le_succ m).trans hm
          calc m * (t / n) ≤ n * (t / n) := by gcongr
            _ = t := by field_simp
        have h7 := (h1 _ h6 _).trans (mul_le_mul_of_nonneg_left h4 hC.le)
        refine (L.mul _ _).trans ((add_le_add h7 (ih (by lia))).trans_eq ?_)
        push_cast
        ring
    have h6 := h5 n le_rfl
    rw [X.map_div (by exact_mod_cast hn0), Y.map_div (by exact_mod_cast hn0)] at h6
    have h7 : n * (C * (η / 2 / (C * t) * (t / n))) = η / 2 := by field_simp
    rw [h7] at h6
    change η ≤ η / 2 at h6
    linarith
  refine ext' fun s ↦ ?_
  rcases lt_trichotomy s 0 with hs | rfl | hs
  · have := key (-s) (by linarith)
    rwa [X.map_neg, Y.map_neg, inv_inj] at this
  · rw [X.map_zero, Y.map_zero]
  · exact key s hs

end OneParam

end TopologyByExample.OpenProblems.Resolved.LieGroups
