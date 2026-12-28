/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AffineLetters
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.MeasureTheory.Measure.Regular

/-!
# Avoiding a null set by a coupling

A sequence of letters is changed into another one by assigning to each index `m` an earlier index
`ρ m` and multiplying the letter with index `ρ m` on the left by a fixed letter `q m`. For each null
set of sequences there are arbitrarily slow assignments and suitable letters `q m` such that none of
the changed sequences is in the null set. The letters `q m` are chosen at random.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter MeasureTheory
open scoped ENNReal Topology

namespace TopologyByExample.OpenProblems.Resolved.RandomTowers

/-- The points that have a neighbourhood in `O` given by the first `k` terms. -/
def core (O : Set (ℕ → ℕ × ℕ)) (k : ℕ) : Set (ℕ → ℕ × ℕ) := {x | ∀ y, (∀ m < k, x m = y m) → y ∈ O}

theorem core_subset (O : Set (ℕ → ℕ × ℕ)) (k : ℕ) : core O k ⊆ O := fun x hx ↦ hx x fun _ _ ↦ rfl

theorem core_congr {O : Set (ℕ → ℕ × ℕ)} {k : ℕ} {x y : ℕ → ℕ × ℕ} (h : ∀ m < k, x m = y m)
    (hx : x ∈ core O k) : y ∈ core O k := fun z hz ↦ hx z fun m hm ↦ (h m hm).trans (hz m hm)

theorem core_mono (O : Set (ℕ → ℕ × ℕ)) : Monotone (core O) := fun _ _ h _ hx y hy ↦
  hx y fun m hm ↦ hy m (hm.trans_le h)

theorem isOpen_core (O : Set (ℕ → ℕ × ℕ)) (k : ℕ) : IsOpen (core O k) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  filter_upwards [(PiNat.isOpen_cylinder (fun _ ↦ ℕ × ℕ) x k).mem_nhds
    (PiNat.self_mem_cylinder x k)] with y hy
  exact core_congr (fun m hm ↦ (PiNat.mem_cylinder_iff.mp hy m hm).symm) hx

theorem iUnion_core {O : Set (ℕ → ℕ × ℕ)} (hO : IsOpen O) : ⋃ k, core O k = O := by
  refine (iUnion_subset (core_subset O)).antisymm fun x hx ↦ ?_
  obtain ⟨_, ⟨z, k, rfl⟩, hxz, hzO⟩ := (PiNat.isTopologicalBasis_cylinders fun _ ↦ ℕ × ℕ)
    |>.mem_nhds_iff.mp (hO.mem_nhds hx)
  refine mem_iUnion.mpr ⟨k, fun y hy ↦ hzO (PiNat.mem_cylinder_iff.mpr fun m hm ↦ ?_)⟩
  rw [← hy m hm]
  exact PiNat.mem_cylinder_iff.mp hxz m hm

theorem tendsto_core {O : Set (ℕ → ℕ × ℕ)} (hO : IsOpen O) :
    Tendsto (fun k ↦ coin (O \ core O k)) atTop (𝓝 0) := by
  have h1 := tendsto_measure_iUnion_atTop (μ := coin) (core_mono O)
  rw [iUnion_core hO] at h1
  have h2 := ENNReal.Tendsto.sub (tendsto_const_nhds (x := coin O)) h1 (.inl (measure_ne_top _ _))
  rw [tsub_self] at h2
  refine h2.congr fun k ↦ (measure_sdiff (core_subset O k)
    (isOpen_core O k).measurableSet.nullMeasurableSet (measure_ne_top _ _)).symm

/-- Truncations of sequences of letters form a finite set. -/
theorem exists_truncations (n : ℕ) : ∃ U : Finset (ℕ → ℕ × ℕ), ∀ e : ℕ → ℕ × ℕ,
    (∀ l, e l ∈ letters l) → (fun l ↦ if l < n then e l else 0) ∈ U := by
  classical
  refine ⟨((Finset.range n).pi fun l ↦ letters l).image
    fun t l ↦ if h : l ∈ Finset.range n then t l h else 0, fun e he ↦ ?_⟩
  refine Finset.mem_image.mpr ⟨fun l _ ↦ e l, Finset.mem_pi.mpr fun l _ ↦ he l, ?_⟩
  funext l
  simp

