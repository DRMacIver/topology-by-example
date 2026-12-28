/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Forcing.SplittingTrees.Split

/-!
# Nearly fair masses on the tree of finite binary sequences

A mass gives a nonnegative number to each finite binary sequence, which is the sum of the numbers of
the two sequences one step longer. So it is a finite measure on the Cantor space. The mass is nearly
fair if the sum over the sequences `s` of length `k` of the difference between the masses of the two
successors of `s` converges to zero as `k` grows.

We show that a mass bounded by a multiple of a nearly fair mass is nearly fair. The proof uses
finite sums only: for masses `n ≤ C * m`, the sums of `n s ^ 2 / m s` over the levels increase and
are bounded, and their increments bound the additional unfairness of `n`.

* `sumAt`: the sum over the extensions of a sequence by a given number of digits.
* `IsMass`, `gap`, `NearlyFair`: the masses.
* `NearlyFair.of_le`: a mass bounded by a multiple of a nearly fair mass is nearly fair.
* `NearlyFair.exists_small`: the nodes of a high level have small mass.
* `NearlyFair.isSplitting`: the sequences of positive mass form a splitting tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology

namespace TopologyByExample.MeasuredTrees

/-- The sum of `f` over the extensions of `s` by `k` digits. -/
@[expose] def sumAt (f : List Bool → ℝ) : List Bool → ℕ → ℝ
  | s, 0 => f s
  | s, k + 1 => sumAt f (s ++ [false]) k + sumAt f (s ++ [true]) k

variable {f g : List Bool → ℝ} {m n : List Bool → ℝ} {s t u w : List Bool} {k l : ℕ} {C ε : ℝ}

theorem sumAt_le (h : ∀ t, s <+: t → t.length = s.length + k → f t ≤ g t) :
    sumAt f s k ≤ sumAt g s k := by
  induction k generalizing s with
  | zero => exact h s List.prefix_rfl rfl
  | succ k ih =>
    refine add_le_add ?_ ?_ <;>
    · refine ih fun t h1 h2 ↦ h t ((List.prefix_append _ _).trans h1) ?_
      rw [h2, List.length_append, List.length_singleton]
      omega

theorem sumAt_congr (h : ∀ t, s <+: t → t.length = s.length + k → f t = g t) :
    sumAt f s k = sumAt g s k :=
  le_antisymm (sumAt_le fun t h1 h2 ↦ (h t h1 h2).le) (sumAt_le fun t h1 h2 ↦ (h t h1 h2).ge)

theorem sumAt_add : sumAt (fun t ↦ f t + g t) s k = sumAt f s k + sumAt g s k := by
  induction k generalizing s with
  | zero => rfl
  | succ k ih =>
    simp only [sumAt, ih]
    ring

theorem sumAt_mul : sumAt (fun t ↦ C * f t) s k = C * sumAt f s k := by
  induction k generalizing s with
  | zero => rfl
  | succ k ih => simp only [sumAt, ih, mul_add]

theorem sumAt_nonneg (h : ∀ t, 0 ≤ f t) : 0 ≤ sumAt f s k := by
  induction k generalizing s with
  | zero => exact h s
  | succ k ih => exact add_nonneg ih ih

/-- The sum over the next level. -/
theorem sumAt_succ : sumAt f s (k + 1) =
    sumAt (fun t ↦ f (t ++ [false]) + f (t ++ [true])) s k := by
  induction k generalizing s with
  | zero => rfl
  | succ k ih =>
    rw [sumAt, ih, ih]
    rfl

/-- Sums over a level are sums over the nodes of a lower level. -/
theorem sumAt_sumAt : sumAt f s (k + l) = sumAt (fun t ↦ sumAt f t l) s k := by
  induction k generalizing s with
  | zero => rw [Nat.zero_add]; rfl
  | succ k ih => rw [Nat.succ_add, sumAt, sumAt, ih, ih]

