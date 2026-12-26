/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Order.Lattice
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.IntermediateValue

/-!
# Tent maps with a dense critical orbit

We consider the tent maps `Q s w = 1 - s |w|` with slopes `s` in `[19/10, 2]`. The interval
`[1 - s, 1]` is mapped onto itself, and every interval `[0, η]` is mapped onto it by some iterate
(`exists_onto`). As a function of `s`, the `n`-th point of the orbit of the turning point `0`
expands distances by a factor which grows exponentially with `n`, as long as the points in between
do not change their sign. It follows that every interval of parameters contains parameters whose
critical orbit comes near a given point, and by Baire's theorem there is a parameter with a dense
critical orbit (`exists_dense_orbit`).

The existence of such parameters is well known: H. Brucks and M. Misiurewicz, *The trajectory of
the turning point is dense for almost all tent maps*, Ergodic Theory and Dynamical Systems 16
(1996), 1173–1183, show that almost all parameters have this property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.TentComposants

/-- The tent map with slope `s` and turning point `0`. -/
@[expose] public def Q (s w : ℝ) : ℝ := 1 - s * |w|

private theorem Q_mem {s w : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2) (hw : w ∈ Icc (1 - s) 1) :
    Q s w ∈ Icc (1 - s) 1 := by
  have h1 : |w| ≤ 1 := abs_le.2 ⟨by linarith [hw.1, hs.2], hw.2⟩
  have h2 : 0 ≤ s := by linarith [hs.1]
  constructor <;> unfold Q <;> nlinarith [abs_nonneg w]

