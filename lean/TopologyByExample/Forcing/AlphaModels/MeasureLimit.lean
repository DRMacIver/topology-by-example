/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Weight
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Sequences

/-!
# Limits of finite measures over sets of strings of infinite weight

A code is a finite list of natural numbers with a denominator, and it describes a measure of total
mass at most one on the natural numbers. `net f a` is half the difference between the measure of `a`
and the measure of its complement.

Suppose that a code `g s` is given for each string `s` in a set `P` of infinite weight. Then
(`exists_limit`) there is one code `f` such that for each `W` there are finitely many strings in `P`
of length at least `W` and a code `E` of a measure on the numbers above `W`, and for each set `a`
these strings, up to a set of small weight, include one with
`net (g s) a ≥ net f a + net E a - 1 / (2 * K)`. Here `f` approximates a limit of weighted averages
of the measures.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.SummableLaver

open PartitionTight RandomGuess Filter Topology Finset
open scoped ENNReal

/-- One half on the set `a`, minus one half on its complement. -/
@[expose] def side (a : Set ℕ) (i : ℕ) : ℝ := by classical exact if i ∈ a then 1 / 2 else -(1 / 2)

/-- A list of numbers and a denominator describe a finite measure. -/
abbrev Code : Type := List ℕ × ℕ

/-- The code describes a measure of mass at most one on the numbers from `m` on. -/
@[expose] def IsCode (m : ℕ) (f : Code) : Prop :=
  0 < f.2 ∧ f.1.length ≤ f.2 ∧ ∀ i ∈ f.1, m ≤ i

/-- Half the difference of the measures of `a` and its complement. -/
@[expose] def net (f : Code) (a : Set ℕ) : ℝ := (f.1.map (side a)).sum / f.2

variable {a : Set ℕ} {m W K : ℕ} {f : Code}

theorem abs_side (a : Set ℕ) (i : ℕ) : |side a i| = 1 / 2 := by
  unfold side
  split_ifs <;> norm_num [abs_of_pos]

theorem side_compl (a : Set ℕ) (i : ℕ) : side aᶜ i = -side a i := by
  by_cases h : i ∈ a <;> simp [side, h]

theorem net_compl (f : Code) (a : Set ℕ) : net f aᶜ = -net f a := by
  have (ℓ : List ℕ) : (ℓ.map (side aᶜ)).sum = -(ℓ.map (side a)).sum := by
    induction ℓ with
    | nil => simp
    | cons i ℓ ih => simp only [List.map_cons, List.sum_cons, ih, side_compl]; ring
  rw [net, this, net, neg_div]

theorem IsCode.mono {n : ℕ} (h : IsCode n f) (hm : m ≤ n) : IsCode m f :=
  ⟨h.1, h.2.1, fun i hi ↦ hm.trans (h.2.2 i hi)⟩

private theorem mass (f : Code) (a : Set ℕ) {R : Finset ℕ} (hR : ∀ i ∈ f.1, i ∈ R) :
    net f a = ∑ j ∈ R, (f.1.count j / f.2 : ℝ) * side a j := by
  rw [net, Finset.sum_list_map_count, Finset.sum_div]
  refine Finset.sum_subset_zero_on_sdiff (fun i hi ↦ hR i (List.mem_toFinset.mp hi)) ?_ ?_
  · intro i hi
    have : f.1.count i = 0 :=
      List.count_eq_zero.mpr fun h ↦ (mem_sdiff.mp hi).2 (List.mem_toFinset.mpr h)
    simp [this]
  · intro i _
    simp only [nsmul_eq_mul]
    ring

private theorem mass_le (h : IsCode m f) (R : Finset ℕ) :
    ∑ j ∈ R, (f.1.count j / f.2 : ℝ) ≤ 1 := by
  rw [← Finset.sum_div, div_le_one (by exact_mod_cast h.1)]
  have h1 : ∑ j ∈ R, f.1.count j ≤ f.1.length := by
    calc ∑ j ∈ R, f.1.count j ≤ ∑ j ∈ R ∪ f.1.toFinset, f.1.count j :=
          Finset.sum_le_sum_of_subset subset_union_left
      _ = ∑ j ∈ f.1.toFinset, f.1.count j := by
          refine (Finset.sum_subset subset_union_right fun i _ hi ↦ ?_).symm
          exact List.count_eq_zero.mpr fun h ↦ hi (List.mem_toFinset.mpr h)
      _ = f.1.length := List.sum_toFinset_count_eq_length _
  exact_mod_cast h1.trans h.2.1

