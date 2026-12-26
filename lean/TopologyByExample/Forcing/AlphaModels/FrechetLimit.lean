/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.FairStep
import TopologyByExample.Forcing.AlphaModels.MeasureLimit

/-!
# Limits of finite measures along an infinite set of indices

Let `g i`, for `i` in an infinite set `D`, be finitely supported measures of mass at most one on the
numbers from `m` on. A subsequence converges pointwise, and the limit is close to a finitely
supported measure `f`. Then for each `W` some `g i` with `i ∈ D` and `W ≤ i` is close to `f + E`,
where the measure `E` is supported on the numbers from `W` on (`exists_limit_of_infinite`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open PartitionTight RandomGuess Encodable Filter Topology Finset

/-- The inequality `Lin` holds for all sets if it holds for all finite sets. -/
theorem forall_lin_iff {f E g : Code} {k : ℕ} :
    (∀ a : Set ℕ, Lin f E g k a) ↔ ∀ a : List ℕ, Lin f E g k {i | i ∈ a} := by
  classical
  refine ⟨fun h a ↦ h _, fun h a ↦
    (h ((f.1 ++ E.1 ++ g.1).filter fun i ↦ i ∈ a)).congr ?_ ?_ ?_⟩ <;>
  · intro i hi
    simp only [Set.mem_ofPred_eq, List.mem_filter, decide_eq_true_eq, List.mem_append, hi,
      true_or, or_true, true_and]

/-- The inequality for all sets is an arithmetical relation between the codes. -/
theorem ar_forall_lin {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : (Code × Code × Code) × ℕ ↦
      ∀ a : Set ℕ, Lin p.1.1 p.1.2.1 p.1.2.2 p.2 a := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : (Code × Code × Code) × ℕ × List ℕ → Prop, Ar 𝒩 Q ∧
      ∀ f E g k a, Lin f E g k {i | i ∈ a} ↔ Q ((f, E, g), k, a) :=
    ⟨_, Ar.prim h𝒩 primrec_lin, fun _ _ _ _ _ ↦ Iff.rfl⟩
  simp only [forall_lin_iff, h]
  arith h𝒩 [hQ]

/-- Measures given at the members of an infinite set have a limit. -/
theorem exists_limit_of_infinite {D : Set ℕ} (hD : D.Infinite) {g : ℕ → Code} {m K : ℕ}
    (hg : ∀ i ∈ D, IsCode m (g i)) (hK : 0 < K) :
    ∃ f, IsCode m f ∧ ∀ W, ∃ i ∈ D, W ≤ i ∧ ∃ E, IsCode W E ∧ ∀ a, Lin f E (g i) (2 * K) a := by
  classical
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  set δ : ℝ := 1 / (8 * K) with hδ
  have hδ0 : 0 < δ := by positivity
  choose e heD he using fun n : ℕ ↦ hD.exists_gt n
  let μ : ℕ → ℕ → ℝ := fun n j ↦ (g (e n)).1.count j / (g (e n)).2
  have hμ0 (n j : ℕ) : 0 ≤ μ n j := by positivity
  have hμ1 (n : ℕ) (R : Finset ℕ) : ∑ j ∈ R, μ n j ≤ 1 := mass_le (hg _ (heD n)) R
  have hμm (n j : ℕ) (hj : j < m) : μ n j = 0 := by
    have : (g (e n)).1.count j = 0 := List.count_eq_zero.mpr fun h ↦
      absurd ((hg _ (heD n)).2.2 j h) (by omega)
    simp [μ, this]
  obtain ⟨G, φ, hφ, hl, hG0, hG1⟩ := exists_subseq hμ0 hμ1
  have hGm (j : ℕ) (hj : j < m) : G j = 0 :=
    tendsto_nhds_unique (hl j) (by simp [hμm _ j hj])
  obtain ⟨J, hJ⟩ := exists_small_tail hG1 hδ0
  obtain ⟨f, hf, hfa⟩ := exists_code_near (m := m) (J := (range J).filter (m ≤ ·))
    (fun j _ ↦ hG0 j) (hG1 _) (fun j hj ↦ (mem_filter.mp hj).2) hδ0
  refine ⟨f, hf, fun W ↦ ?_⟩
  set V := max W J
  have hcl : Tendsto (fun n ↦ ∑ j ∈ range V, |μ (φ n) j - G j|) atTop (𝓝 0) := by
    have := tendsto_finsetSum (range V) fun j _ ↦ ((hl j).sub_const (G j)).abs
    simpa using this
  obtain ⟨N, hNW, hN⟩ := ((eventually_ge_atTop W).and (hcl.eventually_lt_const hδ0)).exists
  set n := φ N
  have hnW : W ≤ n := hNW.trans (hφ.id_le N)
  let R : Finset ℕ := range V ∪ (g (e n)).1.toFinset
  obtain ⟨E, hE, hEa⟩ := exists_code_near (m := W) (J := R.filter (V ≤ ·)) (r := μ n)
    (fun j _ ↦ hμ0 n j) (hμ1 n _)
    (fun j hj ↦ (le_max_left W J).trans (mem_filter.mp hj).2) hδ0
  refine ⟨e n, heD n, hnW.trans (he n).le, E, hE, fun a ↦
    ⟨hf.1, hE.1, (hg _ (heD n)).1, by omega, ?_⟩⟩
  have h1 : net (g (e n)) a = ∑ j ∈ R, μ n j * side a j :=
    mass _ a fun i hi ↦ mem_union_right _ (List.mem_toFinset.mpr hi)
  have h2 : ∑ j ∈ R, μ n j * side a j =
      ∑ j ∈ range V, μ n j * side a j + ∑ j ∈ R with V ≤ j, μ n j * side a j := by
    rw [← Finset.sum_filter_add_sum_filter_not R (· < V)]
    congr 1
    · refine Finset.sum_congr ?_ fun _ _ ↦ rfl
      ext j
      simp only [R, mem_filter, mem_union, mem_range]
      tauto
    · simp only [not_lt]
  have habs (F : ℕ → ℝ) (S : Finset ℕ) :
      |∑ j ∈ S, F j * side a j| ≤ ∑ j ∈ S, |F j| := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ ↦ ?_)
    rw [abs_mul, abs_side]
    linarith [abs_nonneg (F j)]
  have h3 : |∑ j ∈ range V, μ n j * side a j - ∑ j ∈ range V, G j * side a j| ≤ δ := by
    rw [← Finset.sum_sub_distrib]
    simp only [← sub_mul]
    exact (habs _ _).trans hN.le
  have h4 : |∑ j ∈ range V, G j * side a j -
      ∑ j ∈ range J with m ≤ j, G j * side a j| ≤ δ := by
    have e : ∑ j ∈ range J with m ≤ j, G j * side a j = ∑ j ∈ range J, G j * side a j := by
      refine Finset.sum_subset (filter_subset _ _) fun j hj hj' ↦ ?_
      have : j < m := by simpa [mem_range.mp hj] using hj'
      rw [hGm j this, zero_mul]
    rw [e, ← Finset.sum_Ico_eq_sub _ (le_max_right W J)]
    refine (habs _ _).trans ?_
    rw [Finset.sum_congr rfl fun j _ ↦ abs_of_nonneg (hG0 j)]
    exact hJ V
  have h5 := hfa a
  have h6 := hEa a
  have hKδ : 1 / ((2 * K : ℕ) : ℝ) = 4 * δ := by
    rw [hδ]
    push_cast
    field_simp
    norm_num
  rw [abs_le] at h3 h4 h5 h6
  rw [h1, h2, hKδ]
  linarith

end TopologyByExample.Forcing.SummableLaver