theorem le_sumAt (h : ∀ t, 0 ≤ f t) (hs : s <+: t) (ht : t.length = s.length + k) :
    f t ≤ sumAt f s k := by
  induction k generalizing s with
  | zero => exact (hs.eq_of_length ht.symm ▸ le_rfl : f t ≤ f s)
  | succ k ih =>
    obtain ⟨r, rfl⟩ := hs
    cases r with
    | nil => simp at ht
    | cons b r =>
      have h1 : s ++ b :: r = s ++ [b] ++ r := by simp
      have h2 := ih (s := s ++ [b]) (h1 ▸ List.prefix_append _ _) (by
        rw [ht, List.length_append, List.length_singleton]
        omega)
      rw [sumAt]
      cases b
      · exact h2.trans (le_add_of_nonneg_right (sumAt_nonneg h))
      · exact h2.trans (le_add_of_nonneg_left (sumAt_nonneg h))

/-- A part of a level has a smaller sum. -/
theorem sumAt_le_sumAt_nil (h : ∀ t, 0 ≤ f t) : sumAt f s k ≤ sumAt f [] (s.length + k) := by
  rw [sumAt_sumAt]
  exact le_sumAt (f := fun t ↦ sumAt f t k) (fun _ ↦ sumAt_nonneg h) List.nil_prefix (by simp)

/-- The sum of a function with only one value which is not zero. -/
theorem sumAt_ite_le (hC : 0 ≤ C) : sumAt (fun t ↦ if t = u then C else 0) s k ≤ C := by
  have h0 : ∀ s k, ¬ s <+: u → sumAt (fun t ↦ if t = u then C else 0) s k = 0 := by
    intro s k hs
    induction k generalizing s with
    | zero => exact ite_eq_right fun h : s = u ↦ hs (h ▸ List.prefix_rfl)
    | succ k ih =>
      rw [sumAt, ih _ fun h ↦ hs ((List.prefix_append _ _).trans h),
        ih _ fun h ↦ hs ((List.prefix_append _ _).trans h), add_zero]
  induction k generalizing s with
  | zero =>
    rw [sumAt]
    split_ifs
    exacts [le_rfl, hC]
  | succ k ih =>
    rw [sumAt]
    by_cases h : s ++ [false] <+: u
    · have h1 : ¬ s ++ [true] <+: u := fun h1 ↦ by
        have := (List.prefix_of_prefix_length_le h h1 (by simp)).eq_of_length (by simp)
        simp at this
      rw [h0 _ _ h1, add_zero]
      exact ih
    · rw [h0 _ _ h, zero_add]
      exact ih

theorem tendsto_sumAt {F : ℕ → List Bool → ℝ} (h : ∀ t, Tendsto (F · t) atTop (𝓝 0)) :
    Tendsto (fun j ↦ sumAt (F j) s k) atTop (𝓝 0) := by
  induction k generalizing s with
  | zero => exact h s
  | succ k ih => simpa only [sumAt, add_zero] using ih.add ih

/-! ### Masses -/

/-- A finitely additive nonnegative function on the finite binary sequences. -/
structure IsMass (m : List Bool → ℝ) : Prop where
  nonneg : ∀ s, 0 ≤ m s
  add : ∀ s, m (s ++ [false]) + m (s ++ [true]) = m s

/-- The difference between the masses of the two successors. -/
@[expose] def gap (m : List Bool → ℝ) (s : List Bool) : ℝ := |m (s ++ [true]) - m (s ++ [false])|

theorem gap_nonneg : 0 ≤ gap m s := abs_nonneg _

/-- The sums of the differences over the levels converge to zero. -/
structure NearlyFair (m : List Bool → ℝ) : Prop extends IsMass m where
  tendsto : Tendsto (sumAt (gap m) []) atTop (𝓝 0)

/-- The sequences of positive mass. -/
@[expose] def supp (m : List Bool → ℝ) : Set (List Bool) := {s | 0 < m s}

namespace IsMass

theorem sumAt_eq (h : IsMass m) : sumAt m s k = m s := by
  induction k generalizing s with
  | zero => rfl
  | succ k ih => rw [sumAt, ih, ih, h.add]

theorem snoc_le (h : IsMass m) (b : Bool) : m (s ++ [b]) ≤ m s := by
  have h1 := h.add s
  have h2 := h.nonneg (s ++ [false])
  have h3 := h.nonneg (s ++ [true])
  cases b <;> linarith

