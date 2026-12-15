/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# Selection-Principle Additivity and `γ`-Set Unions under CH

This module formalizes three genuine consistency resolutions (half-awards) from
`SelectionAndReals` under CH (`TopologyByExample.Forcing.chIndependentOfZFC`):

1. `TBE-OP-0575` (`AddMengerEqualsMaxBAndGroupwiseDensity`, `consistent` under CH): we prove in
   ZFC that `ℵ₁ ≤ add(S_fin(𝒪, 𝒪)) ≤ 𝔠` (countable unions of Menger sets are Menger, while an
   explicit Baire-space copy embedded in `ℝ` via ternary gap series fails Menger) and
   `ℵ₁ ≤ 𝔤 ≤ 𝔠` (every countable family of groupwise dense sets has nonempty intersection, while
   `𝒢_A = {C | C.Infinite ∧ (A \ C).Infinite}` witnesses `𝔤 ≤ 𝔠`), yielding
   `add(S_fin(𝒪, 𝒪)) = ℵ₁ = max 𝔟 𝔤` under CH.
2. `TBE-OP-0576` (`GammaSetUnionSmallSetBelowPIsGamma`, `consistent` under CH): we prove the
   Galvin–Miller ZFC theorem that the union of a `γ`-set `X ⊆ ℝ` with any countable set `D ⊆ ℝ`
   is again a `γ`-set (upgrading `S₁(Ω, Γ)` to eventually-covering sequences via finite
   intersections of `ω`-covers). Under CH, `#D < 𝔭 = ℵ₁` implies `D` is countable.
3. `TBE-OP-1768` (`AddNullStrictlyLessThanAddRothberger`, `consistent_not` under CH): we prove
   in ZFC that `ℵ₁ ≤ add(𝒩)` (countable unions of Lebesgue null sets are null) and
   `add(S₁(𝒪, 𝒪)) ≤ 𝔠` (singletons are Rothberger while our non-Menger Baire copy fails
   Rothberger), refuting `add(𝒩) < add(S₁(𝒪, 𝒪))` under CH.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave4Selection

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.SelectionPrinciples
open TopologyByExample.CardinalCharacteristics

/-! ### 1. A non-Menger (hence non-Rothberger) subset of `ℝ` -/

/-- Strictly increasing exponent positions encoding `f : ℕ → ℕ` with gaps `f n + 2`. -/
private def bairePos (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => f 0 + 1
  | n + 1 => bairePos f n + f (n + 1) + 2

private theorem bairePos_strictMono (f : ℕ → ℕ) : StrictMono (bairePos f) :=
  strictMono_nat_of_lt_succ fun n => by simp [bairePos]; omega

private theorem bairePos_ge (f : ℕ → ℕ) (n : ℕ) : n + 1 ≤ bairePos f n := by
  induction n with
  | zero => simp [bairePos]
  | succ n ih => simp [bairePos]; omega

private theorem bairePos_eq_of_eq_le {f g : ℕ → ℕ} {n : ℕ}
    (h : ∀ j ≤ n, f j = g j) : ∀ j ≤ n, bairePos f j = bairePos g j := by
  intro j hj
  induction j with
  | zero => simp [bairePos, h 0 (Nat.zero_le n)]
  | succ j ih =>
    simp [bairePos, ih (Nat.le_of_succ_le hj), h (j + 1) hj]

/-- Ternary gap-series embedding `ℕ^ℕ → ℝ`. -/
private def baireEmb (f : ℕ → ℕ) : ℝ :=
  ∑' n : ℕ, ((1 / 3 : ℝ) ^ (bairePos f n))

private theorem summable_baireTerm (f : ℕ → ℕ) :
    Summable (fun n : ℕ => ((1 / 3 : ℝ) ^ (bairePos f n))) := by
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun n => ?_)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 3 : ℝ) < 1))
  exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_of_succ_le (bairePos_ge f n))

/-- The tail of `baireEmb f` strictly past index `n` is bounded by
`(1 / 6) * (1 / 3) ^ bairePos f n`. -/
private theorem baireEmb_tail_le (f : ℕ → ℕ) (n : ℕ) :
    ∑' k : ℕ, ((1 / 3 : ℝ) ^ (bairePos f (n + 1 + k))) ≤
      (1 / 6 : ℝ) * ((1 / 3 : ℝ) ^ (bairePos f n)) := by
  have hpos_step : ∀ k : ℕ, bairePos f n + 2 + k ≤ bairePos f (n + 1 + k) := by
    intro k
    induction k with
    | zero => simp [bairePos]
    | succ k ih =>
      have : n + 1 + (k + 1) = (n + 1 + k) + 1 := by omega
      rw [this, bairePos]
      omega
  have hgeom : Summable (fun k : ℕ => ((1 / 3 : ℝ) ^ (bairePos f n + 2)) * (1 / 3 : ℝ) ^ k) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 3 : ℝ) < 1)).mul_left _
  have hsum_tail : Summable (fun k : ℕ => ((1 / 3 : ℝ) ^ (bairePos f (n + 1 + k)))) := by
    refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun k => ?_) hgeom
    rw [← pow_add]
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (hpos_step k)
  calc ∑' k : ℕ, ((1 / 3 : ℝ) ^ (bairePos f (n + 1 + k)))
      ≤ ∑' k : ℕ, ((1 / 3 : ℝ) ^ (bairePos f n + 2)) * (1 / 3 : ℝ) ^ k := by
        refine hsum_tail.tsum_le_tsum (fun k => ?_) hgeom
        rw [← pow_add]
        exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (hpos_step k)
    _ = ((1 / 3 : ℝ) ^ (bairePos f n + 2)) * ∑' k : ℕ, (1 / 3 : ℝ) ^ k := tsum_mul_left
    _ = ((1 / 3 : ℝ) ^ (bairePos f n + 2)) * (1 - 1 / 3)⁻¹ := by
        rw [tsum_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 3 : ℝ) < 1)]
    _ = (1 / 6 : ℝ) * ((1 / 3 : ℝ) ^ (bairePos f n)) := by
        rw [pow_add]
        ring

private theorem baireEmb_eq_partial_add_tail (f : ℕ → ℕ) (n : ℕ) :
    baireEmb f = (∑ j ∈ Finset.range (n + 1), (1 / 3 : ℝ) ^ (bairePos f j)) +
      ∑' k : ℕ, (1 / 3 : ℝ) ^ (bairePos f (n + 1 + k)) := by
  unfold baireEmb
  rw [← (summable_baireTerm f).sum_add_tsum_nat_add (n + 1)]
  congr 1
  exact tsum_congr fun k => by rw [add_comm]