/-- Each null set of sequences can be avoided by a coupling: there are arbitrarily sparse
thresholds, such that for each assignment `ρ` of earlier indices that respects them there are
letters `q m` as described. -/
theorem exists_avoiding {N : Set (ℕ → ℕ × ℕ)} (hN : coin N = 0) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ (∀ i, (i + 2) ^ 2 ≤ k i) ∧ ∀ ρ : ℕ → ℕ, (∀ m < k 0, ρ m = 0) →
      (∀ i, ∀ m < k (i + 1), ρ m < (i + 2) ^ 2) → ∃ q : ℕ → ℕ × ℕ,
        (∀ m, ∀ e ∈ letters (ρ m), comp (q m) e ∈ letters m) ∧
          ∀ e : ℕ → ℕ × ℕ, (∀ l, e l ∈ letters l) → (fun m ↦ comp (q m) (e (ρ m))) ∉ N := by
  classical
  have h4 : (4 : ℝ≥0∞)⁻¹ ≠ 0 := by simp
  obtain ⟨O, hNO, hO, hOm⟩ := N.exists_isOpen_lt_of_lt (4 : ℝ≥0∞)⁻¹ (hN ▸ pos_iff_ne_zero.mpr h4)
  obtain ⟨δ, hδ, hδs⟩ := ENNReal.exists_pos_sum_of_countable h4 ℕ
  choose U hU using fun i : ℕ ↦ exists_truncations ((i + 2) ^ 2)
  let X (i m : ℕ) : Set (ℕ → ℕ × ℕ) :=
    {w | w m ∈ letters m ∧ ∃ s ∈ letters ((i + 2) ^ 2), comp (w m) s ∉ letters m}
  obtain ⟨k, hk, hkP⟩ := extraction_forall_of_eventually (P := fun i k ↦ (i + 2) ^ 2 ≤ k ∧
      (U i).card * coin (O \ core O k) ≤ δ i ∧ ∑' m, coin (X i (m + k)) ≤ δ i) fun i ↦ by
    have hpos : (0 : ℝ≥0∞) < δ i := by exact_mod_cast hδ i
    refine (eventually_ge_atTop _).and (.and ?_ ?_)
    · have h1 := ENNReal.Tendsto.const_mul (a := ((U i).card : ℝ≥0∞)) (tendsto_core hO)
        (.inr (ENNReal.natCast_ne_top _))
      rw [mul_zero] at h1
      exact h1.eventually_le_const hpos
    · exact (ENNReal.tendsto_sum_nat_add _ (exit_summable _)).eventually_le_const hpos
  refine ⟨k, hk, fun i ↦ (hkP i).1, fun ρ hρ0 hρ ↦ ?_⟩
  let V (i : ℕ) (t : ℕ → ℕ × ℕ) : Set (ℕ → ℕ × ℕ) :=
    {w | (∀ m < k (i + 1), w m ∈ letters m ∧ comp (w m) (t (ρ m)) ∈ letters m) ∧
      (fun m ↦ comp (w m) (t (ρ m))) ∈ core O (k (i + 1)) \ core O (k i)}
  have hV (i t) : coin (V i t) ≤ coin (O \ core O (k i)) := by
    refine (coin_shift_le (k (i + 1)) (fun m ↦ t (ρ m)) fun x y hxy hx ↦ ?_).trans
      (measure_mono (sdiff_subset_sdiff_left (core_subset O _)))
    exact ⟨core_congr hxy hx.1, fun h ↦ hx.2 (core_congr (fun m hm ↦
      (hxy m (hm.trans (hk (Nat.lt_succ_self i)))).symm) h)⟩
  let B : Set (ℕ → ℕ × ℕ) := {w | ¬∀ m, w m ∈ letters m} ∪ (O ∪ ((⋃ i, ⋃ m, X i (m + k i)) ∪
    ⋃ i, ⋃ t ∈ U i, V i t))
  have hB : coin B < 1 := by
    have h1 : coin (⋃ i, ⋃ m, X i (m + k i)) ≤ ∑' i, (δ i : ℝ≥0∞) :=
      (measure_iUnion_le _).trans (tsum_le_tsum fun i ↦
        (measure_iUnion_le _).trans (hkP i).2.2)
    have h2 : coin (⋃ i, ⋃ t ∈ U i, V i t) ≤ ∑' i, (δ i : ℝ≥0∞) := by
      refine (measure_iUnion_le _).trans (tsum_le_tsum fun i ↦
        (measure_biUnion_finset_le _ _).trans ((Finset.sum_le_card_nsmul _ _ _
          fun t _ ↦ hV i t).trans ?_))
      rw [nsmul_eq_mul]
      exact (hkP i).2.1
    calc coin B ≤ 0 + (4⁻¹ + (4⁻¹ + 4⁻¹)) := by
          refine (measure_union_le _ _).trans (add_le_add (ae_iff.mp ae_mem_letters).le
            ((measure_union_le _ _).trans (add_le_add hOm.le ((measure_union_le _ _).trans
              (add_le_add (h1.trans hδs.le) (h2.trans hδs.le))))))
      _ < 1 := by
        rw [zero_add, ← ENNReal.toReal_lt_toReal (by simp) (by simp),
          ENNReal.toReal_add (by simp) (by simp), ENNReal.toReal_add (by simp) (by simp)]
        norm_num
  obtain ⟨q, hq⟩ : ∃ q, q ∉ B := by
    by_contra! h
    rw [eq_univ_of_forall h, measure_univ] at hB
    exact lt_irrefl _ hB
  simp only [B, mem_union, not_or, mem_ofPred_eq, not_not, mem_iUnion, not_exists] at hq
  obtain ⟨hq1, hqO, hqX, hqV⟩ := hq
  have hvalid (m) (e) (he : e ∈ letters (ρ m)) : comp (q m) e ∈ letters m := by
    rcases lt_or_ge m (k 0) with hm | hm
    · rw [hρ0 m hm, mem_letters_zero] at he
      rw [he, comp_zero]
      exact hq1 m
    · obtain ⟨i, hi, hi'⟩ : ∃ i, k i ≤ m ∧ m < k (i + 1) := by
        have hex : ∃ i, m < k i := ⟨m + 1, (Nat.lt_succ_self m).trans_le (hk.le_apply)⟩
        obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero (n := Nat.find hex)
          fun h ↦ (h ▸ Nat.find_spec hex).not_ge hm
        have h1 := Nat.find_spec hex
        rw [hi] at h1
        exact ⟨i, not_lt.mp (Nat.find_min hex (hi ▸ Nat.lt_succ_self i)), h1⟩
      by_contra h
      refine hqX i (m - k i) ?_
      rw [Nat.sub_add_cancel hi]
      exact ⟨hq1 m, e, letters_mono (hρ i m hi').le he, h⟩
  refine ⟨q, hvalid, fun e he hzN ↦ ?_⟩
  set z : ℕ → ℕ × ℕ := fun m ↦ comp (q m) (e (ρ m))
  have hex : ∃ i, z ∈ core O (k i) := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp ((iUnion_core hO).symm ▸ hNO hzN)
    exact ⟨j, core_mono O hk.le_apply hj⟩
  rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | h0
  · refine hqO (core_subset O (k 0) (core_congr (fun m hm ↦ ?_) (h0 ▸ Nat.find_spec hex)))
    have := mem_letters_zero.mp (he 0)
    simp only [z, hρ0 m hm, this, comp_zero]
  · obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero h0.ne'
    have hz1 := Nat.find_spec hex
    rw [hi] at hz1
    have hz2 : z ∉ core O (k i) := Nat.find_min hex (hi ▸ Nat.lt_succ_self i)
    have ht (m) (hm : m < k (i + 1)) :
        (fun l ↦ if l < (i + 2) ^ 2 then e l else 0) (ρ m) = e (ρ m) := ite_eq_left (hρ i m hm)
    refine hqV i _ (hU i e he) ⟨fun m hm ↦ ⟨hq1 m, ?_⟩, ?_, fun h ↦ hz2 ?_⟩
    · rw [ht m hm]
      exact hvalid m _ (he _)
    · exact core_congr (fun m hm ↦ by rw [ht m hm]) hz1
    · exact core_congr (fun m hm ↦ by rw [ht m (hm.trans (hk (Nat.lt_succ_self i)))]) h

end TopologyByExample.OpenProblems.Resolved.RandomTowers