theorem anti (h : IsMass m) (hs : s <+: t) : m t ≤ m s := by
  obtain ⟨r, rfl⟩ := hs
  induction r using List.reverseRecOn with
  | nil => simp
  | append_singleton r b ih => exact List.append_assoc s r [b] ▸ (h.snoc_le b).trans ih

theorem gap_le (h : IsMass m) : gap m s ≤ m s := by
  have h1 := h.add s
  have h2 := h.nonneg (s ++ [false])
  have h3 := h.nonneg (s ++ [true])
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- Sequences of positive mass have extensions of positive mass. -/
theorem exists_extension (h : IsMass m) (hs : 0 < m s) (k : ℕ) :
    ∃ t, s <+: t ∧ t.length = s.length + k ∧ 0 < m t := by
  by_contra! hcon
  have h1 : sumAt m s k ≤ sumAt (fun _ ↦ 0 * 0) s k :=
    sumAt_le fun t h1 h2 ↦ (hcon t h1 h2).trans (by simp)
  rw [h.sumAt_eq, sumAt_mul, zero_mul] at h1
  exact h1.not_gt hs

end IsMass

/-! ### Masses bounded by a nearly fair mass -/

/-- The estimate at one node. -/
private theorem node_bound {x y a b C e : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hxa : x ≤ C * a) (hyb : y ≤ C * b) (he : 0 < e) :
    |x - y| ≤ C * |a - b| + e * (a + b) +
        1 / (4 * e) * (x ^ 2 / a + y ^ 2 / b - (x + y) ^ 2 / (a + b)) ∧
      0 ≤ x ^ 2 / a + y ^ 2 / b - (x + y) ^ 2 / (a + b) := by
  rcases ha.eq_or_lt with rfl | ha
  · obtain rfl : x = 0 := le_antisymm (by simpa using hxa) hx
    simp only [zero_sub, abs_neg, zero_add, div_zero, sub_self, mul_zero, add_zero, le_refl,
      and_true, abs_of_nonneg hy, abs_of_nonneg hb]
    have := mul_nonneg he.le hb
    linarith
  rcases hb.eq_or_lt with rfl | hb
  · obtain rfl : y = 0 := le_antisymm (by simpa using hyb) hy
    simp only [sub_zero, add_zero, div_zero, sub_self, mul_zero, le_refl, and_true,
      zero_pow two_ne_zero, abs_of_nonneg hx, abs_of_pos ha]
    have := mul_nonneg he.le ha.le
    linarith
  have hs : 0 < a + b := add_pos ha hb
  -- the deviation from the average density
  let q := (x + y) / (a + b)
  let d := x - q * a
  have hq0 : 0 ≤ q := div_nonneg (add_nonneg hx hy) hs.le
  have hqC : q ≤ C := (div_le_iff₀ hs).mpr (by linarith)
  have hq : q * (a + b) = x + y := div_mul_cancel₀ _ hs.ne'
  have hyd : y = q * b - d := by simp only [d]; linarith
  have hxd : x = q * a + d := by simp only [d]; ring
  have hE : x ^ 2 / a + y ^ 2 / b - (x + y) ^ 2 / (a + b) = d ^ 2 * (a + b) / (a * b) := by
    rw [← hq, hyd, hxd]
    field_simp
    ring
  have hE1 : 4 * d ^ 2 / (a + b) ≤ d ^ 2 * (a + b) / (a * b) := by
    rw [div_le_div_iff₀ hs (mul_pos ha hb)]
    nlinarith [mul_nonneg (sq_nonneg d) (sq_nonneg (a - b))]
  rw [hE]
  refine ⟨?_, by positivity⟩
  have h1 : |x - y| ≤ q * |a - b| + 2 * |d| := by
    have : x - y = q * (a - b) + 2 * d := by rw [hyd]; simp only [d]; ring
    rw [this]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_nonneg hq0, abs_two]
  have h2 : 2 * |d| ≤ e * (a + b) + 1 / (4 * e) * (4 * d ^ 2 / (a + b)) := by
    have h3 : 1 / (4 * e) * (4 * d ^ 2 / (a + b)) = |d| ^ 2 / (e * (a + b)) := by
      rw [sq_abs]
      field_simp
    have h4 : 0 < e * (a + b) := mul_pos he hs
    rw [h3, ← sub_nonneg]
    have : e * (a + b) + |d| ^ 2 / (e * (a + b)) - 2 * |d| =
        (e * (a + b) - |d|) ^ 2 / (e * (a + b)) := by
      field_simp
      ring
    rw [this]
    positivity
  have h3 := mul_le_mul_of_nonneg_right hqC (abs_nonneg (a - b))
  have h4 := mul_le_mul_of_nonneg_left hE1 (by positivity : 0 ≤ 1 / (4 * e))
  linarith

