/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.CountableExceptionHedgehog
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.SeparationMore

/-!
# `TopologyByExample.Spaces.LeafBundle023`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.FourteenRealSubsets
section _Consolidated_001

/-!
# Fourteen distinct closure–complement sets in the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.FourteenRealSubsets
open ClosureComplementSubsets ClosureComplementWords ReciprocalSubsets

/-- Zero is missing from the original subset. -/
theorem zero_not_mem_original : (0 : ℝ) ∉ original := by
  rintro (((⟨n, hn⟩ | hp) | hq) | ((h23 | h34) | h56))
  · have h : 0 < reciprocal n := by unfold reciprocal; positivity
    rw [hn] at h
    exact lt_irrefl _ h
  · norm_num at hp
  · have h := hq.2.1; norm_num at h
  · have h := h23.1; norm_num at h
  · have h := h34.1; norm_num at h
  · have h := h56.1; norm_num at h

/-- Two is missing from the original subset. -/
theorem two_not_mem_original : (2 : ℝ) ∉ original := by
  rintro (((⟨n, hn⟩ | hp) | hq) | ((h23 | h34) | h56))
  · have h := reciprocal_le_one n
    rw [hn] at h
    norm_num at h
  · norm_num at hp
  · have h := hq.2.1; norm_num at h
  · exact lt_irrefl _ h23.1
  · have h := h34.1; norm_num at h
  · have h := h56.1; norm_num at h

/-- The included rational left endpoint is a useful distinguishing point. -/
theorem seven_mem_original : (7 : ℝ) ∈ original :=
  Or.inl (Or.inr ⟨⟨7, by norm_num⟩, by norm_num, by norm_num⟩)

/-- An interior rational point distinguishes the final two open words. -/
theorem sevenHalf_mem_original : (15 / 2 : ℝ) ∈ original :=
  Or.inl (Or.inr ⟨⟨15 / 2, by norm_num⟩, by norm_num, by norm_num⟩)

/-- Five points separate the seven positive words. -/
def witness : Fin 5 → ℝ
  | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 15 / 2

/-- Their membership patterns. -/
def pattern (i : Fin 7) (j : Fin 5) : Bool :=
  match i with
  | 0 => j == 3 || j == 4
  | 1 => true
  | 2 => false
  | 3 => j == 1 || j == 2
  | 4 => j == 2 || j == 4
  | 5 => j != 0
  | 6 => j == 2

/-- The finite patterns are all different. -/
theorem pattern_injective : Function.Injective pattern := by decide

/-- Membership in the original set at the five test points. -/
theorem original_witness (j : Fin 5) : witness j ∈ original ↔ pattern 0 j = true := by
  fin_cases j <;> simp [witness, pattern, zero_not_mem_original, two_not_mem_original,
    three_not_mem_original, seven_mem_original, sevenHalf_mem_original]

/-- The patterns are the actual memberships in the positive words. -/
theorem positive_witness (i : Fin 7) (j : Fin 5) :
    witness j ∈ positive original i ↔ pattern i j = true := by
  fin_cases i
  · exact original_witness j
  · fin_cases j <;> norm_num [positive, closure_original, witness, pattern,
      FortSpaces.harmonicSet]
  · fin_cases j <;> norm_num [positive, interior_original, witness, pattern]
  · fin_cases j <;> norm_num [positive, closure_interior_original, witness, pattern]
  · fin_cases j <;> norm_num [positive, interior_closure_original, witness, pattern]
  · fin_cases j <;> norm_num [positive, closure_interior_closure_original, witness, pattern]
  · fin_cases j <;> norm_num [positive, interior_closure_interior_original, witness, pattern]

/-- All seven positive words are distinct. -/
theorem positive_injective : Function.Injective (positive original) := by
  intro i j h
  apply pattern_injective
  funext k
  apply Bool.eq_iff_iff.mpr
  rw [← positive_witness, ← positive_witness, h]

/-- The original subset contains only nonnegative points. -/
theorem original_nonneg : original ⊆ Ici (0 : ℝ) := by
  rintro x (((⟨n, rfl⟩ | hp) | hq) | ((h23 | h34) | h56))
  · change 0 ≤ reciprocal n
    unfold reciprocal
    positivity
  · have hx : x = 9 / 2 := hp
    rw [hx]
    norm_num
  · have h := hq.2.1
    change 0 ≤ x
    linarith
  · have h := h23.1
    change 0 ≤ x
    linarith
  · have h := h34.1
    change 0 ≤ x
    linarith
  · have h := h56.1
    change 0 ≤ x
    linarith

/-- All seven positive words contain only nonnegative points. -/
theorem positive_nonneg (i : Fin 7) : positive original i ⊆ Ici (0 : ℝ) := by
  have hc := closure_minimal original_nonneg isClosed_Ici
  have hi := interior_subset.trans original_nonneg
  have hci := closure_minimal hi isClosed_Ici
  have hic := interior_subset.trans hc
  fin_cases i
  · exact original_nonneg
  · exact hc
  · exact hi
  · exact hci
  · exact hic
  · exact closure_minimal hic isClosed_Ici
  · exact interior_subset.trans hci

/-- The negative test point is absent from every positive word. -/
theorem negative_not_mem_positive (i : Fin 7) : (-1 : ℝ) ∉ positive original i := by
  intro h
  have hn : (0 : ℝ) ≤ -1 := positive_nonneg i h
  norm_num at hn

/-- All fourteen closure–complement words are distinct. -/
theorem word_injective : Function.Injective (word original) := by
  rintro ⟨i, b⟩ ⟨j, c⟩ h
  cases b <;> cases c <;> simp only [word, Bool.false_eq_true, ↓reduceIte] at h
  · exact Prod.ext (positive_injective h) rfl
  · have hn : (-1 : ℝ) ∈ positive original i := by
      rw [h]
      exact negative_not_mem_positive j
    exact (negative_not_mem_positive i hn).elim
  · have hn : (-1 : ℝ) ∈ positive original j := by
      rw [← h]
      exact negative_not_mem_positive i
    exact (negative_not_mem_positive j hn).elim
  · exact Prod.ext (positive_injective (compl_inj_iff.mp h)) rfl

/-- The exact number of sets obtained by closure and complement is fourteen. -/
theorem card_reachable : Nat.card {B : Set ℝ // Reachable original B} = 14 := by
  have he : {B : Set ℝ | Reachable original B} = range (word original) := by
    ext B
    exact reachable_iff original B
  change Nat.card ↥{B : Set ℝ | Reachable original B} = 14
  rw [he, ← Nat.card_congr (Equiv.ofInjective (word original) word_injective)]
  norm_num

end TopologyByExample.FourteenRealSubsets

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.IntervalWithAbsorbingTails
section _Consolidated_002

/-!
# The interval `[-1, 1]` with absorbing tails

`TopologyByExample.IntervalAbsorbingTails` is the closed interval `[-1, 1]` endowed with the
coarsening of the Euclidean topology in which, for every `n : ℕ`, any open neighbourhood of
`m_n = 2 · 3^{-(n+1)}` must contain a right tail `(p_n, p_n + δ)` of `p_n = 3^{-(n+1)}`.

The space is semi-Hausdorff (hence `T₁`), arc connected, and locally arc connected, but neither
Hausdorff (no `p_n` and `m_n` can be separated) nor connected by embedded arcs, nor locally
connected by embedded arcs (no embedded arc can cross `[0.9 · p_n, 2.1 · p_n]`).

## Main results

* `IntervalAbsorbingTails.semiHausdorffSpace`, `.not_t2Space`
* `IntervalAbsorbingTails.injectivelyPathConnectedSpace`, `.locallyInjectivelyPathConnectedSpace`
* `IntervalAbsorbingTails.not_embeddedArcConnected`, `.not_locallyEmbeddedArcConnected`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

namespace IntervalAbsorbingTailsAux

/-- The underlying interval `[-1, 1]` with its standard Euclidean subspace topology. -/
abbrev Base : Type := Set.Icc (-1 : ℝ) 1

/-- The sequence `p n = 3^{-(n + 1)}`. -/
def pVal (n : ℕ) : ℝ := (3 : ℝ)⁻¹ ^ (n + 1)

/-- The sequence `m n = 2 · 3^{-(n + 1)}`. -/
def mVal (n : ℕ) : ℝ := 2 * pVal n

theorem pVal_pos (n : ℕ) : 0 < pVal n := by
  unfold pVal; positivity

theorem pVal_le_third (n : ℕ) : pVal n ≤ 1 / 3 := by
  unfold pVal
  have h1 : ((3 : ℝ)⁻¹) ^ (n + 1) ≤ ((3 : ℝ)⁻¹) ^ 1 :=
    pow_le_pow_of_le_one (by positivity) (by norm_num) (Nat.succ_le_succ (Nat.zero_le n))
  simpa only [inv_pow, one_div, ge_iff_le, pow_one] using h1

theorem mVal_lt_one (n : ℕ) : mVal n < 1 := by
  unfold mVal
  linarith [pVal_le_third n]

theorem pVal_lt_mVal (n : ℕ) : pVal n < mVal n := by
  unfold mVal
  linarith [pVal_pos n]

theorem pVal_succ (n : ℕ) : pVal (n + 1) = pVal n / 3 := by
  unfold pVal
  rw [pow_succ]
  ring

theorem mVal_succ (n : ℕ) : mVal (n + 1) = (2 / 3) * pVal n := by
  unfold mVal
  rw [pVal_succ]
  ring

theorem pVal_strictAnti : StrictAnti pVal :=
  strictAnti_nat_of_succ_lt fun n ↦ by
    rw [pVal_succ]
    linarith [pVal_pos n]

theorem mVal_strictAnti : StrictAnti mVal :=
  fun _ _ h ↦ mul_lt_mul_of_pos_left (pVal_strictAnti h) two_pos

theorem pVal_ge_three_mul_of_lt {k n : ℕ} (h : k < n) : 3 * pVal n ≤ pVal k := by
  have h1 : k + 1 ≤ n := h
  have h2 : pVal n ≤ pVal (k + 1) := pVal_strictAnti.antitone h1
  rw [pVal_succ] at h2
  linarith

theorem mVal_le_two_thirds_pVal_of_gt {k n : ℕ} (h : n < k) : mVal k ≤ (2 / 3) * pVal n := by
  have h1 : n + 1 ≤ k := h
  have h2 : mVal k ≤ mVal (n + 1) := mVal_strictAnti.antitone h1
  rw [mVal_succ] at h2
  exact h2

theorem exists_pVal_lt {r : ℝ} (hr : 0 < r) : ∃ n : ℕ, pVal n < r := by
  have hlim : Filter.Tendsto (fun n : ℕ ↦ ((3 : ℝ)⁻¹) ^ n) Filter.atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) (by norm_num)
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 hlim) r hr
  refine ⟨N, ?_⟩
  have h1 := hN (N + 1) (Nat.le_succ N)
  rw [Real.dist_eq, sub_zero] at h1
  change |pVal N| < r at h1
  rwa [abs_of_pos (pVal_pos N)] at h1

/-- The point `p n` in `[-1, 1]`. -/
def pPt (n : ℕ) : Base :=
  ⟨pVal n, by linarith [pVal_pos n], by linarith [pVal_le_third n]⟩

/-- The point `m n` in `[-1, 1]`. -/
def mPt (n : ℕ) : Base :=
  ⟨mVal n, by linarith [pVal_pos n, pVal_lt_mVal n], le_of_lt (mVal_lt_one n)⟩

/-- The origin `0` in `[-1, 1]`. -/
def zeroPt : Base := ⟨0, by norm_num, by norm_num⟩

/-- The topology on `[-1, 1]` where each `m n` absorbs a right tail at `p n`. -/
@[instance_reducible]
def absorbingTailsTopology : TopologicalSpace Base where
  IsOpen U := _root_.IsOpen U ∧
    ∀ n : ℕ, mPt n ∈ U → ∃ δ > 0, ∀ t : Base, pVal n < t.val → t.val < pVal n + δ → t ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨1, one_pos, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun n ⟨hnU, hnV⟩ ↦ ?_⟩
    obtain ⟨δ₁, hδ₁, h1⟩ := hU.2 n hnU
    obtain ⟨δ₂, hδ₂, h2⟩ := hV.2 n hnV
    exact ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun t ht1 ht2 ↦
      ⟨h1 t ht1 (by linarith [min_le_left δ₁ δ₂]),
       h2 t ht1 (by linarith [min_le_right δ₁ δ₂])⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨isOpen_sUnion fun U hU ↦ (hS U hU).1, fun n ⟨U, hUS, hnU⟩ ↦ ?_⟩
    obtain ⟨δ, hδ, h1⟩ := (hS U hUS).2 n hnU
    exact ⟨δ, hδ, fun t ht1 ht2 ↦ ⟨U, hUS, h1 t ht1 ht2⟩⟩

end IntervalAbsorbingTailsAux

open IntervalAbsorbingTailsAux

/-- The interval `[-1, 1]` with each `m_n = 2 · 3^{-(n+1)}` absorbing a right tail at
`p_n = 3^{-(n+1)}`. -/
abbrev IntervalAbsorbingTails : Type :=
  WithTopology Base absorbingTailsTopology

namespace IntervalAbsorbingTails

/-- The identity map from Euclidean `[-1, 1]` to `IntervalAbsorbingTails`. -/
abbrev toX : Base → IntervalAbsorbingTails := WithTopology.toTopology _

/-- The identity map from `IntervalAbsorbingTails` to Euclidean `[-1, 1]`. -/
abbrev ofX : IntervalAbsorbingTails → Base := WithTopology.ofTopology

theorem toX_injective : Function.Injective toX := WithTopology.toTopology_injective _

theorem ofX_injective : Function.Injective ofX := WithTopology.ofTopology_injective _

