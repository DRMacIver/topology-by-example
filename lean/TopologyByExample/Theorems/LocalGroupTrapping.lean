/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Pointwise
public import TopologyByExample.Theorems.LocalGroupAverage
import TopologyByExample.Theorems.LocalGroupWeight
import Mathlib.Topology.UrysohnsLemma

/-!
# Finite trapping in locally compact groups

Given a compact identity neighbourhood B, there is a fixed compact set K in which
words in generators from sufficiently small subgroups remain for arbitrarily large
multiples of their escape time from B. The proof smooths a word weight by Haar
averaging. If all powers of a generator remain near the identity, the differences
of this average along its orbit vary little, so boundedness forces small differences.

See Terence Tao, *Gleason's lemma*, Proposition 14.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open MeasureTheory Set Topology
open scoped Pointwise

namespace TopologyByExample.LocalGroup

private theorem bounded_drift (v : ℕ → ℝ) {C d : ℝ} {n J : ℕ} (hn : 0 < n)
    (hJ : 2 * C < J * d) (hb : ∀ k, |v k| ≤ C * n)
    (hd : ∀ k < J * n, v (k + 1) - v k - (v 1 - v 0) ≤ d) : v 0 - v 1 ≤ 2 * d := by
  by_contra! h
  have hu (k : ℕ) (hk : k ≤ J * n) : v k ≤ v 0 - k * d := by
    induction k with
    | zero => rw [Nat.cast_zero, zero_mul, sub_zero]
    | succ k ih =>
      rw [Nat.cast_succ, add_mul, one_mul]
      linarith [hd k hk, ih (Nat.le_of_succ_le hk)]
  have he := hu (J * n) le_rfl
  rw [Nat.cast_mul] at he
  linarith [mul_lt_mul_of_pos_right hJ (Nat.cast_pos.mpr hn), (abs_le.mp (hb 0)).2,
    (abs_le.mp (hb (J * n))).1]

variable {G : Type*} [Group G]

/-- A function with slow one-step decay keeps all short words in its support. -/
public theorem trap_words (Q K : Set G) (h1 : 1 ∈ K) (φ : G → ℝ) {d : ℝ} (hd : 0 ≤ d)
    (hstep : ∀ a ∈ K, ∀ q ∈ Q, φ a - φ (a * q) ≤ d) (hs : ∀ a ∉ K, φ a = 0)
    (N : ℕ) (hN : N * d < φ 1) : Q ^ N ⊆ K := by
  have h (n : ℕ) (hn : n ≤ N) : ∀ a ∈ Q ^ n, a ∈ K ∧ φ 1 - n * d ≤ φ a := by
    induction n with
    | zero =>
      rw [pow_zero, Nat.cast_zero, zero_mul, sub_zero]
      rintro _ (rfl : _ = 1)
      exact ⟨h1, le_rfl⟩
    | succ n ih =>
      rw [pow_succ]
      rintro _ ⟨a, ha, q, hq, rfl⟩
      obtain ⟨hak, hv⟩ := ih (Nat.le_of_succ_le hn) a ha
      have hu : φ 1 - (↑(n + 1) : ℝ) * d ≤ φ (a * q) := by
        rw [Nat.cast_succ, add_mul, one_mul]
        linarith [hstep a hak q hq]
      refine ⟨?_, hu⟩
      by_contra hne
      rw [hs _ hne] at hu
      linarith [mul_le_mul_of_nonneg_right (Nat.cast_le (α := ℝ) |>.mpr hn) hd]
  exact fun a ha ↦ (h N le_rfl a ha).1

variable [TopologicalSpace G] [IsTopologicalGroup G]