theorem abs_net_le (h : IsCode m f) (a : Set ℕ) : |net f a| ≤ 1 / 2 := by
  rw [mass f a fun i hi ↦ List.mem_toFinset.mpr hi]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simp only [abs_mul, abs_side]
  rw [← Finset.sum_mul]
  have : ∀ j ∈ f.1.toFinset, |(f.1.count j / f.2 : ℝ)| = f.1.count j / f.2 := fun j _ ↦
    abs_of_nonneg (by positivity)
  rw [Finset.sum_congr rfl this]
  linarith [mass_le h f.1.toFinset]

/-- Each finitely supported measure of mass at most one is close to a measure with a code. -/
private theorem exists_code {r : ℕ → ℝ} {J : Finset ℕ} (h0 : ∀ j ∈ J, 0 ≤ r j)
    (h1 : ∑ j ∈ J, r j ≤ 1) (hm : ∀ j ∈ J, m ≤ j) {ε : ℝ} (hε : 0 < ε) :
    ∃ f : Code, IsCode m f ∧ ∀ a, |net f a - ∑ j ∈ J, r j * side a j| ≤ ε := by
  obtain ⟨q, hq⟩ := exists_nat_gt (max 1 (#J / ε))
  have hq1 : (1 : ℝ) < q := (le_max_left _ _).trans_lt hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hq2 : #J / (q : ℝ) ≤ ε := by
    have := (le_max_right _ _).trans_lt hq
    rw [div_lt_iff₀ hε] at this
    rw [div_le_iff₀ hq0]
    linarith
  let c : ℕ → ℕ := fun j ↦ ⌊(q : ℝ) * r j⌋₊
  let ℓ : List ℕ := J.toList.flatMap fun j ↦ List.replicate (c j) j
  have hs (F : ℕ → ℝ) : (ℓ.map F).sum = ∑ j ∈ J, (c j : ℝ) * F j := by
    rw [← Finset.sum_map_toList]
    simp only [ℓ]
    induction J.toList with
    | nil => simp
    | cons j L ih => simp [ih]
  have hc (j) (hj : j ∈ J) : (c j : ℝ) ≤ q * r j :=
    Nat.floor_le (mul_nonneg hq0.le (h0 j hj))
  have hl : (ℓ.length : ℝ) ≤ q := by
    have := hs fun _ ↦ 1
    simp only [List.map_const', List.sum_replicate, nsmul_eq_mul, mul_one] at this
    rw [this]
    refine (Finset.sum_le_sum hc).trans ?_
    rw [← Finset.mul_sum]
    nlinarith
  refine ⟨(ℓ, q), ⟨by exact_mod_cast hq0, by exact_mod_cast hl, fun i hi ↦ ?_⟩, fun a ↦ ?_⟩
  · obtain ⟨j, hj, hi⟩ := List.mem_flatMap.mp hi
    rw [List.eq_of_mem_replicate hi]
    exact hm j (mem_toList.mp hj)
  · refine le_trans ?_ hq2
    rw [net, hs, Finset.sum_div, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    rw [Finset.card_eq_sum_ones, Nat.cast_sum, Finset.sum_div]
    refine Finset.sum_le_sum fun j hj ↦ ?_
    have e : (c j : ℝ) * side a j / q - r j * side a j = (c j - q * r j) / q * side a j := by
      field_simp
    have h3 : |(c j : ℝ) - q * r j| ≤ 1 := by
      rw [abs_le]
      have := Nat.lt_floor_add_one ((q : ℝ) * r j)
      exact ⟨by simp only [c]; linarith, by linarith [hc j hj]⟩
    rw [e, abs_mul, abs_side, abs_div, abs_of_pos hq0, Nat.cast_one]
    have : |(c j : ℝ) - q * r j| / q ≤ 1 / q := by gcongr
    have : (0 : ℝ) ≤ |(c j : ℝ) - q * r j| / q := by positivity
    linarith

private theorem exists_finset {P : Set Str} (hP : weight P = ∞) (n : ℕ) :
    ∃ C : Finset Str, (∀ s ∈ C, s ∈ P ∧ n ≤ s.length) ∧
      1 ≤ ∑ s ∈ C, (2⁻¹ : ℝ) ^ s.length := by
  classical
  have h : weight (tail P n) = ∞ := by
    by_contra h
    exact weight_ne_top_of_tail h hP
  unfold weight at h
  rw [tsum_eq_iSup_sum] at h
  obtain ⟨F, hF⟩ := lt_iSup_iff.mp (h ▸ ENNReal.one_lt_top)
  refine ⟨F.filter (· ∈ tail P n), fun s hs ↦ (mem_filter.mp hs).2, ?_⟩
  have e : ∑ s ∈ F, (tail P n).indicator (fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length) s =
      ENNReal.ofReal (∑ s ∈ F with s ∈ tail P n, (2⁻¹ : ℝ) ^ s.length) := by
    rw [ENNReal.ofReal_sum_of_nonneg fun _ _ ↦ by positivity, Finset.sum_filter]
    refine Finset.sum_congr rfl fun s _ ↦ ?_
    rw [Set.indicator_apply]
    split_ifs
    · rw [ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos (by norm_num)]
      norm_num
    · rfl
  rw [e] at hF
  exact (ENNReal.one_lt_ofReal.mp hF).le

private theorem sum_weight_le {d : Set Str} {x : ℝ} (hx : 0 ≤ x) (hd : weight d ≤ .ofReal x)
    {C : Finset Str} (hC : ∀ s ∈ C, s ∈ d) : ∑ s ∈ C, (2⁻¹ : ℝ) ^ s.length ≤ x := by
  rw [← ENNReal.ofReal_le_ofReal_iff hx]
  refine le_trans ?_ hd
  rw [ENNReal.ofReal_sum_of_nonneg fun _ _ ↦ by positivity]
  refine le_trans (Finset.sum_le_sum fun s hs ↦ ?_) (sum_le_tsum C)
  rw [Set.indicator_of_mem (hC s hs), ENNReal.ofReal_pow (by norm_num),
    ENNReal.ofReal_inv_of_pos (by norm_num)]
  norm_num

/-- A sequence of nonnegative functions with sums at most one has a pointwise limit along a
subsequence. -/
private theorem exists_subseq {μ : ℕ → ℕ → ℝ} (h0 : ∀ n j, 0 ≤ μ n j)
    (h1 : ∀ n (R : Finset ℕ), ∑ j ∈ R, μ n j ≤ 1) :
    ∃ (G : ℕ → ℝ) (φ : ℕ → ℕ), StrictMono φ ∧ (∀ j, Tendsto (fun n ↦ μ (φ n) j) atTop (𝓝 (G j))) ∧
      (∀ j, 0 ≤ G j) ∧ ∀ R : Finset ℕ, ∑ j ∈ R, G j ≤ 1 := by
  have hK : IsCompact (Set.univ.pi fun _ : ℕ ↦ Set.Icc (0 : ℝ) 1) :=
    isCompact_univ_pi fun _ ↦ isCompact_Icc
  have hμ (n : ℕ) : μ n ∈ Set.univ.pi fun _ : ℕ ↦ Set.Icc (0 : ℝ) 1 := fun j _ ↦
    ⟨h0 n j, by simpa using h1 n {j}⟩
  obtain ⟨G, hG, φ, hφ, hl⟩ := IsCompact.tendsto_subseq hK hμ
  have hl' (j : ℕ) : Tendsto (fun n ↦ μ (φ n) j) atTop (𝓝 (G j)) := tendsto_pi_nhds.mp hl j
  exact ⟨G, φ, hφ, hl', fun j ↦ (hG j trivial).1, fun R ↦
    le_of_tendsto' (tendsto_finsetSum R fun j _ ↦ hl' j) fun n ↦ h1 _ R⟩

/-- A nonnegative function with bounded sums has small tails. -/
private theorem exists_small_tail {G : ℕ → ℝ} (h1 : ∀ R : Finset ℕ, ∑ j ∈ R, G j ≤ 1)
    {δ : ℝ} (hδ : 0 < δ) : ∃ J, ∀ V, ∑ j ∈ Ico J V, G j ≤ δ := by
  have hb : BddAbove (Set.range fun n ↦ ∑ j ∈ range n, G j) := ⟨1, by
    rintro _ ⟨n, rfl⟩
    exact h1 _⟩
  obtain ⟨J, hJ⟩ := exists_lt_of_lt_ciSup (sub_lt_self (⨆ n, ∑ j ∈ range n, G j) hδ)
  refine ⟨J, fun V ↦ ?_⟩
  rcases le_total V J with h | h
  · simp [Ico_eq_empty_of_le h, hδ.le]
  · rw [Finset.sum_Ico_eq_sub _ h]
    linarith [le_ciSup hb V]

/-- Codes given at the strings of a set of infinite weight have a limit. -/
theorem exists_limit {P : Set Str} (hP : weight P = ∞) {g : Str → Code}
    (hg : ∀ s ∈ P, IsCode m (g s)) (hK : 0 < K) :
    ∃ f, IsCode m f ∧ ∀ W, ∃ (c : Finset Str) (E : Code), IsCode W E ∧
      (∀ s ∈ c, s ∈ P ∧ W ≤ s.length) ∧
      ∀ (a : Set ℕ) (d : Set Str), weight d ≤ .ofReal (1 / (16 * K)) →
        ∃ s ∈ c, s ∉ d ∧ net f a + net E a - 1 / (2 * K) ≤ net (g s) a := by
  classical
  choose C hC hw using exists_finset hP
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  set δ : ℝ := 1 / (16 * K) with hδ
  have hδ0 : 0 < δ := by positivity
  let w : Str → ℝ := fun s ↦ (2⁻¹ : ℝ) ^ s.length
  have hw0 (s : Str) : 0 < w s := by positivity
  let A : ℕ → ℝ := fun n ↦ ∑ s ∈ C n, w s
  have hA (n : ℕ) : 0 < A n := one_pos.trans_le (hw n)
  let ν : Str → ℕ → ℝ := fun s j ↦ (g s).1.count j / (g s).2
  let μ : ℕ → ℕ → ℝ := fun n j ↦ (∑ s ∈ C n, w s * ν s j) / A n
  have hν (s : Str) (j : ℕ) : 0 ≤ ν s j := by positivity
  have hμ0 (n j : ℕ) : 0 ≤ μ n j :=
    div_nonneg (Finset.sum_nonneg fun s _ ↦ mul_nonneg (hw0 s).le (hν s j)) (hA n).le
  have hμ1 (n : ℕ) (R : Finset ℕ) : ∑ j ∈ R, μ n j ≤ 1 := by
    simp only [μ]
    rw [← Finset.sum_div, div_le_one (hA n), Finset.sum_comm]
    refine Finset.sum_le_sum fun s hs ↦ ?_
    rw [← Finset.mul_sum]
    exact mul_le_of_le_one_right (hw0 s).le (mass_le (hg s (hC n s hs).1) R)
  have hμm (n j : ℕ) (hj : j < m) : μ n j = 0 := by
    have : ∑ s ∈ C n, w s * ν s j = 0 := Finset.sum_eq_zero fun s hs ↦ by
      have : (g s).1.count j = 0 := List.count_eq_zero.mpr fun h ↦
        absurd ((hg s (hC n s hs).1).2.2 j h) (by omega)
      simp [ν, this]
    simp [μ, this]
  obtain ⟨G, φ, hφ, hl, hG0, hG1⟩ := exists_subseq hμ0 hμ1
  have hGm (j : ℕ) (hj : j < m) : G j = 0 :=
    tendsto_nhds_unique (hl j) (by simp [hμm _ j hj])
  obtain ⟨J, hJ⟩ := exists_small_tail hG1 hδ0
  obtain ⟨f, hf, hfa⟩ := exists_code (m := m) (J := (range J).filter (m ≤ ·))
    (fun j _ ↦ hG0 j) (hG1 _) (fun j hj ↦ (mem_filter.mp hj).2) hδ0
  refine ⟨f, hf, fun W ↦ ?_⟩
  set V := max W J
  -- a late stage at which the average is close to the limit below `V`
  have hcl : Tendsto (fun n ↦ ∑ j ∈ range V, |μ (φ n) j - G j|) atTop (𝓝 0) := by
    have := tendsto_finsetSum (range V) fun j _ ↦ ((hl j).sub_const (G j)).abs
    simpa using this
  obtain ⟨N, hNW, hN⟩ := ((eventually_ge_atTop W).and (hcl.eventually_lt_const hδ0)).exists
  set n := φ N
  have hnW : W ≤ n := hNW.trans (hφ.id_le N)
  let R : Finset ℕ := range V ∪ (C n).biUnion fun s ↦ (g s).1.toFinset
  obtain ⟨E, hE, hEa⟩ := exists_code (m := W) (J := R.filter (V ≤ ·)) (r := μ n)
    (fun j _ ↦ hμ0 n j) (hμ1 n _)
    (fun j hj ↦ (le_max_left W J).trans (mem_filter.mp hj).2) hδ0
  refine ⟨C n, E, hE, fun s hs ↦ ⟨(hC n s hs).1, hnW.trans (hC n s hs).2⟩, fun a d hd ↦ ?_⟩
  -- the weighted average of the values
  have h1 : ∑ s ∈ C n, w s * net (g s) a = A n * ∑ j ∈ R, μ n j * side a j := by
    have (s) (hs : s ∈ C n) : w s * net (g s) a = ∑ j ∈ R, w s * ν s j * side a j := by
      rw [mass (g s) a (R := R) fun i hi ↦ mem_union_right _ (mem_biUnion.mpr
        ⟨s, hs, List.mem_toFinset.mpr hi⟩), Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ ↦ by simp only [ν]; ring
    rw [Finset.sum_congr rfl this, Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [← Finset.sum_mul]
    simp only [μ]
    have := (hA n).ne'
    field_simp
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
  by_contra! hcon
  set T := net f a + net E a - 1 / (2 * K) with hT
  have hKδ : 1 / (2 * (K : ℝ)) = 8 * δ := by
    rw [hδ]
    field_simp
    norm_num
  have hδ1 : δ ≤ 1 / 16 := by
    rw [hδ]
    have : (1 : ℝ) ≤ K := by exact_mod_cast hK
    gcongr
    linarith
  have hT2 : -(3 / 2) ≤ T := by
    have := abs_le.mp (abs_net_le hf a)
    have := abs_le.mp (abs_net_le hE a)
    rw [hT, hKδ]
    linarith
  have h7 : ∑ s ∈ C n, w s * net (g s) a ≤
      ∑ s ∈ C n, (w s * T + if s ∈ d then 2 * w s else 0) := by
    refine Finset.sum_le_sum fun s hs ↦ ?_
    have hs0 := hw0 s
    split_ifs with hsd
    · have := (abs_le.mp (abs_net_le (hg s (hC n s hs).1) a)).2
      nlinarith
    · have := (hcon s hs hsd).le
      nlinarith
  rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_filter, ← Finset.mul_sum, h1] at h7
  have h8 : ∑ s ∈ C n with s ∈ d, w s ≤ δ :=
    sum_weight_le hδ0.le hd fun s hs ↦ (mem_filter.mp hs).2
  have h9 : A n * (∑ j ∈ R, μ n j * side a j - T) ≤ 2 * δ := by
    have : ∑ s ∈ C n, w s = A n := rfl
    rw [this] at h7
    linarith
  have h10 : 4 * δ ≤ ∑ j ∈ R, μ n j * side a j - T := by
    rw [abs_le] at h3 h4 h5 h6
    rw [h2, hT, hKδ]
    linarith
  have h11 : (1 : ℝ) ≤ A n := hw n
  nlinarith

end TopologyByExample.Forcing.SummableLaver