/-- **A mass bounded by a multiple of a nearly fair mass is nearly fair.** In particular, a nearly
fair measure conditioned on a set of positive measure is nearly fair. -/
theorem NearlyFair.of_le (hm : NearlyFair m) (hn : IsMass n) (hC : 0 ≤ C)
    (h : ∀ s, n s ≤ C * m s) : NearlyFair n := by
  refine ⟨hn, ?_⟩
  let E (k : ℕ) : ℝ := sumAt (fun s ↦ n s ^ 2 / m s) [] k
  let inc (s : List Bool) : ℝ := n (s ++ [true]) ^ 2 / m (s ++ [true]) +
    n (s ++ [false]) ^ 2 / m (s ++ [false]) - n s ^ 2 / m s
  have hb (s : List Bool) {e : ℝ} (he : 0 < e) := node_bound (hn.nonneg (s ++ [true]))
    (hn.nonneg (s ++ [false])) (hm.nonneg (s ++ [true])) (hm.nonneg (s ++ [false])) (h _) (h _) he
  have hadd (s : List Bool) : n (s ++ [true]) + n (s ++ [false]) = n s := by
    rw [add_comm, hn.add]
  have hadd' (s : List Bool) : m (s ++ [true]) + m (s ++ [false]) = m s := by
    rw [add_comm, hm.add]
  simp only [hadd, hadd'] at hb
  have hE (k : ℕ) : E (k + 1) = E k + sumAt inc [] k := by
    simp only [E]
    rw [sumAt_succ, ← sumAt_add]
    refine sumAt_congr fun t _ _ ↦ ?_
    simp only [inc]
    ring
  have hmono : Monotone E := monotone_nat_of_le_succ fun k ↦ by
    rw [hE]
    exact le_add_of_nonneg_right (sumAt_nonneg fun s ↦ (hb s one_pos).2)
  have hbd (k : ℕ) : E k ≤ C * n [] := by
    rw [← hn.sumAt_eq (k := k), ← sumAt_mul]
    refine sumAt_le fun t _ _ ↦ ?_
    refine div_le_of_le_mul₀ (hm.nonneg t) (mul_nonneg hC (hn.nonneg t)) ?_
    nlinarith [mul_le_mul_of_nonneg_left (h t) (hn.nonneg t)]
  have hlim := tendsto_atTop_ciSup hmono ⟨_, Set.forall_mem_range.mpr hbd⟩
  have hinc : Tendsto (sumAt inc []) atTop (𝓝 0) := by
    have := ((tendsto_add_atTop_iff_nat 1).mpr hlim).sub hlim
    rw [sub_self] at this
    exact this.congr fun k ↦ by rw [hE]; ring
  refine Metric.tendsto_atTop'.mpr fun e he ↦ ?_
  let d := e / (2 * (m [] + 1))
  have hm0 := hm.nonneg []
  have hd : 0 < d := by positivity
  have h1 (k : ℕ) : sumAt (gap n) [] k ≤
      C * sumAt (gap m) [] k + d * m [] + 1 / (4 * d) * sumAt inc [] k := by
    rw [← hm.sumAt_eq (s := []) (k := k), ← sumAt_mul, ← sumAt_mul, ← sumAt_mul, ← sumAt_add,
      ← sumAt_add]
    exact sumAt_le fun t _ _ ↦ (hb t hd).1
  have h2 : Tendsto (fun k ↦ C * sumAt (gap m) [] k + d * m [] + 1 / (4 * d) * sumAt inc [] k)
      atTop (𝓝 (d * m [])) := by
    simpa using ((hm.tendsto.const_mul C).add_const (d * m [])).add (hinc.const_mul (1 / (4 * d)))
  have h3 : d * m [] < e := by
    rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]
    nlinarith
  obtain ⟨K, hK⟩ := eventually_atTop.mp (h2.eventually_lt_const h3)
  refine ⟨K, fun k hk ↦ ?_⟩
  rw [Real.dist_0_eq_abs, abs_of_nonneg (sumAt_nonneg fun _ ↦ gap_nonneg)]
  exact (h1 k).trans_lt (hK k hk.le)

