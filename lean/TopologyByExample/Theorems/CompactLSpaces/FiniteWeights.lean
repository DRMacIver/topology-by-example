/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.Geometry.Convex.ConvexSpace.CompactSpaceStdSimplex
public import TopologyByExample.Theorems.CompactLSpaces.ClosedMass
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.MeasureTheory.Measure.Sum
import Mathlib.Topology.Sion

/-!
# Finite weights for closed-set mass constraints

A finite game between a test family and the patterns of tests met by individual
points exchanges pointwise feasibility for a single distribution on the patterns.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

namespace TopologyByExample.CompactLSpaces

open Convexity MeasureTheory Set
open scoped BigOperators ENNReal

private theorem mem_weights {I : Type*} [Fintype I] (a : I → ℝ) :
    a ∈ range (fun t : StdSimplex ℝ I ↦ fun i ↦ t.weights i) ↔
      (∀ i, 0 ≤ a i) ∧ ∑ i, a i = 1 := by
  rw [StdSimplex.range_toFun_comp_weights]
  simp

private theorem convex_weights (I : Type*) [Finite I] :
    Convex ℝ (range (fun t : StdSimplex ℝ I ↦ fun i ↦ t.weights i)) := by
  let _ := Fintype.ofFinite I
  intro a ha b hb u v hu hv huv
  obtain ⟨ha₀, ha₁⟩ := (mem_weights a).mp ha
  obtain ⟨hb₀, hb₁⟩ := (mem_weights b).mp hb
  refine (mem_weights _).mpr ⟨fun i ↦ add_nonneg (mul_nonneg hu (ha₀ i))
    (mul_nonneg hv (hb₀ i)), ?_⟩
  simp_rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ha₁, hb₁, mul_one, mul_one]
  exact huv