theorem isOpen_iff {U : Set IntervalAbsorbingTails} :
    IsOpen U ↔ IsOpen (toX ⁻¹' U) ∧
      ∀ n : ℕ, mPt n ∈ toX ⁻¹' U →
        ∃ δ > 0, ∀ t : Base, pVal n < t.val → t.val < pVal n + δ → t ∈ toX ⁻¹' U :=
  Iff.rfl

theorem continuous_toX : Continuous toX :=
  continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1

instance : Nonempty IntervalAbsorbingTails := ⟨toX zeroPt⟩

/-- Helper: a Euclidean-open set in `Base` defined by a real open set. -/
private theorem isOpen_base_of_real {S : Set ℝ} (hS : IsOpen S) :
    IsOpen ({t : Base | t.val ∈ S}) :=
  hS.preimage continuous_subtypeVal

/-- Helper: an open set `U` is regular open if it is contained in a closed set `F` whose
Euclidean interior is contained in `U`. -/
private theorem isRegularOpen_of_closed_sandwich {U F : Set IntervalAbsorbingTails}
    (hU : IsOpen U) (hF : IsClosed F) (hUF : U ⊆ F)
    (hint : interior (toX ⁻¹' F) ⊆ toX ⁻¹' U) : IsRegularOpen U := by
  rw [isRegularOpen_iff]
  refine Subset.antisymm ?_ (interior_maximal subset_closure hU)
  intro x hx
  have hcl : closure U ⊆ F := hF.closure_subset_iff.2 hUF
  have hsub : toX ⁻¹' interior (closure U) ⊆ toX ⁻¹' F :=
    preimage_mono (interior_subset.trans hcl)
  have hopen : IsOpen (toX ⁻¹' interior (closure U)) :=
    (isOpen_iff.1 isOpen_interior).1
  exact hint (interior_maximal hsub hopen hx)

/-- Criterion for a set `F` in `IntervalAbsorbingTails` to be closed. -/
private theorem isClosed_of_euclid {F : Set IntervalAbsorbingTails}
    (hFe : IsClosed (toX ⁻¹' F))
    (hab : ∀ n : ℕ, mPt n ∉ toX ⁻¹' F →
      ∃ δ > 0, ∀ t : Base, pVal n < t.val → t.val < pVal n + δ → t ∉ toX ⁻¹' F) :
    IsClosed F := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨hFe.isOpen_compl, fun n hn ↦ hab n hn⟩

/-- Every point `x ≠ 0` outside `{mPt n}` has a small closed ball around `x` missing `0`, `y`,
all `mPt n`, and at most one `pPt n`. -/
private theorem exists_radius_away_from_special {x y : Base} (hxy : x ≠ y)
    (hx0 : x ≠ zeroPt) (hxm : ∀ n, x ≠ mPt n) :
    ∃ r > 0,
      |y.val - x.val| > r ∧
      |x.val| > r ∧
      (∀ n, |mVal n - x.val| > r) ∧
      (∀ n₁ n₂, |pVal n₁ - x.val| ≤ r → |pVal n₂ - x.val| ≤ r → n₁ = n₂) := by
  have hx0' : x.val ≠ 0 := fun h ↦ hx0 (Subtype.ext h)
  have hxy' : |y.val - x.val| > 0 := abs_pos.2 (sub_ne_zero.2 fun h ↦ hxy (Subtype.ext h.symm))
  have hxabs : 0 < |x.val| := abs_pos.2 hx0'
  -- For `n` large, `mVal n < |x.val| / 2`, so `|mVal n - x.val| > |x.val| / 2`.
  obtain ⟨N, hN⟩ := exists_pVal_lt (show 0 < |x.val| / 4 by positivity)
  have hN_m : ∀ n ≥ N, |x.val| / 2 < |mVal n - x.val| := by
    intro n hn
    have hm : mVal n < |x.val| / 2 := by
      have hle : pVal n ≤ pVal N := pVal_strictAnti.antitone hn
      unfold mVal; linarith
    have hpos : 0 < mVal n := by linarith [pVal_pos n, pVal_lt_mVal n]
    have htri := abs_sub_abs_le_abs_sub x.val (mVal n)
    rw [abs_of_pos hpos, abs_sub_comm] at htri
    linarith
  have hN_p : ∀ n ≥ N, |x.val| / 2 < |pVal n - x.val| := by
    intro n hn
    have hp : pVal n < |x.val| / 2 := by
      have hle : pVal n ≤ pVal N := pVal_strictAnti.antitone hn
      linarith
    have hpos : 0 < pVal n := pVal_pos n
    have htri := abs_sub_abs_le_abs_sub x.val (pVal n)
    rw [abs_of_pos hpos, abs_sub_comm] at htri
    linarith
  -- Bound away from the finitely many `mVal k` (`k < N`) and pairwise gaps of `pVal k` (`k < N`).
  have hfin_m : ∀ M : ℕ, ∃ r₁ > 0, ∀ k < M, r₁ < |mVal k - x.val| := by
    intro M
    induction M with
    | zero => exact ⟨1, one_pos, fun k hk ↦ (Nat.not_lt_zero k hk).elim⟩
    | succ M ih =>
      obtain ⟨r₁, hr₁, h1⟩ := ih
      have hne : |mVal M - x.val| > 0 :=
        abs_pos.2 (sub_ne_zero.2 fun h ↦ hxm M (Subtype.ext h.symm))
      refine ⟨min r₁ (|mVal M - x.val| / 2), lt_min hr₁ (half_pos hne), fun k hk ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hlt | rfl
      · exact lt_of_le_of_lt (min_le_left _ _) (h1 k hlt)
      · exact lt_of_le_of_lt (min_le_right _ _) (half_lt_self hne)
  obtain ⟨r₁, hr₁, hrm⟩ := hfin_m N
  -- Shrink `r` so `x.val + r < 1` if `x.val < 1`, and `x.val - r > -1` if `-1 < x.val`.
  -- (Handled inline below.)
  let r : ℝ := min (min (|y.val - x.val| / 2) (|x.val| / 2)) (min r₁ (pVal N / 2))
  have hr : 0 < r := lt_min (lt_min (half_pos hxy') (half_pos hxabs))
    (lt_min hr₁ (half_pos (pVal_pos N)))
  refine ⟨r, hr, ?_, ?_, ?_, ?_⟩
  · exact lt_of_le_of_lt ((min_le_left _ _).trans (min_le_left _ _)) (half_lt_self hxy')
  · exact lt_of_le_of_lt ((min_le_left _ _).trans (min_le_right _ _)) (half_lt_self hxabs)
  · intro n
    by_cases hn : n < N
    · exact lt_of_le_of_lt ((min_le_right _ _).trans (min_le_left _ _)) (hrm n hn)
    · exact lt_of_le_of_lt ((min_le_left _ _).trans (min_le_right _ _)) (hN_m n (not_lt.1 hn))
  · intro n₁ n₂ h1 h2
    have hr_half : r ≤ |x.val| / 2 := (min_le_left _ _).trans (min_le_right _ _)
    have hr_pN : r ≤ pVal N / 2 := (min_le_right _ _).trans (min_le_right _ _)
    have hn₁ : n₁ < N := by
      by_contra h
      linarith [hN_p n₁ (not_lt.1 h)]
    have hn₂ : n₂ < N := by
      by_contra h
      linarith [hN_p n₂ (not_lt.1 h)]
    by_contra hne
    have hgap : 2 * pVal N ≤ |pVal n₁ - pVal n₂| := by
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h3 := pVal_ge_three_mul_of_lt hlt
        have h4 : pVal N ≤ pVal n₂ := pVal_strictAnti.antitone (le_of_lt hn₂)
        rw [abs_of_pos (by linarith [pVal_pos n₂])]
        linarith
      · have h3 := pVal_ge_three_mul_of_lt hgt
        have h4 : pVal N ≤ pVal n₁ := pVal_strictAnti.antitone (le_of_lt hn₁)
        rw [abs_sub_comm, abs_of_pos (by linarith [pVal_pos n₁])]
        linarith
    have htri : |pVal n₁ - pVal n₂| ≤ |pVal n₁ - x.val| + |pVal n₂ - x.val| := by
      have := abs_sub_le (pVal n₁) x.val (pVal n₂)
      rwa [abs_sub_comm x.val (pVal n₂)] at this
    linarith [pVal_pos N]

private theorem semiHausdorff_zero {x y : IntervalAbsorbingTails} (hxy' : ofX x ≠ ofX y)
    (hx0 : ofX x = zeroPt) :
    ∃ U : Set IntervalAbsorbingTails, IsRegularOpen U ∧ x ∈ U ∧ y ∉ U := by
  have hy0 : 0 < |(ofX y).val| := abs_pos.2 fun h ↦ hxy' (by rw [hx0]; exact Subtype.ext h.symm)
  obtain ⟨N, hN⟩ := exists_pVal_lt (lt_min hy0 one_pos)
  have hNp_y : pVal N < |(ofX y).val| := lt_of_lt_of_le hN (min_le_left _ _)
  have hNp_1 : pVal N < 1 := lt_of_lt_of_le hN (min_le_right _ _)
  let η : ℝ := (5 / 6) * pVal N
  have hη_pos : 0 < η := by dsimp only [η]; linarith [pVal_pos N]
  have hη_lt_pN : η < pVal N := by dsimp only [η]; linarith [pVal_pos N]
  have hη_lt_1 : η < 1 := lt_trans hη_lt_pN hNp_1
  let U : Set IntervalAbsorbingTails := {z | |(ofX z).val| < η}
  let F : Set IntervalAbsorbingTails := {z | |(ofX z).val| ≤ η}
  have hUopen : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨isOpen_base_of_real (isOpen_lt continuous_abs continuous_const), fun n hn ↦ ?_⟩
    have hmn : mVal n < η := by
      have hpos : 0 < mVal n := by linarith [pVal_pos n, pVal_lt_mVal n]
      simpa [U, mPt, abs_of_pos hpos] using hn
    refine ⟨η - pVal n, by linarith [pVal_lt_mVal n], fun t ht1 ht2 ↦ ?_⟩
    change |t.val| < η
    rw [abs_of_pos (lt_trans (pVal_pos n) ht1)]
    linarith
  have hFclosed : IsClosed F := by
    refine isClosed_of_euclid
      (isClosed_le (continuous_abs.comp continuous_subtypeVal) continuous_const) ?_
    intro n hn
    have hmn : η < mVal n := by
      have hpos : 0 < mVal n := by linarith [pVal_pos n, pVal_lt_mVal n]
      simpa [F, mPt, abs_of_pos hpos] using hn
    have hnle : n ≤ N := by
      by_contra hgt
      have := mVal_le_two_thirds_pVal_of_gt (not_le.1 hgt)
      dsimp only [η] at hmn
      linarith [pVal_pos N]
    have hpn : η < pVal n := lt_of_lt_of_le hη_lt_pN (pVal_strictAnti.antitone hnle)
    refine ⟨1, one_pos, fun t ht1 _ hmem ↦ ?_⟩
    have htle : |t.val| ≤ η := hmem
    rw [abs_of_pos (lt_trans (pVal_pos n) ht1)] at htle
    linarith
  have hint : interior (toX ⁻¹' F) ⊆ toX ⁻¹' U := by
    intro t ht
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 isOpen_interior t ht
    change |t.val| < η
    have htle : |t.val| ≤ η := interior_subset ht
    by_contra hge
    have heq : |t.val| = η := le_antisymm htle (not_lt.1 hge)
    let step : ℝ := min (ε / 2) ((1 - η) / 2)
    have hpos : 0 < step := lt_min (half_pos hε) (half_pos (sub_pos.2 hη_lt_1))
    have hle_ε : step ≤ ε / 2 := min_le_left _ _
    have hle_1 : step ≤ (1 - η) / 2 := min_le_right _ _
    rcases eq_or_eq_neg_of_abs_eq heq with htpos | htneg
    · let s : Base := ⟨η + step, by linarith, by linarith⟩
      have hs : s ∈ Metric.ball t ε := by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, htpos]
        change |η + step - η| < ε
        rw [add_sub_cancel_left, abs_of_pos hpos]
        linarith
      have hmem : |s.val| ≤ η := interior_subset (hball hs)
      have hspos : 0 < s.val := by dsimp only [s]; linarith
      rw [abs_of_pos hspos] at hmem
      dsimp only [s] at hmem
      linarith
    · let s : Base := ⟨-η - step, by linarith, by linarith⟩
      have hs : s ∈ Metric.ball t ε := by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, htneg]
        change |-η - step - -η| < ε
        rw [show -η - step - -η = -step by ring, abs_neg, abs_of_pos hpos]
        linarith
      have hmem : |s.val| ≤ η := interior_subset (hball hs)
      have hsneg : s.val < 0 := by dsimp only [s]; linarith
      rw [abs_of_neg hsneg] at hmem
      dsimp only [s] at hmem
      linarith
  refine ⟨U, isRegularOpen_of_closed_sandwich hUopen hFclosed
    (fun z (hz : |(ofX z).val| < η) ↦ le_of_lt hz) hint, ?_, ?_⟩
  · change |(ofX x).val| < η
    rw [hx0]; simpa only [zeroPt, abs_zero] using hη_pos
  · intro hyU
    have : |(ofX y).val| < η := hyU
    linarith

private theorem semiHausdorff_mPt {x y : IntervalAbsorbingTails} (hxy' : ofX x ≠ ofX y)
    {n : ℕ} (hxn : ofX x = mPt n) :
    ∃ U : Set IntervalAbsorbingTails, IsRegularOpen U ∧ x ∈ U ∧ y ∉ U := by
  have hym : 0 < |(ofX y).val - mVal n| :=
    abs_pos.2 (sub_ne_zero.2 fun h ↦ hxy' (by rw [hxn]; exact Subtype.ext h.symm))
  let ε : ℝ := min (pVal n / 4) (|(ofX y).val - mVal n| / 2)
  have hε : 0 < ε := lt_min (by linarith [pVal_pos n]) (half_pos hym)
  have hε_p : ε ≤ pVal n / 4 := min_le_left _ _
  have hε_y : ε < |(ofX y).val - mVal n| := lt_of_le_of_lt (min_le_right _ _) (half_lt_self hym)
  let δ : ℝ := if pVal n < (ofX y).val then min (pVal n / 4) (((ofX y).val - pVal n) / 2)
    else pVal n / 4
  have hδ : 0 < δ := by
    dsimp only [δ]
    split_ifs with h
    · exact lt_min (by linarith [pVal_pos n]) (half_pos (sub_pos.2 h))
    · linarith [pVal_pos n]
  have hδ_p : δ ≤ pVal n / 4 := by
    dsimp only [δ]
    split_ifs
    · exact min_le_left _ _
    · exact le_rfl
  have hδ_y : ¬ (pVal n < (ofX y).val ∧ (ofX y).val < pVal n + δ) := by
    rintro ⟨h1, h2⟩
    dsimp only [δ] at h2
    rw [ite_eq_left_iff.2 fun h ↦ (h h1).elim] at h2
    have := min_le_right (pVal n / 4) (((ofX y).val - pVal n) / 2)
    linarith
  let U : Set IntervalAbsorbingTails :=
    {z | |(ofX z).val - mVal n| < ε ∨ (pVal n < (ofX z).val ∧ (ofX z).val < pVal n + δ)}
  let F : Set IntervalAbsorbingTails :=
    {z | |(ofX z).val - mVal n| ≤ ε ∨ (pVal n ≤ (ofX z).val ∧ (ofX z).val ≤ pVal n + δ)}
  have hUopen : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨(isOpen_base_of_real
      (isOpen_lt (continuous_abs.comp (continuous_id.sub continuous_const)) continuous_const)).union
      (isOpen_base_of_real (isOpen_Ioo (a := pVal n) (b := pVal n + δ))), fun k hk ↦ ?_⟩
    change |mVal k - mVal n| < ε ∨ (pVal n < mVal k ∧ mVal k < pVal n + δ) at hk
    have hkn : k = n := by
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h3 := pVal_ge_three_mul_of_lt hlt
        have hmk : 6 * pVal n ≤ mVal k := by unfold mVal; linarith
        rcases hk with h1 | ⟨_, h2⟩
        · rw [abs_of_pos (by unfold mVal; linarith [pVal_pos n])] at h1
          unfold mVal at h1; linarith [pVal_pos n]
        · linarith [pVal_pos n]
      · have hmk := mVal_le_two_thirds_pVal_of_gt hgt
        have hmn_eq : mVal n = 2 * pVal n := rfl
        rcases hk with h1 | ⟨h2, _⟩
        · rw [abs_sub_comm, abs_of_pos (by linarith [pVal_pos n, hmk, hmn_eq])] at h1
          linarith [pVal_pos n, hmk, hmn_eq]
        · linarith [pVal_pos n]
    subst hkn
    exact ⟨δ, hδ, fun t ht1 ht2 ↦ Or.inr ⟨ht1, ht2⟩⟩
  have hFclosed : IsClosed F := by
    refine isClosed_of_euclid
      ((isClosed_le (continuous_abs.comp (continuous_subtypeVal.sub continuous_const))
        continuous_const).union
        (isClosed_Icc.preimage continuous_subtypeVal)) ?_
    intro k hk
    have hkn : k ≠ n := by
      rintro rfl
      apply hk
      exact Or.inl (by simp only [mPt, sub_self, abs_zero, le_of_lt hε])
    rcases lt_or_gt_of_ne hkn with hlt | hgt
    · have h3 := pVal_ge_three_mul_of_lt hlt
      refine ⟨1, one_pos, fun t ht1 _ hmem ↦ ?_⟩
      rcases hmem with h1 | ⟨_, h2⟩
      · have := (abs_le.1 h1).2; unfold mVal at this; linarith [pVal_pos n]
      · linarith [pVal_pos n]
    · have hpk : pVal k ≤ pVal n / 3 := by
        have := pVal_ge_three_mul_of_lt hgt; linarith
      refine ⟨pVal n / 3, by linarith [pVal_pos n], fun t _ ht2 hmem ↦ ?_⟩
      rcases hmem with h1 | ⟨h2, _⟩
      · have := (abs_le.1 h1).1; unfold mVal at this; linarith [pVal_pos n]
      · linarith [pVal_pos n]
  have hint : interior (toX ⁻¹' F) ⊆ toX ⁻¹' U := by
    intro t ht
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 isOpen_interior t ht
    have htF : t ∈ toX ⁻¹' F := interior_subset ht
    have hlt_mid : pVal n + δ < mVal n - ε := by unfold mVal; linarith [pVal_pos n]
    have hlt_top : mVal n + ε < 1 := by unfold mVal; linarith [pVal_le_third n, pVal_pos n]
    have hcov_t : ∀ s : Base, |s.val - t.val| < r → s ∈ toX ⁻¹' F := fun s hs ↦
      interior_subset (hball (by rwa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]))
    rcases htF with h1 | ⟨h2, h3⟩
    · left
      rcases lt_or_eq_of_le h1 with hlt | heq
      · exact hlt
      · exfalso
        rcases eq_or_eq_neg_of_abs_eq heq with hpos | hneg
        · have htval : t.val = mVal n + ε := by linarith
          let step : ℝ := min (r / 2) ((1 - (mVal n + ε)) / 2)
          have hstep : 0 < step := lt_min (half_pos hr) (half_pos (sub_pos.2 hlt_top))
          let s : Base := ⟨mVal n + ε + step,
            by unfold mVal; linarith [pVal_pos n],
            by dsimp only [step]; linarith [min_le_right (r / 2) ((1 - (mVal n + ε)) / 2)]⟩
          have hsF := hcov_t s (by
            dsimp only [s]; rw [htval, add_sub_cancel_left, abs_of_pos hstep]
            exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr))
          rcases hsF with hs1 | ⟨_, hs2⟩
          · have := (abs_le.1 hs1).2; dsimp only [s] at this; linarith
          · dsimp only [s] at hs2; linarith
        · have htval : t.val = mVal n - ε := by linarith
          let step : ℝ := min (r / 2) (((mVal n - ε) - (pVal n + δ)) / 2)
          have hstep : 0 < step := lt_min (half_pos hr) (half_pos (sub_pos.2 hlt_mid))
          let s : Base := ⟨mVal n - ε - step,
            by linarith [min_le_right (r / 2) (((mVal n - ε) - (pVal n + δ)) / 2), pVal_pos n],
            by linarith⟩
          have hsF := hcov_t s (by
            dsimp only [s]; rw [htval, show mVal n - ε - step - (mVal n - ε) = -step by ring,
              abs_neg, abs_of_pos hstep]
            exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr))
          rcases hsF with hs1 | ⟨_, hs2⟩
          · have := (abs_le.1 hs1).1; dsimp only [s] at this; linarith
          · dsimp only [s] at hs2
            have := min_le_right (r / 2) (((mVal n - ε) - (pVal n + δ)) / 2)
            linarith
    · right
      constructor
      · rcases lt_or_eq_of_le h2 with hlt | heq
        · exact hlt
        · exfalso
          let step : ℝ := min (r / 2) (pVal n / 2)
          have hstep : 0 < step := lt_min (half_pos hr) (half_pos (pVal_pos n))
          let s : Base := ⟨pVal n - step,
            by dsimp only [step]; linarith [min_le_right (r / 2) (pVal n / 2), pVal_pos n],
            by linarith [pVal_le_third n]⟩
          have hsF := hcov_t s (by
            dsimp only [s]; rw [← heq, show pVal n - step - pVal n = -step by ring,
              abs_neg, abs_of_pos hstep]
            exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr))
          rcases hsF with hs1 | ⟨hs2, _⟩
          · have := (abs_le.1 hs1).1; dsimp only [s] at this; linarith
          · dsimp only [s] at hs2; linarith
      · rcases lt_or_eq_of_le h3 with hlt | heq
        · exact hlt
        · exfalso
          let step : ℝ := min (r / 2) (((mVal n - ε) - (pVal n + δ)) / 2)
          have hstep : 0 < step := lt_min (half_pos hr) (half_pos (sub_pos.2 hlt_mid))
          let s : Base := ⟨pVal n + δ + step,
            by linarith [pVal_pos n],
            by linarith [min_le_right (r / 2) (((mVal n - ε) - (pVal n + δ)) / 2)]⟩
          have hsF := hcov_t s (by
            dsimp only [s]; rw [heq, add_sub_cancel_left, abs_of_pos hstep]
            exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr))
          rcases hsF with hs1 | ⟨_, hs2⟩
          · have := (abs_le.1 hs1).1; dsimp only [s] at this
            have := min_le_right (r / 2) (((mVal n - ε) - (pVal n + δ)) / 2)
            linarith
          · dsimp only [s] at hs2; linarith
  refine ⟨U, isRegularOpen_of_closed_sandwich hUopen hFclosed
    (fun _ hz ↦ hz.imp le_of_lt (fun ⟨h1, h2⟩ ↦ ⟨le_of_lt h1, le_of_lt h2⟩)) hint, ?_, ?_⟩
  · exact Or.inl (by rw [hxn]; simp only [mPt, sub_self, abs_zero, hε])
  · rintro (h1 | h2)
    · exact not_lt.2 (le_of_lt h1) hε_y
    · exact hδ_y h2

private theorem semiHausdorff_other {x y : IntervalAbsorbingTails} (hxy' : ofX x ≠ ofX y)
    (hx0 : ofX x ≠ zeroPt) (hxm : ∀ n, ofX x ≠ mPt n) :
    ∃ U : Set IntervalAbsorbingTails, IsRegularOpen U ∧ x ∈ U ∧ y ∉ U := by
  classical
  obtain ⟨r₀, hr₀, hr₀y, _, hr₀m, hr₀p⟩ := exists_radius_away_from_special hxy' hx0 hxm
  let rRight : ℝ := if (ofX x).val < 1 then (1 - (ofX x).val) / 2 else 1
  let rLeft : ℝ := if -1 < (ofX x).val then ((ofX x).val + 1) / 2 else 1
  have hrRight : 0 < rRight := by
    dsimp only [rRight]
    split_ifs with h
    · linarith
    · exact one_pos
  have hrLeft : 0 < rLeft := by
    dsimp only [rLeft]
    split_ifs with h
    · linarith
    · exact one_pos
  let r : ℝ := min r₀ (min rRight rLeft)
  have hr : 0 < r := lt_min hr₀ (lt_min hrRight hrLeft)
  have hr_le : r ≤ r₀ := min_le_left _ _
  have hry : |((ofX y).val - (ofX x).val)| > r := lt_of_le_of_lt hr_le hr₀y
  have hrm : ∀ n, |mVal n - (ofX x).val| > r := fun n ↦ lt_of_le_of_lt hr_le (hr₀m n)
  have hrp : ∀ n₁ n₂, |pVal n₁ - (ofX x).val| ≤ r → |pVal n₂ - (ofX x).val| ≤ r → n₁ = n₂ :=
    fun n₁ n₂ h1 h2 ↦ hr₀p n₁ n₂ (h1.trans hr_le) (h2.trans hr_le)
  let U : Set IntervalAbsorbingTails := {z | |(ofX z).val - (ofX x).val| < r}
  let K : Set IntervalAbsorbingTails := {z | |(ofX z).val - (ofX x).val| ≤ r}
  let F : Set IntervalAbsorbingTails :=
    K ∪ {z | ∃ n : ℕ, ofX z = mPt n ∧ |pVal n - (ofX x).val| ≤ r}
  have hUopen : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨isOpen_base_of_real
      (isOpen_lt (continuous_abs.comp (continuous_id.sub continuous_const)) continuous_const),
      fun n hn ↦ ?_⟩
    exact absurd (lt_trans hn (hrm n)) (lt_irrefl _)
  have hKclosed : IsClosed (toX ⁻¹' K) :=
    isClosed_le (continuous_abs.comp (continuous_subtypeVal.sub continuous_const)) continuous_const
  have hExtra_sub :
      ({t : Base | ∃ n : ℕ, t = mPt n ∧ |pVal n - (ofX x).val| ≤ r}).Subsingleton := by
    rintro t₁ ⟨n₁, rfl, h1⟩ t₂ ⟨n₂, rfl, h2⟩
    rw [hrp n₁ n₂ h1 h2]
  have hFclosed : IsClosed F := by
    refine isClosed_of_euclid (hKclosed.union hExtra_sub.isClosed) ?_
    intro n hn
    have hp_gt : r < |pVal n - (ofX x).val| := by
      by_contra hle
      exact hn (Or.inr ⟨n, rfl, not_lt.1 hle⟩)
    have hne_extra :
        ∀ t : Base, (∃ k : ℕ, t = mPt k ∧ |pVal k - (ofX x).val| ≤ r) → t ≠ pPt n := by
      rintro t ⟨k, rfl, _⟩ heq
      have hval : mVal k = pVal n := congrArg Subtype.val heq
      rcases lt_trichotomy k n with hlt | rfl | hgt
      · have := pVal_ge_three_mul_of_lt hlt; unfold mVal at hval; linarith [pVal_pos n]
      · linarith [pVal_lt_mVal k]
      · have := mVal_le_two_thirds_pVal_of_gt hgt; linarith [pVal_pos n]
    have hpn_notF : pPt n ∉ toX ⁻¹' F := by
      rintro (h1 | h2)
      · exact not_lt.2 h1 hp_gt
      · exact hne_extra (pPt n) h2 rfl
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 (hKclosed.union hExtra_sub.isClosed).isOpen_compl
      (pPt n) hpn_notF
    refine ⟨δ, hδ, fun t ht1 ht2 ↦ hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, show (pPt n).val = pVal n from rfl,
      abs_of_pos (sub_pos.2 ht1)]
    linarith
  have hint : interior (toX ⁻¹' F) ⊆ toX ⁻¹' U := by
    intro t ht
    obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.1 isOpen_interior t ht
    have htF : t ∈ toX ⁻¹' F := interior_subset ht
    rcases htF with htK | ⟨n, rfl, hn_p⟩
    · change |t.val - (ofX x).val| < r
      change |t.val - (ofX x).val| ≤ r at htK
      rcases lt_or_eq_of_le htK with hlt | heq
      · exact hlt
      · exfalso
        have hball_K : ∃ ρ' > 0, ∀ s : Base, |s.val - t.val| < ρ' → s ∈ toX ⁻¹' K := by
          by_cases hex : ∃ k : ℕ, |pVal k - (ofX x).val| ≤ r
          · obtain ⟨k, hk⟩ := hex
            have hne : t ≠ mPt k := fun h ↦ by
              have := hrm k
              rw [h] at heq
              change |mVal k - (ofX x).val| = r at heq
              linarith
            have hd : 0 < |mVal k - t.val| :=
              abs_pos.2 (sub_ne_zero.2 fun h ↦ hne (Subtype.ext h.symm))
            refine ⟨min ρ |mVal k - t.val|, lt_min hρ hd, fun s hs ↦ ?_⟩
            have hsF : s ∈ toX ⁻¹' F := interior_subset (hball (by
              rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
              exact lt_of_lt_of_le hs (min_le_left _ _)))
            rcases hsF with hsK | ⟨k', rfl, hk'⟩
            · exact hsK
            · rw [hrp k' k hk' hk] at hs
              exact absurd (lt_of_lt_of_le hs (min_le_right _ _)) (lt_irrefl _)
          · push Not at hex
            refine ⟨ρ, hρ, fun s hs ↦ ?_⟩
            have hsF : s ∈ toX ⁻¹' F := interior_subset (hball (by
              rwa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]))
            rcases hsF with hsK | ⟨k, _, hk⟩
            · exact hsK
            · exact (not_le.2 (hex k) hk).elim
        obtain ⟨ρ', hρ', hcovK⟩ := hball_K
        rcases eq_or_eq_neg_of_abs_eq heq with hpos | hneg
        · have hxlt1 : (ofX x).val < 1 := by linarith [t.property.2]
          have hrR : r ≤ (1 - (ofX x).val) / 2 := by
            have h1 : r ≤ rRight := (min_le_right _ _).trans (min_le_left _ _)
            simpa [rRight, hxlt1] using h1
          have htlt1 : t.val < 1 := by linarith
          let step : ℝ := min (ρ' / 2) ((1 - t.val) / 2)
          have hstep : 0 < step := lt_min (half_pos hρ') (half_pos (sub_pos.2 htlt1))
          let s : Base := ⟨t.val + step, by linarith [t.property.1],
            by dsimp only [step]; linarith [min_le_right (ρ' / 2) ((1 - t.val) / 2)]⟩
          have hsK : |s.val - (ofX x).val| ≤ r := hcovK s (by
            dsimp only [s]; rw [add_sub_cancel_left, abs_of_pos hstep]
            exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hρ'))
          have := (abs_le.1 hsK).2
          dsimp only [s] at this
          linarith
        · have hxgt : -1 < (ofX x).val := by linarith [t.property.1]
          have hrL : r ≤ ((ofX x).val + 1) / 2 := by
            have h1 : r ≤ rLeft := (min_le_right _ _).trans (min_le_right _ _)
            simpa [rLeft, hxgt] using h1
          have htgt : -1 < t.val := by linarith
          let step : ℝ := min (ρ' / 2) ((t.val + 1) / 2)
          have hstep : 0 < step := lt_min (half_pos hρ') (half_pos (by linarith))
          let s : Base := ⟨t.val - step,
            by dsimp only [step]; linarith [min_le_right (ρ' / 2) ((t.val + 1) / 2)],
            by linarith [t.property.2]⟩
          have hsK : |s.val - (ofX x).val| ≤ r := hcovK s (by
            dsimp [s]; rw [show t.val - step - t.val = -step by ring, abs_neg, abs_of_pos hstep]
            exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hρ'))
          have := (abs_le.1 hsK).1
          dsimp only [s] at this
          linarith
    · exfalso
      have hpos : 0 < |mVal n - (ofX x).val| - r := sub_pos.2 (hrm n)
      let step : ℝ := min (ρ / 2) (min ((|mVal n - (ofX x).val| - r) / 2) ((1 - mVal n) / 2))
      have hstep : 0 < step := lt_min (half_pos hρ)
        (lt_min (half_pos hpos) (half_pos (sub_pos.2 (mVal_lt_one n))))
      have hstep_top : step ≤ (1 - mVal n) / 2 := (min_le_right _ _).trans (min_le_right _ _)
      let s : Base := ⟨mVal n + step, by unfold mVal; linarith [pVal_pos n], by linarith⟩
      have hsF : s ∈ toX ⁻¹' F := interior_subset (hball (by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        dsimp only [mPt, s]
        rw [add_sub_cancel_left, abs_of_pos hstep]
        exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hρ)))
      rcases hsF with hsK | ⟨k, hsk, hk⟩
      · change |s.val - (ofX x).val| ≤ r at hsK
        have htri : |mVal n - (ofX x).val| ≤ |s.val - (ofX x).val| + |s.val - mVal n| := by
          have := abs_sub_le (mVal n) s.val (ofX x).val
          rwa [abs_sub_comm (mVal n) s.val, add_comm] at this
        have hs_dist : |s.val - mVal n| = step := by
          dsimp only [s]; rw [add_sub_cancel_left, abs_of_pos hstep]
        have hstep_le : step ≤ (|mVal n - (ofX x).val| - r) / 2 :=
          (min_le_right _ _).trans (min_le_left _ _)
        linarith
      · have hkn : k = n := hrp k n hk hn_p
        subst hkn
        have := congrArg Subtype.val hsk
        dsimp only [mPt, s] at this
        linarith
  refine ⟨U, isRegularOpen_of_closed_sandwich hUopen hFclosed
    (fun z (hz : |(ofX z).val - (ofX x).val| < r) ↦ Or.inl (le_of_lt hz)) hint, ?_, ?_⟩
  · change |(ofX x).val - (ofX x).val| < r; simpa only [sub_self, abs_zero] using hr
  · intro hyU
    change |(ofX y).val - (ofX x).val| < r at hyU
    exact absurd (lt_trans hyU hry) (lt_irrefl _)

/-- The space is semi-Hausdorff. -/
instance semiHausdorffSpace : SemiHausdorffSpace IntervalAbsorbingTails := by
  classical
  constructor
  intro x y hxy
  have hxy' : ofX x ≠ ofX y := ofX_injective.ne hxy
  by_cases hx0 : ofX x = zeroPt
  · exact semiHausdorff_zero hxy' hx0
  by_cases hxm : ∃ n, ofX x = mPt n
  · obtain ⟨n, hxn⟩ := hxm
    exact semiHausdorff_mPt hxy' hxn
  · push Not at hxm
    exact semiHausdorff_other hxy' hx0 hxm

/-- The space is not Hausdorff: `p_0` and `m_0` cannot be separated by disjoint open sets. -/
theorem not_t2Space : ¬ T2Space IntervalAbsorbingTails := by
  intro h
  have hne : toX (pPt 0) ≠ toX (mPt 0) := fun heq ↦ by
    have := congrArg (fun z ↦ (ofX z).val) heq
    exact ne_of_lt (pVal_lt_mVal 0) this
  obtain ⟨U, V, hU, hV, hpU, hmV, hdisj⟩ := t2_separation hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (isOpen_iff.1 hU).1 (pPt 0) hpU
  obtain ⟨δ, hδ, htail⟩ := (isOpen_iff.1 hV).2 0 hmV
  let step : ℝ := min (ε / 2) (min (δ / 2) ((1 - pVal 0) / 2))
  have hstep : 0 < step :=
    lt_min (half_pos hε) (lt_min (half_pos hδ) (half_pos (by linarith [pVal_le_third 0])))
  let s : Base := ⟨pVal 0 + step,
    by linarith [pVal_pos 0],
    by
      have h1 : step ≤ (1 - pVal 0) / 2 := (min_le_right _ _).trans (min_le_right _ _)
      linarith [pVal_le_third 0]⟩
  have hsU : toX s ∈ U := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    dsimp only [pPt, s]; rw [add_sub_cancel_left, abs_of_pos hstep]
    exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε))
  have hsV : toX s ∈ V := htail s (by dsimp only [s]; linarith) (by
    dsimp only [s]
    have h1 : step ≤ δ / 2 := (min_le_right _ _).trans (min_le_left _ _)
    linarith)
  exact Set.disjoint_left.1 hdisj hsU hsV

/-- Straight-line Euclidean path between two distinct points in a convex subset of `Base`. -/
private theorem exists_straight_path_in {V : Set IntervalAbsorbingTails}
    (hconv : Convex ℝ ((fun t : Base ↦ t.val) '' (toX ⁻¹' V)))
    {x y : V} (hxy : x ≠ y) :
    ∃ p : Path x y, Function.Injective p := by
  have hxy' : (ofX x.val).val ≠ (ofX y.val).val :=
    fun h ↦ hxy (Subtype.ext (ofX_injective (Subtype.ext h)))
  let γ : unitInterval → Base := fun t ↦
    ⟨(1 - (t : ℝ)) * (ofX x.val).val + (t : ℝ) * (ofX y.val).val,
      by nlinarith [(ofX x.val).property.1, (ofX y.val).property.1, t.property.1, t.property.2],
      by nlinarith [(ofX x.val).property.2, (ofX y.val).property.2, t.property.1, t.property.2]⟩
  have hγ_cont : Continuous γ := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  have hγ_mem : ∀ t : unitInterval, toX (γ t) ∈ V := by
    intro t
    have hmem : (γ t).val ∈ (fun s : Base ↦ s.val) '' (toX ⁻¹' V) := by
      have hx_mem : (ofX x.val).val ∈ (fun s : Base ↦ s.val) '' (toX ⁻¹' V) :=
        ⟨ofX x.val, x.property, rfl⟩
      have hy_mem : (ofX y.val).val ∈ (fun s : Base ↦ s.val) '' (toX ⁻¹' V) :=
        ⟨ofX y.val, y.property, rfl⟩
      exact hconv hx_mem hy_mem (sub_nonneg.2 t.property.2) t.property.1 (by ring)
    obtain ⟨s, hsV, hsval⟩ := hmem
    have : γ t = s := Subtype.ext hsval.symm
    rwa [this]
  refine ⟨⟨⟨fun t ↦ ⟨toX (γ t), hγ_mem t⟩, (continuous_toX.comp hγ_cont).subtype_mk _⟩,
      Subtype.ext (ofX_injective (Subtype.ext (by simp [γ]))),
      Subtype.ext (ofX_injective (Subtype.ext (by simp [γ])))⟩, ?_⟩
  intro t₁ t₂ h
  have hval := congrArg (fun z : V ↦ (ofX z.val).val) h
  dsimp only [Path.coe_mk', ContinuousMap.coe_mk, γ] at hval
  have hsub : ((t₁ : ℝ) - (t₂ : ℝ)) * ((ofX y.val).val - (ofX x.val).val) = 0 := by linarith
  rcases mul_eq_zero.1 hsub with h1 | h2
  · exact Subtype.ext (by linarith)
  · exact (hxy' (by linarith)).elim

/-- The space is injectively path connected via straight Euclidean segments. -/
instance injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace IntervalAbsorbingTails := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hconv :
      Convex ℝ ((fun t : Base ↦ t.val) '' (toX ⁻¹' (univ : Set IntervalAbsorbingTails))) := by
    have heq : (fun t : Base ↦ t.val) '' (toX ⁻¹' (univ : Set IntervalAbsorbingTails)) =
        Icc (-1 : ℝ) 1 := by
      ext r
      simp only [preimage_univ, image_univ, mem_range, mem_Icc]
      exact ⟨fun ⟨t, ht⟩ ↦ ht ▸ t.property, fun hr ↦ ⟨⟨r, hr⟩, rfl⟩⟩
    rw [heq]
    exact convex_Icc (-1 : ℝ) 1
  obtain ⟨p, hp⟩ := exists_straight_path_in (V := univ) hconv
    (x := ⟨x, mem_univ _⟩) (y := ⟨y, mem_univ _⟩) (fun h ↦ hxy (congrArg Subtype.val h))
  exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩

/-- Helper: in `V = (m_n - ε, m_n + ε) ∪ (p_n, p_n + δ)`, there is an injective path from any
`u ∈ (p_n, p_n + δ)` to `m_n`. -/
private theorem exists_tail_to_m_path {n : ℕ} {ε δ : ℝ} (hε : 0 < ε) (hδ : 0 < δ)
    (hδ_p : δ ≤ pVal n / 4)
    {u : Base} (hu1 : pVal n < u.val) (hu2 : u.val < pVal n + δ) :
    let V : Set IntervalAbsorbingTails :=
      {z | |(ofX z).val - mVal n| < ε ∨ (pVal n < (ofX z).val ∧ (ofX z).val < pVal n + δ)}
    ∃ p : Path (⟨toX u, Or.inr ⟨hu1, hu2⟩⟩ : V)
        (⟨toX (mPt n), Or.inl (by simp only [mPt, sub_self, abs_zero, hε])⟩ : V),
      Function.Injective p ∧
      ∀ t : unitInterval, (t : ℝ) < 1 → pVal n < (ofX (p t).val).val ∧
        (ofX (p t).val).val < pVal n + δ := by
  classical
  intro V
  let f : unitInterval → Base := fun t ↦
    if (t : ℝ) < 1 then
      ⟨pVal n + (1 - (t : ℝ)) * (u.val - pVal n),
        by nlinarith [pVal_pos n, t.property.2, hu1],
        by nlinarith [u.property.2, t.property.1, t.property.2, hu1, pVal_le_third n]⟩
    else mPt n
  have hf_mem : ∀ t : unitInterval, toX (f t) ∈ V := by
    intro t
    dsimp only [unitInterval.coe_lt_one, f]
    split_ifs with ht
    · right
      constructor
      · nlinarith [hu1, ht]
      · nlinarith [hu1, hu2, t.property.1]
    · left
      simp only [mPt, sub_self, abs_zero, hε]
  have hf_cont : Continuous (fun t ↦ toX (f t)) := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht : (t : ℝ) < 1
    · -- On `{s | (s : ℝ) < 1}`, `f` agrees with the continuous linear map.
      let g : unitInterval → Base := fun s ↦
        ⟨pVal n + (1 - (s : ℝ)) * (u.val - pVal n),
          by nlinarith [pVal_pos n, s.property.2, hu1],
          by nlinarith [u.property.2, s.property.1, s.property.2, hu1, pVal_le_third n]⟩
      have hg_cont : Continuous (fun s ↦ toX (g s)) :=
        continuous_toX.comp (Continuous.subtype_mk (by fun_prop) _)
      have hev : (fun s ↦ toX (f s)) =ᶠ[nhds t] (fun s ↦ toX (g s)) := by
        filter_upwards [(isOpen_lt continuous_subtypeVal continuous_const).mem_nhds ht] with s hs
        dsimp only [f, g]
        rw [ite_eq_left_iff.2 fun h ↦ (h hs).elim]
      exact hg_cont.continuousAt.congr hev.symm
    · -- At `t = 1`, `toX (f t) = toX (mPt n)`.
      have ht1 : (t : ℝ) = 1 := le_antisymm t.property.2 (not_lt.1 ht)
      rw [ContinuousAt, Filter.tendsto_iff_forall_eventually_mem]
      intro W hW
      obtain ⟨O, hOW, hOopen, hmO⟩ := mem_nhds_iff.1 hW
      have hmO' : mPt n ∈ toX ⁻¹' O := by
        have hft : f t = mPt n := by dsimp only [f]; exact ite_eq_right_iff.2 fun h ↦ (ht h).elim
        simpa only [mem_preimage, hft] using hmO
      obtain ⟨δ', hδ', htail⟩ := (isOpen_iff.1 hOopen).2 n hmO'
      let cut : ℝ := 1 - δ' / (u.val - pVal n)
      have hcut_lt : cut < (t : ℝ) := by
        rw [ht1]; dsimp only [cut]; linarith [div_pos hδ' (sub_pos.2 hu1)]
      filter_upwards [(isOpen_lt continuous_const continuous_subtypeVal).mem_nhds hcut_lt] with s hs
      apply hOW
      by_cases hs1 : (s : ℝ) < 1
      · have hval : (f s).val = pVal n + (1 - (s : ℝ)) * (u.val - pVal n) := by
          dsimp only [f]; rw [ite_eq_left_iff.2 fun h ↦ (h hs1).elim]
        apply htail (f s)
        · rw [hval]; nlinarith [hu1, hs1]
        · rw [hval]
          have h1 : 1 - (s : ℝ) < δ' / (u.val - pVal n) := by dsimp only [cut] at hs; linarith
          have h2 : (1 - (s : ℝ)) * (u.val - pVal n) < δ' := (lt_div_iff₀ (sub_pos.2 hu1)).1 h1
          linarith
      · have hfs : f s = mPt n := by dsimp only [f]; exact ite_eq_right_iff.2 fun h ↦ (hs1 h).elim
        simpa only [hfs, mem_preimage] using hmO'
  have hf0 : (f 0).val = u.val := by
    have h01 : ((0 : unitInterval) : ℝ) < 1 := by norm_num
    dsimp only [f]; rw [ite_eq_left_iff.2 fun h ↦ (h h01).elim]; simp only [Icc.coe_zero, sub_zero,
        one_mul, add_sub_cancel]
  have hf1 : (f 1).val = (mPt n).val := by
    have h11 : ¬ (((1 : unitInterval) : ℝ) < 1) := by norm_num
    dsimp only [f]; rw [ite_eq_right_iff.2 fun h ↦ (h11 h).elim]
  refine ⟨⟨⟨fun t ↦ ⟨toX (f t), hf_mem t⟩, hf_cont.subtype_mk _⟩,
      Subtype.ext (ofX_injective (Subtype.ext hf0)),
      Subtype.ext (ofX_injective (Subtype.ext hf1))⟩, ?_, ?_⟩
  · intro t₁ t₂ h
    have hval : (f t₁).val = (f t₂).val := congrArg (fun z : V ↦ (ofX z.val).val) h
    by_cases h1 : (t₁ : ℝ) < 1 <;> by_cases h2 : (t₂ : ℝ) < 1
    · have hv1 : (f t₁).val = pVal n + (1 - (t₁ : ℝ)) * (u.val - pVal n) := by
        dsimp only [f]; rw [ite_eq_left_iff.2 fun h ↦ (h h1).elim]
      have hv2 : (f t₂).val = pVal n + (1 - (t₂ : ℝ)) * (u.val - pVal n) := by
        dsimp only [f]; rw [ite_eq_left_iff.2 fun h ↦ (h h2).elim]
      rw [hv1, hv2] at hval
      have hsub : ((t₂ : ℝ) - (t₁ : ℝ)) * (u.val - pVal n) = 0 := by linarith
      rcases mul_eq_zero.1 hsub with ha | hb
      · exact Subtype.ext (by linarith)
      · linarith
    · exfalso
      have hv1 : (f t₁).val = pVal n + (1 - (t₁ : ℝ)) * (u.val - pVal n) := by
        dsimp only [f]; rw [ite_eq_left_iff.2 fun h ↦ (h h1).elim]
      have hv2 : (f t₂).val = mVal n := by
        dsimp only [f]; rw [ite_eq_right_iff.2 fun h ↦ (h2 h).elim]; rfl
      rw [hv1, hv2] at hval
      have : pVal n + (1 - (t₁ : ℝ)) * (u.val - pVal n) < pVal n + δ := by
        nlinarith [hu1, hu2, t₁.property.1]
      unfold mVal at hval
      linarith [pVal_pos n]
    · exfalso
      have hv1 : (f t₁).val = mVal n := by
        dsimp only [f]; rw [ite_eq_right_iff.2 fun h ↦ (h1 h).elim]; rfl
      have hv2 : (f t₂).val = pVal n + (1 - (t₂ : ℝ)) * (u.val - pVal n) := by
        dsimp only [f]; rw [ite_eq_left_iff.2 fun h ↦ (h h2).elim]
      rw [hv1, hv2] at hval
      have : pVal n + (1 - (t₂ : ℝ)) * (u.val - pVal n) < pVal n + δ := by
        nlinarith [hu1, hu2, t₂.property.1]
      unfold mVal at hval
      linarith [pVal_pos n]
    · exact Subtype.ext (le_antisymm (le_trans t₁.property.2 (not_lt.1 h2))
        (le_trans t₂.property.2 (not_lt.1 h1)))
  · intro t ht
    have hv : (f t).val = pVal n + (1 - (t : ℝ)) * (u.val - pVal n) := by
      dsimp only [f]; rw [ite_eq_left_iff.2 fun h ↦ (h ht).elim]
    change pVal n < (f t).val ∧ (f t).val < pVal n + δ
    rw [hv]
    exact ⟨by nlinarith [hu1, ht], by nlinarith [hu1, hu2, t.property.1]⟩

private theorem locallyArc_zero {x : IntervalAbsorbingTails} {U : Set IntervalAbsorbingTails}
    (hU : IsOpen U) (hxU : x ∈ U) (hx0 : ofX x = zeroPt) :
    ∃ V : Set IntervalAbsorbingTails, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      InjectivelyPathConnectedSpace V := by
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 (isOpen_iff.1 hU).1 (ofX x) hxU
  obtain ⟨N, hN⟩ := exists_pVal_lt (lt_min hr one_pos)
  let η : ℝ := (5 / 6) * pVal N
  have hη_pos : 0 < η := by dsimp only [η]; linarith [pVal_pos N]
  have hη_lt_r : η < r := by
    have : pVal N < r := lt_of_lt_of_le hN (min_le_left _ _)
    dsimp only [η]; linarith [pVal_pos N]
  let V : Set IntervalAbsorbingTails := {z | |(ofX z).val| < η}
  have hVopen : IsOpen V := by
    rw [isOpen_iff]
    refine ⟨isOpen_base_of_real (isOpen_lt continuous_abs continuous_const), fun n hn ↦ ?_⟩
    have hmn : mVal n < η := by
      have hpos : 0 < mVal n := by linarith [pVal_pos n, pVal_lt_mVal n]
      simpa [V, mPt, abs_of_pos hpos] using hn
    refine ⟨η - pVal n, by linarith [pVal_lt_mVal n], fun t ht1 ht2 ↦ ?_⟩
    change |t.val| < η
    rw [abs_of_pos (lt_trans (pVal_pos n) ht1)]
    linarith
  have hVU : V ⊆ U := fun z hz ↦ hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx0, show zeroPt.val = 0 from rfl,
      sub_zero]
    exact lt_trans hz hη_lt_r)
  have hVconv : Convex ℝ ((fun t : Base ↦ t.val) '' (toX ⁻¹' V)) := by
    rintro a ⟨ta, hta, rfl⟩ b ⟨tb, htb, rfl⟩ α β hα hβ hsum
    change |ta.val| < η at hta
    change |tb.val| < η at htb
    refine ⟨⟨α * ta.val + β * tb.val,
      by nlinarith [ta.property.1, tb.property.1],
      by nlinarith [ta.property.2, tb.property.2]⟩, ?_, rfl⟩
    change |α * ta.val + β * tb.val| < η
    calc |α * ta.val + β * tb.val|
        ≤ |α * ta.val| + |β * tb.val| := abs_add_le _ _
      _ = α * |ta.val| + β * |tb.val| := by
          rw [abs_mul, abs_mul, abs_of_nonneg hα, abs_of_nonneg hβ]
      _ < α * η + β * η := by
          rcases eq_or_lt_of_le hα with rfl | hαpos
          · have hβ1 : β = 1 := by linarith
            subst hβ1; simpa only [zero_mul, one_mul, zero_add, gt_iff_lt] using htb
          · nlinarith [hta, htb]
      _ = η := by nlinarith
  refine ⟨V, hVopen, ?_, hVU, ⟨fun a b hab ↦ exists_straight_path_in hVconv hab⟩⟩
  change |(ofX x).val| < η
  rw [hx0]; simpa only [zeroPt, abs_zero] using hη_pos

private theorem locallyArc_mPt {x : IntervalAbsorbingTails} {U : Set IntervalAbsorbingTails}
    (hU : IsOpen U) (hxU : x ∈ U) {n : ℕ} (hxn : ofX x = mPt n) :
    ∃ V : Set IntervalAbsorbingTails, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      InjectivelyPathConnectedSpace V := by
  classical
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.1 (isOpen_iff.1 hU).1 (mPt n) (hxn ▸ hxU)
  obtain ⟨δ₀, hδ₀, htail⟩ := (isOpen_iff.1 hU).2 n (hxn ▸ hxU)
  let ε : ℝ := min (pVal n / 4) ε₀
  let δ : ℝ := min (pVal n / 4) δ₀
  have hε : 0 < ε := lt_min (by linarith [pVal_pos n]) hε₀
  have hδ : 0 < δ := lt_min (by linarith [pVal_pos n]) hδ₀
  have hε_p : ε ≤ pVal n / 4 := min_le_left _ _
  have hδ_p : δ ≤ pVal n / 4 := min_le_left _ _
  let V : Set IntervalAbsorbingTails :=
    {z | |(ofX z).val - mVal n| < ε ∨ (pVal n < (ofX z).val ∧ (ofX z).val < pVal n + δ)}
  have hVopen : IsOpen V := by
    rw [isOpen_iff]
    refine ⟨(isOpen_base_of_real
      (isOpen_lt (continuous_abs.comp (continuous_id.sub continuous_const)) continuous_const)).union
      (isOpen_base_of_real (isOpen_Ioo (a := pVal n) (b := pVal n + δ))), fun k hk ↦ ?_⟩
    change |mVal k - mVal n| < ε ∨ (pVal n < mVal k ∧ mVal k < pVal n + δ) at hk
    have hkn : k = n := by
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h3 := pVal_ge_three_mul_of_lt hlt
        rcases hk with h1 | ⟨_, h2⟩
        · rw [abs_of_pos (by unfold mVal; linarith [pVal_pos n])] at h1
          unfold mVal at h1; linarith [pVal_pos n]
        · unfold mVal at h2; linarith [pVal_pos n]
      · have hmk := mVal_le_two_thirds_pVal_of_gt hgt
        have hmn_eq : mVal n = 2 * pVal n := rfl
        rcases hk with h1 | ⟨h2, _⟩
        · rw [abs_sub_comm, abs_of_pos (by linarith [pVal_pos n, hmk, hmn_eq])] at h1
          linarith [pVal_pos n, hmk, hmn_eq]
        · linarith [pVal_pos n]
    subst hkn
    exact ⟨δ, hδ, fun t ht1 ht2 ↦ Or.inr ⟨ht1, ht2⟩⟩
  have hVU : V ⊆ U := by
    rintro z (h1 | ⟨h2, h3⟩)
    · exact hball (by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        exact lt_of_lt_of_le h1 (min_le_right _ _))
    · exact htail (ofX z) h2 (by linarith [min_le_right (pVal n / 4) δ₀])
  have hVarc : InjectivelyPathConnectedSpace V := by
    refine ⟨fun a b hab ↦ ?_⟩
    let V₁ : Set IntervalAbsorbingTails := {z | |(ofX z).val - mVal n| < ε}
    let V₂ : Set IntervalAbsorbingTails := {z | pVal n < (ofX z).val ∧ (ofX z).val < pVal n + δ}
    have hV₁_conv : Convex ℝ ((fun t : Base ↦ t.val) '' (toX ⁻¹' V₁)) := by
      rintro r₁ ⟨t₁, ht₁, rfl⟩ r₂ ⟨t₂, ht₂, rfl⟩ α β hα hβ hsum
      change |t₁.val - mVal n| < ε at ht₁
      change |t₂.val - mVal n| < ε at ht₂
      refine ⟨⟨α * t₁.val + β * t₂.val,
        by nlinarith [t₁.property.1, t₂.property.1],
        by nlinarith [t₁.property.2, t₂.property.2]⟩, ?_, rfl⟩
      change |α * t₁.val + β * t₂.val - mVal n| < ε
      have hrew : α * t₁.val + β * t₂.val - mVal n =
          α * (t₁.val - mVal n) + β * (t₂.val - mVal n) := by
        calc α * t₁.val + β * t₂.val - mVal n
            = α * t₁.val + β * t₂.val - (α + β) * mVal n := by rw [hsum, one_mul]
          _ = α * (t₁.val - mVal n) + β * (t₂.val - mVal n) := by ring
      rw [hrew]
      calc |α * (t₁.val - mVal n) + β * (t₂.val - mVal n)|
          ≤ |α * (t₁.val - mVal n)| + |β * (t₂.val - mVal n)| := abs_add_le _ _
        _ = α * |t₁.val - mVal n| + β * |t₂.val - mVal n| := by
            rw [abs_mul, abs_mul, abs_of_nonneg hα, abs_of_nonneg hβ]
        _ < α * ε + β * ε := by
            rcases eq_or_lt_of_le hα with rfl | hαpos
            · have hβ1 : β = 1 := by linarith
              subst hβ1; simpa only [zero_mul, one_mul, zero_add, gt_iff_lt] using ht₂
            · nlinarith [ht₁, ht₂]
        _ = ε := by nlinarith
    have hV₂_conv : Convex ℝ ((fun t : Base ↦ t.val) '' (toX ⁻¹' V₂)) := by
      rintro r₁ ⟨t₁, ht₁, rfl⟩ r₂ ⟨t₂, ht₂, rfl⟩ α β hα hβ hsum
      change pVal n < t₁.val ∧ t₁.val < pVal n + δ at ht₁
      change pVal n < t₂.val ∧ t₂.val < pVal n + δ at ht₂
      refine ⟨⟨α * t₁.val + β * t₂.val,
        by nlinarith [t₁.property.1, t₂.property.1],
        by nlinarith [t₁.property.2, t₂.property.2]⟩, ?_, rfl⟩
      change pVal n < α * t₁.val + β * t₂.val ∧ α * t₁.val + β * t₂.val < pVal n + δ
      rcases eq_or_lt_of_le hα with rfl | hαpos
      · have hβ1 : β = 1 := by linarith
        subst hβ1; simpa only [zero_mul, one_mul, zero_add] using ht₂
      · exact ⟨by nlinarith [ht₁.1, ht₂.1], by nlinarith [ht₁.2, ht₂.2]⟩
    have hjoin_21 : ∀ (u v : V), (pVal n < (ofX u.val).val ∧ (ofX u.val).val < pVal n + δ) →
        |(ofX v.val).val - mVal n| < ε → ∃ p : Path u v, Function.Injective p := by
      intro u v ⟨hu1, hu2⟩ hv1
      obtain ⟨p₁, hp₁_inj, hp₁_lt⟩ := exists_tail_to_m_path hε hδ hδ_p hu1 hu2
      let mV : V := ⟨toX (mPt n), Or.inl (by simp only [mPt, sub_self, abs_zero, hε])⟩
      by_cases hvm : v = mV
      · subst hvm
        exact ⟨p₁, hp₁_inj⟩
      · obtain ⟨p₂, hp₂_inj⟩ := exists_straight_path_in (V := V₁) hV₁_conv
          (x := ⟨toX (mPt n), by simp [V₁, mPt, hε]⟩) (y := ⟨v.val, hv1⟩)
          (fun h ↦ hvm (Subtype.ext (congrArg Subtype.val h).symm))
        let incl₁ : V₁ → V := fun z ↦ ⟨z.val, Or.inl z.property⟩
        have hincl₁ : Continuous incl₁ := Continuous.subtype_mk continuous_subtypeVal _
        let p₂V : Path mV v := p₂.map hincl₁
        refine ⟨p₁.trans p₂V, ?_⟩
        intro t₁ t₂ h
        have hdisj_pieces : ∀ s₁ s₂ : unitInterval, (s₁ : ℝ) < 1 → p₁ s₁ ≠ p₂V s₂ := by
          intro s₁ s₂ hs₁ heq
          set xv : ℝ := (ofX (p₁ s₁).val).val
          have h1 : xv < pVal n + δ := (hp₁_lt s₁ hs₁).2
          have h2 : |(ofX (p₂V s₂).val).val - mVal n| < ε := (p₂ s₂).property
          rw [← heq] at h2
          have h3 : -ε < xv - 2 * pVal n := (abs_lt.1 h2).1
          linarith [pVal_pos n, hε_p, hδ_p]
        have htrans_eval : ∀ t : unitInterval, (p₁.trans p₂V) t =
            if hle : (t : ℝ) ≤ 1 / 2 then
              p₁ ⟨2 * (t : ℝ), by constructor <;> linarith [t.property.1, hle]⟩
            else
              p₂V ⟨2 * (t : ℝ) - 1, by constructor <;> linarith [t.property.2, not_le.1 hle]⟩ := by
          intro t
          simp only [mem_ofPred_eq, WithTopology.toTopology_ofTopology, Path.trans_apply, one_div]
        rw [htrans_eval t₁, htrans_eval t₂] at h
        split_ifs at h with h1 h2 h2
        · have heq := hp₁_inj h
          have hval := congrArg Subtype.val heq
          exact Subtype.ext (by linarith)
        · rcases lt_or_eq_of_le h1 with h1lt | h1eq
          · exact (hdisj_pieces _ _ (by linarith) h).elim
          · have h1m : p₁ ⟨2 * (t₁ : ℝ), by constructor <;> linarith [t₁.property.1, h1]⟩ = mV := by
              have harg : (⟨2 * (t₁ : ℝ), by constructor <;> linarith [t₁.property.1, h1]⟩ :
                  unitInterval) = 1 := Subtype.ext (by change 2 * (t₁ : ℝ) = 1; linarith)
              rw [harg]
              exact p₁.target
            rw [h1m] at h
            have h0 : p₂V 0 = mV := p₂V.source
            have heq := hp₂_inj (Subtype.ext (congrArg (fun z : V ↦ z.val) (h0.trans h)))
            have hval := congrArg Subtype.val heq
            dsimp only [Icc.coe_zero] at hval
            linarith
        · rcases lt_or_eq_of_le h2 with h2lt | h2eq
          · exact (hdisj_pieces _ _ (by linarith) h.symm).elim
          · have h2m : p₁ ⟨2 * (t₂ : ℝ), by constructor <;> linarith [t₂.property.1, h2]⟩ = mV := by
              have harg : (⟨2 * (t₂ : ℝ), by constructor <;> linarith [t₂.property.1, h2]⟩ :
                  unitInterval) = 1 := Subtype.ext (by change 2 * (t₂ : ℝ) = 1; linarith)
              rw [harg]
              exact p₁.target
            rw [h2m] at h
            have h0 : p₂V 0 = mV := p₂V.source
            have heq := hp₂_inj (Subtype.ext (congrArg (fun z : V ↦ z.val) (h0.trans h.symm)))
            have hval := congrArg Subtype.val heq
            dsimp only [Icc.coe_zero] at hval
            linarith
        · have heq := hp₂_inj (Subtype.ext (congrArg (fun z : V ↦ z.val) h))
          have hval := congrArg Subtype.val heq
          exact Subtype.ext (by linarith)
    let incl₁ : V₁ → V := fun z ↦ ⟨z.val, Or.inl z.property⟩
    have hincl₁ : Continuous incl₁ := Continuous.subtype_mk continuous_subtypeVal _
    let incl₂ : V₂ → V := fun z ↦ ⟨z.val, Or.inr z.property⟩
    have hincl₂ : Continuous incl₂ := Continuous.subtype_mk continuous_subtypeVal _
    rcases a.property with ha1 | ha2 <;> rcases b.property with hb1 | hb2
    · obtain ⟨p, hp⟩ := exists_straight_path_in (V := V₁) hV₁_conv
        (x := ⟨a.val, ha1⟩) (y := ⟨b.val, hb1⟩)
        (fun h ↦ hab (Subtype.ext (congrArg (fun z : V₁ ↦ z.val) h)))
      exact ⟨p.map hincl₁, fun _ _ h ↦ hp (Subtype.ext (congrArg (fun z : V ↦ z.val) h))⟩
    · obtain ⟨p, hp⟩ := hjoin_21 b a hb2 ha1
      exact ⟨p.symm, fun t₁ t₂ h ↦ by
        have hval : (1 : ℝ) - (t₁ : ℝ) = 1 - (t₂ : ℝ) := congrArg Subtype.val (hp h)
        exact Subtype.ext (by linarith)⟩
    · exact hjoin_21 a b ha2 hb1
    · obtain ⟨p, hp⟩ := exists_straight_path_in (V := V₂) hV₂_conv
        (x := ⟨a.val, ha2⟩) (y := ⟨b.val, hb2⟩)
        (fun h ↦ hab (Subtype.ext (congrArg (fun z : V₂ ↦ z.val) h)))
      exact ⟨p.map hincl₂, fun _ _ h ↦ hp (Subtype.ext (congrArg (fun z : V ↦ z.val) h))⟩
  refine ⟨V, hVopen, Or.inl (by rw [hxn]; simp only [mPt, sub_self, abs_zero, hε]), hVU, hVarc⟩

private theorem locallyArc_other {x : IntervalAbsorbingTails} {U : Set IntervalAbsorbingTails}
    (hU : IsOpen U) (hxU : x ∈ U) (hx0 : ofX x ≠ zeroPt) (hxm : ∀ n, ofX x ≠ mPt n) :
    ∃ V : Set IntervalAbsorbingTails, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      InjectivelyPathConnectedSpace V := by
  obtain ⟨r₀, hr₀, hball⟩ := Metric.isOpen_iff.1 (isOpen_iff.1 hU).1 (ofX x) hxU
  obtain ⟨r₁, hr₁, _, _, hrm, _⟩ := exists_radius_away_from_special
    (y := zeroPt) hx0 hx0 hxm
  let r : ℝ := min r₀ r₁
  have hr : 0 < r := lt_min hr₀ hr₁
  let V : Set IntervalAbsorbingTails := {z | |(ofX z).val - (ofX x).val| < r}
  have hVopen : IsOpen V := by
    rw [isOpen_iff]
    refine ⟨isOpen_base_of_real
      (isOpen_lt (continuous_abs.comp (continuous_id.sub continuous_const)) continuous_const),
      fun n hn ↦ ?_⟩
    exact absurd (lt_trans hn (lt_of_le_of_lt (min_le_right _ _) (hrm n))) (lt_irrefl _)
  have hVU : V ⊆ U := fun z hz ↦ hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact lt_of_lt_of_le hz (min_le_left _ _))
  have hVconv : Convex ℝ ((fun t : Base ↦ t.val) '' (toX ⁻¹' V)) := by
    rintro a ⟨ta, hta, rfl⟩ b ⟨tb, htb, rfl⟩ α β hα hβ hsum
    change |ta.val - (ofX x).val| < r at hta
    change |tb.val - (ofX x).val| < r at htb
    refine ⟨⟨α * ta.val + β * tb.val,
      by nlinarith [ta.property.1, tb.property.1],
      by nlinarith [ta.property.2, tb.property.2]⟩, ?_, rfl⟩
    change |α * ta.val + β * tb.val - (ofX x).val| < r
    have hrew : α * ta.val + β * tb.val - (ofX x).val =
        α * (ta.val - (ofX x).val) + β * (tb.val - (ofX x).val) := by
      calc α * ta.val + β * tb.val - (ofX x).val
          = α * ta.val + β * tb.val - (α + β) * (ofX x).val := by rw [hsum, one_mul]
        _ = α * (ta.val - (ofX x).val) + β * (tb.val - (ofX x).val) := by ring
    rw [hrew]
    calc |α * (ta.val - (ofX x).val) + β * (tb.val - (ofX x).val)|
        ≤ |α * (ta.val - (ofX x).val)| + |β * (tb.val - (ofX x).val)| := abs_add_le _ _
      _ = α * |ta.val - (ofX x).val| + β * |tb.val - (ofX x).val| := by
          rw [abs_mul, abs_mul, abs_of_nonneg hα, abs_of_nonneg hβ]
      _ < α * r + β * r := by
          rcases eq_or_lt_of_le hα with rfl | hαpos
          · have hβ1 : β = 1 := by linarith
            subst hβ1; simpa only [zero_mul, one_mul, zero_add, gt_iff_lt] using htb
          · nlinarith [hta, htb]
      _ = r := by nlinarith
  refine ⟨V, hVopen, by change |(ofX x).val - (ofX x).val| < r; simpa using hr, hVU,
    ⟨fun a b hab ↦ exists_straight_path_in hVconv hab⟩⟩

/-- The space is locally injectively path connected. -/
instance locallyInjectivelyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace IntervalAbsorbingTails := by
  classical
  constructor
  intro x U hU hxU
  by_cases hx0 : ofX x = zeroPt
  · exact locallyArc_zero hU hxU hx0
  by_cases hxm : ∃ n, ofX x = mPt n
  · obtain ⟨n, hxn⟩ := hxm
    exact locallyArc_mPt hU hxU hxn
  · push Not at hxm
    exact locallyArc_other hU hxU hx0 hxm

/-- Left endpoint `0.9 · p_n` of the blocking interval around `[p_n, m_n]`. -/
def aPt (n : ℕ) : Base :=
  ⟨(9 / 10) * pVal n, by linarith [pVal_pos n], by linarith [pVal_le_third n]⟩

/-- Right endpoint `2.1 · p_n` of the blocking interval around `[p_n, m_n]`. -/
def bPt (n : ℕ) : Base :=
  ⟨(21 / 10) * pVal n, by linarith [pVal_pos n], by linarith [pVal_le_third n]⟩

private theorem isOpen_Iio_of_le_mVal {n : ℕ} {c : ℝ} (hc : c ≤ mVal n) :
    IsOpen ({z : IntervalAbsorbingTails | (ofX z).val < c}) := by
  rw [isOpen_iff]
  refine ⟨isOpen_base_of_real (isOpen_Iio (a := c)), fun k hk ↦ ?_⟩
  change mVal k < c at hk
  have hkn : n < k := by
    by_contra hle
    exact not_lt.2 (mVal_strictAnti.antitone (not_lt.1 hle)) (lt_of_lt_of_le hk hc)
  refine ⟨mVal k - pVal k, sub_pos.2 (pVal_lt_mVal k), fun t _ ht2 ↦ ?_⟩
  change t.val < c
  linarith

private theorem isOpen_Ioi_mVal (n : ℕ) :
    IsOpen ({z : IntervalAbsorbingTails | mVal n < (ofX z).val}) := by
  rw [isOpen_iff]
  refine ⟨isOpen_base_of_real (isOpen_Ioi (a := mVal n)), fun k hk ↦ ?_⟩
  have hkn : k < n := by
    by_contra hle
    exact not_lt.2 (mVal_strictAnti.antitone (not_lt.1 hle)) hk
  have hpk : mVal n < pVal k := by
    have := pVal_ge_three_mul_of_lt hkn; unfold mVal; linarith [pVal_pos n]
  exact ⟨1, one_pos, fun t ht1 _ ↦ lt_trans hpk ht1⟩

private theorem isOpen_Ioo_of_ge_pVal {n : ℕ} {c : ℝ} (hc : pVal n ≤ c) :
    IsOpen ({z : IntervalAbsorbingTails | c < (ofX z).val ∧ (ofX z).val < mVal n}) := by
  rw [isOpen_iff]
  refine ⟨isOpen_base_of_real (isOpen_Ioo (a := c) (b := mVal n)), fun k hk ↦ ?_⟩
  change c < mVal k ∧ mVal k < mVal n at hk
  rcases lt_trichotomy k n with hlt | rfl | hgt
  · exact absurd hk.2 (not_lt.2 (le_of_lt (mVal_strictAnti hlt)))
  · exact absurd hk.2 (lt_irrefl _)
  · have := mVal_le_two_thirds_pVal_of_gt hgt
    exact absurd hk.1 (not_lt.2 (by linarith [pVal_pos n]))

/-- There is no embedded arc from `aPt n` to `bPt n` in `IntervalAbsorbingTails`. -/
theorem no_embedded_arc_between (n : ℕ) (γ : Path (toX (aPt n)) (toX (bPt n)))
    (hγ : IsEmbedding γ) : False := by
  let L : Set IntervalAbsorbingTails := {z | (ofX z).val < mVal n}
  let R : Set IntervalAbsorbingTails := {z | mVal n < (ofX z).val}
  have hLopen : IsOpen L := isOpen_Iio_of_le_mVal le_rfl
  have hRopen : IsOpen R := isOpen_Ioi_mVal n
  -- Step 1: `toX (mPt n) ∈ range γ`.
  have hm_mem : toX (mPt n) ∈ range γ := by
    by_contra hnot
    have hcov : range γ ⊆ L ∪ R := by
      rintro z hz
      rcases lt_trichotomy (ofX z).val (mVal n) with hlt | heq | hgt
      · exact Or.inl hlt
      · exact (hnot (by rwa [show toX (mPt n) = z from ofX_injective (Subtype.ext heq.symm)])).elim
      · exact Or.inr hgt
    have h0L : (range γ ∩ L).Nonempty :=
      ⟨γ 0, mem_range_self 0, by
        rw [γ.source]; change (9 / 10) * pVal n < mVal n; unfold mVal; linarith [pVal_pos n]⟩
    have h1R : (range γ ∩ R).Nonempty :=
      ⟨γ 1, mem_range_self 1, by
        rw [γ.target]; change mVal n < (21 / 10) * pVal n; unfold mVal; linarith [pVal_pos n]⟩
    have hconn : IsPreconnected (range γ) := (isConnected_range γ.continuous).isPreconnected
    obtain ⟨z, _, hzL, hzR⟩ := hconn L R hLopen hRopen hcov h0L h1R
    change (ofX z).val < mVal n at hzL
    change mVal n < (ofX z).val at hzR
    exact lt_irrefl _ (lt_trans hzL hzR)
  obtain ⟨t₀, ht₀⟩ := hm_mem
  have ht₀_pos : (0 : unitInterval) < t₀ := by
    refine lt_of_le_of_ne t₀.property.1 fun h ↦ ?_
    have h0 : t₀ = 0 := h.symm
    subst h0
    have hval := congrArg (fun z ↦ (ofX z).val) (γ.source.symm.trans ht₀)
    dsimp only [aPt, mPt] at hval; unfold mVal at hval; linarith [pVal_pos n]
  -- Step 2: `C₁ = γ '' Iio t₀` is connected, contained in `L`, with `toX (mPt n) ∈ closure C₁`.
  let J : Set unitInterval := Iio t₀
  let C₁ : Set IntervalAbsorbingTails := γ '' J
  have hC₁_preconn : IsPreconnected C₁ := isPreconnected_Iio.image γ γ.continuous.continuousOn
  have h0_C₁ : toX (aPt n) ∈ C₁ := ⟨0, ht₀_pos, γ.source⟩
  have hC₁_sub_L : C₁ ⊆ L := by
    intro z hz
    by_contra hzL
    have hzR : z ∈ R := by
      rcases lt_trichotomy (ofX z).val (mVal n) with hlt | heq | hgt
      · exact (hzL hlt).elim
      · obtain ⟨t, htJ, rfl⟩ := hz
        have heq' : γ t = γ t₀ := ht₀.symm ▸ ofX_injective (Subtype.ext heq)
        exact (ne_of_lt htJ (congrArg Subtype.val (hγ.injective heq'))).elim
      · exact hgt
    have hcov : C₁ ⊆ L ∪ R := by
      rintro w ⟨t, htJ, rfl⟩
      rcases lt_trichotomy (ofX (γ t)).val (mVal n) with hlt | heq | hgt
      · exact Or.inl hlt
      · have heq' : γ t = γ t₀ := ht₀.symm ▸ ofX_injective (Subtype.ext heq)
        exact (ne_of_lt htJ (congrArg Subtype.val (hγ.injective heq'))).elim
      · exact Or.inr hgt
    obtain ⟨w, _, hwL, hwR⟩ := hC₁_preconn L R hLopen hRopen hcov
      ⟨toX (aPt n), h0_C₁, by change (9 / 10) * pVal n < mVal n; unfold mVal; linarith [pVal_pos n]⟩
      ⟨z, hz, hzR⟩
    change (ofX w).val < mVal n at hwL
    change mVal n < (ofX w).val at hwR
    exact lt_irrefl _ (lt_trans hwL hwR)
  have hm_cl : toX (mPt n) ∈ closure C₁ := by
    have ht₀_cl : t₀ ∈ closure J := by
      rw [Metric.mem_closure_iff]
      intro ε hε
      have ht₀_pos_r : (0 : ℝ) < (t₀ : ℝ) := ht₀_pos
      let s : unitInterval := ⟨(t₀ : ℝ) - min (ε / 2) ((t₀ : ℝ) / 2),
        by linarith [min_le_right (ε / 2) ((t₀ : ℝ) / 2)],
        by linarith [t₀.property.2, lt_min (half_pos hε) (half_pos ht₀_pos_r)]⟩
      have hpos : 0 < min (ε / 2) ((t₀ : ℝ) / 2) := lt_min (half_pos hε) (half_pos ht₀_pos_r)
      refine ⟨s, by change (s : ℝ) < (t₀ : ℝ); dsimp only [s]; linarith, ?_⟩
      rw [Subtype.dist_eq, Real.dist_eq]
      dsimp only [s]
      rw [show (t₀ : ℝ) - ((t₀ : ℝ) - min (ε / 2) ((t₀ : ℝ) / 2)) = min (ε / 2) ((t₀ : ℝ) / 2)
        by ring, abs_of_pos hpos]
      exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
    rw [← ht₀]
    exact image_closure_subset_closure_image γ.continuous ⟨t₀, ht₀_cl, rfl⟩
  -- Step 3: `toX (pPt n) ∈ C₁`.
  have hp_C₁ : toX (pPt n) ∈ C₁ := by
    by_contra hpnot
    let Lc : Set IntervalAbsorbingTails := {z | (ofX z).val < pVal n}
    let Rc : Set IntervalAbsorbingTails := {z | pVal n < (ofX z).val ∧ (ofX z).val < mVal n}
    let W : Set IntervalAbsorbingTails := {z | pVal n < (ofX z).val}
    have hLc_open : IsOpen Lc := isOpen_Iio_of_le_mVal (le_of_lt (pVal_lt_mVal n))
    have hRc_open : IsOpen Rc := isOpen_Ioo_of_ge_pVal le_rfl
    have hW_open : IsOpen W := by
      rw [isOpen_iff]
      refine ⟨isOpen_base_of_real (isOpen_Ioi (a := pVal n)), fun k hk ↦ ?_⟩
      have hkn : k ≤ n := by
        by_contra hgt
        have := mVal_le_two_thirds_pVal_of_gt (not_le.1 hgt)
        change pVal n < mVal k at hk
        linarith [pVal_pos n]
      have hpk : pVal n ≤ pVal k := pVal_strictAnti.antitone hkn
      exact ⟨1, one_pos, fun t ht1 _ ↦ lt_of_le_of_lt hpk ht1⟩
    have hW_meet : (C₁ ∩ Rc).Nonempty := by
      obtain ⟨z, hzW, hzC₁⟩ := mem_closure_iff.1 hm_cl W hW_open (pVal_lt_mVal n)
      exact ⟨z, hzC₁, hzW, hC₁_sub_L hzC₁⟩
    have hcov : C₁ ⊆ Lc ∪ Rc := by
      intro z hz
      rcases lt_trichotomy (ofX z).val (pVal n) with hlt | heq | hgt
      · exact Or.inl hlt
      · exact (hpnot (by rwa [show toX (pPt n) = z from ofX_injective (Subtype.ext heq.symm)])).elim
      · exact Or.inr ⟨hgt, hC₁_sub_L hz⟩
    obtain ⟨z, _, hzL, hzR⟩ := hC₁_preconn Lc Rc hLc_open hRc_open hcov
      ⟨toX (aPt n), h0_C₁, by change (9 / 10) * pVal n < pVal n; linarith [pVal_pos n]⟩ hW_meet
    exact lt_irrefl _ (lt_trans hzL hzR.1)
  -- Step 4: `C₁` meets `(pVal n, pVal n + δ)` for every `δ > 0`.
  have hC₁_tail : ∀ δ > 0, ∃ z ∈ C₁, pVal n < (ofX z).val ∧ (ofX z).val < pVal n + δ := by
    intro δ hδ
    by_contra hmiss
    push Not at hmiss
    let c' : ℝ := pVal n + min (δ / 2) (pVal n / 2)
    have hc'_gt : pVal n < c' := by
      dsimp only [c']; linarith [lt_min (half_pos hδ) (half_pos (pVal_pos n))]
    have hc'_lt_m : c' < mVal n := by
      dsimp only [c']; unfold mVal; linarith [min_le_right (δ / 2) (pVal n / 2), pVal_pos n]
    have hc'_lt_δ : c' < pVal n + δ := by
      dsimp only [c']; linarith [min_le_left (δ / 2) (pVal n / 2)]
    let Lc : Set IntervalAbsorbingTails := {z | (ofX z).val < c'}
    let Rc : Set IntervalAbsorbingTails := {z | c' < (ofX z).val ∧ (ofX z).val < mVal n}
    let W : Set IntervalAbsorbingTails :=
      {z | c' < (ofX z).val ∨ (pVal n < (ofX z).val ∧ (ofX z).val < pVal n + δ)}
    have hLc_open : IsOpen Lc := isOpen_Iio_of_le_mVal (le_of_lt hc'_lt_m)
    have hRc_open : IsOpen Rc := isOpen_Ioo_of_ge_pVal (le_of_lt hc'_gt)
    have hW_open : IsOpen W := by
      rw [isOpen_iff]
      refine ⟨(isOpen_base_of_real (isOpen_Ioi (a := c'))).union
        (isOpen_base_of_real (isOpen_Ioo (a := pVal n) (b := pVal n + δ))), fun k hk ↦ ?_⟩
      rcases lt_trichotomy k n with hlt | rfl | hgt
      · have hpk : mVal n < pVal k := by
          have := pVal_ge_three_mul_of_lt hlt; unfold mVal; linarith [pVal_pos n]
        exact ⟨1, one_pos, fun t ht1 _ ↦ Or.inl (lt_trans hc'_lt_m (lt_trans hpk ht1))⟩
      · exact ⟨δ, hδ, fun t ht1 ht2 ↦ Or.inr ⟨ht1, ht2⟩⟩
      · have hmk := mVal_le_two_thirds_pVal_of_gt hgt
        rcases hk with h1 | ⟨h2, _⟩
        · change c' < mVal k at h1; linarith [pVal_pos n]
        · change pVal n < mVal k at h2; linarith [pVal_pos n]
    have hW_meet : (C₁ ∩ Rc).Nonempty := by
      obtain ⟨z, hzW, hzC₁⟩ := mem_closure_iff.1 hm_cl W hW_open (Or.inl hc'_lt_m)
      rcases hzW with h1 | ⟨h2, h3⟩
      · exact ⟨z, hzC₁, h1, hC₁_sub_L hzC₁⟩
      · exact absurd h3 (not_lt.2 (hmiss z hzC₁ h2))
    have hcov : C₁ ⊆ Lc ∪ Rc := by
      intro z hz
      rcases lt_trichotomy (ofX z).val c' with hlt | heq | hgt
      · exact Or.inl hlt
      · exfalso
        have := hmiss z hz (heq ▸ hc'_gt)
        linarith
      · exact Or.inr ⟨hgt, hC₁_sub_L hz⟩
    obtain ⟨z, _, hzL, hzR⟩ := hC₁_preconn Lc Rc hLc_open hRc_open hcov
      ⟨toX (aPt n), h0_C₁, by change (9 / 10) * pVal n < c'; linarith [pVal_pos n]⟩ hW_meet
    exact lt_irrefl _ (lt_trans hzL hzR.1)
  -- Step 5: `pPt n` and `mPt n` both lie in `range γ`, contradicting Hausdorffness of `I`.
  obtain ⟨t₁, ht₁J, ht₁⟩ := hp_C₁
  have ht₁_ne : t₁ ≠ t₀ := ne_of_lt ht₁J
  obtain ⟨u, v, hu, hv, ht₁u, ht₀v, huv⟩ := t2_separation ht₁_ne
  obtain ⟨U, hU, rfl⟩ := hγ.isInducing.isOpen_iff.1 hu
  obtain ⟨V, hV, rfl⟩ := hγ.isInducing.isOpen_iff.1 hv
  have hpU : pPt n ∈ toX ⁻¹' U := by simpa only [mem_preimage, ht₁] using ht₁u
  have hmV : mPt n ∈ toX ⁻¹' V := by simpa only [mem_preimage, ht₀] using ht₀v
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (isOpen_iff.1 hU).1 (pPt n) hpU
  obtain ⟨δ, hδ, htail⟩ := (isOpen_iff.1 hV).2 n hmV
  obtain ⟨z, ⟨t, _, rfl⟩, hz1, hz2⟩ := hC₁_tail (min ε δ) (lt_min hε hδ)
  have htU : γ t ∈ U := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |(ofX (γ t)).val - pVal n| < ε
    rw [abs_of_pos (sub_pos.2 hz1)]
    linarith [min_le_left ε δ])
  have htV : γ t ∈ V := htail (ofX (γ t)) hz1 (by linarith [min_le_right ε δ])
  exact Set.disjoint_left.1 huv htU htV

/-- The space is not connected by embedded arcs. -/
theorem not_embeddedArcConnected : ¬ ArcConnectedSpace IntervalAbsorbingTails := by
  intro h
  have hne : toX (aPt 0) ≠ toX (bPt 0) := fun heq ↦ by
    have := congrArg (fun z ↦ (ofX z).val) heq
    dsimp only [aPt, bPt] at this; linarith [pVal_pos 0]
  obtain ⟨γ, hγ⟩ := h.exists_arc (toX (aPt 0)) (toX (bPt 0)) hne
  exact no_embedded_arc_between 0 γ hγ

/-- The space is not locally connected by embedded arcs: no open neighbourhood of `0` is
connected by embedded arcs. -/
theorem not_locallyEmbeddedArcConnected : ¬ LocallyArcConnectedSpace IntervalAbsorbingTails := by
  intro h
  obtain ⟨V, hVopen, h0V, _, hVconn⟩ := h.exists_open (toX zeroPt) univ isOpen_univ (mem_univ _)
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 (isOpen_iff.1 hVopen).1 zeroPt h0V
  obtain ⟨n, hn⟩ := exists_pVal_lt (show 0 < r / 3 by positivity)
  have haV : toX (aPt n) ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    dsimp only [aPt, zeroPt]; rw [sub_zero, abs_of_pos (by linarith [pVal_pos n])]
    linarith [pVal_pos n])
  have hbV : toX (bPt n) ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    dsimp only [bPt, zeroPt]; rw [sub_zero, abs_of_pos (by linarith [pVal_pos n])]
    linarith [pVal_pos n])
  have hne : (⟨toX (aPt n), haV⟩ : V) ≠ ⟨toX (bPt n), hbV⟩ := fun heq ↦ by
    have := congrArg (fun z : V ↦ (ofX z.val).val) heq
    dsimp only [aPt, bPt] at this; linarith [pVal_pos n]
  obtain ⟨γ, hγ⟩ := hVconn.exists_arc ⟨toX (aPt n), haV⟩ ⟨toX (bPt n), hbV⟩ hne
  exact no_embedded_arc_between n (γ.map continuous_subtypeVal)
    (Topology.IsEmbedding.subtypeVal.comp hγ)

end IntervalAbsorbingTails

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.LineTwoTops
section _Consolidated_003

/-!
# The real line with two indistinguishable points added

Add to the real line two points `a` and `b` whose only neighbourhood is the whole space. The
line is an open subspace. The two new points are topologically indistinguishable, so the space
is not `T₀`, hence not sober. Removing the rationals and the two new points leaves the
irrationals, which are totally disconnected. Every point of the line has small open intervals as
arc connected neighbourhoods; the whole space is arc connected, since a path that runs along the
line on an open subset of the unit interval and sits at a new point elsewhere is continuous.

The declarations are in the namespace `TopologyByExample.LineTwoTops`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.LineTwoTops

open TopologyByExample.CountableExceptionHedgehog (injectivelyPathConnectedSpace_of)

/-- The real line with two extra points. -/
def Sp : Type := ℝ ⊕ Bool

/-- A point of the line. -/
def pt (r : ℝ) : Sp := Sum.inl r

/-- An extra point. -/
def top (b : Bool) : Sp := Sum.inr b

/-- Open sets: open trace on the line, and the whole space as soon as an extra point is in. -/
def IsOpenSet (U : Set Sp) : Prop :=
  IsOpen (pt ⁻¹' U) ∧ ((∃ b, top b ∈ U) → U = univ)

/-- The topology. -/
instance : TopologicalSpace Sp where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ rfl⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun ⟨b, hb⟩ ↦ ?_⟩
    rw [hs.2 ⟨b, hb.1⟩, ht.2 ⟨b, hb.2⟩, univ_inter]
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨b, hb⟩ ↦ ?_⟩
    · rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · obtain ⟨s, hsS, hbs⟩ := hb
      exact eq_univ_of_univ_subset ((hS s hsS).2 ⟨b, hbs⟩ ▸ subset_sUnion_of_mem hsS)

/-- Every point is on the line or an extra point. -/
theorem eqPtOrTop (z : Sp) : (∃ r, z = pt r) ∨ ∃ b, z = top b := by
  rcases z with r | b
  · exact Or.inl ⟨r, rfl⟩
  · exact Or.inr ⟨b, rfl⟩

/-- The line is continuously embedded. -/
theorem continuousPt : Continuous pt := continuous_def.2 fun _ hU ↦ hU.1

/-- Points of the line are determined by their coordinate. -/
theorem injectivePt : Injective pt := fun _ _ h ↦ Sum.inl_injective h

/-- The line is an open subspace. -/
theorem isOpenMapPt : IsOpenMap pt := by
  intro V hV
  refine ⟨?_, fun ⟨b, r, _, hr⟩ ↦ absurd hr Sum.inl_ne_inr⟩
  rwa [preimage_image_eq _ injectivePt]

/-- The line is embedded. -/
theorem isEmbeddingPt : IsEmbedding pt :=
  (IsOpenEmbedding.of_continuous_injective_isOpenMap continuousPt injectivePt
    isOpenMapPt).isEmbedding

/-- A map from the unit interval that runs along the line on an open set and sits at extra points
elsewhere is continuous. -/
theorem continuousOfLine {f : unitInterval → Sp} {g : unitInterval → ℝ} (hg : Continuous g)
    {O : Set unitInterval} (hO : IsOpen O) (hfO : ∀ t ∈ O, f t = pt (g t))
    (hfc : ∀ t ∉ O, ∃ b, f t = top b) : Continuous f := by
  refine continuous_def.2 fun U hU ↦ ?_
  by_cases htop : ∃ b, top b ∈ U
  · rw [hU.2 htop, preimage_univ]; exact isOpen_univ
  · have : f ⁻¹' U = O ∩ g ⁻¹' (pt ⁻¹' U) := by
      ext t
      simp only [mem_preimage, mem_inter_iff]
      by_cases ht : t ∈ O
      · rw [hfO t ht]; exact ⟨fun h ↦ ⟨ht, h⟩, fun h ↦ h.2⟩
      · obtain ⟨b, hb⟩ := hfc t ht
        rw [hb]
        exact ⟨fun h ↦ absurd ⟨b, h⟩ htop, fun h ↦ absurd h.1 ht⟩
    rw [this]
    exact hO.inter (hU.1.preimage hg)

/-- The arc from a point of the line to an extra point. -/
noncomputable def ptTop (r : ℝ) (b : Bool) : Path (pt r) (top b) where
  toFun t := if (t : ℝ) < 1 then pt (r + t) else top b
  continuous_toFun := by
    refine continuousOfLine (g := fun t : unitInterval ↦ r + t) (by fun_prop)
      (O := {t | (t : ℝ) < 1}) (isOpen_lt continuous_subtypeVal continuous_const)
      (fun t ht ↦ by
        have ht' : (t : ℝ) < 1 := ht
        change (if (t : ℝ) < 1 then pt (r + t) else top b) = _
        simp only [ht', ite_true])
      (fun t ht ↦ ⟨b, by
        have ht' : ¬ (t : ℝ) < 1 := ht
        change (if (t : ℝ) < 1 then pt (r + t) else top b) = _
        simp only [ht', ite_false]⟩)
  source' := by simp only [Icc.coe_zero, zero_lt_one, ↓reduceIte, add_zero]
  target' := by simp only [Icc.coe_one, lt_self_iff_false, ↓reduceIte]

/-- The arc from a point of the line to an extra point is injective. -/
theorem injectivePtTop (r : ℝ) (b : Bool) : Injective (ptTop r b) := by
  let θ : Sp → ℝ := fun z ↦ Sum.elim (fun x ↦ x - r) (fun _ ↦ 1) z
  have hθ : ∀ u, θ (ptTop r b u) = u := by
    intro u
    change θ (if (u : ℝ) < 1 then pt (r + u) else top b) = u
    split_ifs with h
    · change r + (u : ℝ) - r = u; ring
    · change (1 : ℝ) = u; linarith [u.property.2, not_lt.1 h]
  intro s t hst
  exact Subtype.ext ((hθ s).symm.trans ((congrArg θ hst).trans (hθ t)))

/-- The arc between the two extra points. -/
noncomputable def topTop (b c : Bool) : Path (top b) (top c) where
  toFun t := if (t : ℝ) = 0 then top b else if (t : ℝ) < 1 then pt t else top c
  continuous_toFun := by
    refine continuousOfLine (g := fun t : unitInterval ↦ (t : ℝ)) continuous_subtypeVal
      (O := {t | 0 < (t : ℝ) ∧ (t : ℝ) < 1})
      ((isOpen_lt continuous_const continuous_subtypeVal).inter
        (isOpen_lt continuous_subtypeVal continuous_const))
      (fun t ht ↦ by simp only [ht.1.ne', ↓reduceIte, ht.2]) (fun t ht ↦ ?_)
    by_cases h0 : (t : ℝ) = 0
    · exact ⟨b, by simp only [h0, ↓reduceIte]⟩
    · have h1 : ¬ (t : ℝ) < 1 := fun h1 ↦ ht ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), h1⟩
      exact ⟨c, by simp only [h0, ↓reduceIte, h1]⟩
  source' := by simp only [Icc.coe_zero, ↓reduceIte]
  target' := by simp only [Icc.coe_one, one_ne_zero, ↓reduceIte, lt_self_iff_false]

/-- The arc between two distinct extra points is injective. -/
theorem injectiveTopTop {b c : Bool} (hbc : b ≠ c) : Injective (topTop b c) := by
  classical
  let θ : Sp → ℝ := fun z ↦ Sum.elim (fun x ↦ x) (fun x ↦ if x = b then 0 else 1) z
  have hθ : ∀ u, θ (topTop b c u) = u := by
    intro u
    change θ (if (u : ℝ) = 0 then top b else if (u : ℝ) < 1 then pt u else top c) = u
    split_ifs with h0 h1
    · change (if b = b then (0 : ℝ) else 1) = u; simp only [↓reduceIte, h0]
    · rfl
    · change (if c = b then (0 : ℝ) else 1) = u
      simp only [Ne.symm hbc, ite_false]
      linarith [u.property.2, not_lt.1 h1]
  intro s t hst
  exact Subtype.ext ((hθ s).symm.trans ((congrArg θ hst).trans (hθ t)))

/-- The segment of the line between two points. -/
noncomputable def seg (r s : ℝ) : Path (pt r) (pt s) where
  toFun u := pt (r + (u : ℝ) * (s - r))
  continuous_toFun := continuousPt.comp (by fun_prop)
  source' := by simp only [Icc.coe_zero, zero_mul, add_zero]
  target' := by simp only [Icc.coe_one, one_mul, add_sub_cancel]

/-- A segment between distinct points is injective. -/
theorem injectiveSeg {r s : ℝ} (h : r ≠ s) : Injective (seg r s) := by
  intro u v huv
  have : r + (u : ℝ) * (s - r) = r + (v : ℝ) * (s - r) := Sum.inl_injective huv
  exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 h.symm) (by linarith))

/-- The whole space is injectively path connected. -/
theorem injectivelyPathConnectedSpaceUniv : InjectivelyPathConnectedSpace (univ : Set Sp) := by
  refine injectivelyPathConnectedSpace_of fun x _ y _ hxy ↦ ?_
  rcases eqPtOrTop x with ⟨r, rfl⟩ | ⟨b, rfl⟩ <;> rcases eqPtOrTop y with ⟨s, rfl⟩ | ⟨c, rfl⟩
  · exact ⟨seg r s, injectiveSeg fun h ↦ hxy (h ▸ rfl), fun _ ↦ mem_univ _⟩
  · exact ⟨ptTop r c, injectivePtTop r c, fun _ ↦ mem_univ _⟩
  · exact ⟨(ptTop s b).symm, (injectivePtTop s b).comp unitInterval.symm_bijective.injective,
      fun _ ↦ mem_univ _⟩
  · exact ⟨topTop b c, injectiveTopTop fun h ↦ hxy (h ▸ rfl), fun _ ↦ mem_univ _⟩

/-- The space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Sp := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  rcases eqPtOrTop x with ⟨r, rfl⟩ | ⟨b, rfl⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU.1 r hx
    refine ⟨pt '' Ioo (r - ε) (r + ε), isOpenMapPt _ isOpen_Ioo,
      ⟨r, ⟨by linarith, by linarith⟩, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact hball (by rw [Real.ball_eq_Ioo]; exact hs)
    · refine injectivelyPathConnectedSpace_of fun x hx y hy hxy ↦ ?_
      obtain ⟨a, ha, rfl⟩ := hx
      obtain ⟨c, hc, rfl⟩ := hy
      refine ⟨seg a c, injectiveSeg fun h ↦ hxy (h ▸ rfl), fun u ↦ ⟨_, ?_, rfl⟩⟩
      simpa only [mem_Ioo,
          smul_eq_mul] using (convex_Ioo (r - ε) (r + ε)).add_smul_sub_mem ha hc u.property
  · rw [hU.2 ⟨b, hx⟩]
    exact ⟨univ, isOpen_univ, mem_univ _, subset_rfl, injectivelyPathConnectedSpaceUniv⟩

/-- The two extra points are indistinguishable, so the space is not `T₀`. -/
theorem notT0Space : ¬ T0Space Sp := by
  intro h
  have : Inseparable (top false) (top true) := by
    refine inseparable_iff_forall_isOpen.2 fun U hU ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [hU.2 ⟨_, h⟩]; exact mem_univ _
    · rw [hU.2 ⟨_, h⟩]; exact mem_univ _
  exact Bool.false_ne_true (Sum.inr_injective this.eq)

/-- The space has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Sp := by
  refine ⟨⟨range (fun q : ℚ ↦ pt q) ∪ range top, (countable_range _).union (countable_range _),
    fun t ht htc ↦ ?_⟩⟩
  have hsub : t ⊆ range pt := by
    intro z hz
    rcases eqPtOrTop z with ⟨r, rfl⟩ | ⟨b, rfl⟩
    · exact ⟨r, rfl⟩
    · exact absurd (Or.inr ⟨b, rfl⟩) (ht hz)
  have himage : pt '' (pt ⁻¹' t) = t := image_preimage_eq_of_subset hsub
  have hpre : IsPreconnected (pt ⁻¹' t) := by
    rw [← isEmbeddingPt.isInducing.isPreconnected_image, himage]
    exact htc
  rw [← himage]
  refine Subsingleton.image ?_ _
  intro r hr s hs
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    exact ht (hpre.Icc_subset hr hs ⟨hq1.le, hq2.le⟩) (Or.inl ⟨q, rfl⟩)
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    exact ht (hpre.Icc_subset hs hr ⟨hq1.le, hq2.le⟩) (Or.inl ⟨q, rfl⟩)

end TopologyByExample.LineTwoTops

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.ScheduledLine
section _Consolidated_004

/-!
# A locally Euclidean space without a countable cover by Hausdorff subspaces

A schedule can have infinitely many events converging to a time from
the left. At the limiting time one can still prescribe an arbitrary
label. A diagonal choice of the preceding history obstructs every
proposed countable cover by Hausdorff subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScheduledLine

/-- Every time is followed by an open interval of silence. -/
def Gaps (F : ℝ → ℝ) : Prop := ∀ t : ℝ, ∃ v > t, ∀ u ∈ Ioo t v, F u = 0

/-- An admissible assignment of real labels to times. -/
abbrev Schedule := {F : ℝ → ℝ // Gaps F}

/-- Current time together with the recorded history through this time. -/
@[ext]
structure Space where
  /-- Time. -/
  time : ℝ
  /-- Recorded labels. -/
  hist : ℝ → ℝ
  /-- There are gaps immediately on the right. -/
  gaps : Gaps hist
  /-- No future labels have been recorded. -/
  past : ∀ u > time, hist u = 0

/-- Follow a schedule, recording the labels through time t. -/
def branch (F : Schedule) (t : ℝ) : Space where
  time := t
  hist := fun u ↦ if u ≤ t then F.val u else 0
  gaps := by
    intro x
    obtain ⟨v, hv, h⟩ := F.property x
    exact ⟨v, hv, fun u hu ↦ by simp only [h u hu, ite_self]⟩
  past := fun u hu ↦ ite_eq_right hu.not_ge

private theorem at_time (F : Schedule) (x : Space)
    (h : ∀ u ≤ x.time, F.val u = x.hist u) : branch F x.time = x := by
  refine Space.ext rfl (funext fun u ↦ ?_)
  by_cases hu : u ≤ x.time
  · exact (ite_eq_left hu).trans (h u hu)
  · exact (ite_eq_right hu).trans (x.past u (lt_of_not_ge hu)).symm

private theorem through (x : Space) : branch ⟨x.hist, x.gaps⟩ x.time = x :=
  at_time _ _ (fun _ _ ↦ rfl)

private def silent : Schedule := ⟨fun _ ↦ 0, fun t ↦ ⟨t+1, by linarith, fun _ _ ↦ rfl⟩⟩

instance : Nontrivial Space :=
  ⟨branch silent 0, branch silent 1, fun h ↦ zero_ne_one (congrArg Space.time h)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ F, IsOpen (branch F ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hU hV := fun F ↦ (hU F).inter (hV F)
  isOpen_sUnion S h := by
    intro F
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ h U hu F

private theorem op {U : Set Space} : IsOpen U ↔ ∀ F, IsOpen (branch F ⁻¹' U) := Iff.rfl

private theorem branch_inj (F : Schedule) : Function.Injective (branch F) :=
  fun _ _ h ↦ congrArg Space.time h

private theorem open_agreement (F G : Schedule) : IsOpen {t | branch F t = branch G t} := by
  apply isOpen_iff_forall_mem_open.mpr
  intro t ht
  obtain ⟨v, hv, hf⟩ := F.property t
  obtain ⟨w, hw, hg⟩ := G.property t
  refine ⟨Iio (min v w), ?_, isOpen_Iio, lt_min hv hw⟩
  intro z hz
  refine Space.ext rfl (funext fun u ↦ ?_)
  have he : F.val u = G.val u ∨ z < u := by
    by_cases hu : u ≤ t
    · left
      have hh := congrFun (congrArg Space.hist (show branch F t = branch G t from ht)) u
      simpa only [branch, hu, ↓reduceIte] using hh
    by_cases h : u ≤ z
    · have h' := lt_min_iff.mp (h.trans_lt hz)
      exact Or.inl ((hf u ⟨lt_of_not_ge hu, h'.1⟩).trans (hg u ⟨lt_of_not_ge hu, h'.2⟩).symm)
    exact Or.inr (lt_of_not_ge h)
  rcases he with he | he
  · simp only [branch, he]
  · simp only [branch, he.not_ge, ↓reduceIte]

/-- Each schedule gives an open embedding of the real line. -/
theorem embedding (F : Schedule) : IsOpenEmbedding (branch F) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ hu ↦ (op.mp hu) F) (branch_inj F) ?_
  intro U hu
  refine op.mpr fun G ↦ ?_
  have he : branch G ⁻¹' (branch F '' U) = U ∩ {t | branch F t = branch G t} := by
    ext t
    constructor
    · rintro ⟨u, h, he⟩
      obtain rfl : u = t := congrArg Space.time he
      exact ⟨h, he⟩
    exact fun h ↦ ⟨t, h.1, h.2⟩
  rw [he]
  exact hu.inter (open_agreement F G)

/-- The schedules supply real charts at all points. -/
theorem charts : LocalModels.Charts Space ℝ := by
  constructor
  intro x
  simpa only [through] using (LocalModels.self x.time).push (embedding ⟨x.hist, x.gaps⟩)

/-- A point has at most one preimage on each branch. -/
instance : T1Space Space := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  refine op.mpr fun F ↦ ?_
  rw [preimage_compl]
  exact ((subsingleton_singleton.preimage (branch_inj F)).isClosed).isOpen_compl

private structure State where
  x : Space
  bound : ℝ
  lt : x.time < bound

private def Next (s : State) (z : Space) : Prop :=
  s.x.time < z.time ∧ z.time < s.bound ∧ ∀ u ≤ s.x.time, z.hist u = s.x.hist u

private theorem later (s : State) : ∃ z : Space, Next s z := by
  obtain ⟨v, hv, hv'⟩ := exists_between s.lt
  refine ⟨branch ⟨s.x.hist, s.x.gaps⟩ v, hv, hv', fun u hu ↦ ?_⟩
  exact ite_eq_left (hu.trans hv.le)

private theorem step (s : State) (A : Set Space) :
    ∃ t : State, Next s t.x ∧ t.bound < s.bound ∧
      ((∃ z ∈ A, Next s z) → t.x ∈ A) := by
  obtain ⟨z, hz, ha⟩ : ∃ z, Next s z ∧ ((∃ z ∈ A, Next s z) → z ∈ A) := by
    by_cases h : ∃ z ∈ A, Next s z
    · obtain ⟨z, ha, hz⟩ := h
      exact ⟨z, hz, fun _ ↦ ha⟩
    obtain ⟨z, hz⟩ := later s
    exact ⟨z, hz, fun h' ↦ (h h').elim⟩
  obtain ⟨v, hv, hv'⟩ := exists_between hz.2.1
  exact ⟨⟨z, v, hv⟩, hz, hv', ha⟩

private theorem run (A : ℕ → Set Space) :
    ∃ s : ℕ → State, ∀ i, Next (s i) (s (i+1)).x ∧ (s (i+1)).bound < (s i).bound ∧
      ((∃ z ∈ A (Nat.unpair i).1, Next (s i) z) → (s (i+1)).x ∈ A (Nat.unpair i).1) := by
  choose f hf using step
  let s : ℕ → State := Nat.rec ⟨branch silent 0, 1, zero_lt_one⟩
    (fun i t ↦ f t (A (Nat.unpair i).1))
  exact ⟨s, fun i ↦ hf _ _⟩

private theorem fusion (s : ℕ → State) (h : ∀ i, Next (s i) (s (i + 1)).x)
    (hb : ∀ i, (s (i + 1)).bound < (s i).bound) :
    ∃ (L : ℝ) (F : ℝ → Schedule), Tendsto (fun i ↦ (s i).x.time) atTop (𝓝 L) ∧
      (∀ i, (s i).x.time < L ∧ L < (s i).bound) ∧
      (∀ r, (F r).val L = r) ∧
      (∀ r i u, u ≤ (s i).x.time → (F r).val u = (s i).x.hist u) := by
  let t : ℕ → ℝ := fun i ↦ (s i).x.time
  let L := ⨆ i, t i
  have hm : StrictMono t := strictMono_nat_of_lt_succ fun i ↦ (h i).1
  have hd : Antitone (fun i ↦ (s i).bound) := antitone_nat_of_succ_le fun i ↦ (hb i).le
  have ht (i j : ℕ) : t i < (s j).bound := by
    rcases le_total i j with h' | h'
    · exact (hm.monotone h').trans_lt (s j).lt
    · exact (s i).lt.trans_le (hd h')
  have hbd : BddAbove (range t) := ⟨(s 0).bound, by rintro _ ⟨i, rfl⟩; exact (ht i 0).le⟩
  have hl (i : ℕ) : t i < L := (hm (Nat.lt_succ_self i)).trans_le (le_ciSup hbd _)
  have hu (i : ℕ) : L < (s i).bound :=
    (ciSup_le fun j ↦ (ht j (i+1)).le).trans_lt (hb i)
  have persist {i j : ℕ} (e : i ≤ j) (u : ℝ) (he : u ≤ t i) :
      (s j).x.hist u = (s i).x.hist u := by
    induction j, e using Nat.le_induction with
    | base => rfl
    | succ j hij ih => exact ((h j).2.2 u (he.trans (hm.monotone hij))).trans ih
  have past (u : ℝ) : ∃ a : ℝ, ∀ i, u ≤ t i → a = (s i).x.hist u := by
    by_cases he : ∃ i, u ≤ t i
    · obtain ⟨i, hi⟩ := he
      refine ⟨(s i).x.hist u, fun j hj ↦ ?_⟩
      rcases le_total i j with e | e
      · exact (persist e u hi).symm
      exact persist e u hj
    exact ⟨0, fun i hi ↦ (he ⟨i, hi⟩).elim⟩
  choose H hH using past
  let f (r u : ℝ) := if u < L then H u else if u = L then r else 0
  have agrees (r : ℝ) (i : ℕ) (u : ℝ) (he : u ≤ t i) : f r u = (s i).x.hist u := by
    simpa [f, he.trans_lt (hl i)] using hH u i he
  have gaps (r : ℝ) : Gaps (f r) := by
    intro v
    by_cases hv : v < L
    · obtain ⟨i, hi⟩ := (lt_ciSup_iff hbd).mp hv
      obtain ⟨w, hw, hw'⟩ := (s i).x.gaps v
      refine ⟨min w (t i), lt_min hw hi, fun u hu' ↦ ?_⟩
      have e := lt_min_iff.mp hu'.2
      exact (agrees r i u e.2.le).trans (hw' u ⟨hu'.1, e.1⟩)
    have hn : L ≤ v := not_lt.mp hv
    refine ⟨v+1, by linarith, fun u hu' ↦ ?_⟩
    have he := hn.trans_lt hu'.1
    simp only [he.not_gt, ↓reduceIte, he.ne', f]
  exact ⟨L, fun r ↦ ⟨f r, gaps r⟩, tendsto_atTop_ciSup hm.monotone hbd,
    fun i ↦ ⟨hl i, hu i⟩, fun r ↦ by simp only [lt_self_iff_false, ↓reduceIte, f], agrees⟩

/-- There is no countable cover by Hausdorff subspaces. -/
theorem no_cover (A : ℕ → Set Space) (ha : (⋃ n, A n) = univ) :
    ¬∀ n, T2Space (A n) := by
  intro ht
  obtain ⟨s, hs⟩ := run A
  obtain ⟨L, F, hl, hb, hv, he⟩ := fusion s (fun i ↦ (hs i).1) (fun i ↦ (hs i).2.1)
  let x (r : ℝ) := branch (F r) L
  have hx (r : ℝ) (i : ℕ) : Next (s i) (x r) := by
    refine ⟨(hb i).1, (hb i).2, fun u hu ↦ ?_⟩
    exact (ite_eq_left (hu.trans (hb i).1.le)).trans (he r i u hu)
  have mem (r : ℝ) : ∃ n, x r ∈ A n :=
    mem_iUnion.mp (show x r ∈ ⋃ n, A n from ha.symm ▸ mem_univ _)
  choose colour hc using mem
  have hi : Function.Injective colour := by
    intro r r' h
    let n := colour r
    have hr : x r ∈ A n := hc r
    have hr' : x r' ∈ A n := by unfold n; rw [h]; exact hc r'
    let k (j : ℕ) := Nat.pair n j + 1
    have hk : Tendsto k atTop atTop := tendsto_atTop_mono
      (fun j ↦ (Nat.right_le_pair n j).trans (Nat.le_succ _)) tendsto_id
    have hz (j : ℕ) : (s (k j)).x ∈ A n := by
      have hstep := (hs (Nat.pair n j)).2.2
      rw [Nat.unpair_pair] at hstep
      exact hstep ⟨x r, hr, hx r _⟩
    let z : ℕ → A n := fun j ↦ ⟨(s (k j)).x, hz j⟩
    have tends (a : ℝ) (hmem : x a ∈ A n) :
        Tendsto z atTop (𝓝 (⟨x a, hmem⟩ : A n)) := by
      apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
      apply (((embedding (F a)).continuous.tendsto L).comp (hl.comp hk)).congr
      exact fun j ↦ at_time _ _ (he a (k j))
    have ht' := ht n
    have heq : x r = x r' := congrArg Subtype.val
      (tendsto_nhds_unique (tends r hr) (tends r' hr'))
    have hv' := congrFun (congrArg Space.hist heq) L
    simpa [x, branch, hv] using hv'
  exact not_countable hi.countable

/-- Every zero-dimensional subspace is Hausdorff, excluding countable dimension. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace Space := by
  intro h
  obtain ⟨A, ha, hd⟩ := h.out
  apply no_cover A ha
  intro n
  refine ⟨fun x y hxy ↦ ?_⟩
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp (hd n)
  obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ ({y}ᶜ : Set (A n)) from hxy) isClosed_singleton.isOpen_compl
  exact ⟨U, Uᶜ, hu.isOpen, hu.isClosed.isOpen_compl, hx, fun h' ↦ hs h' rfl,
    disjoint_compl_right⟩

end TopologyByExample.ScheduledLine

end
end _Consolidated_004
