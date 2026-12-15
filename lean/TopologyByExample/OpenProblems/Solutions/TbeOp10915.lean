/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RealDirectSum

/-!
# `ℝ^∞` is not countable dense homogeneous (TBE-OP-10915)

The direct sum `ℝ^∞` of countably many real lines, with the inductive-limit topology of its
finite-dimensional subspaces, is a topological group and a CW-complex. We show that it is not
countable dense homogeneous, which answers TBE-OP-10915 positively.

The set `D₁` of finitely supported rational vectors is countable and dense, and every point is the
limit of a sequence in `D₁`. The set `D₂` of those vectors `d ∈ D₁` with a coordinate `k` such that
`m * |d k| ≥ 1` whenever `d` vanishes from coordinate `m` on is also countable and dense. However,
no sequence in `D₂` converges to `0`: a convergent sequence lies in a single finite stage `ℝ^n`, so
its terms each have a coordinate below `n` of absolute value at least `1 / n`. A homeomorphism
carrying `D₁` onto `D₂` would carry a sequence in `D₁` converging to the preimage of `0` to a
sequence in `D₂` converging to `0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10915

/-- The rational numbers, as a subset of `ℝ`. -/
def ratSet : Set ℝ := range ((↑) : ℚ → ℝ)

/-- The finitely supported rational vectors in `ℝ^∞`. -/
noncomputable def ratVectors : Set RealDirectSum :=
  ⋃ n, RealDirectSum.embedN n '' univ.pi fun _ : Fin n ↦ ratSet

/-- Rational vectors whose largest coordinate is large compared with the length of the support. -/
noncomputable def farVectors : Set RealDirectSum :=
  {d ∈ ratVectors | ∃ k, d k ≠ 0 ∧ ∀ m : ℕ, (∀ i, m ≤ i → d i = 0) → 1 ≤ m * |d k|}

/-- The rational vectors form a countable set. -/
theorem countable_ratVectors : ratVectors.Countable := by
  refine countable_iUnion fun n ↦ Countable.image ?_ _
  have : univ.pi (fun _ : Fin n ↦ ratSet) = {f | ∀ a, f a ∈ ratSet} := by ext; simp
  rw [this]
  exact countable_pi fun _ ↦ countable_range _

/-- Every point of `ℝ^∞` is the limit of a sequence of rational vectors. -/
theorem exists_seq_tendsto (x : RealDirectSum) :
    ∃ u : ℕ → RealDirectSum, (∀ j, u j ∈ ratVectors) ∧ Tendsto u atTop (𝓝 x) := by
  obtain ⟨n, v, rfl⟩ := RealDirectSum.exists_embedN x
  have hd : Dense (univ.pi fun _ : Fin n ↦ ratSet) :=
    dense_pi _ fun _ _ ↦ Rat.denseRange_cast
  obtain ⟨w, hw, hwt⟩ := mem_closure_iff_seq_limit.1 (hd v)
  exact ⟨fun j ↦ RealDirectSum.embedN n (w j), fun j ↦ mem_iUnion.2 ⟨n, w j, hw j, rfl⟩,
    ((RealDirectSum.continuous_embedN n).tendsto v).comp hwt⟩

/-- The rational vectors are dense. -/
theorem dense_ratVectors : Dense ratVectors := fun x ↦ by
  obtain ⟨u, hu, hut⟩ := exists_seq_tendsto x
  exact mem_closure_of_tendsto hut (Eventually.of_forall hu)

/-- The vectors of `farVectors` are dense. -/
theorem dense_farVectors : Dense farVectors := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  obtain ⟨ε, hε, hεU⟩ := RealDirectSum.exists_openBox_subset hU hx
  obtain ⟨n, v, hv⟩ := RealDirectSum.exists_embedN x
  have hx0 : ∀ i, n ≤ i → x i = 0 := fun i hi ↦ by
    rw [← hv, RealDirectSum.embedN_apply]
    simp [not_lt.2 hi]
  set N := max n ⌈2 / ε 0⌉₊ + 1 with hN
  have ha : ∃ a : ℚ, |(a : ℝ) - x 0| < ε 0 ∧ ε 0 / 2 ≤ |(a : ℝ)| := by
    have := hε 0
    rcases le_or_gt 0 (x 0) with h | h
    · obtain ⟨a, h1, h2⟩ := exists_rat_btwn (show x 0 + ε 0 / 2 < x 0 + ε 0 by linarith)
      refine ⟨a, ?_, ?_⟩
      · rw [abs_lt]; constructor <;> linarith
      · rw [abs_of_pos (by linarith)]; linarith
    · obtain ⟨a, h1, h2⟩ := exists_rat_btwn (show x 0 - ε 0 < x 0 - ε 0 / 2 by linarith)
      refine ⟨a, ?_, ?_⟩
      · rw [abs_lt]; constructor <;> linarith
      · rw [abs_of_neg (by linarith)]; linarith
  obtain ⟨a, ha1, ha2⟩ := ha
  obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (hε N)
  have hr : ∀ i, ∃ q : ℚ, |(q : ℝ) - x i| < ε i := fun i ↦ by
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show x i - ε i < x i + ε i by linarith [hε i])
    exact ⟨q, by rw [abs_lt]; constructor <;> linarith⟩
  choose r hr using hr
  let c : ℕ → ℚ := fun i ↦ if i = 0 then a else if i = N then b else r i
  let d := RealDirectSum.embedN (N + 1) fun i ↦ (c i : ℝ)
  have hd : ∀ i, d i = if i ≤ N then (c i : ℝ) else 0 := fun i ↦ by
    rw [RealDirectSum.embedN_apply]
    by_cases h : i < N + 1
    · simp [h, Nat.lt_succ_iff.1 h]
    · simp [h, show ¬ i ≤ N by omega]
  have hN0 : N ≠ 0 := by omega
  have hεpos := hε 0
  have hapos : 0 < |(a : ℝ)| := by linarith
  refine ⟨d, hεU fun i ↦ ?_, ⟨mem_iUnion.2 ⟨N + 1, _, fun i _ ↦ ⟨c i, rfl⟩, rfl⟩, 0, ?_, ?_⟩⟩
  · rw [hd]
    by_cases hi : i ≤ N
    · simp only [hi, ite_true, c]
      by_cases h0 : i = 0
      · subst h0; simpa using ha1
      by_cases hiN : i = N
      · subst hiN
        rw [hx0 _ (by omega)]
        simp only [h0, ite_false, ite_true, sub_zero]
        rw [abs_of_pos (by exact_mod_cast hb1)]
        exact hb2
      · simpa [h0, hiN] using hr i
    · simp only [hi, ite_false, hx0 i (by omega), sub_zero, abs_zero]
      exact hε i
  · rw [hd]
    simpa [c] using hapos.ne'
  · intro m hm
    have hmN : N < m := by
      by_contra h
      have := hm N (by omega)
      rw [hd] at this
      simp only [le_refl, ite_true, hN0, ite_false, c, Rat.cast_eq_zero] at this
      exact hb1.ne' (by exact_mod_cast this)
    have h2 : 2 / ε 0 ≤ m := by
      calc 2 / ε 0 ≤ ⌈2 / ε 0⌉₊ := Nat.le_ceil _
        _ ≤ (m : ℝ) := by exact_mod_cast (show ⌈2 / ε 0⌉₊ ≤ m by omega)
    rw [hd]
    simp only [zero_le, ite_true, c]
    calc (1 : ℝ) = 2 / ε 0 * (ε 0 / 2) := by field_simp
      _ ≤ m * |(a : ℝ)| := by gcongr

/-- No sequence of `farVectors` converges to `0`. -/
theorem not_tendsto_zero (u : ℕ → RealDirectSum) (hu : ∀ j, u j ∈ farVectors) :
    ¬ Tendsto u atTop (𝓝 0) := by
  intro ht
  obtain ⟨n, hn⟩ := RealDirectSum.isCompact_subset_range_embedN ht.isCompact_insert_range
  have hzero : ∀ j i, n ≤ i → u j i = 0 := by
    intro j i hi
    obtain ⟨v, hv⟩ := hn (mem_insert_of_mem _ ⟨j, rfl⟩)
    rw [← hv, RealDirectSum.embedN_apply]
    simp [not_lt.2 hi]
  choose k hk0 hk using fun j ↦ (hu j).2
  have hkn : ∀ j, k j < n := fun j ↦ by
    by_contra h
    exact hk0 j (hzero j _ (not_lt.1 h))
  have hbig : ∀ j, 1 ≤ n * |u j (k j)| := fun j ↦ hk j n (hzero j)
  obtain ⟨y, hy⟩ := Finite.exists_infinite_fiber fun j ↦ (⟨k j, hkn j⟩ : Fin n)
  have hfreq : ∃ᶠ j in atTop, k j = y.val := by
    rw [Nat.frequently_atTop_iff_infinite]
    convert Set.infinite_coe_iff.1 hy using 1
    ext j
    simp [Fin.ext_iff]
  have hpos : (0 : ℝ) < n := by
    have := hkn 0
    exact_mod_cast (show 0 < n by omega)
  have hev : ∀ᶠ j in atTop, |u j y.val| < 1 / n := by
    have h := ((RealDirectSum.continuous_eval y.val).tendsto 0).comp ht
    simp only [Function.comp_def, RealDirectSum.zero_apply] at h
    filter_upwards [(Metric.tendsto_nhds.1 h) (1 / n) (by positivity)] with j hj
    simpa [Real.dist_eq] using hj
  obtain ⟨j, hj1, hj2⟩ := (hfreq.and_eventually hev).exists
  have h1 := hbig j
  rw [hj1] at h1
  have h2 : (n : ℝ) * |u j y.val| < 1 := by
    calc (n : ℝ) * |u j y.val| < n * (1 / n) := by gcongr
      _ = 1 := by field_simp
  linarith

/-- TBE-OP-10915 holds: `ℝ^∞` admits a topological group structure, is a CW-complex, and is not
countable dense homogeneous. -/
theorem curated100Frontier10915 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10915 := by
  refine ⟨RealDirectSum, inferInstance, RealDirectSum.admitsTopologicalGroupStructure,
    RealDirectSum.cwComplexSpace, fun h ↦ ?_⟩
  obtain ⟨φ, hφ⟩ := h.out ratVectors farVectors countable_ratVectors dense_ratVectors
    (countable_ratVectors.mono (sep_subset _ _)) dense_farVectors
  obtain ⟨u, hu, hut⟩ := exists_seq_tendsto (φ.symm 0)
  refine not_tendsto_zero (φ ∘ u) (fun j ↦ hφ ▸ mem_image_of_mem φ (hu j)) ?_
  simpa using (φ.continuous.tendsto _).comp hut

end TopologyByExample.OpenProblems.Solutions.TbeOp10915