private theorem iterate_mem {s w : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2) (hw : w ∈ Icc (1 - s) 1)
    (n : ℕ) : (Q s)^[n] w ∈ Icc (1 - s) 1 := by
  induction n with
  | zero => exact hw
  | succ n ih => rw [iterate_succ_apply']; exact Q_mem hs ih

private theorem zero_mem {s : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2) : (0 : ℝ) ∈ Icc (1 - s) 1 :=
  ⟨by linarith [hs.1], zero_le_one⟩

private theorem abs_orbit_le {s : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2) (n : ℕ) :
    |(Q s)^[n] 0| ≤ 1 := by
  have := iterate_mem hs (zero_mem hs) n
  exact abs_le.2 ⟨by linarith [this.1, hs.2], this.2⟩

private theorem Q_abs (s w : ℝ) : Q s |w| = Q s w := by unfold Q; rw [abs_abs]

private theorem iterate_abs (s w : ℝ) {n : ℕ} (hn : 1 ≤ n) : (Q s)^[n] |w| = (Q s)^[n] w := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [iterate_succ_apply, iterate_succ_apply, Q_abs]

private theorem continuous_iterate (w : ℝ) (n : ℕ) : Continuous fun s ↦ (Q s)^[n] w := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    simp only [iterate_succ_apply']
    unfold Q at ih ⊢
    fun_prop

/-! ### Intervals are mapped onto the core -/

private theorem onto_grow {s η : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2)
    (hη : ∃ K, 1 ≤ K ∧ ∀ y ∈ Icc (1 - s) 1, ∃ w ∈ Icc 0 (9 / 5 * η), (Q s)^[K] w = y) (n : ℕ) :
    ∀ (u v : ℝ) (k : ℕ), 18 / 5 * η ≤ v - u → 2 < (19 / 10) ^ n * (v - u) →
      Icc u v ⊆ Icc (1 - s) 1 → (∀ y ∈ Icc u v, ∃ w ∈ Icc 0 η, (Q s)^[k] w = y) →
      ∃ K, 1 ≤ K ∧ ∀ y ∈ Icc (1 - s) 1, ∃ w ∈ Icc 0 η, (Q s)^[K] w = y := by
  have hs0 : 0 < s := by linarith [hs.1]
  induction n with
  | zero =>
    intro u v k _ h2 hsub _
    have huv : u ≤ v := by linarith
    have h3 := hsub (left_mem_Icc.2 huv)
    have h4 := hsub (right_mem_Icc.2 huv)
    linarith [h3.1, h4.2, hs.2]
  | succ n ih =>
    intro u v k h1 h2 hsub hk
    have huv : u ≤ v := by
      by_contra! h
      have : (19 / 10 : ℝ) ^ (n + 1) * (v - u) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
      linarith
    have hstep {u' v' : ℝ} (hlen : v' - u' = s * (v - u))
        (himg : ∀ y ∈ Icc u' v', ∃ z ∈ Icc u v, Q s z = y) :
        ∃ K, 1 ≤ K ∧ ∀ y ∈ Icc (1 - s) 1, ∃ w ∈ Icc 0 η, (Q s)^[K] w = y := by
      refine ih u' v' (k + 1) ?_ ?_ ?_ ?_
      · rw [hlen]; nlinarith [hs.1]
      · rw [hlen]
        have h3 : (19 / 10 : ℝ) ^ (n + 1) * (v - u) = (19 / 10) ^ n * (19 / 10 * (v - u)) := by
          ring
        rw [h3] at h2
        refine h2.trans_le (mul_le_mul_of_nonneg_left ?_ (by positivity))
        exact mul_le_mul_of_nonneg_right hs.1 (by linarith)
      · intro y hy
        obtain ⟨z, hz, rfl⟩ := himg y hy
        exact Q_mem hs (hsub hz)
      · intro y hy
        obtain ⟨z, hz, rfl⟩ := himg y hy
        obtain ⟨w, hw, rfl⟩ := hk z hz
        exact ⟨w, hw, iterate_succ_apply' _ _ _⟩
    by_cases hu : 0 ≤ u
    · refine hstep (u' := 1 - s * v) (v' := 1 - s * u) (by ring) fun y hy ↦
        ⟨(1 - y) / s, ⟨?_, ?_⟩, ?_⟩
      · rw [le_div_iff₀ hs0]; linarith [hy.2]
      · rw [div_le_iff₀ hs0]; linarith [hy.1]
      · have : 0 ≤ (1 - y) / s := hu.trans (by rw [le_div_iff₀ hs0]; linarith [hy.2])
        unfold Q
        rw [abs_of_nonneg this]
        field_simp
        ring
    by_cases hv : v ≤ 0
    · refine hstep (u' := 1 + s * u) (v' := 1 + s * v) (by ring) fun y hy ↦
        ⟨-((1 - y) / s), ⟨?_, ?_⟩, ?_⟩
      · rw [le_neg, div_le_iff₀ hs0]; linarith [hy.1]
      · rw [neg_le, le_div_iff₀ hs0]; linarith [hy.2]
      · have : -((1 - y) / s) ≤ 0 :=
          le_trans (by rw [neg_le, le_div_iff₀ hs0]; linarith [hy.2]) hv
        unfold Q
        rw [abs_of_nonpos this]
        field_simp
        ring
    · push Not at hu hv
      obtain ⟨K, hK, H⟩ := hη
      refine ⟨K + k, by omega, fun y hy ↦ ?_⟩
      obtain ⟨w', hw', rfl⟩ := H y hy
      obtain ⟨z, hz, hzw⟩ : ∃ z ∈ Icc u v, |z| = w' := by
        rcases le_total w' v with h | h
        · exact ⟨w', ⟨hu.le.trans hw'.1, h⟩, abs_of_nonneg hw'.1⟩
        · exact ⟨-w', ⟨by linarith [hw'.2], by linarith [hw'.1]⟩,
            by rw [abs_neg, abs_of_nonneg hw'.1]⟩
      obtain ⟨w, hw, rfl⟩ := hk z hz
      exact ⟨w, hw, by rw [iterate_add_apply, ← hzw, iterate_abs _ _ hK]⟩

/-- Some iterate maps `[0, η]` onto the core. -/
public theorem exists_onto {s η : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2) (hη : 0 < η) (N : ℕ) :
    ∃ K, N ≤ K ∧ 1 ≤ K ∧ ∀ y ∈ Icc (1 - s) 1, ∃ w ∈ Icc 0 η, (Q s)^[K] w = y := by
  have hs0 : 0 < s := by linarith [hs.1]
  have hone (y) (hy : y ∈ Icc (1 - s) 1) : ∃ w ∈ Icc (0 : ℝ) 1, Q s w = y := by
    have h1 : 0 ≤ (1 - y) / s := div_nonneg (by linarith [hy.2]) hs0.le
    refine ⟨(1 - y) / s, ⟨h1, by rw [div_le_one hs0]; linarith [hy.1]⟩, ?_⟩
    unfold Q
    rw [abs_of_nonneg h1]
    field_simp
    ring
  have hcore : Icc (0 : ℝ) 1 ⊆ Icc (1 - s) 1 := Icc_subset_Icc_left (by linarith [hs.1])
  have main (n : ℕ) : ∀ η : ℝ, 0 < η → 1 ≤ (9 / 5) ^ n * η →
      ∃ K, 1 ≤ K ∧ ∀ y ∈ Icc (1 - s) 1, ∃ w ∈ Icc 0 η, (Q s)^[K] w = y := by
    induction n with
    | zero =>
      intro η _ h
      refine ⟨1, le_rfl, fun y hy ↦ ?_⟩
      obtain ⟨w, hw, h'⟩ := hone y hy
      exact ⟨w, ⟨hw.1, hw.2.trans (by linarith)⟩, h'⟩
    | succ n ih =>
      intro η hη h
      have h1 := ih (9 / 5 * η) (by positivity) (h.trans_eq (by ring))
      by_cases hz : 1 - s * η ≤ 0
      · refine ⟨2, by omega, fun y hy ↦ ?_⟩
        obtain ⟨z, hz', rfl⟩ := hone y hy
        have h2 : 0 ≤ (1 - z) / s := div_nonneg (by linarith [hz'.2]) hs0.le
        refine ⟨(1 - z) / s, ⟨h2, by rw [div_le_iff₀ hs0]; linarith [hz'.1]⟩, ?_⟩
        rw [iterate_succ_apply, iterate_one]
        congr 1
        unfold Q
        rw [abs_of_nonneg h2]
        field_simp
        ring
      · push Not at hz
        have hlen : 18 / 5 * η ≤ s * (s * η) := by
          have h2 : (18 / 5 : ℝ) ≤ s * s := by nlinarith [hs.1]
          have h3 := mul_le_mul_of_nonneg_right h2 hη.le
          linarith
        obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (2 / (s * (s * η)))
          (by norm_num : (1 : ℝ) < 19 / 10)
        rw [div_lt_iff₀ (by positivity)] at hm
        have himg : ∀ y ∈ Icc (1 - s) (1 - s * (1 - s * η)), ∃ w ∈ Icc 0 η, (Q s)^[2] w = y := by
          intro y hy
          have h3 : 1 - s * η ≤ (1 - y) / s := by rw [le_div_iff₀ hs0]; linarith [hy.2]
          have h4 : (1 - y) / s ≤ 1 := by rw [div_le_one hs0]; linarith [hy.1]
          have h2 : 0 ≤ (1 - (1 - y) / s) / s := div_nonneg (by linarith) hs0.le
          refine ⟨(1 - (1 - y) / s) / s, ⟨h2, by rw [div_le_iff₀ hs0]; linarith⟩, ?_⟩
          rw [iterate_succ_apply, iterate_one]
          have h5 : Q s ((1 - (1 - y) / s) / s) = (1 - y) / s := by
            unfold Q
            rw [abs_of_nonneg h2, mul_div_cancel₀ _ hs0.ne']
            ring
          rw [h5]
          unfold Q
          rw [abs_of_nonneg (hz.le.trans h3), mul_div_cancel₀ _ hs0.ne']
          ring
        refine onto_grow hs h1 m (1 - s) (1 - s * (1 - s * η)) 2 (by linarith) (by linarith)
          (Icc_subset_Icc_right (by nlinarith)) himg
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / η) (by norm_num : (1 : ℝ) < 9 / 5)
  rw [div_lt_iff₀ hη] at hn
  obtain ⟨K, hK, H⟩ := main n η hη hn.le
  refine ⟨N + K, by omega, by omega, ?_⟩
  clear hn
  induction N with
  | zero => simpa using H
  | succ N ih =>
    intro y hy
    obtain ⟨z, hz, rfl⟩ := hone y hy
    obtain ⟨w, hw, rfl⟩ := ih z (hcore hz)
    exact ⟨w, hw, by rw [show N + 1 + K = (N + K) + 1 by ring, iterate_succ_apply']⟩

/-! ### The dependence on the parameter -/

private theorem expand {a b : ℝ} (ha : a ∈ Icc (19 / 10 : ℝ) 2) (hb : b ∈ Icc (19 / 10 : ℝ) 2)
    (hab : a ≤ b) (k : ℕ) (h : ∀ j < k, 0 ≤ (Q a)^[3 + j] 0 * (Q b)^[3 + j] 0) :
    (3 / 2) ^ k * (5 / 2 * (b - a)) ≤ |(Q b)^[3 + k] 0 - (Q a)^[3 + k] 0| := by
  induction k with
  | zero =>
    have h3 {s : ℝ} (hs : s ∈ Icc (19 / 10 : ℝ) 2) : (Q s)^[3 + 0] 0 = 1 - s * (s - 1) := by
      have h1 : |1 - s| = s - 1 := by rw [abs_of_nonpos (by linarith [hs.1])]; ring
      simp [Q, h1]
    rw [h3 ha, h3 hb, abs_sub_comm, abs_of_nonneg (by nlinarith [ha.1, hb.1])]
    nlinarith [ha.1, hb.1]
  | succ k ih =>
    have h1 := ih fun j hj ↦ h j (hj.trans (Nat.lt_succ_self k))
    have h2 := h k (Nat.lt_succ_self k)
    rw [← add_assoc, iterate_succ_apply', iterate_succ_apply']
    set x := (Q a)^[3 + k] 0 with hx
    set y := (Q b)^[3 + k] 0 with hy
    have hx1 : |x| ≤ 1 := abs_orbit_le ha _
    have h3 : |(|y| - |x|)| = |y - x| := by
      rcases le_total 0 x with h4 | h4 <;> rcases le_total 0 y with h5 | h5
      · rw [abs_of_nonneg h4, abs_of_nonneg h5]
      · rcases h4.eq_or_lt with h6 | h6
        · simp [← h6]
        · have h7 : y = 0 := le_antisymm h5 (nonneg_of_mul_nonneg_right h2 h6)
          simp [h7]
      · rcases h5.eq_or_lt with h6 | h6
        · simp [← h6]
        · have h7 : x = 0 := le_antisymm h4 (nonneg_of_mul_nonneg_left h2 h6)
          simp [h7]
      · rw [abs_of_nonpos h4, abs_of_nonpos h5, ← abs_neg]
        congr 1; ring
    have h4 : Q b y - Q a x = -(b * (|y| - |x|) + (b - a) * |x|) := by unfold Q; ring
    have h5 : b * |y - x| - (b - a) ≤ |Q b y - Q a x| := by
      have h6 : (b - a) * |x| ≤ b - a := mul_le_of_le_one_right (by linarith) hx1
      have h7 : |b * (|y| - |x|)| = b * |y - x| := by
        rw [abs_mul, h3, abs_of_nonneg (by linarith [hb.1])]
      have h8 := abs_sub_abs_le_abs_sub (b * (|y| - |x|)) (-((b - a) * |x|))
      rw [abs_neg, abs_of_nonneg (mul_nonneg (by linarith) (abs_nonneg x)), h7,
        sub_neg_eq_add] at h8
      rw [h4, abs_neg]
      linarith
    have h6 : 5 / 2 * (b - a) ≤ (3 / 2) ^ k * (5 / 2 * (b - a)) :=
      le_mul_of_one_le_left (by linarith) (one_le_pow₀ (by norm_num))
    have h7 : 19 / 10 * |y - x| ≤ b * |y - x| := mul_le_mul_of_nonneg_right hb.1 (abs_nonneg _)
    rw [pow_succ]
    linarith

private theorem exists_sign_change {a b : ℝ} (hab : a ≤ b) {n : ℕ}
    (h : (Q a)^[n] 0 * (Q b)^[n] 0 < 0) : ∃ s ∈ Ioc a b, (Q s)^[n] 0 = 0 := by
  have hc := (continuous_iterate 0 n).continuousOn (s := uIcc a b)
  have h0 : (0 : ℝ) ∈ uIcc ((Q a)^[n] 0) ((Q b)^[n] 0) := by
    rcases mul_neg_iff.1 h with h | h
    · exact mem_uIcc.2 (Or.inr ⟨h.2.le, h.1.le⟩)
    · exact mem_uIcc.2 (Or.inl ⟨h.1.le, h.2.le⟩)
  obtain ⟨s, hs, hs0⟩ := intermediate_value_uIcc hc h0
  rw [uIcc_of_le hab] at hs
  refine ⟨s, ⟨lt_of_le_of_ne hs.1 ?_, hs.2⟩, hs0⟩
  rintro rfl
  have hs0 : (Q a)^[n] 0 = 0 := hs0
  rw [hs0, zero_mul] at h
  exact lt_irrefl _ h

/-- In every interval of parameters some orbit of the turning point returns to it, although this
does not happen at the same time for the first parameter. -/
private theorem exists_zero {a b : ℝ} (ha : a ∈ Icc (19 / 10 : ℝ) 2) (hb : b ∈ Icc (19 / 10 : ℝ) 2)
    (hab : a < b) : ∃ m, 1 ≤ m ∧ ∃ s ∈ Ioc a b, (Q s)^[m] 0 = 0 ∧ (Q a)^[m] 0 ≠ 0 := by
  classical
  have hex : ∃ k, ∃ s ∈ Ioc a b, (Q s)^[3 + k] 0 = 0 := by
    by_contra! H
    obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (2 / (5 / 2 * (b - a)))
      (by norm_num : (1 : ℝ) < 3 / 2)
    rw [div_lt_iff₀ (by linarith)] at hk
    have h1 := expand ha hb hab.le k fun j _ ↦ by
      by_contra! h
      obtain ⟨s, hs, h0⟩ := exists_sign_change hab.le h
      exact H j s hs h0
    have h2 := abs_le.1 (abs_orbit_le ha (3 + k))
    have h3 := abs_le.1 (abs_orbit_le hb (3 + k))
    have h4 : |(Q b)^[3 + k] 0 - (Q a)^[3 + k] 0| ≤ 2 :=
      abs_le.2 ⟨by linarith, by linarith⟩
    linarith
  obtain ⟨s, hs, hs0⟩ := Nat.find_spec hex
  refine ⟨3 + Nat.find hex, by omega, s, hs, hs0, fun h0 ↦ ?_⟩
  have h1 := expand ha ⟨ha.1.trans hs.1.le, hs.2.trans hb.2⟩ hs.1.le (Nat.find hex) fun j hj ↦ by
    by_contra! h
    obtain ⟨s', hs', h0'⟩ := exists_sign_change hs.1.le h
    exact Nat.find_min hex hj ⟨s', ⟨hs'.1, hs'.2.trans hs.2⟩, h0'⟩
  rw [hs0, h0, sub_zero, abs_zero] at h1
  have h2 : 0 < s - a := by linarith [hs.1]
  have : 0 < (3 / 2 : ℝ) ^ Nat.find hex * (5 / 2 * (s - a)) := by positivity
  linarith

/-- In every interval of parameters some orbit of the turning point comes near a given point. -/
private theorem exists_near {a b : ℝ} (ha : a ∈ Icc (19 / 10 : ℝ) 2) (hb : b ∈ Icc (19 / 10 : ℝ) 2)
    (hab : a < b) {x ε : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) (hε : 0 < ε) (N : ℕ) :
    ∃ s ∈ Icc a b, ∃ n ≥ N, |((Q s)^[n] 0 + s - 1) / s - x| < ε := by
  obtain ⟨p, hp, s, hs, hs0, -⟩ := exists_zero (b := (a + b) / 2) ha
    ⟨by linarith [ha.1], by linarith [hb.2]⟩ (by linarith)
  have hsb : s < b := by linarith [hs.2]
  have hsP : s ∈ Icc (19 / 10 : ℝ) 2 := ⟨ha.1.trans hs.1.le, hsb.le.trans hb.2⟩
  have hsp : 0 < s := by linarith [hsP.1]
  -- the orbit of the turning point is finite for the parameter `s`
  obtain ⟨η, hη, hη'⟩ : ∃ η > 0, ∀ j, (Q s)^[j] 0 ≠ 0 → η ≤ |(Q s)^[j] 0| := by
    have hper (j) : (Q s)^[j] 0 = (Q s)^[j % p] 0 :=
      (IsPeriodicPt.iterate_mod_apply (f := Q s) (n := p) hs0 j).symm
    let S : Finset ℝ := ((Finset.range p).image fun j ↦ |(Q s)^[j] 0|).filter (0 < ·)
    refine ⟨(insert 1 S).min' (Finset.insert_nonempty _ _), ?_, fun j hj ↦ ?_⟩
    · rcases Finset.mem_insert.1 (Finset.min'_mem (insert 1 S) (Finset.insert_nonempty _ _))
        with h | h
      · rw [h]; exact one_pos
      · exact (Finset.mem_filter.1 h).2
    · refine Finset.min'_le _ _ (Finset.mem_insert_of_mem (Finset.mem_filter.2
        ⟨Finset.mem_image.2 ⟨j % p, Finset.mem_range.2 (Nat.mod_lt _ hp), ?_⟩, abs_pos.2 hj⟩))
      rw [← hper j]
  obtain ⟨K, hNK, hK, H⟩ := exists_onto hsP hη N
  obtain ⟨w, hw, hwx⟩ := H (s * x - s + 1) ⟨by nlinarith [hx.1], by nlinarith [hx.2]⟩
  have hc : ContinuousAt (fun r ↦ ((Q r)^[K] w + r - 1) / r) s :=
    ContinuousAt.div (((continuous_iterate w K).add continuous_id).sub
      continuous_const).continuousAt continuousAt_id hsp.ne'
  obtain ⟨δ, hδ, hδ'⟩ := Metric.continuousAt_iff.1 hc ε hε
  have hval : ((Q s)^[K] w + s - 1) / s = x := by rw [hwx]; field_simp; ring
  rw [hval] at hδ'
  have hlt : s < min b (s + δ / 2) := lt_min hsb (by linarith)
  obtain ⟨m, -, r, hr, hr0, hsm⟩ := exists_zero hsP
    ⟨hsP.1.trans hlt.le, (min_le_left _ _).trans hb.2⟩ hlt
  obtain ⟨t, ht, htw⟩ := intermediate_value_Icc' hr.1.le
    (continuous_iterate 0 m).abs.continuousOn
    (show w ∈ Icc |(Q r)^[m] 0| |(Q s)^[m] 0| from
      ⟨by rw [hr0, abs_zero]; exact hw.1, hw.2.trans (hη' m hsm)⟩)
  have htw : |(Q t)^[m] 0| = w := htw
  have htb := ht.2.trans hr.2
  refine ⟨t, ⟨hs.1.le.trans ht.1, htb.trans (min_le_left _ _)⟩, K + m, by omega, ?_⟩
  rw [iterate_add_apply, ← iterate_abs _ _ hK, htw, ← Real.dist_eq]
  refine hδ' ?_
  rw [Real.dist_eq, abs_of_nonneg (by linarith [ht.1])]
  linarith [htb.trans (min_le_right _ _)]

/-- There is a parameter for which the orbit of the turning point is dense in the core, which is
here identified with the unit interval. -/
public theorem exists_dense_orbit : ∃ s ∈ Icc (19 / 10 : ℝ) 2, ∀ x ∈ Icc (0 : ℝ) 1, ∀ ε > 0,
    ∀ N : ℕ, ∃ n ≥ N, |((Q s)^[n] 0 + s - 1) / s - x| < ε := by
  let P := Icc (19 / 10 : ℝ) 2
  have hne : Nonempty P := ⟨2, by norm_num, le_rfl⟩
  let I := {q : ℚ // (q : ℝ) ∈ Icc (0 : ℝ) 1} × ℕ × ℕ
  let O (i : I) : Set P :=
    {s | ∃ n ≥ i.2.2, |((Q s)^[n] 0 + s - 1) / s - i.1.val| < 1 / (i.2.1 + 1 : ℝ)}
  have hO (i : I) : IsOpen (O i) := by
    have h1 : O i = ⋃ n ≥ i.2.2,
        {s : P | |((Q s)^[n] 0 + s - 1) / s - i.1.val| < 1 / (i.2.1 + 1 : ℝ)} := by
      ext; simp [O]
    rw [h1]
    refine isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ?_
    have h2 : Continuous fun s : P ↦ (Q s)^[n] 0 :=
      (continuous_iterate 0 n).comp continuous_subtypeVal
    have h3 : Continuous fun s : P ↦ ((Q s)^[n] 0 + s - 1) / s :=
      ((h2.add continuous_subtypeVal).sub continuous_const).div continuous_subtypeVal
        fun s ↦ (by linarith [s.property.1] : 0 < s.val).ne'
    exact isOpen_lt (h3.sub continuous_const).abs continuous_const
  have hD (i : I) : Dense (O i) := by
    refine Metric.dense_iff.2 fun s r hr ↦ ?_
    -- an interval of parameters near `s`
    obtain ⟨a, b, ha, hb, hab, hsub⟩ : ∃ a b, a ∈ P ∧ b ∈ P ∧ a < b ∧
        ∀ t ∈ Icc a b, |t - s.val| < r := by
      obtain ⟨h1, h2⟩ := s.property
      rcases lt_or_ge s.val 2 with h | h
      · refine ⟨s, min 2 (s + r / 2), s.property, ⟨h1.trans (le_min h2 (by linarith)),
          min_le_left _ _⟩, lt_min h (by linarith), fun t ht ↦ ?_⟩
        rw [abs_of_nonneg (by linarith [ht.1])]
        linarith [ht.2.trans (min_le_right _ _)]
      · have hs2 : s.val = 2 := le_antisymm h2 h
        refine ⟨max (19 / 10) (s - r / 2), s, ⟨le_max_left _ _, max_le (by norm_num)
          (by linarith)⟩, s.property, max_lt (by rw [hs2]; norm_num) (by linarith), fun t ht ↦ ?_⟩
        rw [abs_of_nonpos (by linarith [ht.2])]
        linarith [(le_max_right _ _).trans ht.1]
    obtain ⟨t, ht, n, hn, H⟩ := exists_near ha hb hab i.1.property
      (show (0 : ℝ) < 1 / (i.2.1 + 1) by positivity) i.2.2
    exact ⟨⟨t, ha.1.trans ht.1, ht.2.trans hb.2⟩, hsub t ht, n, hn, H⟩
  obtain ⟨s, hs⟩ := (dense_iInter_of_isOpen hO hD).nonempty
  refine ⟨s, s.property, fun x hx ε hε N ↦ ?_⟩
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨q, hq, hqx⟩ : ∃ q : ℚ, (q : ℝ) ∈ Icc (0 : ℝ) 1 ∧ |q - x| < ε / 2 := by
    rcases lt_or_ge x 1 with h | h
    · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (lt_min h (by linarith : x < x + ε / 2))
      exact ⟨q, ⟨hx.1.trans h1.le, h2.le.trans (min_le_left _ _)⟩, by
        rw [abs_of_pos (by linarith)]; linarith [h2.trans_le (min_le_right _ _)]⟩
    · exact ⟨1, by simp, by rw [le_antisymm hx.2 h]; simpa using hε⟩
  obtain ⟨n, hn, H⟩ := mem_iInter.1 hs (⟨q, hq⟩, k, N)
  refine ⟨n, hn, ?_⟩
  have h1 := abs_sub_le (((Q s)^[n] 0 + s - 1) / s) q x
  have h2 : |((Q s)^[n] 0 + s - 1) / s - q| < 1 / (k + 1 : ℝ) := H
  linarith

end TopologyByExample.OpenProblems.Resolved.TentComposants