/-- Uniform continuity of right translation inside a compact rectangle. -/
public theorem uniform_translate (K L : Set G) (hk : IsCompact K) (hl : IsCompact L)
    (η : C(G, ℝ)) {ε : ℝ} (he : 0 < ε) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ K, ∀ q ∈ V, ∀ y ∈ L, |η (a * y) - η (a * q * y)| ≤ ε := by
  let U := {p : G × G × G |
    |η (p.2.1 * p.2.2) - η (p.2.1 * p.1 * p.2.2)| < ε}
  have ho : IsOpen U := isOpen_lt
    (((η.continuous.comp (continuous_snd.fst.mul continuous_snd.snd)).sub
      (η.continuous.comp ((continuous_snd.fst.mul continuous_fst).mul continuous_snd.snd))).abs)
    continuous_const
  have hp : ({1} : Set G) ×ˢ (K ×ˢ L) ⊆ U := by
    rintro ⟨q,a,y⟩ ⟨rfl : q = 1, _⟩
    change |η (a * y) - η (a * 1 * y)| < ε
    rwa [mul_one, sub_self, abs_zero]
  obtain ⟨V, W, hv, _, hv1, hw, h⟩ :=
    generalized_tube_lemma isCompact_singleton (hk.prod hl) ho hp
  exact ⟨V, hv.mem_nhds (hv1 rfl), fun a ha q hq y hy ↦
    le_of_lt (h (show (q, a, y) ∈ V ×ˢ W from ⟨hq, hw ⟨ha, hy⟩⟩))⟩

variable [LocallyCompactSpace G] [T2Space G]