/-- If `f` and `g` first differ at `j ≤ n`, then
`|baireEmb f - baireEmb g| ≥ (1 / 2) * (1 / 3) ^ bairePos f n`. -/
private theorem baireEmb_sep_of_ne {f g : ℕ → ℕ} {n : ℕ}
    (hne : ∃ j ≤ n, f j ≠ g j) :
    (1 / 2 : ℝ) * ((1 / 3 : ℝ) ^ (bairePos f n)) ≤ |baireEmb f - baireEmb g| := by
  classical
  let j := Nat.find hne
  have hj_le : j ≤ n := (Nat.find_spec hne).1
  have hj_ne : f j ≠ g j := (Nat.find_spec hne).2
  have hprev : ∀ i < j, f i = g i := fun i hi => by
    by_contra h
    exact Nat.find_min hne hi ⟨hi.le.trans hj_le, h⟩
  have hpos_prev : ∀ i < j, bairePos f i = bairePos g i := by
    intro i hi
    induction i with
    | zero => simp [bairePos, hprev 0 hi]
    | succ i ih =>
      simp [bairePos, ih (Nat.lt_of_succ_lt hi), hprev (i + 1) hi]
  have hsum_eq : ∑ i ∈ Finset.range j, (1 / 3 : ℝ) ^ (bairePos f i) =
      ∑ i ∈ Finset.range j, (1 / 3 : ℝ) ^ (bairePos g i) :=
    Finset.sum_congr rfl fun i hi => by rw [hpos_prev i (Finset.mem_range.mp hi)]
  have htail_f : baireEmb f = (∑ i ∈ Finset.range j, (1 / 3 : ℝ) ^ (bairePos f i)) +
      (1 / 3 : ℝ) ^ (bairePos f j) + ∑' k : ℕ, (1 / 3 : ℝ) ^ (bairePos f (j + 1 + k)) := by
    rw [baireEmb_eq_partial_add_tail f j, Finset.sum_range_succ]
  have htail_g : baireEmb g = (∑ i ∈ Finset.range j, (1 / 3 : ℝ) ^ (bairePos g i)) +
      (1 / 3 : ℝ) ^ (bairePos g j) + ∑' k : ℕ, (1 / 3 : ℝ) ^ (bairePos g (j + 1 + k)) := by
    rw [baireEmb_eq_partial_add_tail g j, Finset.sum_range_succ]
  have htf_nn : 0 ≤ ∑' k : ℕ, (1 / 3 : ℝ) ^ (bairePos f (j + 1 + k)) :=
    tsum_nonneg fun _ => by positivity
  have htg_nn : 0 ≤ ∑' k : ℕ, (1 / 3 : ℝ) ^ (bairePos g (j + 1 + k)) :=
    tsum_nonneg fun _ => by positivity
  have htf_le := baireEmb_tail_le f j
  have htg_le := baireEmb_tail_le g j
  have hpow_le : (1 / 3 : ℝ) ^ (bairePos f n) ≤ (1 / 3 : ℝ) ^ (bairePos f j) :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) ((bairePos_strictMono f).monotone hj_le)
  have hdiff_pos : ∀ (a b : ℕ), bairePos f j < bairePos g j →
      (1 / 2 : ℝ) * (1 / 3 : ℝ) ^ (bairePos f j) ≤ baireEmb f - baireEmb g := by
    intro _ _ hlt
    have hpow_g : (1 / 3 : ℝ) ^ (bairePos g j) ≤ (1 / 3 : ℝ) * (1 / 3 : ℝ) ^ (bairePos f j) := by
      rw [← pow_succ']
      exact pow_le_pow_of_le_one (by norm_num) (by norm_num) hlt
    rw [htail_f, htail_g, hsum_eq]
    linarith
  rcases lt_or_gt_of_ne hj_ne with hfg | hgf
  · have hlt : bairePos f j < bairePos g j := by
      cases hj : j with
      | zero =>
        rw [hj] at hfg
        simp [bairePos]; omega
      | succ j' =>
        rw [hj] at hfg
        have hlt' : j' < j := hj ▸ Nat.lt_succ_self j'
        simp only [bairePos, hpos_prev j' hlt']
        omega
    have h1 := hdiff_pos 0 0 hlt
    have h2 : (1 / 2 : ℝ) * (1 / 3 : ℝ) ^ (bairePos f n) ≤ baireEmb f - baireEmb g := by linarith
    exact h2.trans (le_abs_self _)
  · have hlt : bairePos g j < bairePos f j := by
      cases hj : j with
      | zero =>
        rw [hj] at hgf
        simp [bairePos]; omega
      | succ j' =>
        rw [hj] at hgf
        have hlt' : j' < j := hj ▸ Nat.lt_succ_self j'
        simp only [bairePos, hpos_prev j' hlt']
        omega
    have hpow_f : (1 / 3 : ℝ) ^ (bairePos f j) ≤ (1 / 3 : ℝ) * (1 / 3 : ℝ) ^ (bairePos g j) := by
      rw [← pow_succ']
      exact pow_le_pow_of_le_one (by norm_num) (by norm_num) hlt
    have h1 : (1 / 2 : ℝ) * (1 / 3 : ℝ) ^ (bairePos f j) ≤ baireEmb g - baireEmb f := by
      rw [htail_f, htail_g, hsum_eq]
      linarith
    have h2 : (1 / 2 : ℝ) * (1 / 3 : ℝ) ^ (bairePos f n) ≤ baireEmb g - baireEmb f := by linarith
    exact h2.trans (by rw [abs_sub_comm]; exact le_abs_self _)

/-- There exists a subset `Y ⊆ ℝ` (a homeomorphic copy of Baire space) that is not Menger. -/
theorem exists_set_real_not_menger : ∃ Y : Set ℝ, ¬ IsMengerSpace Y := by
  let Y : Set ℝ := range baireEmb
  refine ⟨Y, fun hM => ?_⟩
  -- For each `n, m : ℕ`, the slice `{⟨baireEmb f, _⟩ | f n = m}` is open in `Y`.
  let U : ℕ → ℕ → Set Y := fun n m => {y : Y | ∃ f : ℕ → ℕ, baireEmb f = y.val ∧ f n = m}
  have hUopen : ∀ n m : ℕ, IsOpen (U n m) := by
    intro n m
    let W : Set ℝ := ⋃ (f : ℕ → ℕ) (_ : f n = m),
      Metric.ball (baireEmb f) ((1 / 3 : ℝ) * (1 / 3 : ℝ) ^ (bairePos f n))
    have hWo : IsOpen W := isOpen_iUnion fun f => isOpen_iUnion fun _ => Metric.isOpen_ball
    have hpre : U n m = Subtype.val ⁻¹' W := by
      ext ⟨y, g, rfl⟩
      simp only [U, W, mem_ofPred_eq, mem_preimage, mem_iUnion, Metric.mem_ball]
      constructor
      · rintro ⟨f, hfg, hfn⟩
        refine ⟨f, hfn, ?_⟩
        rw [hfg, dist_self]
        positivity
      · rintro ⟨f, hfn, hdist⟩
        have hagree : ∀ j ≤ n, f j = g j := by
          by_contra hne
          push Not at hne
          have hsep := baireEmb_sep_of_ne hne
          rw [Real.dist_eq, abs_sub_comm] at hdist
          have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ (bairePos f n) := by positivity
          linarith
        exact ⟨g, rfl, (hagree n le_rfl).symm.trans hfn⟩
    rw [hpre]
    exact hWo.preimage continuous_subtypeVal
  have h𝒰cov : ∀ n : ℕ, range (U n) ∈ openCovers Y := by
    intro n
    refine ⟨⟨⟨U n 0, 0, rfl⟩, ?_, ?_⟩, ?_⟩
    · rintro ⟨y, f, rfl⟩
      exact ⟨U n (f n), ⟨f n, rfl⟩, f, rfl, rfl⟩
    · rintro ⟨m, hm⟩
      let g : ℕ → ℕ := fun _ => m + 1
      have hmem : (⟨baireEmb g, g, rfl⟩ : Y) ∈ U n m := by rw [hm]; trivial
      obtain ⟨f, hfg, hfn⟩ := hmem
      have hagree : f n = g n := by
        by_contra hne
        have hsep := baireEmb_sep_of_ne (f := f) (g := g) (n := n) ⟨n, le_rfl, hne⟩
        rw [hfg, sub_self, abs_zero] at hsep
        have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ (bairePos f n) := by positivity
        linarith
      simp [g] at hagree
      omega
    · rintro _ ⟨m, rfl⟩
      exact hUopen n m
  obtain ⟨ℱ, hℱ, hcov⟩ := hM (fun n => range (U n)) h𝒰cov
  have hpick : ∀ n : ℕ, ∃ m : ℕ, U n m ∉ ℱ n := by
    intro n
    by_contra hall
    push Not at hall
    have hinf : (range (U n)).Infinite := by
      refine infinite_range_of_injective fun m₁ m₂ heq => ?_
      let g : ℕ → ℕ := fun _ => m₁
      have hmem : (⟨baireEmb g, g, rfl⟩ : Y) ∈ U n m₂ := by
        rw [← heq]; exact ⟨g, rfl, rfl⟩
      obtain ⟨f, hfg, hfn⟩ := hmem
      have hagree : f n = g n := by
        by_contra hne
        have hsep := baireEmb_sep_of_ne (f := f) (g := g) (n := n) ⟨n, le_rfl, hne⟩
        rw [hfg, sub_self, abs_zero] at hsep
        have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ (bairePos f n) := by positivity
        linarith
      exact hagree.symm.trans hfn
    exact hinf ((hℱ n).1.subset fun _ ⟨m, hm⟩ => hm ▸ hall m)
  choose diag hdiag using hpick
  obtain ⟨V, hVmem, hdiagV⟩ := hcov.covers ⟨baireEmb diag, diag, rfl⟩
  obtain ⟨n, hVn⟩ := mem_iUnion.mp hVmem
  obtain ⟨m, rfl⟩ := (hℱ n).2 hVn
  obtain ⟨f, hfg, hfn⟩ := hdiagV
  have hagree : f n = diag n := by
    by_contra hne
    have hsep := baireEmb_sep_of_ne (f := f) (g := diag) (n := n) ⟨n, le_rfl, hne⟩
    rw [hfg, sub_self, abs_zero] at hsep
    have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ (bairePos f n) := by positivity
    linarith
  have hm_eq : m = diag n := hfn.symm.trans hagree
  exact hdiag n (hm_eq ▸ hVn)

/-- Every Rothberger space is Menger. -/
private theorem isMengerSpace_of_isRothbergerSpace {X : Type*} [TopologicalSpace X]
    (hR : IsRothbergerSpace X) : IsMengerSpace X := by
  intro 𝒰 h𝒰
  obtain ⟨U, hUmem, hUcov⟩ := hR 𝒰 h𝒰
  refine ⟨fun n => {U n}, fun n => ⟨finite_singleton _, singleton_subset_iff.mpr (hUmem n)⟩, ?_⟩
  have heq : (⋃ n, ({U n} : Set (Set X))) = range U := by
    ext S; simp [eq_comm]
  rwa [heq]

/-- Every singleton subset of `ℝ` is vacuously Rothberger (and hence Menger). -/
private theorem isRothbergerSpace_singleton (x : ℝ) : IsRothbergerSpace ({x} : Set ℝ) := by
  intro 𝒰 h𝒰
  obtain ⟨U, hUmem, hxU⟩ := (h𝒰 0).covers ⟨x, rfl⟩
  have hUuniv : U = univ := by
    ext ⟨y, hy⟩
    have hyx : y = x := mem_singleton_iff.mp hy
    subst hyx
    simpa using hxU
  exact ((h𝒰 0).not_univ (hUuniv ▸ hUmem)).elim

/-! ### 2. `add(S_fin(𝒪, 𝒪)) = max 𝔟 𝔤` under CH (TBE-OP-0575) -/

/-- A countable union of Menger subspaces of `ℝ` is Menger. -/
private theorem isMengerSpace_iUnion_nat (X : ℕ → Set ℝ) (hX : ∀ k, IsMengerSpace (X k)) :
    IsMengerSpace ↥(⋃ k : ℕ, X k) := by
  classical
  let Z : Set ℝ := ⋃ k : ℕ, X k
  intro 𝒰 h𝒰
  -- Assign index slice `n = Nat.pair k m` to subspace `X k`.
  have hslice : ∀ k : ℕ, ∃ 𝒢 : ℕ → Set (Set Z),
      (∀ m, (𝒢 m).Finite ∧ 𝒢 m ⊆ 𝒰 (Nat.pair k m)) ∧
      ∀ x : X k, ∃ m, ∃ U ∈ 𝒢 m, (⟨x.val, mem_iUnion.mpr ⟨k, x.property⟩⟩ : Z) ∈ U := by
    intro k
    let incl : X k → Z := fun x => ⟨x.val, mem_iUnion.mpr ⟨k, x.property⟩⟩
    have hincl_cont : Continuous incl := continuous_subtypeVal.subtype_mk _
    by_cases hfull : ∃ m : ℕ, ∃ U ∈ 𝒰 (Nat.pair k m), ∀ x : X k, incl x ∈ U
    · obtain ⟨m₀, U₀, hU₀, hcov⟩ := hfull
      refine ⟨fun m => if m = m₀ then {U₀} else ∅, fun m => ?_, fun x => ?_⟩
      · dsimp only
        split_ifs with hm
        · subst hm; exact ⟨finite_singleton _, singleton_subset_iff.mpr hU₀⟩
        · exact ⟨finite_empty, empty_subset _⟩
      · refine ⟨m₀, U₀, by simp, hcov x⟩
    · push Not at hfull
      let 𝒱 : ℕ → Set (Set (X k)) := fun m => (fun U : Set Z => incl ⁻¹' U) '' 𝒰 (Nat.pair k m)
      have h𝒱cov : ∀ m : ℕ, 𝒱 m ∈ openCovers (X k) := by
        intro m
        refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
        · obtain ⟨U, hU⟩ := (h𝒰 (Nat.pair k m)).nonempty
          exact ⟨incl ⁻¹' U, U, hU, rfl⟩
        · intro x
          obtain ⟨U, hU, hxU⟩ := (h𝒰 (Nat.pair k m)).covers (incl x)
          exact ⟨incl ⁻¹' U, ⟨U, hU, rfl⟩, hxU⟩
        · rintro ⟨U, hU, hUuniv⟩
          obtain ⟨x, hx⟩ := hfull m U hU
          change incl ⁻¹' U = univ at hUuniv
          have : x ∈ incl ⁻¹' U := by rw [hUuniv]; trivial
          exact hx this
        · rintro _ ⟨U, hU, rfl⟩
          exact ((h𝒰 (Nat.pair k m)).isOpen U hU).preimage hincl_cont
      obtain ⟨ℋ, hℋ, hℋcov⟩ := hX k 𝒱 h𝒱cov
      have hlift : ∀ m (V : Set (X k)), V ∈ ℋ m → ∃ U ∈ 𝒰 (Nat.pair k m), incl ⁻¹' U = V :=
        fun m V hV => (hℋ m).2 hV
      let 𝒢 : ℕ → Set (Set Z) := fun m =>
        (fun V : ↥(ℋ m) => (hlift m V.val V.property).choose) '' univ
      refine ⟨𝒢, fun m => ⟨?_, ?_⟩, fun x => ?_⟩
      · have : Finite ↥(ℋ m) := (hℋ m).1.to_subtype
        exact (finite_univ.image _)
      · rintro _ ⟨V, -, rfl⟩
        exact (hlift m V.val V.property).choose_spec.1
      · obtain ⟨V, hVmem, hxV⟩ := hℋcov.covers x
        obtain ⟨m, hVm⟩ := mem_iUnion.mp hVmem
        refine ⟨m, (hlift m V hVm).choose, ⟨⟨V, hVm⟩, trivial, rfl⟩, ?_⟩
        change x ∈ incl ⁻¹' (hlift m V hVm).choose
        rw [(hlift m V hVm).choose_spec.2]
        exact hxV
  choose 𝒢 h𝒢fin h𝒢cov using hslice
  -- Ensure nonemptiness even if `Z` is empty by adding one element from `𝒰 0` at `n = 0`.
  obtain ⟨U0, hU0⟩ := (h𝒰 0).nonempty
  let ℱ : ℕ → Set (Set Z) := fun n =>
    (if n = 0 then {U0} else ∅) ∪ 𝒢 n.unpair.1 n.unpair.2
  refine ⟨ℱ, fun n => ⟨?_, ?_⟩, ⟨⟨⟨U0, mem_iUnion.mpr ⟨0, by simp [ℱ]⟩⟩, ?_, ?_⟩, ?_⟩⟩
  · have h1 : (if n = 0 then ({U0} : Set (Set Z)) else ∅).Finite := by
      split_ifs <;> simp
    have h2 := (h𝒢fin n.unpair.1 n.unpair.2).1
    exact h1.union h2
  · refine union_subset ?_ ?_
    · split_ifs with hn
      · subst hn; exact singleton_subset_iff.mpr hU0
      · exact empty_subset _
    · have hpair : Nat.pair n.unpair.1 n.unpair.2 = n := Nat.pair_unpair n
      simpa [hpair] using (h𝒢fin n.unpair.1 n.unpair.2).2
  · rintro ⟨z, hz⟩
    obtain ⟨k, hzk⟩ := mem_iUnion.mp hz
    obtain ⟨m, U, hUm, hzU⟩ := h𝒢cov k ⟨z, hzk⟩
    refine ⟨U, mem_iUnion.mpr ⟨Nat.pair k m, Or.inr ?_⟩, hzU⟩
    simpa [ℱ, Nat.unpair_pair] using hUm
  · intro huniv
    obtain ⟨n, hUn⟩ := mem_iUnion.mp huniv
    rcases hUn with h0 | hg
    · split_ifs at h0 with hn
      · subst hn
        have hEq : (univ : Set Z) = U0 := mem_singleton_iff.mp h0
        exact (h𝒰 0).not_univ (hEq ▸ hU0)
      · exact h0
    · have hpair : Nat.pair n.unpair.1 n.unpair.2 = n := Nat.pair_unpair n
      have hmem : (univ : Set Z) ∈ 𝒰 n := by
        have := (h𝒢fin n.unpair.1 n.unpair.2).2 hg
        rwa [hpair] at this
      exact (h𝒰 n).not_univ hmem
  · intro U hU
    obtain ⟨n, hUn⟩ := mem_iUnion.mp hU
    rcases hUn with h0 | hg
    · split_ifs at h0 with hn
      · subst hn
        have hEq : U = U0 := mem_singleton_iff.mp h0
        exact hEq ▸ (h𝒰 0).isOpen U0 hU0
      · exact h0.elim
    · have hpair : Nat.pair n.unpair.1 n.unpair.2 = n := Nat.pair_unpair n
      have hmem : U ∈ 𝒰 n := by
        have := (h𝒢fin n.unpair.1 n.unpair.2).2 hg
        rwa [hpair] at this
      exact (h𝒰 n).isOpen U hmem

/-- Groupwise density predicate matching `AddMengerEqualsMaxBAndGroupwiseDensity`. -/
private def IsGroupwiseDense (𝒢 : Set (Set ℕ)) : Prop :=
  (∀ A ∈ 𝒢, A.Infinite) ∧
  (∀ A ∈ 𝒢, ∀ B : Set ℕ, B.Infinite → (B \ A).Finite → B ∈ 𝒢) ∧
  ∀ f : ℕ → ℕ, StrictMono f →
    ∃ I : Set ℕ, I.Infinite ∧ (⋃ n ∈ I, Ico (f n) (f (n + 1))) ∈ 𝒢

/-- For every infinite `A ⊆ ℕ`, `{C | C.Infinite ∧ (A \ C).Infinite}` is groupwise dense. -/
private theorem isGroupwiseDense_avoid (A : Set ℕ) (hA : A.Infinite) :
    IsGroupwiseDense {C : Set ℕ | C.Infinite ∧ (A \ C).Infinite} := by
  refine ⟨fun _ h => h.1, fun C hC B hB hfin => ⟨hB, fun hAB => hC.2 ?_⟩, fun f hf => ?_⟩
  · have hsub : A \ C ⊆ (A \ B) ∪ (B \ C) := fun n hn => by
      by_cases h : n ∈ B
      · exact Or.inr ⟨h, hn.2⟩
      · exact Or.inl ⟨hn.1, h⟩
    exact (hAB.union hfin).subset hsub
  · -- Infinitely many intervals `Ico (f n) (f (n + 1))` intersect `A`.
    let J : Set ℕ := {n : ℕ | (A ∩ Ico (f n) (f (n + 1))).Nonempty}
    have hJinf : J.Infinite := by
      by_contra hJfin
      have hJfin' : J.Finite := Set.not_infinite.mp hJfin
      let M : ℕ := hJfin'.toFinset.sup id + 1
      have hsub : A ⊆ Finset.range (f M) := by
        intro a ha
        rw [Finset.mem_coe, Finset.mem_range]
        by_contra hge
        have ha_ge : f M ≤ a := not_lt.mp hge
        -- Since `f` is `StrictMono`, `f k` is unbounded, so `a ∈ [f n, f (n + 1))` for `n ≥ M`.
        have hex : ∃ n : ℕ, a < f (n + 1) :=
          ⟨a, lt_of_le_of_lt (hf.id_le a) (hf (Nat.lt_succ_self a))⟩
        let n := Nat.find hex
        have hn_lt : a < f (n + 1) := Nat.find_spec hex
        have hn_ge : M ≤ n := by
          by_contra hlt
          have hle : n + 1 ≤ M := not_le.mp hlt
          have := (hf.monotone hle).trans ha_ge
          exact hn_lt.not_ge this
        have hf_le : f n ≤ a := by
          cases hn : n with
          | zero => rw [hn] at hn_ge; omega
          | succ n' =>
            have hlt' : n' < Nat.find hex := by change n' < n; omega
            exact le_of_not_gt (Nat.find_min hex hlt')
        have hnJ : n ∈ J := ⟨a, ha, hf_le, hn_lt⟩
        have hle_sup : n ≤ hJfin'.toFinset.sup id :=
          Finset.le_sup (f := id) (hJfin'.mem_toFinset.mpr hnJ)
        omega
      exact hA ((Finset.finite_toSet _).subset hsub)
    let e : ℕ → ℕ := Nat.nth (· ∈ J)
    have he_mono : StrictMono e := Nat.nth_strictMono hJinf
    have he_mem : ∀ k, e k ∈ J := fun k => Nat.nth_mem_of_infinite hJinf k
    let I : Set ℕ := range (fun k : ℕ => e (2 * k))
    have hIinf : I.Infinite :=
      infinite_range_of_injective fun k₁ k₂ h => by
        have := he_mono.injective h
        omega
    refine ⟨I, hIinf, ?_, ?_⟩
    · have hsub : range (fun k : ℕ => f (e (2 * k))) ⊆ ⋃ n ∈ I, Ico (f n) (f (n + 1)) := by
        rintro _ ⟨k, rfl⟩
        exact mem_iUnion₂.mpr ⟨e (2 * k), ⟨k, rfl⟩, le_rfl, hf (Nat.lt_succ_self _)⟩
      exact (infinite_range_of_injective (hf.injective.comp (he_mono.injective.comp
        fun a b h => by omega))).mono hsub
    · have hpick : ∀ k : ℕ, ∃ a ∈ A, a ∈ Ico (f (e (2 * k + 1))) (f (e (2 * k + 1) + 1)) :=
        fun k => he_mem (2 * k + 1)
      choose a haA haIco using hpick
      have hainj : Function.Injective a := by
        intro k₁ k₂ h
        by_contra hne
        rcases lt_or_gt_of_ne hne with hlt | hgt
        · have h1 : e (2 * k₁ + 1) + 1 ≤ e (2 * k₂ + 1) :=
            Nat.succ_le_of_lt (he_mono (by omega))
          have h2 : a k₁ < a k₂ :=
            lt_of_lt_of_le (haIco k₁).2 ((hf.monotone h1).trans (haIco k₂).1)
          exact h2.ne h
        · have h1 : e (2 * k₂ + 1) + 1 ≤ e (2 * k₁ + 1) :=
            Nat.succ_le_of_lt (he_mono (by omega))
          have h2 : a k₂ < a k₁ :=
            lt_of_lt_of_le (haIco k₂).2 ((hf.monotone h1).trans (haIco k₁).1)
          exact h2.ne h.symm
      have hsub : range a ⊆ A \ ⋃ n ∈ I, Ico (f n) (f (n + 1)) := by
        rintro _ ⟨k, rfl⟩
        refine ⟨haA k, ?_⟩
        simp only [mem_iUnion₂, I, mem_range, not_exists]
        rintro _ ⟨j, rfl⟩ hmem
        have hne : e (2 * j) ≠ e (2 * k + 1) := fun h => by
          have := he_mono.injective h
          omega
        rcases lt_or_gt_of_ne hne with hlt | hgt
        · have h1 := hf.monotone (Nat.succ_le_of_lt hlt)
          exact (lt_of_lt_of_le hmem.2 (h1.trans (haIco k).1)).ne rfl
        · have h1 := hf.monotone (Nat.succ_le_of_lt hgt)
          exact (lt_of_lt_of_le (haIco k).2 (h1.trans hmem.1)).ne rfl
      exact (infinite_range_of_injective hainj).mono hsub

/-- Every countable family of groupwise dense families on `ℕ` has nonempty intersection. -/
private theorem nonempty_iInter_groupwiseDense (𝒢 : ℕ → Set (Set ℕ))
    (h𝒢 : ∀ n, IsGroupwiseDense (𝒢 n)) :
    ∃ B : Set ℕ, ∀ n, B ∈ 𝒢 n := by
  classical
  have hstep : ∀ (n : ℕ) (A : Set ℕ), A.Infinite →
      ∃ A' : Set ℕ, A'.Infinite ∧ A' ⊆ A ∧ A' ∈ 𝒢 n := by
    intro n A hA
    let f : ℕ → ℕ := Nat.nth (· ∈ A)
    have hf : StrictMono f := Nat.nth_strictMono hA
    obtain ⟨I, hIinf, hUmem⟩ := (h𝒢 n).2.2 f hf
    let U := ⋃ k ∈ I, Ico (f k) (f (k + 1))
    let A' := A ∩ U
    have hA'inf : A'.Infinite := by
      have hsub : f '' I ⊆ A' := by
        rintro _ ⟨k, hkI, rfl⟩
        exact ⟨Nat.nth_mem_of_infinite hA k,
          mem_iUnion₂.mpr ⟨k, hkI, le_rfl, hf (Nat.lt_succ_self k)⟩⟩
      exact (hIinf.image hf.injective.injOn).mono hsub
    have hA'mem : A' ∈ 𝒢 n :=
      (h𝒢 n).2.1 U hUmem A' hA'inf (by
        have : A' \ U = ∅ := by ext x; simp [A']
        rw [this]; exact finite_empty)
    exact ⟨A', hA'inf, inter_subset_left, hA'mem⟩
  let seq : ℕ → {A : Set ℕ // A.Infinite} :=
    Nat.rec ⟨univ, infinite_univ⟩ fun n prev =>
      ⟨(hstep n prev.val prev.property).choose, (hstep n prev.val prev.property).choose_spec.1⟩
  have hseq_sub : ∀ n, (seq (n + 1)).val ⊆ (seq n).val := fun n =>
    (hstep n (seq n).val (seq n).property).choose_spec.2.1
  have hseq_mem : ∀ n, (seq (n + 1)).val ∈ 𝒢 n := fun n =>
    (hstep n (seq n).val (seq n).property).choose_spec.2.2
  have hseq_anti : ∀ {m n}, m ≤ n → (seq n).val ⊆ (seq m).val := fun hmn => by
    induction hmn with
    | refl => exact Subset.rfl
    | step _ ih => exact (hseq_sub _).trans ih
  let b : ℕ → ℕ :=
    Nat.rec (seq 1).property.nonempty.some fun n prev =>
      ((seq (n + 2)).property.exists_gt prev).choose
  have hb_mem : ∀ n, b n ∈ (seq (n + 1)).val := fun n => by
    cases n with
    | zero => exact (seq 1).property.nonempty.some_mem
    | succ n => exact ((seq (n + 2)).property.exists_gt (b n)).choose_spec.1
  have hb_mono : StrictMono b :=
    strictMono_nat_of_lt_succ fun n => ((seq (n + 2)).property.exists_gt (b n)).choose_spec.2
  refine ⟨range b, fun n => ?_⟩
  refine (h𝒢 n).2.1 (seq (n + 1)).val (hseq_mem n) (range b)
    (infinite_range_of_injective hb_mono.injective) ?_
  have hsub : range b \ (seq (n + 1)).val ⊆ b '' Finset.range n := by
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    refine ⟨k, ?_, rfl⟩
    rw [Finset.mem_coe, Finset.mem_range]
    by_contra hge
    exact hk (hseq_anti (Nat.add_le_add_right (not_lt.mp hge) 1) (hb_mem k))
  exact ((Finset.finite_toSet _).image b).subset hsub

/-- Under CH (`𝔠 = ℵ₁`), `add(S_fin(𝒪, 𝒪)) = ℵ₁ = max 𝔟 𝔤` (`TBE-OP-0575`). -/
theorem addMengerEqualsMaxBAndGroupwiseDensity_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    AddMengerEqualsMaxBAndGroupwiseDensity := by
  classical
  change sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ X ∈ ℱ, IsMengerSpace X) ∧ ¬ IsMengerSpace ↥(⋃₀ ℱ) ∧ #ℱ = κ} =
    max CardinalCharacteristics.boundingNumber
      (sInf {κ : Cardinal.{0} | ∃ 𝒞 : Set (Set (Set ℕ)),
        (∀ 𝒢 ∈ 𝒞, IsGroupwiseDense 𝒢) ∧ ⋂₀ 𝒞 = ∅ ∧ #𝒞 = κ})
  -- 1. `𝔟 = ℵ₁` under CH.
  have hb_eq : CardinalCharacteristics.boundingNumber = ℵ₁ :=
    le_antisymm (boundingNumber_le_continuum.trans hCH.le) aleph_one_le_boundingNumber
  -- 2. `𝔤 = ℵ₁` under CH.
  let Wg : Set Cardinal.{0} := {κ : Cardinal.{0} | ∃ 𝒞 : Set (Set (Set ℕ)),
    (∀ 𝒢 ∈ 𝒞, IsGroupwiseDense 𝒢) ∧ ⋂₀ 𝒞 = ∅ ∧ #𝒞 = κ}
  have hg_wit : ∃ κ ∈ Wg, κ ≤ ℵ₁ := by
    let 𝒞 : Set (Set (Set ℕ)) :=
      (fun A : {A : Set ℕ // A.Infinite} => {C : Set ℕ | C.Infinite ∧ (A.val \ C).Infinite}) '' univ
    refine ⟨#𝒞, ⟨𝒞, ?_, ?_, rfl⟩, ?_⟩
    · rintro _ ⟨A, -, rfl⟩
      exact isGroupwiseDense_avoid A.val A.property
    · ext C
      simp only [mem_sInter, mem_empty_iff_false, iff_false, not_forall]
      by_cases hC : C.Infinite
      · refine ⟨{D : Set ℕ | D.Infinite ∧ (C \ D).Infinite}, ⟨⟨C, hC⟩, trivial, rfl⟩, ?_⟩
        rintro ⟨_, hCC⟩
        rw [sdiff_self] at hCC
        exact hCC finite_empty
      · refine ⟨{D : Set ℕ | D.Infinite ∧ (univ \ D).Infinite},
          ⟨⟨univ, infinite_univ⟩, trivial, rfl⟩, fun h => hC h.1⟩
    · calc #𝒞 ≤ #{A : Set ℕ // A.Infinite} := by
            have := Cardinal.mk_image_le
              (f := fun A : {A : Set ℕ // A.Infinite} =>
                {C : Set ℕ | C.Infinite ∧ (A.val \ C).Infinite}) (s := univ)
            simpa [𝒞] using this
        _ ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
        _ = Cardinal.continuum.{0} := Cardinal.mk_set_nat
        _ = ℵ₁ := hCH
  have hg_eq : sInf Wg = ℵ₁ := by
    obtain ⟨κ₀, hκ₀mem, hκ₀le⟩ := hg_wit
    refine le_antisymm ((csInf_le' hκ₀mem).trans hκ₀le) (le_csInf ⟨κ₀, hκ₀mem⟩ ?_)
    rintro κ ⟨𝒞, h𝒞gd, h𝒞emp, rfl⟩
    by_contra hlt
    have h𝒞cnt : 𝒞.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    rcases 𝒞.eq_empty_or_nonempty with rfl | h𝒞ne
    · have : (univ : Set ℕ) ∈ ⋂₀ (∅ : Set (Set (Set ℕ))) := by simp
      rw [h𝒞emp] at this
      exact this
    · have : Countable 𝒞 := h𝒞cnt.to_subtype
      have : Nonempty 𝒞 := h𝒞ne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat 𝒞
      obtain ⟨B, hB⟩ := nonempty_iInter_groupwiseDense (fun n => (e n).val)
        (fun n => h𝒞gd _ (e n).property)
      have hBin : B ∈ ⋂₀ 𝒞 := by
        intro 𝒢 h𝒢
        obtain ⟨n, hn⟩ := he ⟨𝒢, h𝒢⟩
        have hEq : (e n).val = 𝒢 := congrArg Subtype.val hn
        rw [← hEq]
        exact hB n
      rw [h𝒞emp] at hBin
      exact hBin
  -- 3. `addMenger = ℵ₁` under CH.
  let Wm : Set Cardinal.{0} := {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
    (∀ X ∈ ℱ, IsMengerSpace X) ∧ ¬ IsMengerSpace ↥(⋃₀ ℱ) ∧ #ℱ = κ}
  have hm_wit : ∃ κ ∈ Wm, κ ≤ ℵ₁ := by
    obtain ⟨Y, hYnot⟩ := exists_set_real_not_menger
    let ℱ : Set (Set ℝ) := (fun y : ℝ => ({y} : Set ℝ)) '' Y
    have hUeq : ⋃₀ ℱ = Y := by
      ext z; simp [ℱ]
    refine ⟨#ℱ, ⟨ℱ, ?_, hUeq.symm ▸ hYnot, rfl⟩, ?_⟩
    · rintro _ ⟨y, -, rfl⟩
      exact isMengerSpace_of_isRothbergerSpace (isRothbergerSpace_singleton y)
    · calc #ℱ ≤ #Y := Cardinal.mk_image_le
        _ ≤ #ℝ := Cardinal.mk_set_le Y
        _ = Cardinal.continuum.{0} := Cardinal.mk_real
        _ = ℵ₁ := hCH
  have hm_eq : sInf Wm = ℵ₁ := by
    obtain ⟨κ₀, hκ₀mem, hκ₀le⟩ := hm_wit
    refine le_antisymm ((csInf_le' hκ₀mem).trans hκ₀le) (le_csInf ⟨κ₀, hκ₀mem⟩ ?_)
    rintro κ ⟨ℱ, hℱM, hℱnot, rfl⟩
    by_contra hlt
    have hℱcnt : ℱ.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    rcases ℱ.eq_empty_or_nonempty with rfl | hℱne
    · apply hℱnot
      intro 𝒰 h𝒰
      obtain ⟨U, hU⟩ := (h𝒰 0).nonempty
      have hUuniv : U = univ := by ext ⟨x, hx⟩; simp at hx
      exact ((h𝒰 0).not_univ (hUuniv ▸ hU)).elim
    · have : Countable ℱ := hℱcnt.to_subtype
      have : Nonempty ℱ := hℱne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat ℱ
      have hUeq : ⋃₀ ℱ = ⋃ n : ℕ, (e n).val := by
        ext x
        simp only [mem_sUnion, mem_iUnion]
        constructor
        · rintro ⟨S, hSℱ, hxS⟩
          obtain ⟨n, hn⟩ := he ⟨S, hSℱ⟩
          exact ⟨n, (congrArg Subtype.val hn).symm ▸ hxS⟩
        · rintro ⟨n, hxn⟩
          exact ⟨(e n).val, (e n).property, hxn⟩
      rw [hUeq] at hℱnot
      exact hℱnot (isMengerSpace_iUnion_nat (fun n => (e n).val) fun n => hℱM _ (e n).property)
  rw [hb_eq, hg_eq, hm_eq, max_self]

/-! ### 3. Union of a `γ`-set with a set of size `< 𝔭` under CH (TBE-OP-0576) -/

/-- Any countable topological space is a `γ`-space (`S₁(Ω, Γ)`). -/
private theorem isGammaSpace_of_countable {Z : Type*} [TopologicalSpace Z] [Countable Z] :
    IsGammaSpace Z := by
  classical
  intro 𝒰 h𝒰
  rcases isEmpty_or_nonempty Z with hE | hNE
  · obtain ⟨U, hU⟩ := (h𝒰 0).1.nonempty
    have hUuniv : U = univ := by ext x; exact (IsEmpty.false x).elim
    exact ((h𝒰 0).1.not_univ (hUuniv ▸ hU)).elim
  · obtain ⟨e, he⟩ := exists_surjective_nat Z
    have hstep : ∀ (n : ℕ) (prev : Finset (Set Z)),
        ∃ U ∈ 𝒰 n, U ∉ prev ∧ (↑((Finset.range (n + 1)).image e) : Set Z) ⊆ U := by
      intro n prev
      obtain ⟨U, ⟨hUmem, hUnot⟩, hsub⟩ :=
        (h𝒰 n).2.finite_subset_avoid ((Finset.range (n + 1)).image e) prev.finite_toSet
      exact ⟨U, hUmem, hUnot, hsub⟩
    let pick : ℕ → {S : Finset (Set Z) // True} :=
      Nat.rec ⟨∅, trivial⟩ fun n prev =>
        ⟨insert (hstep n prev.val).choose prev.val, trivial⟩
    let U : ℕ → Set Z := fun n => (hstep n (pick n).val).choose
    have hUmem : ∀ n, U n ∈ 𝒰 n := fun n => (hstep n (pick n).val).choose_spec.1
    have hUcov : ∀ n k, k ≤ n → e k ∈ U n := fun n k hkn =>
      (hstep n (pick n).val).choose_spec.2.2 (Finset.mem_coe.mpr
        (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), rfl⟩))
    have hUprev : ∀ {m n}, m < n → U m ∈ (pick n).val := by
      intro m n hmn
      induction hmn with
      | refl => exact Finset.mem_insert_self _ _
      | step _ ih => exact Finset.mem_insert_of_mem ih
    have hUinj : Function.Injective U := by
      intro m n hEq
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have hnot : U n ∉ (pick n).val := (hstep n (pick n).val).choose_spec.2.1
        exact hnot (hEq ▸ hUprev hlt)
      · have hnot : U m ∉ (pick m).val := (hstep m (pick m).val).choose_spec.2.1
        exact hnot (hEq.symm ▸ hUprev hgt)
    refine ⟨U, hUmem, ⟨⟨⟨U 0, 0, rfl⟩, fun z => ?_, ?_⟩, ?_⟩,
      ⟨⟨⟨U 0, 0, rfl⟩, fun z => ?_, ?_⟩, infinite_range_of_injective hUinj, fun z => ?_⟩⟩
    · obtain ⟨k, rfl⟩ := he z
      exact ⟨U k, ⟨k, rfl⟩, hUcov k k le_rfl⟩
    · rintro ⟨n, hn⟩; exact (h𝒰 n).1.not_univ (hn ▸ hUmem n)
    · rintro _ ⟨n, rfl⟩; exact (h𝒰 n).1.isOpen _ (hUmem n)
    · obtain ⟨k, rfl⟩ := he z
      exact ⟨U k, ⟨k, rfl⟩, hUcov k k le_rfl⟩
    · rintro ⟨n, hn⟩; exact (h𝒰 n).1.not_univ (hn ▸ hUmem n)
    · obtain ⟨k, rfl⟩ := he z
      have hsub : {V ∈ range U | e k ∉ V} ⊆ U '' Finset.range k := by
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        refine ⟨n, ?_, rfl⟩
        rw [Finset.mem_coe, Finset.mem_range]
        by_contra hge
        exact hn (hUcov n k (not_lt.mp hge))
      exact ((Finset.finite_toSet _).image U).subset hsub

/-- Upgrading `IsGammaSpace X`: for every sequence of `ω`-covers `𝒱 n` of `X`, there exist
`V n ∈ 𝒱 n` such that every point `x : X` misses `V n` for only finitely many indices `n : ℕ`. -/
private theorem gammaSpace_eventually_mem {X : Type*} [TopologicalSpace X] (hX : IsGammaSpace X)
    (𝒱 : ℕ → Set (Set X)) (h𝒱 : ∀ n, 𝒱 n ∈ omegaCovers X) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝒱 n) ∧ ∀ x : X, {n : ℕ | x ∉ V n}.Finite := by
  classical
  -- Pass to the sequence of `n`-fold intersections `𝒲 n = {⋂_{j ≤ n} U j | ∀ j ≤ n, U j ∈ 𝒱 j}`.
  let 𝒲 : ℕ → Set (Set X) := fun n =>
    {W : Set X | ∃ U : Fin (n + 1) → Set X, (∀ j, U j ∈ 𝒱 j.val) ∧ W = ⋂ j, U j}
  have h𝒲 : ∀ n, 𝒲 n ∈ omegaCovers X := by
    intro n
    have hfin_cov : ∀ F : Finset X, ∃ W ∈ 𝒲 n, (↑F : Set X) ⊆ W := by
      intro F
      have hex : ∀ j : Fin (n + 1), ∃ U ∈ 𝒱 j.val, (↑F : Set X) ⊆ U :=
        fun j => (h𝒱 j.val).2.finite_subset F
      choose U hUmem hUsub using hex
      exact ⟨⋂ j, U j, ⟨U, hUmem, rfl⟩, subset_iInter hUsub⟩
    have hne : (𝒲 n).Nonempty := by
      obtain ⟨W, hW, _⟩ := hfin_cov ∅
      exact ⟨W, hW⟩
    have hcov : ∀ x : X, ∃ W ∈ 𝒲 n, x ∈ W := by
      intro x
      obtain ⟨W, hW, hsub⟩ := hfin_cov {x}
      exact ⟨W, hW, hsub (by simp)⟩
    have hnot_univ : univ ∉ 𝒲 n := by
      rintro ⟨U, hUmem, hUeq⟩
      have h0 : U ⟨0, Nat.zero_lt_succ n⟩ = univ := by
        apply eq_univ_iff_forall.mpr
        intro x
        have : x ∈ ⋂ j, U j := by rw [← hUeq]; trivial
        exact mem_iInter.mp this ⟨0, Nat.zero_lt_succ n⟩
      exact (h𝒱 0).1.not_univ (h0 ▸ hUmem ⟨0, Nat.zero_lt_succ n⟩)
    have hopen : ∀ W ∈ 𝒲 n, IsOpen W := by
      rintro _ ⟨U, hUmem, rfl⟩
      exact isOpen_iInter_of_finite fun j => (h𝒱 j.val).1.isOpen _ (hUmem j)
    exact ⟨⟨⟨hne, hcov, hnot_univ⟩, hopen⟩, ⟨⟨hne, hcov, hnot_univ⟩, hfin_cov⟩⟩
  obtain ⟨W, hWmem, hWgam⟩ := hX 𝒲 h𝒲
  -- Extract a strictly increasing sequence `m : ℕ → ℕ` with pairwise distinct `W (m k)`.
  have hnext : ∀ (prev : ℕ) (S : Finset (Set X)), ∃ r > prev, W r ∉ S := by
    intro prev S
    by_contra hno
    push Not at hno
    have hsub : range W ⊆ (↑S : Set (Set X)) ∪ W '' Finset.range (prev + 1) := by
      rintro _ ⟨r, rfl⟩
      by_cases hr : r ≤ prev
      · exact Or.inr ⟨r, Finset.mem_coe.mpr (Finset.mem_range.mpr (Nat.lt_succ_of_le hr)), rfl⟩
      · exact Or.inl (hno r (not_le.mp hr))
    exact hWgam.2.infinite ((S.finite_toSet.union ((Finset.finite_toSet _).image W)).subset hsub)
  let seq : ℕ → ℕ × Finset (Set X) :=
    Nat.rec (0, {W 0}) fun _ prev =>
      let r := (hnext prev.1 prev.2).choose
      (r, insert (W r) prev.2)
  let m : ℕ → ℕ := fun k => (seq k).1
  have hm_mono : StrictMono m :=
    strictMono_nat_of_lt_succ fun k => (hnext (seq k).1 (seq k).2).choose_spec.1
  have hm_in : ∀ {a b}, a ≤ b → W (m a) ∈ (seq b).2 := by
    intro a b hab
    induction hab with
    | refl =>
      cases a with
      | zero => exact Finset.mem_singleton_self _
      | succ a' => exact Finset.mem_insert_self _ _
    | step _ ih => exact Finset.mem_insert_of_mem ih
  have hWminj : Function.Injective (fun k => W (m k)) := by
    intro a b hEq
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · cases b with
      | zero => omega
      | succ b' =>
        have hEq' : W (m a) = W (m (b' + 1)) := hEq
        have hnot : W (m (b' + 1)) ∉ (seq b').2 := (hnext (seq b').1 (seq b').2).choose_spec.2
        exact hnot (hEq' ▸ hm_in (Nat.le_of_lt_succ hlt))
    · cases a with
      | zero => omega
      | succ a' =>
        have hEq' : W (m (a' + 1)) = W (m b) := hEq
        have hnot : W (m (a' + 1)) ∉ (seq a').2 := (hnext (seq a').1 (seq a').2).choose_spec.2
        exact hnot (hEq'.symm ▸ hm_in (Nat.le_of_lt_succ hgt))
  -- At index `k`, `k ≤ m k`, so take the `k`-th factor of `W (m k) ∈ 𝒲 (m k)`.
  let V : ℕ → Set X := fun k =>
    (hWmem (m k)).choose ⟨k, Nat.lt_succ_of_le (hm_mono.id_le k)⟩
  refine ⟨V, fun k => (hWmem (m k)).choose_spec.1 ⟨k, Nat.lt_succ_of_le (hm_mono.id_le k)⟩,
    fun x => ?_⟩
  have hsub : {k : ℕ | x ∉ V k} ⊆ (fun k => W (m k)) ⁻¹' {S ∈ range W | x ∉ S} := by
    intro k hk
    refine ⟨⟨m k, rfl⟩, fun hxW => hk ?_⟩
    change x ∈ W (m k) at hxW
    rw [(hWmem (m k)).choose_spec.2] at hxW
    exact mem_iInter.mp hxW ⟨k, Nat.lt_succ_of_le (hm_mono.id_le k)⟩
  exact ((hWgam.2.finite_missing x).preimage hWminj.injOn).subset hsub

/-- Restricting the non-full members of an `ω`-cover containing a finite set `F` yields an
`ω`-cover of `X`, provided only finitely many members contain all of `X`. -/
private theorem restrict_omegaCover_avoid_full {X Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Z] {incl : X → Z} (hincl : Continuous incl) {𝒰 : Set (Set Z)}
    (h𝒰 : 𝒰 ∈ omegaCovers Z) (F : Finset Z)
    (hBfin : {U ∈ {U ∈ 𝒰 | (↑F : Set Z) ⊆ U} | ∀ x : X, incl x ∈ U}.Finite) :
    (fun U : Set Z => incl ⁻¹' U) ''
      ({U ∈ 𝒰 | (↑F : Set Z) ⊆ U} \
        {U ∈ {U ∈ 𝒰 | (↑F : Set Z) ⊆ U} | ∀ x : X, incl x ∈ U}) ∈ omegaCovers X := by
  classical
  let A : Set (Set Z) := {U ∈ 𝒰 | (↑F : Set Z) ⊆ U}
  let B : Set (Set Z) := {U ∈ A | ∀ x : X, incl x ∈ U}
  have hfin_cov : ∀ K : Finset X,
      ∃ V ∈ (fun U : Set Z => incl ⁻¹' U) '' (A \ B), (↑K : Set X) ⊆ V := by
    intro K
    obtain ⟨U, ⟨hUmem, hUnotB⟩, hsub⟩ :=
      h𝒰.2.finite_subset_avoid (K.image incl ∪ F) hBfin
    have hUA : U ∈ A :=
      ⟨hUmem, fun z hz => hsub (Finset.mem_coe.mpr (Finset.mem_union_right _ hz))⟩
    refine ⟨incl ⁻¹' U, ⟨U, ⟨hUA, hUnotB⟩, rfl⟩, fun x hx => ?_⟩
    exact hsub (Finset.mem_coe.mpr (Finset.mem_union_left _ (Finset.mem_image_of_mem incl hx)))
  have hne : ((fun U : Set Z => incl ⁻¹' U) '' (A \ B)).Nonempty := by
    obtain ⟨V, hV, _⟩ := hfin_cov ∅; exact ⟨V, hV⟩
  have hcov : ∀ x : X, ∃ V ∈ (fun U : Set Z => incl ⁻¹' U) '' (A \ B), x ∈ V := by
    intro x
    obtain ⟨V, hV, hsub⟩ := hfin_cov {x}
    exact ⟨V, hV, hsub (by simp)⟩
  have hnot_univ : univ ∉ (fun U : Set Z => incl ⁻¹' U) '' (A \ B) := by
    rintro ⟨U, ⟨hUA, hUnotB⟩, hUuniv⟩
    apply hUnotB
    refine ⟨hUA, fun x => ?_⟩
    change incl ⁻¹' U = univ at hUuniv
    have : x ∈ incl ⁻¹' U := by rw [hUuniv]; trivial
    exact this
  have hopen : ∀ V ∈ (fun U : Set Z => incl ⁻¹' U) '' (A \ B), IsOpen V := by
    rintro _ ⟨U, ⟨hUA, _⟩, rfl⟩
    exact (h𝒰.1.isOpen U hUA.1).preimage hincl
  exact ⟨⟨⟨hne, hcov, hnot_univ⟩, hopen⟩, ⟨⟨hne, hcov, hnot_univ⟩, hfin_cov⟩⟩

/-- Galvin–Miller theorem: the union of a `γ`-set `X ⊆ ℝ` with any countable `D ⊆ ℝ` is a
`γ`-set. -/
theorem isGammaSpace_union_countable {X D : Set ℝ} (hX : IsGammaSpace X) (hD : D.Countable) :
    IsGammaSpace ↥(X ∪ D) := by
  classical
  by_cases hXcnt : X.Countable
  · have : Countable ↥(X ∪ D) := (hXcnt.union hD).to_subtype
    exact isGammaSpace_of_countable
  let Z : Set ℝ := X ∪ D
  let incl : X → Z := fun x => ⟨x.val, Or.inl x.property⟩
  have hincl_cont : Continuous incl := continuous_subtypeVal.subtype_mk _
  intro 𝒰 h𝒰
  -- Build finite subsets `F n ⊆ Z` exhausting `D` (empty if `D = ∅`).
  have hFex : ∃ F : ℕ → Finset Z, ∀ z : Z, z.val ∈ D → ∃ N : ℕ, ∀ n ≥ N, z ∈ F n := by
    by_cases hDne : D.Nonempty
    · have : Countable D := hD.to_subtype
      have : Nonempty D := hDne.to_subtype
      obtain ⟨d, hd⟩ := exists_surjective_nat D
      refine ⟨fun n => (Finset.range (n + 1)).image
        (fun k => (⟨(d k).val, Or.inr (d k).property⟩ : Z)), fun z hzD => ?_⟩
      obtain ⟨k, hk⟩ := hd ⟨z.val, hzD⟩
      refine ⟨k, fun n hkn => Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn),
        Subtype.ext (congrArg (Subtype.val : D → ℝ) hk)⟩⟩
    · refine ⟨fun _ => ∅, fun z hzD => (hDne ⟨z.val, hzD⟩).elim⟩
  obtain ⟨F, hD_ev⟩ := hFex
  let A : ℕ → Set (Set Z) := fun n => {U ∈ 𝒰 n | (↑(F n) : Set Z) ⊆ U}
  let B : ℕ → Set (Set Z) := fun n => {U ∈ A n | ∀ x : X, incl x ∈ U}
  let I : Set ℕ := {n : ℕ | (B n).Finite}
  have hDcov : ∀ n ∈ I, (fun U : Set Z => incl ⁻¹' U) '' (A n \ B n) ∈ omegaCovers X :=
    fun n hnI => restrict_omegaCover_avoid_full hincl_cont (h𝒰 n) (F n) hnI
  -- For `n ∈ I`, choose `U_I n ∈ A n \ B n` (using `gammaSpace_eventually_mem` if `I` is infinite).
  have hUI_ex : ∃ UI : ℕ → Set Z,
      (∀ n ∈ I, UI n ∈ A n \ B n) ∧
      ∀ x : X, {n ∈ I | incl x ∉ UI n}.Finite := by
    by_cases hIinf : I.Infinite
    · let e : ℕ → ℕ := Nat.nth (· ∈ I)
      have he_mono : StrictMono e := Nat.nth_strictMono hIinf
      have he_mem : ∀ k, e k ∈ I := fun k => Nat.nth_mem_of_infinite hIinf k
      obtain ⟨V, hVmem, hVev⟩ := gammaSpace_eventually_mem hX
        (fun k => (fun U : Set Z => incl ⁻¹' U) '' (A (e k) \ B (e k)))
        (fun k => hDcov (e k) (he_mem k))
      have hlift : ∀ k, ∃ U ∈ A (e k) \ B (e k), incl ⁻¹' U = V k := fun k => hVmem k
      let UI : ℕ → Set Z := fun n =>
        if hn : n ∈ I then (hlift (Nat.count (· ∈ I) n)).choose else ∅
      refine ⟨UI, fun n hn => ?_, fun x => ?_⟩
      · simp only [UI, dite_eq_left hn]
        have heq : e (Nat.count (· ∈ I) n) = n := Nat.nth_count hn
        simpa [heq] using (hlift (Nat.count (· ∈ I) n)).choose_spec.1
      · have hsub : {n ∈ I | incl x ∉ UI n} ⊆ e '' {k : ℕ | x ∉ V k} := by
          rintro n ⟨hnI, hxn⟩
          refine ⟨Nat.count (· ∈ I) n, ?_, Nat.nth_count hnI⟩
          intro hxV
          apply hxn
          simp only [UI, dite_eq_left hnI]
          change x ∈ incl ⁻¹' (hlift (Nat.count (· ∈ I) n)).choose
          rw [(hlift (Nat.count (· ∈ I) n)).choose_spec.2]
          exact hxV
        exact ((hVev x).image e).subset hsub
    · have hIfin : I.Finite := Set.not_infinite.mp hIinf
      have hne : ∀ n ∈ I, (A n \ B n).Nonempty := fun n hn => by
        obtain ⟨_, U, hU, rfl⟩ := (hDcov n hn).1.nonempty
        exact ⟨U, hU⟩
      let UI : ℕ → Set Z := fun n => if hn : n ∈ I then (hne n hn).some else ∅
      refine ⟨UI, fun n hn => ?_, fun x => hIfin.subset fun _ h => h.1⟩
      simp only [UI, dite_eq_left hn]
      exact (hne n hn).some_mem
  obtain ⟨UI, hUI_mem, hUI_ev⟩ := hUI_ex
  -- Recursively choose `U n`: for `n ∈ I` use `UI n`; for `n ∉ I` (so `B n` infinite) pick a fresh
  -- member of `B n` avoiding `{U 0, ..., U (n - 1)}`.
  have hBfresh : ∀ (n : ℕ) (S : Finset (Set Z)), n ∉ I → ∃ U ∈ B n, U ∉ S := by
    intro n S hn
    have hBinf : (B n).Infinite := hn
    exact (hBinf.sdiff S.finite_toSet).nonempty
  let build : ℕ → Set Z × Finset (Set Z) :=
    Nat.rec
      (let u0 := if h0 : 0 ∈ I then UI 0 else (hBfresh 0 ∅ h0).choose
       (u0, {u0}))
      fun n prev =>
        let u := if hn : n + 1 ∈ I then UI (n + 1) else (hBfresh (n + 1) prev.2 hn).choose
        (u, insert u prev.2)
  let U : ℕ → Set Z := fun n => (build n).1
  have hU_mem_build : ∀ {m n}, m ≤ n → U m ∈ (build n).2 := by
    intro m n hmn
    induction hmn with
    | refl =>
      cases m with
      | zero => exact Finset.mem_singleton_self _
      | succ m' => exact Finset.mem_insert_self _ _
    | step _ ih => exact Finset.mem_insert_of_mem ih
  have hU_case : ∀ n, (n ∈ I → U n = UI n) ∧ (n ∉ I → U n ∈ B n) := by
    intro n
    cases n with
    | zero =>
      refine ⟨fun h0 => ?_, fun h0 => ?_⟩
      · change (if h : 0 ∈ I then UI 0 else (hBfresh 0 ∅ h).choose) = UI 0
        exact dite_eq_left h0
      · change (if h : 0 ∈ I then UI 0 else (hBfresh 0 ∅ h).choose) ∈ B 0
        rw [dite_eq_right h0]
        exact (hBfresh 0 ∅ h0).choose_spec.1
    | succ n' =>
      refine ⟨fun hn => ?_, fun hn => ?_⟩
      · change (if h : n' + 1 ∈ I then UI (n' + 1)
          else (hBfresh (n' + 1) (build n').2 h).choose) = UI (n' + 1)
        exact dite_eq_left hn
      · change (if h : n' + 1 ∈ I then UI (n' + 1)
          else (hBfresh (n' + 1) (build n').2 h).choose) ∈ B (n' + 1)
        rw [dite_eq_right hn]
        exact (hBfresh (n' + 1) (build n').2 hn).choose_spec.1
  have hU_A : ∀ n, U n ∈ A n := fun n => by
    by_cases hn : n ∈ I
    · rw [(hU_case n).1 hn]; exact (hUI_mem n hn).1
    · exact ((hU_case n).2 hn).1
  have hU_mem : ∀ n, U n ∈ 𝒰 n := fun n => (hU_A n).1
  have hU_ev : ∀ z : Z, {n : ℕ | z ∉ U n}.Finite := by
    intro z
    rcases z.property with hzX | hzD
    · have hsub : {n : ℕ | z ∉ U n} ⊆ {n ∈ I | incl ⟨z.val, hzX⟩ ∉ UI n} := by
        intro n hn
        by_cases hnI : n ∈ I
        · refine ⟨hnI, ?_⟩
          rw [← (hU_case n).1 hnI]
          exact hn
        · exact (hn (((hU_case n).2 hnI).2 ⟨z.val, hzX⟩)).elim
      exact (hUI_ev ⟨z.val, hzX⟩).subset hsub
    · obtain ⟨N, hN⟩ := hD_ev z hzD
      have hsub : {n : ℕ | z ∉ U n} ⊆ (Finset.range N : Set ℕ) := by
        intro n hn
        rw [Finset.mem_coe, Finset.mem_range]
        by_contra hge
        exact hn ((hU_A n).2 (hN n (not_lt.mp hge)))
      exact (Finset.finite_toSet _).subset hsub
  have hU_inf : (range U).Infinite := by
    by_cases hIc_inf : Iᶜ.Infinite
    · have hinj_Ic : InjOn U Iᶜ := by
        intro m hm n hn hEq
        by_contra hne
        rcases lt_or_gt_of_ne hne with hlt | hgt
        · cases n with
          | zero => omega
          | succ n' =>
            have hnot : U (n' + 1) ∉ (build n').2 := by
              change (if h : n' + 1 ∈ I then UI (n' + 1)
                else (hBfresh (n' + 1) (build n').2 h).choose) ∉ (build n').2
              rw [dite_eq_right hn]
              exact (hBfresh (n' + 1) (build n').2 hn).choose_spec.2
            exact hnot (hEq ▸ hU_mem_build (Nat.le_of_lt_succ hlt))
        · cases m with
          | zero => omega
          | succ m' =>
            have hnot : U (m' + 1) ∉ (build m').2 := by
              change (if h : m' + 1 ∈ I then UI (m' + 1)
                else (hBfresh (m' + 1) (build m').2 h).choose) ∉ (build m').2
              rw [dite_eq_right hm]
              exact (hBfresh (m' + 1) (build m').2 hm).choose_spec.2
            exact hnot (hEq.symm ▸ hU_mem_build (Nat.le_of_lt_succ hgt))
      exact (hIc_inf.image hinj_Ic).mono (image_subset_range _ _)
    · intro hfin
      have hIc_fin : Iᶜ.Finite := Set.not_infinite.mp hIc_inf
      have hI_inf : I.Infinite := fun hIfin =>
        infinite_univ (by rw [← union_compl_self I]; exact hIfin.union hIc_fin)
      have : Infinite I := hI_inf.to_subtype
      have : Finite (range U) := hfin.to_subtype
      obtain ⟨V, hVinf⟩ := Finite.exists_infinite_fiber
        (fun n : I => (⟨U n.val, ⟨n.val, rfl⟩⟩ : range U))
      -- Wait: every `n ∈ I` satisfies `U n = UI n ∉ B n`, so `V` misses some `x ∈ X`.
      obtain ⟨n₀, hn₀⟩ := hVinf.nonempty
      have hnotB : U n₀.val ∉ B n₀.val := by
        rw [(hU_case n₀.val).1 n₀.property]
        exact (hUI_mem n₀.val n₀.property).2
      have hex_miss : ∃ x : X, incl x ∉ U n₀.val := by
        by_contra hall
        push Not at hall
        exact hnotB ⟨hU_A n₀.val, hall⟩
      obtain ⟨x, hx⟩ := hex_miss
      have hsub : Subtype.val '' ((fun n : I => (⟨U n.val, ⟨n.val, rfl⟩⟩ : range U)) ⁻¹' {V}) ⊆
          {n : ℕ | incl x ∉ U n} := by
        rintro _ ⟨n, hn, rfl⟩
        have hEq : U n.val = U n₀.val :=
          (congrArg Subtype.val hn).trans (congrArg Subtype.val hn₀).symm
        change incl x ∉ U n.val
        rw [hEq]
        exact hx
      have hVinf' : ((fun n : I => (⟨U n.val, ⟨n.val, rfl⟩⟩ : range U)) ⁻¹' {V}).Infinite :=
        Set.infinite_coe_iff.mp hVinf
      exact (hVinf'.image Subtype.val_injective.injOn) ((hU_ev (incl x)).subset hsub)
  have hcov_all : ∀ z : Z, ∃ V ∈ range U, z ∈ V := fun z => by
    obtain ⟨n, hn⟩ := (infinite_univ.sdiff (hU_ev z)).nonempty
    exact ⟨U n, ⟨n, rfl⟩, not_not.mp hn.2⟩
  have hnot_univ : univ ∉ range U := by
    rintro ⟨n, hn⟩; exact (h𝒰 n).1.not_univ (hn ▸ hU_mem n)
  refine ⟨U, hU_mem, ⟨⟨⟨U 0, 0, rfl⟩, hcov_all, hnot_univ⟩, ?_⟩,
    ⟨⟨⟨U 0, 0, rfl⟩, hcov_all, hnot_univ⟩, hU_inf, fun z => ?_⟩⟩
  · rintro _ ⟨n, rfl⟩; exact (h𝒰 n).1.isOpen _ (hU_mem n)
  · have hsub : {V ∈ range U | z ∉ V} ⊆ U '' {n : ℕ | z ∉ U n} := by
      rintro _ ⟨⟨n, rfl⟩, hzn⟩; exact ⟨n, hzn, rfl⟩
    exact ((hU_ev z).image U).subset hsub

/-- Under CH (`𝔠 = ℵ₁`), `𝔭 = ℵ₁`, so every set `D ⊆ ℝ` of size `< 𝔭` is countable and its union
with any `γ`-set is again a `γ`-set (`TBE-OP-0576`). -/
theorem gammaSetUnionSmallSetBelowPIsGamma_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    GammaSetUnionSmallSetBelowPIsGamma := by
  intro X D hX hDlt
  have hp_le : pseudoIntersectionNumber ≤ ℵ₁ :=
    pseudoIntersectionNumber_le_continuum.trans hCH.le
  have hDcnt : D.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp
      (Cardinal.lt_aleph_one_iff.mp (lt_of_lt_of_le hDlt hp_le))
  exact isGammaSpace_union_countable hX hDcnt

/-! ### 4. Refutation of `add(𝒩) < add(S₁(𝒪, 𝒪))` under CH (TBE-OP-1768) -/

/-- The Lebesgue-null predicate matching `AddNullStrictlyLessThanAddRothberger`. -/
private def IsNullReal (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε

/-- A countable union of Lebesgue null subsets of `ℝ` is Lebesgue null. -/
private theorem isNullReal_iUnion_nat (N : ℕ → Set ℝ) (hN : ∀ i, IsNullReal (N i)) :
    IsNullReal (⋃ i : ℕ, N i) := by
  intro ε hε
  have hcov : ∀ i : ℕ, ∃ a b : ℕ → ℝ, (∀ m, a m ≤ b m) ∧ N i ⊆ ⋃ m, Ioo (a m) (b m) ∧
      ∀ k : ℕ, (Finset.range k).sum (fun m => b m - a m) < ε / (2 : ℝ) ^ (i + 2) :=
    fun i => hN i (ε / (2 : ℝ) ^ (i + 2)) (by positivity)
  choose a b hab hsub hsum using hcov
  let A : ℕ → ℝ := fun n => a n.unpair.1 n.unpair.2
  let B : ℕ → ℝ := fun n => b n.unpair.1 n.unpair.2
  refine ⟨A, B, fun n => hab n.unpair.1 n.unpair.2, ?_, fun k => ?_⟩
  · intro x hx
    obtain ⟨i, hxi⟩ := mem_iUnion.mp hx
    obtain ⟨m, hxm⟩ := mem_iUnion.mp (hsub i hxi)
    refine mem_iUnion.mpr ⟨Nat.pair i m, ?_⟩
    simpa [A, B, Nat.unpair_pair] using hxm
  · -- Embed `Finset.range k` into `Finset.range k ×ˢ Finset.range k` via `Nat.unpair`.
    have hnn : ∀ p : ℕ × ℕ, 0 ≤ b p.1 p.2 - a p.1 p.2 := fun p => sub_nonneg.mpr (hab p.1 p.2)
    have h1 : (Finset.range k).sum (fun n => B n - A n) ≤
        ((Finset.range k) ×ˢ (Finset.range k)).sum (fun p => b p.1 p.2 - a p.1 p.2) := by
      have hinj : ∀ n₁ ∈ Finset.range k, ∀ n₂ ∈ Finset.range k,
          n₁.unpair = n₂.unpair → n₁ = n₂ := fun n₁ _ n₂ _ h => by
        rw [← Nat.pair_unpair n₁, ← Nat.pair_unpair n₂, h]
      rw [← Finset.sum_image (f := fun p : ℕ × ℕ => b p.1 p.2 - a p.1 p.2) (g := Nat.unpair) hinj]
      refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun p _ _ => hnn p)
      intro p hp
      obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hp
      have hnk : n < k := Finset.mem_range.mp hn
      exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr ((Nat.unpair_left_le n).trans_lt hnk),
        Finset.mem_range.mpr ((Nat.unpair_right_le n).trans_lt hnk)⟩
    have h2 : ((Finset.range k) ×ˢ (Finset.range k)).sum (fun p => b p.1 p.2 - a p.1 p.2) ≤
        (Finset.range k).sum (fun i => ε / (2 : ℝ) ^ (i + 2)) := by
      rw [Finset.sum_product]
      exact Finset.sum_le_sum fun i _ => (hsum i k).le
    have h3 : (Finset.range k).sum (fun i => ε / (2 : ℝ) ^ (i + 2)) < ε := by
      have hgeom : ∀ m : ℕ, (Finset.range m).sum (fun i => ((1 / 2 : ℝ) ^ i)) =
          2 - 2 * (1 / 2 : ℝ) ^ m := fun m => by
        induction m with
        | zero => simp
        | succ m ih =>
          rw [Finset.sum_range_succ, ih, pow_succ]
          ring
      have hrew : (Finset.range k).sum (fun i => ε / (2 : ℝ) ^ (i + 2)) =
          (ε / 4) * (Finset.range k).sum (fun i => (1 / 2 : ℝ) ^ i) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [pow_add, one_div, inv_pow]
        ring
      rw [hrew, hgeom k]
      have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ k := by positivity
      nlinarith
    exact (h1.trans h2).trans_lt h3

/-- Under CH (`𝔠 = ℵ₁`), `add(S₁(𝒪, 𝒪)) ≤ 𝔠 = ℵ₁ ≤ add(𝒩)`, refuting `add(𝒩) < add(S₁(𝒪, 𝒪))`
(`TBE-OP-1768`). -/
theorem not_addNullStrictlyLessThanAddRothberger_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ AddNullStrictlyLessThanAddRothberger := by
  classical
  change ¬ sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, IsNullReal N) ∧ ¬ IsNullReal (⋃₀ ℱ) ∧ #ℱ = κ} <
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ X ∈ ℱ, IsRothbergerSpace X) ∧ ¬ IsRothbergerSpace ↥(⋃₀ ℱ) ∧ #ℱ = κ}
  rw [not_lt]
  -- Upper bound `addRoth ≤ ℵ₁` using our non-Menger (hence non-Rothberger) subset `Y ⊆ ℝ`.
  have hRoth_le : sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ X ∈ ℱ, IsRothbergerSpace X) ∧ ¬ IsRothbergerSpace ↥(⋃₀ ℱ) ∧ #ℱ = κ} ≤ ℵ₁ := by
    obtain ⟨Y, hYnotM⟩ := exists_set_real_not_menger
    have hYnotR : ¬ IsRothbergerSpace Y := fun hR => hYnotM (isMengerSpace_of_isRothbergerSpace hR)
    let ℱ : Set (Set ℝ) := (fun y : ℝ => ({y} : Set ℝ)) '' Y
    have hUeq : ⋃₀ ℱ = Y := by ext z; simp [ℱ]
    have hmem : #ℱ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ X ∈ ℱ, IsRothbergerSpace X) ∧ ¬ IsRothbergerSpace ↥(⋃₀ ℱ) ∧ #ℱ = κ} :=
      ⟨ℱ, by rintro _ ⟨y, -, rfl⟩; exact isRothbergerSpace_singleton y, hUeq.symm ▸ hYnotR, rfl⟩
    calc sInf _ ≤ #ℱ := csInf_le' hmem
      _ ≤ #Y := Cardinal.mk_image_le
      _ ≤ #ℝ := Cardinal.mk_set_le Y
      _ = Cardinal.continuum.{0} := Cardinal.mk_real
      _ = ℵ₁ := hCH
  -- Lower bound `ℵ₁ ≤ addNull`: countable union of null sets is null; `ℝ` is not null.
  have hNull_ge : ℵ₁ ≤ sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, IsNullReal N) ∧ ¬ IsNullReal (⋃₀ ℱ) ∧ #ℱ = κ} := by
    have hne : ({κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ N ∈ ℱ, IsNullReal N) ∧ ¬ IsNullReal (⋃₀ ℱ) ∧ #ℱ = κ}).Nonempty := by
      let ℱ : Set (Set ℝ) := (fun x : ℝ => ({x} : Set ℝ)) '' univ
      have hUeq : ⋃₀ ℱ = univ := by ext x; simp [ℱ]
      refine ⟨#ℱ, ℱ, ?_, ?_, rfl⟩
      · rintro _ ⟨x, -, rfl⟩ ε hε
        refine ⟨fun n => if n = 0 then x - ε / 4 else 0,
          fun n => if n = 0 then x + ε / 4 else 0,
          fun n => by dsimp only; split_ifs <;> linarith, ?_, ?_⟩
        · intro y hy
          have hyx : y = x := mem_singleton_iff.mp hy
          subst hyx
          exact mem_iUnion.mpr ⟨0, by
            simp only [↓reduceIte, mem_Ioo, sub_lt_self_iff, Nat.ofNat_pos,
              div_pos_iff_of_pos_right, lt_add_iff_pos_right, and_self]
            exact hε⟩
        · intro k
          cases k with
          | zero =>
            simp only [Finset.range_zero, Finset.sum_empty]
            exact hε
          | succ k' =>
            rw [Finset.sum_range_succ']
            have h0 : (Finset.range k').sum (fun m =>
                (if m + 1 = 0 then x + ε / 4 else 0) -
                (if m + 1 = 0 then x - ε / 4 else 0)) = 0 :=
              Finset.sum_eq_zero fun m _ => by simp
            rw [h0]
            simp only [zero_add, ↓reduceIte]
            linarith
      · rw [hUeq]
        intro hnull
        obtain ⟨a, b, hab, hcov, hsum⟩ := hnull 1 zero_lt_one
        have hcomp : IsCompact (Icc (0 : ℝ) 2) := isCompact_Icc
        obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun n => Ioo (a n) (b n))
          (fun _ => isOpen_Ioo) (fun x _ => hcov (mem_univ x))
        let M : ℕ := t.sup id + 1
        have hIcc_sub : Icc (0 : ℝ) 2 ⊆ ⋃ n ∈ Finset.range M, Ioo (a n) (b n) := by
          intro x hx
          obtain ⟨n, hnt, hxn⟩ := mem_iUnion₂.mp (ht hx)
          exact mem_iUnion₂.mpr
            ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hnt)), hxn⟩
        have hvol : MeasureTheory.volume (Icc (0 : ℝ) 2) ≤
            ∑ n ∈ Finset.range M, MeasureTheory.volume (Ioo (a n) (b n)) :=
          (MeasureTheory.measure_mono hIcc_sub).trans (MeasureTheory.measure_biUnion_finset_le _ _)
        rw [Real.volume_Icc] at hvol
        simp only [Real.volume_Ioo] at hvol
        have hsum_enn : (∑ n ∈ Finset.range M, ENNReal.ofReal (b n - a n)) =
            ENNReal.ofReal ((Finset.range M).sum fun n => b n - a n) :=
          (ENNReal.ofReal_sum_of_nonneg fun n _ => sub_nonneg.mpr (hab n)).symm
        rw [hsum_enn] at hvol
        have h2le : (2 : ℝ) ≤ (Finset.range M).sum (fun n => b n - a n) := by
          have h := (ENNReal.ofReal_le_ofReal_iff (Finset.sum_nonneg fun n _ =>
            sub_nonneg.mpr (hab n))).mp hvol
          linarith
        linarith [hsum M]
    refine le_csInf hne ?_
    rintro κ ⟨ℱ, hℱnull, hℱnot, rfl⟩
    by_contra hlt
    have hℱcnt : ℱ.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    rcases ℱ.eq_empty_or_nonempty with rfl | hℱne
    · apply hℱnot
      intro ε hε
      exact ⟨fun _ => 0, fun _ => 0, fun _ => le_rfl, by simp, fun k => by
        simp only [sub_self, Finset.sum_const_zero]
        exact hε⟩
    · have : Countable ℱ := hℱcnt.to_subtype
      have : Nonempty ℱ := hℱne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat ℱ
      have hUeq : ⋃₀ ℱ = ⋃ i : ℕ, (e i).val := by
        ext x
        simp only [mem_sUnion, mem_iUnion]
        constructor
        · rintro ⟨S, hSℱ, hxS⟩
          obtain ⟨i, hi⟩ := he ⟨S, hSℱ⟩
          exact ⟨i, (congrArg Subtype.val hi).symm ▸ hxS⟩
        · rintro ⟨i, hxi⟩
          exact ⟨(e i).val, (e i).property, hxi⟩
      rw [hUeq] at hℱnot
      exact hℱnot (isNullReal_iUnion_nat (fun i => (e i).val) fun i => hℱnull _ (e i).property)
  exact hRoth_le.trans hNull_ge

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave4Selection