/-- The nodes of a high level have small mass. -/
theorem NearlyFair.exists_small (hm : NearlyFair m) (hε : 0 < ε) :
    ∃ K, ∀ s : List Bool, K ≤ s.length → m s ≤ ε := by
  obtain ⟨K, hK⟩ := eventually_atTop.mp (hm.tendsto.eventually_lt_const (half_pos hε))
  have h1 (j : ℕ) : ∀ s : List Bool, s.length = K + j → m s ≤ ε / 2 + m [] / 2 ^ j := by
    induction j with
    | zero =>
      intro s _
      have := hm.anti (List.nil_prefix (l := s))
      rw [pow_zero, div_one]
      linarith
    | succ j ih =>
      intro s hs
      obtain ⟨t, b, rfl⟩ : ∃ t b, s = t ++ [b] := by
        rcases List.eq_nil_or_concat s with rfl | ⟨t, b, h⟩
        · simp at hs
        · exact ⟨t, b, by simpa using h⟩
      have ht : t.length = K + j := by
        rw [List.length_append, List.length_singleton] at hs
        omega
      have h2 := ih t ht
      have h3 := (le_sumAt (fun _ ↦ gap_nonneg) (List.nil_prefix (l := t)) (by simp)).trans_lt
        (hK t.length (by omega))
      have h4 := hm.add t
      have h5 := abs_lt.mp h3
      have h6 : m [] / 2 ^ (j + 1) = m [] / 2 ^ j / 2 := by rw [pow_succ, div_div]
      rw [h6]
      cases b <;> linarith [h5.1, h5.2]
  have h2 : Tendsto (fun j : ℕ ↦ m [] / 2 ^ j) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_pow_atTop_atTop_of_one_lt one_lt_two)
  obtain ⟨j, hj⟩ := (h2.eventually_lt_const (half_pos hε)).exists
  refine ⟨K + j, fun s hs ↦ ?_⟩
  have h3 := h1 j (s.take (K + j)) (List.length_take_of_le hs)
  have h4 := hm.anti (List.take_prefix (K + j) s)
  linarith

/-- **The sequences of positive mass form a splitting tree.** -/
theorem NearlyFair.isSplitting (hm : NearlyFair m) (h0 : 0 < m []) :
    SplittingTrees.IsSplitting (supp m) := by
  refine ⟨h0, fun t ht s hs ↦ lt_of_lt_of_le ht (hm.anti hs), fun s hs ↦ ?_⟩
  obtain ⟨K, hK⟩ := eventually_atTop.mp (hm.tendsto.eventually_lt_const (show 0 < m s from hs))
  refine ⟨max K s.length, fun k hk ↦ ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le ((le_max_right _ _).trans hk)
  by_contra hcon
  -- if no node of the level above `s` has two successors, then the differences are the masses
  have h1 : sumAt (gap m) s j = m s := by
    refine (sumAt_congr fun t hst ht ↦ ?_).trans (hm.sumAt_eq (k := j))
    have h2 : ∃ b, ¬ 0 < m (t ++ [b]) := by
      by_contra! h
      exact hcon ⟨t, hst, ht, h⟩
    obtain ⟨b, hb⟩ := h2
    have h3 := le_antisymm (not_lt.mp hb) (hm.nonneg _)
    have h4 := hm.add t
    have h5 := hm.nonneg t
    cases b
    · rw [gap, h3, sub_zero, abs_of_nonneg (hm.nonneg _)]
      linarith
    · rw [gap, h3, zero_sub, abs_neg, abs_of_nonneg (hm.nonneg _)]
      linarith
  have h2 := sumAt_le_sumAt_nil (s := s) (k := j) fun t ↦ gap_nonneg (m := m) (s := t)
  exact ((h1 ▸ h2).trans_lt (hK _ ((le_max_left _ _).trans hk))).false

end TopologyByExample.MeasuredTrees