/-- If every distribution of weights on tests admits a pattern with score at least `c`, then
one distribution on patterns gives expected score at least `c` to every test. -/
theorem exists_pattern_weights {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (M : I → J → ℝ) (c : ℝ)
    (h : ∀ a : StdSimplex ℝ I, ∃ j, c ≤ ∑ i, a.weights i * M i j) :
    ∃ b : StdSimplex ℝ J, ∀ i, c ≤ ∑ j, b.weights j * M i j := by
  classical
  let p (a : I → ℝ) (b : J → ℝ) := ∑ i, a i * ∑ j, b j * M i j
  let L (b : J → ℝ) : (I → ℝ) →ₗ[ℝ] ℝ :=
    ∑ i, (∑ j, b j * M i j) • LinearMap.proj i
  let R (a : I → ℝ) : (J → ℝ) →ₗ[ℝ] ℝ :=
    ∑ j, (∑ i, a i * M i j) • LinearMap.proj j
  have hL (a : I → ℝ) (b : J → ℝ) : L b a = p a b := by
    simp [L, p, mul_comm]
  have hR (a : I → ℝ) (b : J → ℝ) : R a b = p a b := by
    simp only [R, p, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul]
    simp_rw [Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    congr 1
    ext i
    congr 1
    ext j
    ring
  have hLc (b : J → ℝ) : Continuous (fun a ↦ p a b) := by
    unfold p
    fun_prop
  have hRc (a : I → ℝ) : Continuous (p a) := by
    unfold p
    fun_prop
  have hneI : (range (fun t : StdSimplex ℝ I ↦ fun i ↦ t.weights i)).Nonempty :=
    ⟨_, mem_range_self (StdSimplex.single (Classical.arbitrary I))⟩
  have hneJ : (range (fun t : StdSimplex ℝ J ↦ fun j ↦ t.weights j)).Nonempty :=
    ⟨_, mem_range_self (StdSimplex.single (Classical.arbitrary J))⟩
  obtain ⟨a, ha, b, hb, hs⟩ := Sion.exists_isSaddlePointOn (f := p)
    hneI (convex_weights I)
    (isCompact_range (StdSimplex.isClosedEmbedding_toFun_comp_weights ℝ I).continuous)
    (fun b _ ↦ (hLc b).lowerSemicontinuous.lowerSemicontinuousOn _)
    (fun b _ ↦ by
      simpa only [← hL] using ((L b).convexOn (convex_weights I)).quasiconvexOn)
    (convex_weights J) hneJ
    (isCompact_range (StdSimplex.isClosedEmbedding_toFun_comp_weights ℝ J).continuous)
    (fun a _ ↦ (hRc a).upperSemicontinuous.upperSemicontinuousOn _)
    (fun a _ ↦ by
      simpa only [← hR] using ((R a).concaveOn (convex_weights J)).quasiconcaveOn)
  obtain ⟨a, rfl⟩ := ha
  obtain ⟨b, rfl⟩ := hb
  obtain ⟨j, hj⟩ := h a
  refine ⟨b, fun i ↦ ?_⟩
  have he := hs _ (mem_range_self (StdSimplex.single i)) _ (mem_range_self (StdSimplex.single j))
  exact hj.trans (by
    simpa [p, StdSimplex.single, Finsupp.single_apply, Finset.sum_ite_eq'] using he)

/-- A finite family of measurable tests admits a probability measure giving each test mass at
least `c` if every weighting of the tests has a point whose total hit weight is at least `c`. -/
theorem exists_probabilityMeasure_of_finite_weighted_tests {X I : Type*} [Nonempty X]
    [Fintype I] [Nonempty I] [MeasurableSpace X] (F : I → Set X) (hF : ∀ i, MeasurableSet (F i))
    (c : ℝ) (h : ∀ a : StdSimplex ℝ I, ∃ x : X,
      c ≤ ∑ i, a.weights i * (F i).indicator 1 x) :
    ∃ μ : ProbabilityMeasure X, ∀ i, ENNReal.ofReal c ≤ (μ : Measure X) (F i) := by
  classical
  let pattern (x : X) (i : I) := decide (x ∈ F i)
  let J := range pattern
  let _ : Fintype J := Fintype.ofFinite J
  have : Nonempty J := ⟨⟨_, mem_range_self (Classical.arbitrary X)⟩⟩
  let M (i : I) (j : J) : ℝ := if j.val i then 1 else 0
  obtain ⟨b, hb⟩ := exists_pattern_weights M c fun a ↦ by
    obtain ⟨x, hx⟩ := h a
    exact ⟨⟨_, mem_range_self x⟩, by simpa [M, pattern, Set.indicator] using hx⟩
  let x (j : J) : X := Classical.choose j.property
  have hx (j : J) : pattern (x j) = j.val := Classical.choose_spec j.property
  have hM (i : I) (j : J) : M i j = if x j ∈ F i then 1 else 0 := by
    simp [M, ← hx j, pattern]
  let μ : Measure X := Measure.sum fun j : J ↦ ENNReal.ofReal (b.weights j) • Measure.dirac (x j)
  have hμ : IsProbabilityMeasure μ := by
    constructor
    simp only [μ, Measure.sum_apply _ MeasurableSet.univ, tsum_fintype, smul_apply,
      Measure.dirac_apply_of_mem (mem_univ _), smul_eq_mul, mul_one]
    rw [← ENNReal.ofReal_sum_of_nonneg (fun j _ ↦ b.weights_nonneg j), b.total_of_fintype,
      ENNReal.ofReal_one]
  refine ⟨⟨μ, hμ⟩, fun i ↦ ?_⟩
  change ENNReal.ofReal c ≤ μ (F i)
  refine (ENNReal.ofReal_le_ofReal (hb i)).trans_eq ?_
  rw [ENNReal.ofReal_sum_of_nonneg (fun j _ ↦ mul_nonneg (b.weights_nonneg j) (by
    rw [hM]; split <;> norm_num))]
  simp only [μ, Measure.sum_apply _ (hF i), tsum_fintype]
  apply Finset.sum_congr rfl
  intro j _
  rw [smul_apply, Measure.dirac_apply' _ (hF i), hM]
  by_cases hj : x j ∈ F i <;> simp [hj]

/-- The weighted incidence condition from the compact L-space argument yields a single
probability measure charging all closed tests. Every finite family is first treated by
finite minimax, and compactness of the measures then gives the simultaneous constraints. -/
theorem exists_probabilityMeasure_of_weighted_closed_tests {X I : Type*} [Nonempty X]
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [MeasurableSpace X] [BorelSpace X] (F : I → Set X) (hF : ∀ i, IsClosed (F i))
    (c : ℝ) (h : ∀ s : Finset I, ∀ a : StdSimplex ℝ s, ∃ x : X,
      c ≤ ∑ i : s, a.weights i * (F i).indicator 1 x) :
    ∃ μ : ProbabilityMeasure X, ∀ i, ENNReal.ofReal c ≤ (μ : Measure X) (F i) := by
  classical
  refine exists_probabilityMeasure_of_finite_closed_mass F hF _ fun s ↦ ?_
  by_cases hs : s.Nonempty
  · have : Nonempty s := ⟨⟨hs.choose, hs.choose_spec⟩⟩
    obtain ⟨μ, hμ⟩ := exists_probabilityMeasure_of_finite_weighted_tests
      (fun i : s ↦ F i) (fun i ↦ (hF i).measurableSet) c (h s)
    exact ⟨μ, fun i hi ↦ hμ ⟨i, hi⟩⟩
  · refine ⟨⟨Measure.dirac (Classical.arbitrary X), Measure.dirac.isProbabilityMeasure⟩,
      fun i hi ↦ (hs ⟨i, hi⟩).elim⟩

/-- If each initial set is disjoint from some closed test and every finite weighting of the
tests admits a point of weight at least `c`, then there is a probability measure with mass at
least `c` off every initial set. -/
theorem exists_probabilityMeasure_of_weighted_tail_tests {X I J : Type*} [Nonempty X]
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [MeasurableSpace X] [BorelSpace X] (F : I → Set X) (hF : ∀ i, IsClosed (F i))
    (E : J → Set X) (hE : ∀ j, ∃ i, Disjoint (F i) (E j))
    (c : ℝ) (h : ∀ s : Finset I, ∀ a : StdSimplex ℝ s, ∃ x : X,
      c ≤ ∑ i : s, a.weights i * (F i).indicator 1 x) :
    ∃ μ : ProbabilityMeasure X, ∀ j, ENNReal.ofReal c ≤ (μ : Measure X) (E j)ᶜ := by
  obtain ⟨μ, hμ⟩ := exists_probabilityMeasure_of_weighted_closed_tests F hF c h
  refine ⟨μ, fun j ↦ ?_⟩
  obtain ⟨i, hdisj⟩ := hE j
  exact (hμ i).trans (measure_mono (disjoint_left.mp hdisj))

/-- Natural-valued, unnormalised weights suffice to test each probability vector. Rounding
up a large multiple of the vector changes each coordinate by less than one. -/
theorem exists_weighted_test_point {X I : Type*} [Nonempty X] [Fintype I] (F : I → Set X)
    (c : ℝ) (hc : 0 ≤ c)
    (h : ∀ w : I → ℕ, ∃ x : X,
      c * ∑ i, (w i : ℝ) ≤ ∑ i, (w i : ℝ) * (F i).indicator 1 x)
    (a : StdSimplex ℝ I) : ∃ x : X, c ≤ ∑ i, a.weights i * (F i).indicator 1 x := by
  classical
  by_contra! hbad
  let pattern (x : X) (i : I) := decide (x ∈ F i)
  let J := range pattern
  let _ : Fintype J := Fintype.ofFinite J
  have : Nonempty J := ⟨⟨_, mem_range_self (Classical.arbitrary X)⟩⟩
  let score (j : J) := ∑ i, a.weights i * (if j.val i then (1 : ℝ) else 0)
  obtain ⟨j, _, hj⟩ := Finset.exists_max_image (Finset.univ : Finset J) score Finset.univ_nonempty
  have hlt : score j < c := by
    obtain ⟨x, hx⟩ := j.property
    simpa [score, ← hx, pattern, Set.indicator] using hbad x
  obtain ⟨N, hN⟩ := exists_nat_gt ((Fintype.card I : ℝ) / (c - score j))
  have hgap := (div_lt_iff₀ (sub_pos.mpr hlt)).mp hN
  let w (i : I) : ℕ := ⌈ (N : ℝ) * a.weights i ⌉₊
  obtain ⟨x, hx⟩ := h w
  have hsum : (N : ℝ) ≤ ∑ i, (w i : ℝ) := calc
    (N : ℝ) = ∑ i, (N : ℝ) * a.weights i := by
      rw [← Finset.mul_sum, a.total_of_fintype, mul_one]
    _ ≤ _ := Finset.sum_le_sum fun i _ ↦ Nat.le_ceil _
  have hupper : ∑ i, (w i : ℝ) * (F i).indicator 1 x ≤
      (N : ℝ) * score ⟨pattern x, mem_range_self x⟩ + Fintype.card I := calc
    _ ≤ ∑ i, ((N : ℝ) * (a.weights i * (F i).indicator 1 x) + 1) := by
      refine Finset.sum_le_sum fun i _ ↦ ?_
      by_cases hi : x ∈ F i
      · simpa [hi] using (Nat.ceil_lt_add_one (a := (N : ℝ) * a.weights i)
          (mul_nonneg (Nat.cast_nonneg N) (a.weights_nonneg i))).le
      · simp [hi]
    _ = _ := by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum]
      simp [score, pattern, Set.indicator]
  have hbest := hj ⟨pattern x, mem_range_self x⟩ (Finset.mem_univ _)
  have := (mul_le_mul_of_nonneg_left hsum hc).trans (hx.trans (hupper.trans
    (add_le_add (mul_le_mul_of_nonneg_left hbest (Nat.cast_nonneg N)) le_rfl)))
  nlinarith

/-- Natural multiplicities in the weighted incidence test suffice for the tail-mass conclusion. -/
theorem exists_probabilityMeasure_of_tail_multiplicities {X I J : Type*} [Nonempty X]
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [MeasurableSpace X] [BorelSpace X] (F : I → Set X) (hF : ∀ i, IsClosed (F i))
    (E : J → Set X) (hE : ∀ j, ∃ i, Disjoint (F i) (E j))
    (c : ℝ) (hc : 0 ≤ c) (h : ∀ s : Finset I, ∀ w : s → ℕ, ∃ x : X,
      c * ∑ i : s, (w i : ℝ) ≤ ∑ i : s, (w i : ℝ) * (F i).indicator 1 x) :
    ∃ μ : ProbabilityMeasure X, ∀ j, ENNReal.ofReal c ≤ (μ : Measure X) (E j)ᶜ :=
  exists_probabilityMeasure_of_weighted_tail_tests F hF E hE c fun s ↦
    exists_weighted_test_point (fun i : s ↦ F i) c hc (h s)

/-- **Measure-or-avoidance dichotomy.** Either one probability measure gives mass at least `c`
off every initial set, or there is a finite family of closed tests with natural multiplicities
for which every point meets a fraction strictly less than `c` of the tests. -/
theorem probabilityMeasure_tail_or_finite_avoidance {X I J : Type*} [Nonempty X]
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [MeasurableSpace X] [BorelSpace X] (F : I → Set X) (hF : ∀ i, IsClosed (F i))
    (E : J → Set X) (hE : ∀ j, ∃ i, Disjoint (F i) (E j))
    (c : ℝ) (hc : 0 ≤ c) :
    (∃ μ : ProbabilityMeasure X, ∀ j, ENNReal.ofReal c ≤ (μ : Measure X) (E j)ᶜ) ∨
      ∃ (s : Finset I) (w : s → ℕ), ∀ x : X,
        (∑ i : s, (w i : ℝ) * (F i).indicator 1 x) < c * ∑ i : s, (w i : ℝ) := by
  by_cases h : ∃ μ : ProbabilityMeasure X, ∀ j, ENNReal.ofReal c ≤ (μ : Measure X) (E j)ᶜ
  · exact Or.inl h
  · right
    by_contra! h'
    exact h (exists_probabilityMeasure_of_tail_multiplicities F hF E hE c hc h')

/-- When every point hits a fraction strictly less than `1 / m` of a finite multiset
of tests, each tuple of `m` points misses a positively weighted test simultaneously. -/
theorem exists_test_missed_by_tuple {X I : Type*} [Fintype I] (F : I → Set X)
    (w : I → ℕ) {m : ℕ} (hm : 0 < m) (x : Fin m → X)
    (h : ∀ z : X, (∑ i, (w i : ℝ) * (F i).indicator 1 z) <
      (∑ i, (w i : ℝ)) / m) :
    ∃ i, 0 < w i ∧ ∀ j, x j ∉ F i := by
  classical
  by_contra! hbad
  let total : ℝ := ∑ i, (w i : ℝ)
  have hlo : total ≤ ∑ j : Fin m, ∑ i, (w i : ℝ) * (F i).indicator 1 (x j) := by
    rw [Finset.sum_comm]
    refine Finset.sum_le_sum fun i _ ↦ ?_
    by_cases hi : 0 < w i
    · obtain ⟨j, hj⟩ := hbad i hi
      have hsum := Finset.single_le_sum (f := fun j : Fin m ↦ (w i : ℝ) * (F i).indicator 1 (x j))
        (fun j _ ↦ mul_nonneg (Nat.cast_nonneg _) (by
          by_cases hj' : x j ∈ F i <;> simp [hj'])) (Finset.mem_univ j)
      simpa [hj] using hsum
    · simp [Nat.eq_zero_of_not_pos hi]
  have : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
  have hup : (∑ j : Fin m, ∑ i, (w i : ℝ) * (F i).indicator 1 (x j)) < total := calc
    _ < ∑ _j : Fin m, (total / m) := Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty
      (fun j _ ↦ h (x j))
    _ = total := by
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_comm,
        div_mul_cancel₀ _ (by exact_mod_cast hm.ne')]
  exact (not_lt_of_ge hlo) hup

/-- **Tail mass or simultaneous avoidance.** With `m > 0`, there is either a probability
measure giving mass at least `1 / m` outside every initial set, or a finite family of tests
such that each tuple of `m` points misses some test in that family. -/
theorem probabilityMeasure_tail_or_tuple_avoidance {X I J : Type*} [Nonempty X]
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [MeasurableSpace X] [BorelSpace X] (F : I → Set X) (hF : ∀ i, IsClosed (F i))
    (E : J → Set X) (hE : ∀ j, ∃ i, Disjoint (F i) (E j)) {m : ℕ} (hm : 0 < m) :
    (∃ μ : ProbabilityMeasure X,
      ∀ j, ENNReal.ofReal ((1 : ℝ) / m) ≤ (μ : Measure X) (E j)ᶜ) ∨
      ∃ s : Finset I, ∀ x : Fin m → X, ∃ i ∈ s, ∀ j, x j ∉ F i := by
  obtain h | ⟨s, w, hw⟩ := probabilityMeasure_tail_or_finite_avoidance F hF E hE ((1 : ℝ) / m)
    (by positivity)
  · exact Or.inl h
  · refine Or.inr ⟨s, fun x ↦ ?_⟩
    obtain ⟨i, _, hi⟩ := exists_test_missed_by_tuple (fun i : s ↦ F i) w hm x fun z ↦ by
      simpa only [one_div_mul_eq_div] using hw z
    exact ⟨i, i.property, hi⟩

/-- **The dichotomy for the neighbourhood construction.** Either one probability measure
charges the complements of all initial closures uniformly, or every family of arbitrarily late
finite sets of neighbourhoods has a finite subfamily that avoids every prescribed tuple. -/
theorem probabilityMeasure_tail_or_neighbourhood_avoidance {X I : Type*} [Nonempty X]
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [MeasurableSpace X] [BorelSpace X] [Preorder I] (U E : I → Set X)
    (hsep : ∀ ⦃i j⦄, i < j → Disjoint (closure (U j)) (E i)) :
    (∃ m : ℕ, 0 < m ∧ ∃ μ : ProbabilityMeasure X,
      ∀ i, ENNReal.ofReal ((1 : ℝ) / m) ≤ (μ : Measure X) (E i)ᶜ) ∨
      ∀ m : ℕ, 0 < m → ∀ A : Set (Finset I), (∀ i, ∃ a ∈ A, ∀ j ∈ a, i < j) →
        ∃ s : Finset A, ∀ x : Fin m → X, ∃ a ∈ s, ∀ k j, j ∈ a.val → x k ∉ closure (U j) := by
  by_cases h : ∃ m : ℕ, 0 < m ∧ ∃ μ : ProbabilityMeasure X,
      ∀ i, ENNReal.ofReal ((1 : ℝ) / m) ≤ (μ : Measure X) (E i)ᶜ
  · exact Or.inl h
  · right
    intro m hm A hA
    let F (a : A) := ⋃ j ∈ a.val, closure (U j)
    have hF (a : A) : IsClosed (F a) := isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
    have hE (i : I) : ∃ a : A, Disjoint (F a) (E i) := by
      obtain ⟨a, ha, hlate⟩ := hA i
      refine ⟨⟨a, ha⟩, disjoint_left.mpr fun z hz hi ↦ ?_⟩
      obtain ⟨j, hj, hz'⟩ := mem_iUnion₂.mp hz
      exact disjoint_left.mp (hsep (hlate j hj)) hz' hi
    obtain hμ | ⟨s, hs⟩ := probabilityMeasure_tail_or_tuple_avoidance F hF E hE hm
    · exact (h ⟨m, hm, hμ⟩).elim
    · refine ⟨s, fun x ↦ ?_⟩
      obtain ⟨a, ha, havoid⟩ := hs x
      exact ⟨a, ha, fun k j hj hz ↦ havoid k (mem_iUnion₂.mpr ⟨j, hj, hz⟩)⟩

end TopologyByExample.CompactLSpaces