/-- Quantitative finite trapping. If the n-fold products lie in B while each generator
stays inside V for Jn powers, all mn-fold products lie in a prescribed larger compact set. -/
public theorem finite_trapping_inside {B R K : Set G} (hB : IsCompact B) (hb : B ∈ 𝓝 (1 : G))
    (hR : IsOpen R) (hBR : B ⊆ R) (hK : IsCompact K) (h1 : 1 ∈ K)
    (hRK : R * (B * B)⁻¹ ⊆ K) (m : ℕ) :
    ∃ V ∈ 𝓝 (1 : G), ∃ J : ℕ, 0 < J ∧ ∀ Q : Set G, 1 ∈ Q →
      (∀ q ∈ Q, q⁻¹ ∈ Q) → ∀ n : ℕ, Q ^ n ⊆ B →
        (∀ q ∈ Q, ∀ j < J * n, q ^ j ∈ V) → Q ^ (m * n) ⊆ K := by
  let _ : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haar
  obtain ⟨η, he, hout, _, hη⟩ :=
    exists_continuous_one_zero_of_isCompact hB hR.isClosed_compl
      (disjoint_compl_right_iff_subset.mpr hBR)
  let D := B * B
  let L := B * D
  have hD : IsCompact D := hB.mul hB
  have hL : IsCompact L := hB.mul hD
  have h1B : (1 : G) ∈ B := mem_of_mem_nhds hb
  have hBD : B ⊆ D := subset_mul_right _ h1B
  have hDL : D ⊆ L := subset_mul_right _ h1B
  have hpos : 0 < μ.real (interior B) := ENNReal.toReal_pos
    (μ.measure_pos_of_mem_nhds (interior_mem_nhds.mpr hb)).ne'
    ((measure_mono interior_subset).trans_lt hB.measure_lt_top).ne
  obtain ⟨ε, hε, hbound⟩ : ∃ ε : ℝ, 0 < ε ∧ m * (2 * μ.real L) * ε < μ.real (interior B) := by
    have hnn : 0 ≤ (m : ℝ) * (2 * μ.real L) := by positivity
    refine ⟨_, div_pos hpos (add_pos_of_nonneg_of_pos hnn zero_lt_one), ?_⟩
    rw [← mul_div_assoc, div_lt_iff₀ (add_pos_of_nonneg_of_pos hnn zero_lt_one)]
    nlinarith
  obtain ⟨V, hv, hu⟩ := uniform_translate K L hK hL η hε
  have hLpos : 0 < μ.real L :=
    hpos.trans_le (measureReal_mono ((interior_subset.trans hBD).trans hDL) hL.measure_lt_top.ne)
  obtain ⟨J, hj⟩ := exists_nat_gt (2 * μ.real D / (μ.real L * ε))
  have hJ := (div_lt_iff₀ (mul_pos hLpos hε)).mp hj
  have hJpos : 0 < J := Nat.pos_of_ne_zero fun heq ↦ by
    rw [heq, Nat.cast_zero, zero_mul] at hJ
    linarith [show 0 ≤ μ.real D from measureReal_nonneg]
  refine ⟨V, hv, J, hJpos, fun Q hQ hsym n hn hsmall ↦ ?_⟩
  rcases Nat.eq_zero_or_pos n with rfl | hpn
  · rw [mul_zero, pow_zero]
    exact singleton_subset_iff.mpr h1
  obtain ⟨ψ, hm, hw, hp, hs, hd⟩ := exists_word_weight Q B hQ hsym hn
  obtain ⟨hbase, hub⟩ := average_bounds μ hD hBD hη he hm hw hs hp
  let φ := average μ η ψ
  refine trap_words Q K h1 φ (d := 2 * (μ.real L * ε)) (by positivity)
    ?_ ?_ (m * n) ?_
  · intro a ha q hq
    let v (j : ℕ) := φ (a * q ^ j)
    have hqB : q ∈ B := hn (subset_pow hQ hpn.ne' hq)
    have hvd (j) (hj : j < J * n) : v (j + 1) - v j - (v 1 - v 0) ≤ μ.real L * ε := by
      have hi := average_increment μ hD hL hDL (fun y hy ↦ mul_mem_mul hqB hy) hη
        hm hw hs (hd _ (hsym q hq)) (hu a ha _ (hsmall q hq j hj))
      unfold v
      rw [pow_one, pow_zero, mul_one, pow_succ, ← mul_assoc]
      exact abs_sub_le_iff.mp hi |>.2
    have h := bounded_drift v hpn hJ (fun j ↦ hub _) hvd
    unfold v at h
    rwa [pow_zero, pow_one, mul_one] at h
  · intro a ha
    have hz (y : G) : η (a * y) * ψ y = 0 := by
      by_cases hy : y ∈ D
      · apply mul_eq_zero.mpr
        left
        by_contra h
        apply ha
        have hr := mul_mem_mul (show a * y ∈ R from by
          by_contra hnot
          exact h (hout hnot))
          (inv_mem_inv.mpr hy)
        rw [mul_inv_cancel_right] at hr
        exact hRK hr
      rw [hs _ hy, mul_zero]
    simp only [φ, average, hz, integral_zero]
  · rw [Nat.cast_mul]
    apply lt_of_lt_of_le _ hbase
    convert mul_lt_mul_of_pos_right hbound (Nat.cast_pos.mpr hpn) using 1
    ring

/-- A generating set consisting of elements whose powers are sufficiently small takes
at least m times as long to escape K as to escape B. -/
public theorem finite_trapping (B : Set G) (hB : IsCompact B) (hb : B ∈ 𝓝 (1 : G)) :
    ∃ K : Set G, IsCompact K ∧ 1 ∈ K ∧ ∀ m : ℕ, ∃ V ∈ 𝓝 (1 : G),
      ∀ Q : Set G, 1 ∈ Q → (∀ q ∈ Q, q⁻¹ ∈ Q) → (∀ q ∈ Q, ∀ j : ℕ, q ^ j ∈ V) →
        ∀ n : ℕ, Q ^ n ⊆ B → Q ^ (m * n) ⊆ K := by
  obtain ⟨R, ho, hR, _, hr⟩ :=
    exists_open_between_and_isCompact_closure hB isOpen_univ (subset_univ B)
  let K := insert (1 : G) (closure R * (B * B)⁻¹)
  have hK : IsCompact K := (hr.mul (hB.mul hB).inv).insert 1
  have h1 : (1 : G) ∈ K := mem_insert _ _
  have hRK : R * (B * B)⁻¹ ⊆ K :=
    (mul_subset_mul_right subset_closure).trans (subset_insert _ _)
  refine ⟨K, hK, h1, fun m ↦ ?_⟩
  obtain ⟨V, hv, J, _, hs⟩ := finite_trapping_inside hB hb ho hR hK h1 hRK m
  exact ⟨V, hv, fun Q hQ hsym hsmall n hn ↦ hs Q hQ hsym n hn fun q hq j _ ↦ hsmall q hq j⟩

end TopologyByExample.LocalGroup
