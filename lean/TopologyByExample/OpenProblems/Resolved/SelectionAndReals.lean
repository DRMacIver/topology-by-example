/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.Resolved.Helpers.GammaSets
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
public import TopologyByExample.OpenProblems.Resolved.SelectionAndRealsPart02
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.TinyBundle065

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SelectionAndReals`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryWave4Selection.lean
section _Consolidated_001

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
  strictMono_nat_of_lt_succ fun n => by simp only [bairePos]; omega

private theorem bairePos_ge (f : ℕ → ℕ) (n : ℕ) : n + 1 ≤ bairePos f n := by
  induction n with
  | zero => simp only [zero_add, bairePos, le_add_iff_nonneg_left, zero_le]
  | succ n ih => simp only [bairePos, add_le_add_iff_right]; omega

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
    | zero => simp only [add_zero, bairePos, add_le_add_iff_right, le_add_iff_nonneg_right, zero_le]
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
        simp only [bairePos, Order.lt_add_one_iff, Order.add_one_le_iff]; omega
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
        simp only [bairePos, Order.lt_add_one_iff, Order.add_one_le_iff]; omega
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
      simp only [g] at hagree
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
    ext S; simp only [iUnion_singleton_eq_range, mem_range, eq_comm]
  rwa [heq]

/-- Every singleton subset of `ℝ` is vacuously Rothberger (and hence Menger). -/
private theorem isRothbergerSpace_singleton (x : ℝ) : IsRothbergerSpace ({x} : Set ℝ) := by
  intro 𝒰 h𝒰
  obtain ⟨U, hUmem, hxU⟩ := (h𝒰 0).covers ⟨x, rfl⟩
  have hUuniv : U = univ := by
    ext ⟨y, hy⟩
    have hyx : y = x := mem_singleton_iff.mp hy
    subst hyx
    simpa only [mem_univ, iff_true] using hxU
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
      · refine ⟨m₀, U₀, by simp only [↓reduceIte, mem_singleton_iff], hcov x⟩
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
      simpa only [ge_iff_le, hpair] using (h𝒢fin n.unpair.1 n.unpair.2).2
  · rintro ⟨z, hz⟩
    obtain ⟨k, hzk⟩ := mem_iUnion.mp hz
    obtain ⟨m, U, hUm, hzU⟩ := h𝒢cov k ⟨z, hzk⟩
    refine ⟨U, mem_iUnion.mpr ⟨Nat.pair k m, Or.inr ?_⟩, hzU⟩
    simpa only [Nat.unpair_pair] using hUm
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
        have : A' \ U = ∅ := by ext x; simp only [Set.mem_sdiff, mem_inter_iff,
            mem_empty_iff_false, iff_false, not_and, Decidable.not_not, and_imp, imp_self,
            implies_true, A']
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
            simpa only [image_univ, ge_iff_le, Cardinal.mk_univ, 𝒞] using this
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
    · have : (univ : Set ℕ) ∈ ⋂₀ (∅ : Set (Set (Set ℕ))) := by simp only [sInter_empty, mem_univ]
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
      ext z; simp only [sUnion_image, biUnion_of_singleton, ℱ]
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
      have hUuniv : U = univ := by ext ⟨x, hx⟩; simp only [sUnion_empty, mem_empty_iff_false] at hx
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
      exact ⟨W, hW, hsub (by simp only [Finset.coe_singleton, mem_singleton_iff])⟩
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
    exact ⟨V, hV, hsub (by simp only [Finset.coe_singleton, mem_singleton_iff])⟩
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
        simpa only [heq, Set.mem_sdiff] using (hlift (Nat.count (· ∈ I) n)).choose_spec.1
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
        | zero => simp only [Finset.range_zero, one_div, inv_pow, Finset.sum_empty, pow_zero,
            mul_one, sub_self]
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
    have hUeq : ⋃₀ ℱ = Y := by ext z; simp only [sUnion_image, biUnion_of_singleton, ℱ]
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
      have hUeq : ⋃₀ ℱ = univ := by ext x; simp only [image_univ, sUnion_range, mem_iUnion,
          mem_singleton_iff, exists_eq', mem_univ, ℱ]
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
              Finset.sum_eq_zero fun m _ => by simp only [Nat.add_eq_zero_iff, one_ne_zero,
                  and_false, ↓reduceIte, sub_self]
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

end
end _Consolidated_001

-- Source: AgySetTheoryWave5DGamma.lean
section _Consolidated_002

/-!
# Wave 5D: Galvin–Miller CH `γ`-Set and `add(S₁(Γ, Γ)) = 𝔟`

This module formalizes two A-tier and one B-tier consistency resolutions under CH (`𝔠 = ℵ₁`):

1. `TBE-OP-0396` (`S1GammaGammaSetOfRealsOfCardB`, A, CH `consistent`): under CH, the
   Galvin–Miller `γ`-set `X ⊆ ℝ` has cardinality `ℵ₁ = 𝔟` and satisfies `S₁(Γ, Γ)`.
2. `TBE-OP-0397` (`SfinOmegaOmegaSetOfRealsOfCardD`, A, CH `consistent`): the same
   Galvin–Miller `γ`-set `X ⊆ ℝ` has cardinality `ℵ₁ = 𝔡` and satisfies `S_fin(Ω, Ω)`.
3. `TBE-OP-1002` (`AddS1GammaGammaEqualsB`, B, CH `consistent`): we prove in ZFC (Scheepers's
   `α₂ ⇒ α₁` diagonalization) that `S₁(Γ, Γ)` is closed under countable unions (giving
   `ℵ₁ ≤ add(S₁(Γ, Γ))`), while the embedded Cantor set `2^ℕ ⊆ ℝ` witnesses that `ℝ` fails
   `S₁(Γ, Γ)` (giving `add(S₁(Γ, Γ)) ≤ 𝔠 = ℵ₁ = 𝔟` under CH).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5DGamma

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.SelectionPrinciples
open TopologyByExample.CardinalCharacteristics

private abbrev W1 : Type := TopologyByExample.OmegaOne

/-! ### 1. Middle-thirds Cantor embedding `Cantor → ℝ` and Baire embedding `(ℕ → ℕ) → ℝ` -/

/-- Middle-thirds Cantor embedding `(ℕ → Bool) → ℝ`. -/
private def cantorToReal (x : ℕ → Bool) : ℝ :=
  ∑' n : ℕ, if x n then (2 : ℝ) / 3 ^ (n + 1) else 0

private theorem summable_two_div_three_pow :
    Summable (fun n : ℕ => (2 : ℝ) / 3 ^ (n + 1)) := by
  have hgeom : Summable (fun n : ℕ => ((1 / 3 : ℝ) ^ n)) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hmul := hgeom.mul_left (2 / 3 : ℝ)
  refine hmul.congr fun n => ?_
  rw [pow_succ, one_div, inv_pow]
  ring

private theorem tsum_two_div_three_pow_shift (m : ℕ) :
    (∑' k : ℕ, (2 : ℝ) / 3 ^ (m + 1 + k + 1)) = (1 : ℝ) / 3 ^ (m + 1) := by
  have hgeom : (∑' k : ℕ, (1 / 3 : ℝ) ^ k) = (1 - (1 / 3 : ℝ))⁻¹ :=
    tsum_geometric_of_lt_one (by norm_num) (by norm_num)
  have hrew : (fun k : ℕ => (2 : ℝ) / 3 ^ (m + 1 + k + 1)) =
      fun k : ℕ => ((2 : ℝ) / 3 ^ (m + 2)) * (1 / 3 : ℝ) ^ k := by
    ext k
    have hpow : (3 : ℝ) ^ (m + 1 + k + 1) = (3 : ℝ) ^ (m + 2) * (3 : ℝ) ^ k := by
      rw [← pow_add]; congr 1; omega
    rw [hpow, one_div, inv_pow]
    ring
  rw [hrew, tsum_mul_left, hgeom, pow_succ]
  have hne : (3 : ℝ) ^ (m + 1) ≠ 0 := by positivity
  field_simp [hne]
  norm_num

private theorem continuous_cantorToReal : Continuous cantorToReal := by
  refine continuous_tsum (f := fun n (x : ℕ → Bool) => if x n then (2 : ℝ) / 3 ^ (n + 1) else 0)
    (fun n => ?_) summable_two_div_three_pow (fun n x => ?_)
  · exact (continuous_of_discreteTopology
      (f := fun b : Bool => if b then (2 : ℝ) / 3 ^ (n + 1) else 0)).comp (continuous_apply n)
  · split_ifs
    · rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    · rw [norm_zero]; positivity

private theorem cantorToReal_lt_of_first_diff {x y : ℕ → Bool} {m : ℕ}
    (hm_lt : ∀ k < m, x k = y k) (hxm : x m = false) (hym : y m = true) :
    cantorToReal x < cantorToReal y := by
  have hsum_x : Summable (fun n : ℕ => if x n then (2 : ℝ) / 3 ^ (n + 1) else 0) :=
    Summable.of_nonneg_of_le (fun _ => by split_ifs <;> positivity)
      (fun _ => by split_ifs <;> [exact le_rfl; positivity]) summable_two_div_three_pow
  have hsum_y : Summable (fun n : ℕ => if y n then (2 : ℝ) / 3 ^ (n + 1) else 0) :=
    Summable.of_nonneg_of_le (fun _ => by split_ifs <;> positivity)
      (fun _ => by split_ifs <;> [exact le_rfl; positivity]) summable_two_div_three_pow
  have hx_split := (hsum_x.sum_add_tsum_nat_add (m + 1)).symm
  have hy_split := (hsum_y.sum_add_tsum_nat_add (m + 1)).symm
  have hpref_eq : (Finset.range m).sum (fun n => if x n then (2 : ℝ) / 3 ^ (n + 1) else 0) =
      (Finset.range m).sum (fun n => if y n then (2 : ℝ) / 3 ^ (n + 1) else 0) :=
    Finset.sum_congr rfl fun k hk => by rw [hm_lt k (Finset.mem_range.mp hk)]
  have hy_ge : (Finset.range m).sum (fun n => if y n then (2 : ℝ) / 3 ^ (n + 1) else 0) +
      (2 : ℝ) / 3 ^ (m + 1) ≤ cantorToReal y := by
    change _ ≤ ∑' n, if y n then (2 : ℝ) / 3 ^ (n + 1) else 0
    rw [hy_split, Finset.sum_range_succ, hym, ite_eq_left rfl]
    have htail_nn : 0 ≤ ∑' k, if y (k + (m + 1)) then (2 : ℝ) / 3 ^ (k + (m + 1) + 1) else 0 :=
      tsum_nonneg fun _ => by split_ifs <;> positivity
    linarith
  have hx_le : cantorToReal x ≤
      (Finset.range m).sum (fun n => if x n then (2 : ℝ) / 3 ^ (n + 1) else 0) +
      (1 : ℝ) / 3 ^ (m + 1) := by
    change (∑' n, if x n then (2 : ℝ) / 3 ^ (n + 1) else 0) ≤ _
    rw [hx_split, Finset.sum_range_succ, hxm, ite_eq_right Bool.false_ne_true, add_zero]
    have htail_le : (∑' k, if x (k + (m + 1)) then (2 : ℝ) / 3 ^ (k + (m + 1) + 1) else 0) ≤
        ∑' k, (2 : ℝ) / 3 ^ (m + 1 + k + 1) := by
      refine Summable.tsum_le_tsum (fun k => ?_)
        ((summable_nat_add_iff (m + 1)).mpr hsum_x)
        (((summable_nat_add_iff (m + 1)).mpr summable_two_div_three_pow).congr fun k => by
          have heq : k + (m + 1) + 1 = m + 1 + k + 1 := by omega
          rw [heq])
      split_ifs
      · apply le_of_eq
        have heq : k + (m + 1) + 1 = m + 1 + k + 1 := by omega
        rw [heq]
      · positivity
    rw [tsum_two_div_three_pow_shift m] at htail_le
    linarith
  have hpos : (0 : ℝ) < (1 : ℝ) / 3 ^ (m + 1) := by positivity
  have h2 : (2 : ℝ) / 3 ^ (m + 1) = (1 : ℝ) / 3 ^ (m + 1) + (1 : ℝ) / 3 ^ (m + 1) := by ring
  linarith

private theorem injective_cantorToReal : Injective cantorToReal := by
  classical
  intro x y hxy
  by_contra hne
  have hdiff : ∃ k, x k ≠ y k := by
    by_contra hall; push Not at hall; exact hne (funext hall)
  let m := Nat.find hdiff
  have hm_ne : x m ≠ y m := Nat.find_spec hdiff
  have hm_lt : ∀ k < m, x k = y k := fun k hk => by
    by_contra h; exact Nat.find_min hdiff hk h
  cases hx : x m <;> cases hy : y m
  · exact hm_ne (hx.trans hy.symm)
  · exact ne_of_lt (cantorToReal_lt_of_first_diff hm_lt hx hy) hxy
  · exact ne_of_gt (cantorToReal_lt_of_first_diff (fun k hk => (hm_lt k hk).symm) hy hx) hxy
  · exact hm_ne (hx.trans hy.symm)

private theorem isEmbedding_cantorToReal : IsEmbedding cantorToReal :=
  (continuous_cantorToReal.isClosedEmbedding injective_cantorToReal).isEmbedding

/-! ### 2. Galvin–Miller CH `γ`-set in `ℕ → Bool` and transport to `ℝ` -/

/-- Indicator function `ℕ → Bool` of a subset `A : Set ℕ`. -/
private def indNat (A : Set ℕ) : ℕ → Bool :=
  letI := Classical.decPred (· ∈ A)
  fun n => decide (n ∈ A)

private theorem indNat_injective : Injective indNat := by
  intro A B h
  ext n
  have hn := congrFun h n
  simpa only [indNat, decide_eq_decide] using hn

/-- The countable dense subset of finite-support sequences in `ℕ → Bool`. -/
private def FinSub : Set (ℕ → Bool) := {x : ℕ → Bool | {n : ℕ | x n = true}.Finite}

/-- Given a `⊆*`-decreasing family of infinite sets indexed by `{β : W1 // β < α}`, construct an
infinite pseudo-intersection `P` such that `(T β \ P).Infinite` for all `β < α`. -/
private theorem exists_strict_pseudoIntersection_W1 (α : W1) (T : {β : W1 // β < α} → Set ℕ)
    (hinf : ∀ β, (T β).Infinite)
    (hdec : ∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ \ T β).Finite) :
    ∃ P : Set ℕ, P.Infinite ∧ (∀ β, (P \ T β).Finite) ∧ ∀ β, (T β \ P).Infinite := by
  classical
  have hbase : ∃ Q : Set ℕ, Q.Infinite ∧ ∀ β, (Q \ T β).Finite := by
    by_cases hne : Nonempty {β : W1 // β < α}
    · have hcnt : Countable {β : W1 // β < α} :=
        ((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat {β : W1 // β < α}
      have hfin_inter : ∀ n : ℕ, (⋂ k ≤ n, T (e k)).Infinite := by
        intro n
        let S : Finset W1 := (Finset.range (n + 1)).image fun k => (e k).val
        have hSne : S.Nonempty :=
          ⟨(e 0).val, Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (by omega), rfl⟩⟩
        obtain ⟨k₀, hk₀, hmax⟩ := Finset.mem_image.mp (Finset.max'_mem S hSne)
        have hbad : (⋃ k ≤ n, (T (e k₀) \ T (e k))).Finite := by
          refine (finite_le_nat n).biUnion fun k hkn => ?_
          have hle : (e k).val ≤ (e k₀).val := by
            rw [hmax]
            exact Finset.le_max' S _
              (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), rfl⟩)
          rcases lt_or_eq_of_le hle with hlt | heq
          · exact hdec (e k) (e k₀) hlt
          · have : e k = e k₀ := Subtype.ext heq
            rw [this, sdiff_self]; exact finite_empty
        refine ((hinf (e k₀)).sdiff hbad).mono ?_
        intro m ⟨hm0, hmnot⟩
        refine mem_iInter₂.mpr fun k hkn => ?_
        by_contra hmk
        exact hmnot (mem_iUnion₂.mpr ⟨k, hkn, hm0, hmk⟩)
      let x : ℕ → ℕ :=
        Nat.rec ((hfin_inter 0).nonempty.choose) fun n prev =>
          ((hfin_inter (n + 1)).sdiff (finite_le_nat prev)).nonempty.choose
      have hx_mem : ∀ n, x n ∈ ⋂ k ≤ n, T (e k) := by
        intro n
        cases n with
        | zero => exact (hfin_inter 0).nonempty.choose_spec
        | succ n => exact ((hfin_inter (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.1
      have hx_mono : StrictMono x := strictMono_nat_of_lt_succ fun n => by
        have hnot : x (n + 1) ∉ {m : ℕ | m ≤ x n} :=
          ((hfin_inter (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.2
        exact Nat.lt_of_not_le hnot
      refine ⟨range x, infinite_range_of_injective hx_mono.injective, fun β => ?_⟩
      obtain ⟨k, rfl⟩ := he β
      refine ((finite_lt_nat k).image x).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hnot⟩
      refine ⟨n, ?_, rfl⟩
      by_contra hge
      exact hnot (mem_iInter₂.mp (hx_mem n) k (Nat.le_of_not_lt hge))
    · exact ⟨univ, infinite_univ, fun β => (hne ⟨β⟩).elim⟩
  obtain ⟨Q, hQinf, hQsub⟩ := hbase
  -- Take even-indexed elements of `Q` so odd-indexed ones witness `(T β \ P).Infinite`.
  let P : Set ℕ := range fun k => Nat.nth (· ∈ Q) (2 * k)
  let Qodd : Set ℕ := range fun k => Nat.nth (· ∈ Q) (2 * k + 1)
  have hnth_inj : Injective (Nat.nth (· ∈ Q)) := (Nat.nth_strictMono hQinf).injective
  have hPQ : P ⊆ Q := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hQinf _
  have hQoddQ : Qodd ⊆ Q := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hQinf _
  have hdisj : Disjoint P Qodd := disjoint_left.mpr (by
    rintro _ ⟨k, rfl⟩ ⟨r, hEq⟩
    have := hnth_inj hEq
    omega)
  refine ⟨P, infinite_range_of_injective (fun a b h => by have := hnth_inj h; omega),
    fun β => (hQsub β).subset (sdiff_subset_sdiff hPQ Subset.rfl), fun β => ?_⟩
  have hQodd_inf : Qodd.Infinite :=
    infinite_range_of_injective fun a b h => by have := hnth_inj h; omega
  have hQodd_diff : (Qodd \ T β).Finite := (hQsub β).subset (sdiff_subset_sdiff hQoddQ Subset.rfl)
  refine (hQodd_inf.sdiff hQodd_diff).mono ?_
  intro n ⟨hnodd, hnnot⟩
  refine ⟨?_, fun hnP => disjoint_left.mp hdisj hnP hnodd⟩
  by_contra hnt
  exact hnnot ⟨hnodd, hnt⟩

/-- For any open set `U ⊆ ℕ → Bool` containing every sequence supported on `[0, t]`, there exists
`m > t` such that every `y : ℕ → Bool` vanishing on `(t, m)` belongs to `U`. -/
private theorem exists_gap_mem_open {U : Set (ℕ → Bool)} (hU : IsOpen U) (t : ℕ)
    (hcov : ∀ x : ℕ → Bool, (∀ k > t, x k = false) → x ∈ U) :
    ∃ m : ℕ, t < m ∧ ∀ y : ℕ → Bool, (∀ k, t < k → k < m → y k = false) → y ∈ U := by
  classical
  let FinS : Type := Fin (t + 1) → Bool
  let ext (s : FinS) : ℕ → Bool := fun k => if h : k < t + 1 then s ⟨k, h⟩ else false
  have hpick : ∀ s : FinS, ∃ L : ℕ, ∀ y : ℕ → Bool, (∀ k < L, y k = ext s k) → y ∈ U := by
    intro s
    have hmem : ext s ∈ U := hcov (ext s) fun k hk => by
      dsimp only [ext]; rw [dite_eq_right (by omega)]
    rw [isOpen_pi_iff] at hU
    obtain ⟨F, u, hu, hFU⟩ := hU (ext s) hmem
    let L : ℕ := if h : F.Nonempty then F.max' h + 1 else 0
    refine ⟨L, fun y hy => hFU fun i hiF => ?_⟩
    have hiL : i < L := by
      have hne : F.Nonempty := ⟨i, hiF⟩
      dsimp only [L]; rw [dite_eq_left hne]
      exact Nat.lt_succ_of_le (Finset.le_max' F i hiF)
    rw [hy i hiL]
    exact (hu i hiF).2
  choose L hL using hpick
  let m : ℕ := max (t + 1) (Finset.univ.sup L)
  refine ⟨m, by omega, fun y hy => ?_⟩
  let s : FinS := fun i => y i.val
  refine hL s y fun k hk => ?_
  have hkm : k < m := hk.trans_le ((Finset.le_sup (Finset.mem_univ s)).trans (le_max_right _ _))
  by_cases hkt : k < t + 1
  · dsimp only [ext, s]; rw [dite_eq_left hkt]
  · dsimp only [ext]; rw [dite_eq_right hkt]
    exact hy k (by omega) hkm

/-- Stage step for the Galvin–Miller CH `γ`-set: given a countable set `prev ⊆ ℕ → Bool`, an
infinite `P ⊆ ℕ`, and a sequence `S : ℕ → ℕ → {U : Set (ℕ → Bool) // IsOpen U}` satisfying the
finite-set-avoidance property on `FinSub ∪ prev`, construct an infinite `T ⊆ P` and pairwise
distinct choices `j : ℕ → ℕ` such that every `x ∈ prev` and every `indNat A` with `A ⊆* T` lies
in `(S n (j n)).val` for all but finitely many `n`. -/
private theorem galvinMiller_stage_step
    (prev : Set (ℕ → Bool)) (hcnt : prev.Countable)
    (P : Set ℕ) (hP : P.Infinite)
    (S : ℕ → ℕ → {U : Set (ℕ → Bool) // IsOpen U})
    (hgood : ∀ n : ℕ, ∀ F : Finset (ℕ → Bool), (↑F : Set (ℕ → Bool)) ⊆ FinSub ∪ prev →
      ∀ used : Finset (Set (ℕ → Bool)), ∃ j : ℕ, (S n j).val ∉ used ∧ (↑F : Set _) ⊆ (S n j).val) :
    ∃ T ⊆ P, T.Infinite ∧ ∃ j : ℕ → ℕ,
      Injective (fun n => (S n (j n)).val) ∧
      (∀ x ∈ prev, ∃ N : ℕ, ∀ n ≥ N, x ∈ (S n (j n)).val) ∧
      (∀ A : Set ℕ, (A \ T).Finite → ∃ N : ℕ, ∀ n ≥ N, indNat A ∈ (S n (j n)).val) := by
  classical
  -- Enumerate `prev` (or constant `indNat ∅ ∈ FinSub` if empty).
  have henum : ∃ e : ℕ → (ℕ → Bool), (∀ k, e k ∈ FinSub ∪ prev) ∧ ∀ x ∈ prev, ∃ k, e k = x := by
    rcases prev.eq_empty_or_nonempty with rfl | hne
    · refine ⟨fun _ => fun _ => false, fun _ => Or.inl (by simp [FinSub]), fun _ h => h.elim⟩
    · have : Countable prev := hcnt.to_subtype
      have : Nonempty prev := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat prev
      exact ⟨fun k => (e k).val, fun k => Or.inr (e k).property, fun x hx => by
        obtain ⟨k, hk⟩ := he ⟨x, hx⟩; exact ⟨k, congrArg Subtype.val hk⟩⟩
  obtain ⟨e, he_mem, he_surj⟩ := henum
  -- Finite set of all sequences vanishing above `t`.
  let finUpTo (t : ℕ) : Finset (ℕ → Bool) :=
    (Finset.univ : Finset (Fin (t + 1) → Bool)).image fun s k =>
      if h : k < t + 1 then s ⟨k, h⟩ else false
  have hfinUpTo_sub : ∀ t, (↑(finUpTo t) : Set (ℕ → Bool)) ⊆ FinSub := by
    intro t x hx
    obtain ⟨s, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hx)
    refine (finite_lt_nat (t + 1)).subset fun k hk => ?_
    by_contra hge
    have hge' : ¬ k < t + 1 := hge
    change (if h : k < t + 1 then s ⟨k, h⟩ else false) = true at hk
    rw [dite_eq_right hge'] at hk
    exact Bool.false_ne_true hk
  -- Single-step chooser: given `(n, t, used)`, pick `j`, `m > t`, and next `t' ∈ P` with `t' ≥ m`.
  have hnext : ∀ (n t : ℕ) (used : Finset (Set (ℕ → Bool))),
      ∃ (j m t' : ℕ),
        (S n j).val ∉ used ∧
        (∀ k ≤ n, e k ∈ (S n j).val) ∧
        t < m ∧
        (∀ y : ℕ → Bool, (∀ k, t < k → k < m → y k = false) → y ∈ (S n j).val) ∧
        t' ∈ P ∧ m ≤ t' := by
    intro n t used
    let F : Finset (ℕ → Bool) := finUpTo t ∪ (Finset.range (n + 1)).image e
    have hFsub : (↑F : Set (ℕ → Bool)) ⊆ FinSub ∪ prev := by
      intro x hx
      rcases Finset.mem_union.mp (Finset.mem_coe.mp hx) with hx1 | hx2
      · exact Or.inl (hfinUpTo_sub t hx1)
      · obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hx2
        exact he_mem k
    obtain ⟨j, hjnot, hjF⟩ := hgood n F hFsub used
    have hcov : ∀ x : ℕ → Bool, (∀ k > t, x k = false) → x ∈ (S n j).val := by
      intro x hx
      refine hjF (Finset.mem_coe.mpr (Finset.mem_union_left _ (Finset.mem_image.mpr ?_)))
      refine ⟨fun i => x i.val, Finset.mem_univ _, ?_⟩
      ext k
      by_cases hk : k < t + 1
      · simp only [hk, ↓reduceDIte]
      · simp only [hk, ↓reduceDIte, hx k (by omega)]
    obtain ⟨m, htm, hm_gap⟩ := exists_gap_mem_open (S n j).property t hcov
    obtain ⟨t', ht'P, ht'ge⟩ := (hP.sdiff (finite_lt_nat m)).nonempty
    refine ⟨j, m, t', hjnot, fun k hkn => hjF (Finset.mem_coe.mpr (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), rfl⟩))),
      htm, hm_gap, ht'P, Nat.le_of_not_lt ht'ge⟩
  -- Build state `(t_n, used_n)` by recursion on `n`.
  let state : ℕ → ℕ × Finset (Set (ℕ → Bool)) :=
    Nat.rec (hP.nonempty.choose, ∅) fun n st =>
      let h := hnext n st.1 st.2
      let j := h.choose
      let t' := h.choose_spec.choose_spec.choose
      (t', insert (S n j).val st.2)
  have hst0 : state 0 = (hP.nonempty.choose, ∅) := rfl
  have hstS : ∀ n, state (n + 1) =
      let h := hnext n (state n).1 (state n).2
      (h.choose_spec.choose_spec.choose, insert (S n h.choose).val (state n).2) := fun _ => rfl
  let t : ℕ → ℕ := fun n => (state n).1
  let j : ℕ → ℕ := fun n => (hnext n (state n).1 (state n).2).choose
  let m : ℕ → ℕ := fun n => (hnext n (state n).1 (state n).2).choose_spec.choose
  have hspec : ∀ n, (S n (j n)).val ∉ (state n).2 ∧
      (∀ k ≤ n, e k ∈ (S n (j n)).val) ∧
      t n < m n ∧
      (∀ y : ℕ → Bool, (∀ k, t n < k → k < m n → y k = false) → y ∈ (S n (j n)).val) ∧
      t (n + 1) ∈ P ∧ m n ≤ t (n + 1) := fun n =>
    (hnext n (state n).1 (state n).2).choose_spec.choose_spec.choose_spec
  have htP : ∀ n, t n ∈ P := by
    intro n
    cases n with
    | zero => exact hP.nonempty.choose_spec
    | succ n => exact (hspec n).2.2.2.2.1
  have ht_mono : StrictMono t := strictMono_nat_of_lt_succ fun n =>
    (hspec n).2.2.1.trans_le (hspec n).2.2.2.2.2
  have hused_mem : ∀ {a b : ℕ}, a < b → (S a (j a)).val ∈ (state b).2 := by
    intro a b hab
    induction b with
    | zero => omega
    | succ b ih =>
      rw [hstS]
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ hab) with hlt | rfl
      · exact Finset.mem_insert_of_mem (ih hlt)
      · exact Finset.mem_insert_self _ _
  have hj_inj : Injective (fun n => (S n (j n)).val) := by
    intro a b hab
    dsimp only at hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact (hspec b).1 (by rw [← hab]; exact hused_mem hlt)
    · exact (hspec a).1 (by rw [hab]; exact hused_mem hgt)
  refine ⟨range t, by rintro _ ⟨n, rfl⟩; exact htP n,
    infinite_range_of_injective ht_mono.injective, j, hj_inj, fun x hx => ?_, fun A hAfin => ?_⟩
  · obtain ⟨k, rfl⟩ := he_surj x hx
    exact ⟨k, fun n hkn => (hspec n).2.1 k hkn⟩
  · obtain ⟨K, hK⟩ := hAfin.bddAbove
    refine ⟨K + 1, fun n hn => (hspec n).2.2.2.1 (indNat A) fun k hk1 hk2 => ?_⟩
    have hknA : k ∉ A := by
      intro hkA
      by_cases hkT : k ∈ range t
      · obtain ⟨r, rfl⟩ := hkT
        have hnr : n < r := ht_mono.lt_iff_lt.mp hk1
        have h1 : t (n + 1) ≤ t r := ht_mono.monotone (Nat.succ_le_of_lt hnr)
        have h2 : m n ≤ t (n + 1) := (hspec n).2.2.2.2.2
        omega
      · have hle : k ≤ K := hK ⟨hkA, hkT⟩
        have htn : n ≤ t n := ht_mono.id_le n
        omega
    simp only [indNat, hknA, decide_false]

/-- Every open `ω`-cover of a second-countable space contains a countable open `ω`-subcover. -/
private theorem exists_countable_sub_omegaCover {X : Type} [TopologicalSpace X]
    [SecondCountableTopology X] {𝒰 : Set (Set X)} (h𝒰 : 𝒰 ∈ omegaCovers X) :
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ 𝒱 ∈ omegaCovers X := by
  classical
  have hstep : ∀ k : ℕ, ∃ 𝒱 : Set (Set X), 𝒱 ⊆ 𝒰 ∧ 𝒱.Countable ∧
      ∀ f : Fin k → X, ∃ U ∈ 𝒱, ∀ i : Fin k, f i ∈ U := by
    intro k
    let W : 𝒰 → Set (Fin k → X) := fun U => {f | ∀ i : Fin k, f i ∈ U.val}
    have hWopen : ∀ U : 𝒰, IsOpen (W U) := fun U => by
      have heq : W U = ⋂ i : Fin k, (fun f : Fin k → X => f i) ⁻¹' U.val := by ext f; simp only [
          mem_ofPred_eq, mem_iInter, mem_preimage, W]
      rw [heq]
      exact isOpen_iInter_of_finite fun i =>
        (h𝒰.1.isOpen U.val U.property).preimage (continuous_apply i)
    obtain ⟨S, hScnt, hSeq⟩ := isOpen_iUnion_countable W hWopen
    refine ⟨Subtype.val '' S, by rintro _ ⟨U, -, rfl⟩; exact U.property, hScnt.image _, fun f => ?_⟩
    obtain ⟨U, hU𝒰, hF⟩ := h𝒰.2.finite_subset (Finset.univ.image f)
    have hfU : f ∈ ⋃ U : 𝒰, W U :=
      mem_iUnion.mpr ⟨⟨U, hU𝒰⟩, fun i => hF (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩)⟩
    rw [← hSeq] at hfU
    obtain ⟨U', hU'S, hfU'⟩ := mem_iUnion₂.mp hfU
    exact ⟨U'.val, ⟨U', hU'S, rfl⟩, hfU'⟩
  choose 𝒱 h𝒱sub h𝒱cnt h𝒱cov using hstep
  obtain ⟨U₀, hU₀⟩ := h𝒰.1.nonempty
  let 𝒱all : Set (Set X) := insert U₀ (⋃ k : ℕ, 𝒱 k)
  have hsub : 𝒱all ⊆ 𝒰 := by
    rintro U (rfl | hU)
    · exact hU₀
    · obtain ⟨k, hUk⟩ := mem_iUnion.mp hU; exact h𝒱sub k hUk
  refine ⟨𝒱all, hsub, (countable_iUnion h𝒱cnt).insert U₀, ?_, ?_⟩
  · refine ⟨⟨⟨U₀, mem_insert U₀ _⟩, fun x => ?_, fun h => h𝒰.1.not_univ (hsub h)⟩,
      fun U hU => h𝒰.1.isOpen U (hsub hU)⟩
    obtain ⟨U, hU1, hxU⟩ := h𝒱cov 1 (fun _ => x)
    exact ⟨U, mem_insert_of_mem _ (mem_iUnion.mpr ⟨1, hU1⟩), hxU ⟨0, by omega⟩⟩
  · refine ⟨⟨⟨U₀, mem_insert U₀ _⟩, fun x => ?_, fun h => h𝒰.1.not_univ (hsub h)⟩, fun F => ?_⟩
    · obtain ⟨U, hU1, hxU⟩ := h𝒱cov 1 (fun _ => x)
      exact ⟨U, mem_insert_of_mem _ (mem_iUnion.mpr ⟨1, hU1⟩), hxU ⟨0, by omega⟩⟩
    · let e := F.equivFin
      obtain ⟨U, hUk, hUcov⟩ := h𝒱cov F.card (fun i => (e.symm i).val)
      refine ⟨U, mem_insert_of_mem _ (mem_iUnion.mpr ⟨F.card, hUk⟩), fun x hx => ?_⟩
      simpa only [Equiv.symm_apply_apply] using hUcov (e ⟨x, hx⟩)

/-- Under CH (`𝔠 = ℵ₁`), sequences of sequences of open sets in `ℕ → Bool` have cardinality
at most `#W1 = ℵ₁`. -/
private theorem openSeq_card_le_omegaOne (hCH : Cardinal.continuum.{0} = ℵ₁) :
    #(ℕ → ℕ → {U : Set (ℕ → Bool) // IsOpen U}) ≤ #W1 := by
  classical
  obtain ⟨ℬ, hℬcnt, -, hℬbasis⟩ := exists_countable_basis (ℕ → Bool)
  have hopen_le : #{U : Set (ℕ → Bool) // IsOpen U} ≤ 𝔠 := by
    let φ : {U : Set (ℕ → Bool) // IsOpen U} → Set ℬ := fun U => {B : ℬ | B.val ⊆ U.val}
    have hφ_inj : Injective φ := by
      intro U V hUV
      apply Subtype.ext
      ext x
      constructor
      · intro hx
        obtain ⟨B, hBℬ, hxB, hBU⟩ := hℬbasis.exists_subset_of_mem_open hx U.property
        have hmem : (⟨B, hBℬ⟩ : ℬ) ∈ φ U := hBU
        rw [hUV] at hmem
        exact hmem hxB
      · intro hx
        obtain ⟨B, hBℬ, hxB, hBV⟩ := hℬbasis.exists_subset_of_mem_open hx V.property
        have hmem : (⟨B, hBℬ⟩ : ℬ) ∈ φ V := hBV
        rw [← hUV] at hmem
        exact hmem hxB
    have hℬle : #ℬ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hℬcnt
    calc #{U : Set (ℕ → Bool) // IsOpen U} ≤ #(Set ℬ) := Cardinal.mk_le_of_injective hφ_inj
      _ = 2 ^ #ℬ := Cardinal.mk_set
      _ ≤ 2 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_left (by norm_num) hℬle
      _ = 𝔠 := Cardinal.two_power_aleph0
  have h1 : #(ℕ → {U : Set (ℕ → Bool) // IsOpen U}) ≤ 𝔠 := by
    simp only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id]
    calc #{U : Set (ℕ → Bool) // IsOpen U} ^ (ℵ₀ : Cardinal.{0})
        ≤ 𝔠 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_right hopen_le
      _ = (2 ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.two_power_aleph0]
      _ = 2 ^ ((ℵ₀ : Cardinal.{0}) * ℵ₀) := Cardinal.power_mul.symm
      _ = 𝔠 := by rw [Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0]
  have h1' : #{U : Set (ℕ → Bool) // IsOpen U} ^ (ℵ₀ : Cardinal.{0}) ≤ 𝔠 := by
    simpa only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id] using h1
  simp only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id]
  calc (#{U : Set (ℕ → Bool) // IsOpen U} ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0})
      ≤ 𝔠 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_right h1'
    _ = (2 ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ ((ℵ₀ : Cardinal.{0}) * ℵ₀) := Cardinal.power_mul.symm
    _ = 𝔠 := by rw [Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0]
    _ = #W1 := by rw [hCH, TopologyByExample.OrdinalCardinalities.omegaOne]

/-- Under CH (`𝔠 = ℵ₁`), there exists a `γ`-set `X ⊆ ℕ → Bool` of cardinality `ℵ₁`
(Galvin–Miller 1984). -/
private theorem exists_gammaSet_cantor_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ X : Set (ℕ → Bool), #X = ℵ₁ ∧ IsGammaSpace X := by
  classical
  let OpenSeq : Type := ℕ → ℕ → {U : Set (ℕ → Bool) // IsOpen U}
  obtain ⟨ι, hιinj⟩ := (Cardinal.le_def OpenSeq W1).mp (openSeq_card_le_omegaOne hCH)
  have hOSne : Nonempty OpenSeq := ⟨fun _ _ => ⟨univ, isOpen_univ⟩⟩
  let enum : W1 → OpenSeq := Function.invFun ι
  have henum_surj : Surjective enum := Function.invFun_surjective hιinj
  -- Transfinite recursion on `W1` building strictly `⊆*`-decreasing infinite `T α ⊆ ℕ`.
  let step : ∀ α : W1, (∀ β : W1, β < α → Set ℕ) → Set ℕ := fun α prev =>
    if h : (∀ β : {β : W1 // β < α}, (prev β.val β.property).Infinite) ∧
        (∀ β γ : {β : W1 // β < α}, β.val < γ.val →
          (prev γ.val γ.property \ prev β.val β.property).Finite) then
      let hP := exists_strict_pseudoIntersection_W1 α (fun β => prev β.val β.property) h.1 h.2
      let prevPts : Set (ℕ → Bool) :=
        range fun β : {β : W1 // β < α} => indNat (prev β.val β.property)
      have hcnt : prevPts.Countable := by
        have : Countable {β : W1 // β < α} :=
          ((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
        exact countable_range _
      if hg : ∀ n : ℕ, ∀ F : Finset (ℕ → Bool), (↑F : Set (ℕ → Bool)) ⊆ FinSub ∪ prevPts →
          ∀ used : Finset (Set (ℕ → Bool)),
            ∃ j : ℕ, (enum α n j).val ∉ used ∧ (↑F : Set _) ⊆ (enum α n j).val then
        (galvinMiller_stage_step prevPts hcnt hP.choose hP.choose_spec.1 (enum α) hg).choose
      else hP.choose
    else univ
  let T : W1 → Set ℕ := WellFounded.fix wellFounded_lt step
  have hT_eq : ∀ α : W1, T α = step α (fun β _ => T β) := fun α =>
    WellFounded.fix_eq wellFounded_lt step α
  have hT_chain : ∀ α : W1, (T α).Infinite ∧
      (∀ β < α, (T α \ T β).Finite) ∧ (∀ β < α, (T β \ T α).Infinite) := by
    intro α
    refine WellFounded.induction
      (C := fun α => (T α).Infinite ∧
        (∀ β < α, (T α \ T β).Finite) ∧ (∀ β < α, (T β \ T α).Infinite))
      wellFounded_lt α fun α ih => ?_
    have hcond : (∀ β : {β : W1 // β < α}, (T β.val).Infinite) ∧
        (∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ.val \ T β.val).Finite) :=
      ⟨fun β => (ih β.val β.property).1, fun β γ hlt => (ih γ.val γ.property).2.1 β.val hlt⟩
    rw [hT_eq α]
    dsimp only [step]
    rw [dite_eq_left hcond]
    set hP := exists_strict_pseudoIntersection_W1 α (fun β => T β.val) hcond.1 hcond.2
    split_ifs with hg
    · have hcnt_prev : (range fun β : {β : W1 // β < α} => indNat (T β.val)).Countable := by
        have : Countable {β : W1 // β < α} :=
          ((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
        exact countable_range _
      set hG := galvinMiller_stage_step (range fun β : {β : W1 // β < α} => indNat (T β.val))
        hcnt_prev hP.choose hP.choose_spec.1 (enum α) hg
      refine ⟨hG.choose_spec.2.1, fun β hβα =>
        (hP.choose_spec.2.1 ⟨β, hβα⟩).subset (sdiff_subset_sdiff hG.choose_spec.1 Subset.rfl),
        fun β hβα => (hP.choose_spec.2.2 ⟨β, hβα⟩).mono
          (sdiff_subset_sdiff Subset.rfl hG.choose_spec.1)⟩
    · exact ⟨hP.choose_spec.1, fun β hβα => hP.choose_spec.2.1 ⟨β, hβα⟩,
        fun β hβα => hP.choose_spec.2.2 ⟨β, hβα⟩⟩
  have hT_inj : Injective T := by
    intro α β h
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · have hinf := (hT_chain β).2.2 α hlt
      rw [h, Set.sdiff_self] at hinf; exact (hinf finite_empty).elim
    · rfl
    · have hinf := (hT_chain α).2.2 β hgt
      rw [h, Set.sdiff_self] at hinf; exact (hinf finite_empty).elim
  let X : Set (ℕ → Bool) := FinSub ∪ range fun α : W1 => indNat (T α)
  have hXcard : #X = ℵ₁ := by
    have hge : ℵ₁ ≤ #X := by
      rw [← TopologyByExample.OrdinalCardinalities.omegaOne]
      refine Cardinal.mk_le_of_injective
        (f := fun α : W1 => (⟨indNat (T α), Or.inr ⟨α, rfl⟩⟩ : X)) fun α β h => ?_
      exact hT_inj (indNat_injective (congrArg Subtype.val h))
    have hle : #X ≤ ℵ₁ := by
      have hC : #(ℕ → Bool) = ℵ₁ := by
        simp only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.lift_id,
          Cardinal.two_power_aleph0, hCH]
      exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans hC.le
    exact le_antisymm hle hge
  refine ⟨X, hXcard, fun 𝒰 h𝒰 => ?_⟩
  -- Take a countable sub-`ω`-cover `𝒱 n ⊆ 𝒰 n` and lift canonically to open sets of `ℕ → Bool`.
  have hsub_cnt : ∀ n, ∃ 𝒱 ⊆ 𝒰 n, 𝒱.Countable ∧ 𝒱 ∈ omegaCovers X :=
    fun n => exists_countable_sub_omegaCover (h𝒰 n)
  choose 𝒱 h𝒱sub h𝒱cnt h𝒱om using hsub_cnt
  let lift (W : Set X) : Set (ℕ → Bool) :=
    ⋃₀ {V : Set (ℕ → Bool) | IsOpen V ∧ (Subtype.val : X → ℕ → Bool) ⁻¹' V ⊆ W}
  have hlift_open : ∀ W : Set X, IsOpen (lift W) := fun W =>
    isOpen_sUnion fun _ h => h.1
  have hlift_pre : ∀ W : Set X, IsOpen W → (Subtype.val : X → ℕ → Bool) ⁻¹' (lift W) = W := by
    intro W hW
    ext x
    constructor
    · rintro ⟨V, ⟨_, hVW⟩, hxV⟩
      exact hVW hxV
    · intro hxW
      rw [isOpen_induced_iff] at hW
      obtain ⟨V, hVopen, hVeq⟩ := hW
      exact ⟨V, ⟨hVopen, by rw [hVeq]⟩, by rw [← hVeq] at hxW; exact hxW⟩
  have henumV : ∀ n, ∃ w : ℕ → Set X, (∀ k, w k ∈ 𝒱 n) ∧ ∀ W ∈ 𝒱 n, ∃ k, w k = W := by
    intro n
    have : Countable (𝒱 n) := (h𝒱cnt n).to_subtype
    have : Nonempty (𝒱 n) := (h𝒱om n).1.nonempty.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat (𝒱 n)
    exact ⟨fun k => (e k).val, fun k => (e k).property, fun W hW => by
      obtain ⟨k, hk⟩ := he ⟨W, hW⟩; exact ⟨k, congrArg Subtype.val hk⟩⟩
  choose w hw_mem hw_surj using henumV
  let S : OpenSeq := fun n k => ⟨lift (w n k), hlift_open (w n k)⟩
  obtain ⟨α, hα⟩ := henum_surj S
  have hcond : (∀ β : {β : W1 // β < α}, (T β.val).Infinite) ∧
      (∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ.val \ T β.val).Finite) :=
    ⟨fun β => (hT_chain β.val).1, fun β γ hlt => (hT_chain γ.val).2.1 β.val hlt⟩
  let prevPts : Set (ℕ → Bool) := range fun β : {β : W1 // β < α} => indNat (T β.val)
  have hg : ∀ n : ℕ, ∀ F : Finset (ℕ → Bool), (↑F : Set (ℕ → Bool)) ⊆ FinSub ∪ prevPts →
      ∀ used : Finset (Set (ℕ → Bool)),
        ∃ k : ℕ, (enum α n k).val ∉ used ∧ (↑F : Set _) ⊆ (enum α n k).val := by
    intro n F hFsub used
    rw [hα]
    have hFX : ∀ x ∈ F, x ∈ X := fun x hx => by
      rcases hFsub (Finset.mem_coe.mpr hx) with h1 | ⟨⟨β, -⟩, rfl⟩
      · exact Or.inl h1
      · exact Or.inr ⟨β, rfl⟩
    let FX : Finset X := F.attach.image fun x => ⟨x.val, hFX x.val x.property⟩
    let usedX : Set (Set X) := (fun V => (Subtype.val : X → ℕ → Bool) ⁻¹' V) '' (used : Set _)
    have husedX_fin : usedX.Finite := used.finite_toSet.image _
    obtain ⟨W, ⟨hWV, hWnot⟩, hFXW⟩ := (h𝒱om n).2.finite_subset_avoid FX husedX_fin
    obtain ⟨k, rfl⟩ := hw_surj n W hWV
    refine ⟨k, fun hmem => hWnot ⟨lift (w n k), Finset.mem_coe.mp hmem,
      hlift_pre (w n k) ((h𝒱om n).1.isOpen _ hWV)⟩, fun x hxF => ?_⟩
    have hxX : (⟨x, hFX x (Finset.mem_coe.mp hxF)⟩ : X) ∈ w n k :=
      hFXW (Finset.mem_image.mpr ⟨⟨x, Finset.mem_coe.mp hxF⟩, Finset.mem_attach _ _, rfl⟩)
    rw [← hlift_pre (w n k) ((h𝒱om n).1.isOpen _ hWV)] at hxX
    exact hxX
  -- Extract the witness sequence `j : ℕ → ℕ` from stage `α`.
  have hprev_cnt : prevPts.Countable := by
    have : Countable {β : W1 // β < α} :=
      ((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
    exact countable_range _
  let hP := exists_strict_pseudoIntersection_W1 α (fun β => T β.val) hcond.1 hcond.2
  have hTα : T α = (galvinMiller_stage_step prevPts hprev_cnt hP.choose hP.choose_spec.1
      (enum α) hg).choose := by
    rw [hT_eq α]
    dsimp only [step]
    rw [dite_eq_left hcond, dite_eq_left hg]
  obtain ⟨j, hj_inj, hj_prev, hj_tail⟩ :=
    (galvinMiller_stage_step prevPts hprev_cnt hP.choose hP.choose_spec.1 (enum α) hg
      ).choose_spec.2.2
  rw [← hTα] at hj_tail
  have hex_all : ∀ x : X, ∃ N : ℕ, ∀ n ≥ N, x ∈ w n (j n) := by
    intro x
    have hex : ∃ N : ℕ, ∀ n ≥ N, x.val ∈ (enum α n (j n)).val := by
      rcases x.property with hxFin | ⟨γ, hγ⟩
      · have hA : ({n : ℕ | x.val n = true} \ T α).Finite := hxFin.subset sdiff_subset
        obtain ⟨N, hN⟩ := hj_tail {n : ℕ | x.val n = true} hA
        refine ⟨N, fun n hn => ?_⟩
        have hx_eq : indNat {n : ℕ | x.val n = true} = x.val := by ext k; simp only [indNat,
            mem_ofPred_eq, Bool.decide_eq_true]
        rw [← hx_eq]; exact hN n hn
      · rcases lt_or_ge γ α with hlt | hge
        · rw [← hγ]; exact hj_prev (indNat (T γ)) ⟨⟨γ, hlt⟩, rfl⟩
        · have hdiff : (T γ \ T α).Finite := by
            rcases lt_or_eq_of_le hge with hgt | rfl
            · exact (hT_chain γ).2.1 α hgt
            · rw [Set.sdiff_self]; exact finite_empty
          rw [← hγ]; exact hj_tail (T γ) hdiff
    obtain ⟨N, hN⟩ := hex
    refine ⟨N, fun n hn => ?_⟩
    have hmem := hN n hn
    rw [hα] at hmem
    have hpre := hlift_pre (w n (j n)) ((h𝒱om n).1.isOpen _ (hw_mem n (j n)))
    rw [← hpre]; exact hmem
  have hcov : IsCover (range fun n => w n (j n)) :=
    ⟨⟨w 0 (j 0), ⟨0, rfl⟩⟩,
      fun x => let ⟨N, hN⟩ := hex_all x; ⟨w N (j N), ⟨N, rfl⟩, hN N le_rfl⟩,
      fun ⟨n, hn⟩ => (h𝒰 n).1.not_univ (hn ▸ h𝒱sub n (hw_mem n (j n)))⟩
  refine ⟨fun n => w n (j n), fun n => h𝒱sub n (hw_mem n (j n)),
    ⟨hcov, fun _ ⟨n, hn⟩ => hn ▸ (h𝒰 n).1.isOpen _ (h𝒱sub n (hw_mem n (j n)))⟩,
    ⟨hcov, infinite_range_of_injective fun a b hab => hj_inj (by
      rw [hα]; change lift (w a (j a)) = lift (w b (j b)); rw [hab]), fun x => ?_⟩⟩
  obtain ⟨N, hN⟩ := hex_all x
  refine ((finite_lt_nat N).image fun n => w n (j n)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hnot⟩
  exact ⟨n, by by_contra hge; exact hnot (hN n (Nat.le_of_not_lt hge)), rfl⟩

/-- Homeomorphic invariance of `IsGammaSpace`. -/
private theorem isGammaSpace_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsGammaSpace X) : IsGammaSpace Y := by
  classical
  intro 𝒰 h𝒰
  let 𝒱 : ℕ → Set (Set X) := fun n => (fun U => e ⁻¹' U) '' 𝒰 n
  have h𝒱 : ∀ n, 𝒱 n ∈ omegaCovers X := by
    intro n
    refine ⟨⟨⟨?_, ?_, ?_⟩, ?_⟩, ⟨⟨?_, ?_, ?_⟩, ?_⟩⟩
    · obtain ⟨U, hU⟩ := (h𝒰 n).1.nonempty; exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩⟩
    · intro x; obtain ⟨U, hU, hx⟩ := (h𝒰 n).1.covers (e x); exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hx⟩
    · rintro ⟨U, hU, hEq⟩
      apply (h𝒰 n).1.not_univ
      have : U = univ := by
        ext y; have h := Set.ext_iff.mp hEq (e.symm y); simpa only [mem_univ, iff_true,
            mem_preimage, Homeomorph.apply_symm_apply] using h
      rwa [← this]
    · rintro _ ⟨U, hU, rfl⟩; exact ((h𝒰 n).1.isOpen U hU).preimage e.continuous
    · obtain ⟨U, hU⟩ := (h𝒰 n).1.nonempty; exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩⟩
    · intro x; obtain ⟨U, hU, hx⟩ := (h𝒰 n).1.covers (e x); exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hx⟩
    · rintro ⟨U, hU, hEq⟩
      apply (h𝒰 n).1.not_univ
      have : U = univ := by
        ext y; have h := Set.ext_iff.mp hEq (e.symm y); simpa only [mem_univ, iff_true,
            mem_preimage, Homeomorph.apply_symm_apply] using h
      rwa [← this]
    · intro F
      obtain ⟨U, hU, hFU⟩ := (h𝒰 n).2.finite_subset (F.image e)
      exact ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, fun x hx => hFU (Finset.mem_image.mpr ⟨x, hx, rfl⟩)⟩
  obtain ⟨V, hVmem, hVgam⟩ := hX 𝒱 h𝒱
  choose U hUmem hUeq using hVmem
  refine ⟨U, hUmem, ?_, ?_⟩
  · refine ⟨⟨⟨U 0, ⟨0, rfl⟩⟩, fun y => ?_, fun h => by
        obtain ⟨n, hn⟩ := h; exact (h𝒰 n).1.not_univ (hn ▸ hUmem n)⟩,
      fun _ ⟨n, hn⟩ => hn ▸ (h𝒰 n).1.isOpen _ (hUmem n)⟩
    obtain ⟨_, ⟨n, rfl⟩, hy⟩ := hVgam.1.covers (e.symm y)
    rw [← hUeq n] at hy
    exact ⟨U n, ⟨n, rfl⟩, by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hy⟩
  · refine ⟨⟨⟨U 0, ⟨0, rfl⟩⟩, fun y => ?_, fun h => by
        obtain ⟨n, hn⟩ := h; exact (h𝒰 n).1.not_univ (hn ▸ hUmem n)⟩, ?_, fun y => ?_⟩
    · obtain ⟨_, ⟨n, rfl⟩, hy⟩ := hVgam.1.covers (e.symm y)
      rw [← hUeq n] at hy
      exact ⟨U n, ⟨n, rfl⟩, by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hy⟩
    · have hpre_img : (fun W : Set Y => e ⁻¹' W) '' range U = range V := by
        ext W; constructor
        · rintro ⟨_, ⟨n, rfl⟩, rfl⟩; exact ⟨n, (hUeq n).symm⟩
        · rintro ⟨n, rfl⟩; exact ⟨U n, ⟨n, rfl⟩, hUeq n⟩
      intro hfin
      exact hVgam.2.infinite (hpre_img ▸ hfin.image _)
    · have hfin := hVgam.2.finite_missing (e.symm y)
      refine (hfin.image (fun W : Set X => e.symm ⁻¹' W)).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hy⟩
      refine ⟨V n, ⟨⟨n, rfl⟩, fun h => hy ?_⟩, ?_⟩
      · rw [← hUeq n] at h; simpa only [mem_preimage, Homeomorph.apply_symm_apply] using h
      · rw [← hUeq n]; ext z; simp only [mem_preimage, Homeomorph.apply_symm_apply]

/-- Under CH (`𝔠 = ℵ₁`), there exists a `γ`-set `X ⊆ ℝ` of cardinality `ℵ₁`. -/
private theorem exists_gammaSet_real_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ X : Set ℝ, #X = ℵ₁ ∧ IsGammaSpace X := by
  obtain ⟨XC, hXCcard, hXCgam⟩ := exists_gammaSet_cantor_of_ch hCH
  let X : Set ℝ := cantorToReal '' XC
  let toX : XC → X :=
    Set.codRestrict (cantorToReal ∘ Subtype.val) X fun x => ⟨x.val, x.property, rfl⟩
  have htoX_emb : IsEmbedding toX :=
    (isEmbedding_cantorToReal.comp IsEmbedding.subtypeVal).codRestrict X
      fun x => ⟨x.val, x.property, rfl⟩
  let e : XC ≃ₜ X :=
    { toFun := toX
      invFun := fun y => ⟨y.property.choose, y.property.choose_spec.1⟩
      left_inv := fun x => Subtype.ext (injective_cantorToReal (toX x).property.choose_spec.2)
      right_inv := fun y => Subtype.ext y.property.choose_spec.2
      continuous_toFun := htoX_emb.continuous
      continuous_invFun := htoX_emb.continuous_iff.mpr (by
        have hcomp : (toX ∘ fun y : X => (⟨y.property.choose, y.property.choose_spec.1⟩ : XC)) =
            id := funext fun y => Subtype.ext y.property.choose_spec.2
        rw [hcomp]; exact continuous_id) }
  refine ⟨X, ?_, isGammaSpace_of_homeomorph e hXCgam⟩
  rw [← hXCcard]
  exact Cardinal.mk_congr e.symm.toEquiv

/-- Under CH (`𝔠 = ℵ₁`), there exists an `S₁(Γ, Γ)` set of reals of cardinality `𝔟`
(`TBE-OP-0396`). -/
theorem s1GammaGammaSetOfRealsOfCardB_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    S1GammaGammaSetOfRealsOfCardB := by
  obtain ⟨X, hXcard, hXgam⟩ := exists_gammaSet_real_of_ch hCH
  refine ⟨X, by rw [hXcard, boundingNumber_eq_aleph_one_of_ch hCH], fun 𝒰 h𝒰 => ?_⟩
  exact hXgam 𝒰 fun n => gammaCovers_subset_omegaCovers (h𝒰 n)

/-- Under CH (`𝔠 = ℵ₁`), there exists an `S_fin(Ω, Ω)` set of reals of cardinality `𝔡`
(`TBE-OP-0397`). -/
theorem sfinOmegaOmegaSetOfRealsOfCardD_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    SfinOmegaOmegaSetOfRealsOfCardD := by
  obtain ⟨X, hXcard, hXgam⟩ := exists_gammaSet_real_of_ch hCH
  refine ⟨X, by rw [hXcard, dominatingNumber_eq_aleph_one_of_ch hCH], fun 𝒰 h𝒰 => ?_⟩
  obtain ⟨U, hUmem, hUgam⟩ := hXgam 𝒰 h𝒰
  refine ⟨fun n => {U n}, fun n => ⟨finite_singleton _, singleton_subset_iff.mpr (hUmem n)⟩, ?_⟩
  have heq : (⋃ n : ℕ, ({U n} : Set (Set X))) = range U := by ext V; simp only [
      iUnion_singleton_eq_range, mem_range, eq_comm]
  rw [heq]
  exact gammaCovers_subset_omegaCovers hUgam

/-! ### 3. ZFC countable-union theorem for `S₁(Γ, Γ)` and `add(S₁(Γ, Γ)) = 𝔟` under CH
(TBE-OP-1002) -/

/-- Helper to construct membership in `gammaCovers X` without repeating cover fields. -/
private theorem mk_mem_gammaCovers {X : Type} [TopologicalSpace X] {𝒰 : Set (Set X)}
    (hinf : 𝒰.Infinite) (hopen : ∀ U ∈ 𝒰, IsOpen U) (hnot : univ ∉ 𝒰)
    (hmiss : ∀ x : X, {U ∈ 𝒰 | x ∉ U}.Finite) : 𝒰 ∈ gammaCovers X := by
  have hcov : ∀ x : X, ∃ U ∈ 𝒰, x ∈ U := fun x => by
    obtain ⟨U, hU, hnotmiss⟩ := (hinf.sdiff (hmiss x)).nonempty
    exact ⟨U, hU, by by_contra hx; exact hnotmiss ⟨hU, hx⟩⟩
  exact ⟨⟨⟨hinf.nonempty, hcov, hnot⟩, hopen⟩, ⟨⟨hinf.nonempty, hcov, hnot⟩, hinf, hmiss⟩⟩

/-- Pulling back a `γ`-cover along a homeomorphism preserves `gammaCovers`. -/
private theorem gammaCovers_preimage_homeomorph {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) {𝒰 : Set (Set Y)} (h𝒰 : 𝒰 ∈ gammaCovers Y) :
    (fun U => e ⁻¹' U) '' 𝒰 ∈ gammaCovers X := by
  have hpre_inj : Injective (fun U : Set Y => e ⁻¹' U) := by
    intro U V hUV
    ext y
    have h := Set.ext_iff.mp hUV (e.symm y)
    simpa only [mem_preimage, Homeomorph.apply_symm_apply] using h
  refine mk_mem_gammaCovers (h𝒰.2.infinite.image hpre_inj.injOn) ?_ ?_ ?_
  · rintro _ ⟨U, hU, rfl⟩
    exact (h𝒰.1.isOpen U hU).preimage e.continuous
  · rintro ⟨U, hU, hEq⟩
    apply h𝒰.1.not_univ
    have : U = univ := by
      ext y; have h := Set.ext_iff.mp hEq (e.symm y); simpa only [mem_univ, iff_true, mem_preimage,
          Homeomorph.apply_symm_apply] using h
    rwa [← this]
  · intro x
    refine ((h𝒰.2.finite_missing (e x)).image (fun U : Set Y => e ⁻¹' U)).subset ?_
    rintro _ ⟨⟨U, hU, rfl⟩, hx⟩
    exact ⟨U, ⟨hU, hx⟩, rfl⟩

/-- Scheepers `α₂ ⇒ α₁` diagonal step: given a `T₁` space `X`, a subspace `Y ⊆ X` satisfying
`S₁(Γ, Γ)`, and a sequence `U : ℕ → ℕ → Set X` of open `γ`-covers of `X`, we can thin each row
to an infinite subsequence `r j : ℕ → ℕ` such that every `y ∈ Y` belongs to `U j (r j s)` for
all sufficiently large `j` and ALL `s : ℕ`. -/
private theorem s1GammaGamma_thin_step {X : Type} [TopologicalSpace X] [T1Space X] {Y : Set X}
    (hY : SelectionS1 (gammaCovers Y) (gammaCovers Y))
    (U : ℕ → ℕ → Set X)
    (hUopen : ∀ j k, IsOpen (U j k))
    (hUgam : ∀ j (x : X), {k : ℕ | x ∉ U j k}.Finite) :
    ∃ r : ℕ → ℕ → ℕ,
      (∀ j, StrictMono (r j)) ∧
      ∀ y ∈ Y, ∃ N : ℕ, ∀ j ≥ N, ∀ s : ℕ, y ∈ U j (r j s) := by
  classical
  by_cases hYfin : Y.Finite
  · let bound (j : ℕ) : ℕ :=
      if h : (⋃ y ∈ Y, {k : ℕ | y ∉ U j k}).Nonempty then
        ((hYfin.biUnion fun y _ => hUgam j y).toFinset.max'
          (by simpa only [Finite.toFinset_nonempty, nonempty_iUnion, exists_prop] using h)) + 1
      else 0
    refine ⟨fun j s => bound j + s, fun j a b hab => Nat.add_lt_add_left hab _,
      fun y hyY => ⟨0, fun j _ s => ?_⟩⟩
    by_contra hnot
    have hmem : bound j + s ∈ ⋃ y ∈ Y, {k : ℕ | y ∉ U j k} := mem_iUnion₂.mpr ⟨y, hyY, hnot⟩
    have hfin := hYfin.biUnion fun y _ => hUgam j y
    have hne : (⋃ y ∈ Y, {k : ℕ | y ∉ U j k}).Nonempty := ⟨_, hmem⟩
    have hle : bound j + s ≤ hfin.toFinset.max' (by simpa [Set.Finite.mem_toFinset] using hne) :=
      Finset.le_max' _ _ (hfin.mem_toFinset.mpr hmem)
    have hbd : bound j = hfin.toFinset.max' (by simpa [Set.Finite.mem_toFinset] using hne) + 1 := by
      dsimp only [bound]; rw [dite_eq_left hne]
    omega
  · have hYinf : Infinite Y := Set.infinite_coe_iff.mpr hYfin
    let z : ℕ ↪ Y := @Infinite.natEmbedding Y hYinf
    -- For each `m`, choose `base m ≥ m` so that `z i ∈ U j (base m)` for all `i < m`, `j ≤ m`.
    have hbase_ex : ∀ m : ℕ, ∃ B ≥ m, ∀ i < m, ∀ j ≤ m, (z i).val ∈ U j B := by
      intro m
      have hbad : (⋃ i < m, ⋃ j ≤ m, {k : ℕ | (z i).val ∉ U j k}).Finite :=
        (finite_lt_nat m).biUnion fun i _ => (finite_le_nat m).biUnion fun j _ => hUgam j (z i).val
      obtain ⟨M, hM⟩ := hbad.bddAbove
      refine ⟨max m (M + 1), le_max_left _ _, fun i him j hjm => ?_⟩
      by_contra hnot
      have hle : max m (M + 1) ≤ M :=
        hM (mem_iUnion₂.mpr ⟨i, him, mem_iUnion₂.mpr ⟨j, hjm, hnot⟩⟩)
      have hge : M + 1 ≤ max m (M + 1) := le_max_right m (M + 1)
      omega
    choose base hbase_ge hbase_spec using hbase_ex
    -- Define `W n k := (⋂ j ≤ n, Subtype.val ⁻¹' U j (base (n + k))) \ {z (n + k)}`.
    -- Then `n + k` is uniquely recovered as the least index `m` with `z m ∉ W n k`!
    let W (n k : ℕ) : Set Y :=
      (⋂ j ≤ n, (Subtype.val : Y → X) ⁻¹' (U j (base (n + k)))) \ {z (n + k)}
    have hW_mem_lt : ∀ n k i, i < n + k → z i ∈ W n k := by
      intro n k i hi
      refine ⟨mem_iInter₂.mpr fun j hjn => hbase_spec (n + k) i hi j (by omega), ?_⟩
      intro hmem
      have h := z.injective (mem_singleton_iff.mp hmem)
      omega
    have hW_not_self : ∀ n k, z (n + k) ∉ W n k := fun n k h => h.2 rfl
    have hW_sum_eq : ∀ n₁ k₁ n₂ k₂, W n₁ k₁ = W n₂ k₂ → n₁ + k₁ = n₂ + k₂ := by
      intro n₁ k₁ n₂ k₂ heq
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact hW_not_self n₁ k₁ (heq ▸ hW_mem_lt n₂ k₂ (n₁ + k₁) hlt)
      · exact hW_not_self n₂ k₂ (heq.symm ▸ hW_mem_lt n₁ k₁ (n₂ + k₂) hgt)
    have hW_cov : ∀ n, range (W n) ∈ gammaCovers Y := by
      intro n
      refine mk_mem_gammaCovers
        (infinite_range_of_injective fun k₁ k₂ h => by have := hW_sum_eq n k₁ n k₂ h; omega)
        ?_ ?_ ?_
      · rintro _ ⟨k, rfl⟩
        have hopen_inter : IsOpen (⋂ j ≤ n, (Subtype.val : Y → X) ⁻¹' (U j (base (n + k)))) := by
          have heq : (⋂ j ≤ n, (Subtype.val : Y → X) ⁻¹' (U j (base (n + k)))) =
              ⋂ j ∈ Finset.range (n + 1), (Subtype.val : Y → X) ⁻¹' (U j (base (n + k))) := by
            ext y; simp only [mem_iInter, mem_preimage, Finset.mem_range, Order.lt_add_one_iff]
          rw [heq]
          exact isOpen_biInter_finset fun j _ => (hUopen j _).preimage continuous_subtypeVal
        exact hopen_inter.sdiff isClosed_singleton
      · rintro ⟨k, hk⟩
        exact hW_not_self n k (hk.symm ▸ mem_univ _)
      · intro y
        have hfin_k : {k : ℕ | y ∉ W n k}.Finite := by
          have h1 : (⋃ j ≤ n, {k : ℕ | y.val ∉ U j (base (n + k))}).Finite := by
            refine (finite_le_nat n).biUnion fun j _ => ?_
            obtain ⟨M, hM⟩ := (hUgam j y.val).bddAbove
            refine (finite_Iic M).subset fun k hk => ?_
            have hle : base (n + k) ≤ M := hM hk
            have hge : n + k ≤ base (n + k) := hbase_ge (n + k)
            change k ≤ M; omega
          have h2 : {k : ℕ | y = z (n + k)}.Finite := by
            refine Set.Subsingleton.finite fun a ha b hb => ?_
            have h := z.injective (ha.symm.trans hb)
            omega
          refine (h1.union h2).subset fun k hk => ?_
          by_cases hyz : y = z (n + k)
          · exact Or.inr hyz
          · left
            by_contra hnot
            simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_not] at hnot
            exact hk ⟨mem_iInter₂.mpr hnot, hyz⟩
        refine (hfin_k.image (W n)).subset ?_
        rintro _ ⟨⟨k, rfl⟩, hy⟩
        exact ⟨k, hy, rfl⟩
    obtain ⟨V, hVmem, hVgam⟩ := hY (fun n => range (W n)) hW_cov
    choose k hk using hVmem
    -- Every `y : Y` misses `W n (k n)` for only finitely many `n`, because each fiber of
    -- `n ↦ W n (k n)` has constant `n + k n`, hence is bounded!
    have hfin_miss : ∀ y : Y, {n : ℕ | y ∉ W n (k n)}.Finite := by
      intro y
      have hS : {A ∈ range V | y ∉ A}.Finite := hVgam.2.finite_missing y
      have hfiber : ∀ A ∈ {A ∈ range V | y ∉ A}, {n : ℕ | W n (k n) = A}.Finite := by
        rintro A ⟨⟨n₀, rfl⟩, _⟩
        refine (finite_Iic (n₀ + k n₀)).subset fun n hn => ?_
        have hsum : n + k n = n₀ + k n₀ := hW_sum_eq n (k n) n₀ (k n₀) (hn.trans (hk n₀).symm)
        change n ≤ n₀ + k n₀; omega
      refine (hS.biUnion hfiber).subset fun n hn => ?_
      exact mem_biUnion ⟨⟨n, rfl⟩, (hk n) ▸ hn⟩ (hk n)
    -- Extract strictly increasing subsequences `r j s = q (idx j s)` where `q n = base (n + k n)`.
    let q (n : ℕ) : ℕ := base (n + k n)
    have hq_ge : ∀ n, n ≤ q n := fun n => le_trans (Nat.le_add_right n (k n)) (hbase_ge (n + k n))
    let idx : ℕ → ℕ → ℕ := fun j s => Nat.rec j (fun _ prev => q prev + 1) s
    have hidx_ge : ∀ j s, j ≤ idx j s := by
      intro j s
      induction s with
      | zero => exact le_rfl
      | succ s ih =>
        change j ≤ q (idx j s) + 1
        have := hq_ge (idx j s)
        omega
    let r (j s : ℕ) : ℕ := q (idx j s)
    refine ⟨r, fun j => strictMono_nat_of_lt_succ fun s => ?_, fun y hyY => ?_⟩
    · change q (idx j s) < q (q (idx j s) + 1)
      have := hq_ge (q (idx j s) + 1)
      omega
    · obtain ⟨M, hM⟩ := (hfin_miss ⟨y, hyY⟩).bddAbove
      refine ⟨M + 1, fun j hj s => ?_⟩
      have hidx_gt : M < idx j s := lt_of_lt_of_le (Nat.lt_succ_self M) (hj.trans (hidx_ge j s))
      have hyW : (⟨y, hyY⟩ : Y) ∈ W (idx j s) (k (idx j s)) := by
        by_contra hnot
        have := hM hnot
        omega
      exact mem_iInter₂.mp hyW.1 j (hidx_ge j s)

/-- `S₁(Γ, Γ)` is preserved under homeomorphisms. -/
private theorem s1GammaGamma_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : SelectionS1 (gammaCovers X) (gammaCovers X)) :
    SelectionS1 (gammaCovers Y) (gammaCovers Y) := by
  intro 𝒰 h𝒰
  have hpre : ∀ n, (fun U => e ⁻¹' U) '' 𝒰 n ∈ gammaCovers X :=
    fun n => gammaCovers_preimage_homeomorph e (h𝒰 n)
  obtain ⟨V, hVmem, hVgam⟩ := hX (fun n => (fun U => e ⁻¹' U) '' 𝒰 n) hpre
  have hchoose : ∀ n, ∃ U ∈ 𝒰 n, e ⁻¹' U = V n := fun n => hVmem n
  choose U hUmem hUeq using hchoose
  refine ⟨U, hUmem, ?_⟩
  have himg : range U = (fun W => e.symm ⁻¹' W) '' range V := by
    ext W
    constructor
    · rintro ⟨n, rfl⟩
      refine ⟨V n, ⟨n, rfl⟩, ?_⟩
      rw [← hUeq n]
      ext y; simp only [mem_preimage, Homeomorph.apply_symm_apply]
    · rintro ⟨_, ⟨n, rfl⟩, rfl⟩
      refine ⟨n, ?_⟩
      rw [← hUeq n]
      ext y; simp only [mem_preimage, Homeomorph.apply_symm_apply]
  rw [himg]
  exact gammaCovers_preimage_homeomorph e.symm hVgam

/-- State for the recursive Scheepers thinning over countably many `S₁(Γ, Γ)` subspaces. -/
private structure ThinState (Z : Type) (u : ℕ → ℕ → Set Z) (Y' : ℕ → Set Z) (m : ℕ) where
  seq : ℕ → ℕ → ℕ
  strictMono : ∀ j, StrictMono (seq j)
  good : ∀ i < m, ∀ y ∈ Y' i, ∃ N : ℕ, ∀ j ≥ N, ∀ s : ℕ, y ∈ u j (seq j s)

/-- Single thinning step from level `m` to level `m + 1`. -/
private def buildThinStep {Z : Type} [TopologicalSpace Z] [T1Space Z]
    (u : ℕ → ℕ → Set Z)
    (hu_open : ∀ j k, IsOpen (u j k))
    (hu_gam : ∀ j (z : Z), {k : ℕ | z ∉ u j k}.Finite)
    (Y' : ℕ → Set Z)
    (hY' : ∀ m, SelectionS1 (gammaCovers (Y' m)) (gammaCovers (Y' m)))
    (m : ℕ) (prev : ThinState Z u Y' m) : ThinState Z u Y' (m + 1) :=
  let hstep := s1GammaGamma_thin_step (hY' m) (fun j k => u j (prev.seq j k))
    (fun j k => hu_open j _)
    (fun j z => (hu_gam j z).preimage (prev.strictMono j).injective.injOn)
  let r := hstep.choose
  { seq := fun j s => prev.seq j (r j s)
    strictMono := fun j => (prev.strictMono j).comp (hstep.choose_spec.1 j)
    good := fun i hi y hy => by
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | heq
      · obtain ⟨N, hN⟩ := prev.good i hlt y hy
        exact ⟨N, fun j hj s => hN j hj (r j s)⟩
      · subst heq
        exact hstep.choose_spec.2 y hy }

/-- Recursive construction of a nested tower of `ThinState`s where each level's rows are
subsequences of all earlier levels' rows. -/
private def buildThinTower {Z : Type} [TopologicalSpace Z] [T1Space Z]
    (u : ℕ → ℕ → Set Z)
    (hu_open : ∀ j k, IsOpen (u j k))
    (hu_gam : ∀ j (z : Z), {k : ℕ | z ∉ u j k}.Finite)
    (Y' : ℕ → Set Z)
    (hY' : ∀ m, SelectionS1 (gammaCovers (Y' m)) (gammaCovers (Y' m))) :
    (m : ℕ) → ThinState Z u Y' m
  | 0 =>
    { seq := fun _ k => k
      strictMono := fun _ => strictMono_id
      good := fun _ h => absurd h (Nat.not_lt_zero _) }
  | m + 1 =>
    buildThinStep u hu_open hu_gam Y' hY' m (buildThinTower u hu_open hu_gam Y' hY' m)

private theorem buildThinTower_subseq {Z : Type} [TopologicalSpace Z] [T1Space Z]
    (u : ℕ → ℕ → Set Z)
    (hu_open : ∀ j k, IsOpen (u j k))
    (hu_gam : ∀ j (z : Z), {k : ℕ | z ∉ u j k}.Finite)
    (Y' : ℕ → Set Z)
    (hY' : ∀ m, SelectionS1 (gammaCovers (Y' m)) (gammaCovers (Y' m)))
    {m₁ m₂ : ℕ} (hm : m₁ ≤ m₂) (j s : ℕ) :
    ∃ t : ℕ, (buildThinTower u hu_open hu_gam Y' hY' m₂).seq j s =
      (buildThinTower u hu_open hu_gam Y' hY' m₁).seq j t := by
  induction hm generalizing s with
  | refl => exact ⟨s, rfl⟩
  | @step m _ ih =>
    have hstep : ∃ t₀ : ℕ,
        (buildThinTower u hu_open hu_gam Y' hY' (m + 1)).seq j s =
          (buildThinTower u hu_open hu_gam Y' hY' m).seq j t₀ := by
      simp only [buildThinTower, buildThinStep]
      exact ⟨_, rfl⟩
    obtain ⟨t₀, ht₀⟩ := hstep
    obtain ⟨t, ht⟩ := ih t₀
    exact ⟨t, ht₀.trans ht⟩

/-- Given a sequence of infinite sets `row : ℕ → Set α`, build an injective selector
`V : ℕ → α` with `V j ∈ row j`. -/
private theorem exists_injective_selector_of_infinite {α : Type} (row : ℕ → Set α)
    (hinf : ∀ j, (row j).Infinite) :
    ∃ V : ℕ → α, (∀ j, V j ∈ row j) ∧ Injective V := by
  classical
  let nextList : (n : ℕ) → List α → List α := fun j L =>
    let hne : (row j \ {a | a ∈ L}).Nonempty := ((hinf j).sdiff (List.finite_toSet L)).nonempty
    L ++ [hne.choose]
  let L : ℕ → List α := fun n => Nat.rec [] nextList n
  have hL_succ : ∀ j, L (j + 1) = nextList j (L j) := fun _ => rfl
  have hL_len : ∀ n, (L n).length = n := by
    intro n
    induction n with
    | zero => rfl
    | succ j ih => simp [hL_succ, nextList, ih]
  have hL_nodup : ∀ n, (L n).Nodup := by
    intro n
    induction n with
    | zero => exact List.nodup_nil
    | succ j ih =>
      rw [hL_succ]
      dsimp only [nextList]
      set hne : (row j \ {a | a ∈ L j}).Nonempty :=
        ((hinf j).sdiff (List.finite_toSet (L j))).nonempty
      refine List.nodup_append.mpr ⟨ih, List.nodup_singleton _, fun x hx y hy hxy => ?_⟩
      rw [List.mem_singleton.mp hy] at hxy
      rw [hxy] at hx
      exact hne.choose_spec.2 hx
  have hL_prefix : ∀ {n₁ n₂ : ℕ} (h : n₁ ≤ n₂) (j : ℕ) (hj : j < n₁),
      (L n₂)[j]'(by rw [hL_len n₂]; omega) = (L n₁)[j]'(by rw [hL_len n₁]; omega) := by
    intro n₁ n₂ h
    induction h with
    | refl => intro _ _; rfl
    | @step m hm ih =>
      intro j hj
      have hlt : j < (L m).length := by rw [hL_len m]; exact lt_of_lt_of_le hj hm
      simp only [hL_succ, nextList]
      rw [List.getElem_append_left hlt]
      exact ih j hj
  let V (j : ℕ) : α := (L (j + 1))[j]'(by rw [hL_len (j + 1)]; omega)
  refine ⟨V, fun j => ?_, fun i j hij => ?_⟩
  · dsimp only [V]
    simp only [hL_succ, nextList]
    have hget : (L j ++ [((hinf j).sdiff (List.finite_toSet (L j))).nonempty.choose])[j]'(by
        simp [hL_len j]) = ((hinf j).sdiff (List.finite_toSet (L j))).nonempty.choose := by
      rw [List.getElem_append_right (by rw [hL_len j])]
      simp only [hL_len j, tsub_self, List.getElem_cons_zero]
    rw [hget]
    exact ((hinf j).sdiff (List.finite_toSet (L j))).nonempty.choose_spec.1
  · wlog hle : i ≤ j generalizing i j
    · exact (this j i hij.symm (le_of_not_ge hle)).symm
    rcases eq_or_lt_of_le hle with rfl | hlt
    · rfl
    · exfalso
      have hi_eq : (L (j + 1))[i]'(by rw [hL_len (j + 1)]; omega) = V i :=
        hL_prefix (Nat.succ_le_succ hlt.le) i (Nat.lt_succ_self i)
      have heq_idx : i = j :=
        (List.Nodup.getElem_inj_iff (hL_nodup (j + 1))).mp (hi_eq.trans hij)
      omega

/-- Scheepers's theorem in ZFC: a countable union of `S₁(Γ, Γ)` subspaces of a `T₁` space
satisfies `S₁(Γ, Γ)`. -/
private theorem s1GammaGamma_countable_sUnion {X : Type} [TopologicalSpace X] [T1Space X]
    {ℱ : Set (Set X)} (hℱcount : ℱ.Countable)
    (hℱ : ∀ Y ∈ ℱ, SelectionS1 (gammaCovers Y) (gammaCovers Y)) :
    SelectionS1 (gammaCovers ↥(⋃₀ ℱ)) (gammaCovers ↥(⋃₀ ℱ)) := by
  classical
  let Z : Set X := ⋃₀ ℱ
  intro 𝒰 h𝒰
  by_cases hℱempty : ℱ = ∅
  · exfalso
    have hZempty : IsEmpty Z := ⟨fun z => by
      obtain ⟨Y, hY, _⟩ := z.property
      rw [hℱempty] at hY
      exact hY⟩
    exact (h𝒰 0).2.infinite (Set.toFinite _)
  · obtain ⟨Y, hYeq⟩ := hℱcount.exists_eq_range (ne_empty_iff_nonempty.mp hℱempty)
    let Y' (m : ℕ) : Set Z := {z : Z | z.val ∈ Y m}
    have hY'_cov : ∀ z : Z, ∃ m : ℕ, z ∈ Y' m := by
      intro z
      obtain ⟨A, hA, hzA⟩ := z.property
      rw [hYeq] at hA
      obtain ⟨m, rfl⟩ := hA
      exact ⟨m, hzA⟩
    have hY'_s1 : ∀ m : ℕ, SelectionS1 (gammaCovers (Y' m)) (gammaCovers (Y' m)) := by
      intro m
      have hYm : SelectionS1 (gammaCovers (Y m)) (gammaCovers (Y m)) :=
        hℱ (Y m) (hYeq.symm ▸ ⟨m, rfl⟩)
      let e : Y m ≃ₜ Y' m :=
        { toFun := fun y => ⟨⟨y.val, mem_sUnion.mpr ⟨Y m, hYeq.symm ▸ ⟨m, rfl⟩, y.property⟩⟩,
            y.property⟩
          invFun := fun y => ⟨y.val.val, y.property⟩
          left_inv := fun _ => rfl
          right_inv := fun _ => rfl
          continuous_toFun :=
            ((continuous_subtypeVal.subtype_mk _).subtype_mk _)
          continuous_invFun :=
            ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _) }
      exact s1GammaGamma_of_homeomorph e hYm
    -- Extract an injective enumeration `u j : ℕ → Set Z` inside each `𝒰 j`.
    have hu_ex : ∀ j, ∃ f : ℕ ↪ Set Z, ∀ k, f k ∈ 𝒰 j := fun j =>
      let e : ℕ ↪ 𝒰 j := @Infinite.natEmbedding (𝒰 j) (Set.infinite_coe_iff.mpr (h𝒰 j).2.infinite)
      ⟨e.trans (Function.Embedding.subtype _), fun k => (e k).property⟩
    choose f hf_mem using hu_ex
    let u (j k : ℕ) : Set Z := f j k
    have hu_open : ∀ j k, IsOpen (u j k) := fun j k => (h𝒰 j).1.isOpen _ (hf_mem j k)
    have hu_gam : ∀ j (z : Z), {k : ℕ | z ∉ u j k}.Finite := fun j z => by
      refine ((h𝒰 j).2.finite_missing z).preimage (f := f j) (f j).injective.injOn |>.subset ?_
      intro k hk
      exact ⟨hf_mem j k, hk⟩
    let tower := buildThinTower u hu_open hu_gam Y' hY'_s1
    have hrow_inf : ∀ j, (range (fun s => u j ((tower (j + 1)).seq j s))).Infinite := fun j =>
      infinite_range_of_injective fun a b hab =>
        (tower (j + 1)).strictMono j |>.injective ((f j).injective hab)
    obtain ⟨V, hV_spec, hV_inj⟩ :=
      exists_injective_selector_of_infinite
        (fun j => range (fun s => u j ((tower (j + 1)).seq j s))) hrow_inf
    refine ⟨V, fun j => ?_, mk_mem_gammaCovers (infinite_range_of_injective hV_inj) ?_ ?_ ?_⟩
    · obtain ⟨s, hs⟩ := hV_spec j
      rw [← hs]; exact hf_mem j _
    · rintro _ ⟨j, rfl⟩
      obtain ⟨s, hs⟩ := hV_spec j
      rw [← hs]; exact hu_open j _
    · rintro ⟨j, hj⟩
      obtain ⟨s, hs⟩ := hV_spec j
      exact (h𝒰 j).1.not_univ (hj ▸ hs ▸ hf_mem j _)
    · intro z
      obtain ⟨m, hzm⟩ := hY'_cov z
      obtain ⟨N₀, hN₀⟩ := (tower (m + 1)).good m (Nat.lt_succ_self m) z hzm
      let N := max N₀ m
      refine ((finite_lt_nat N).image V).subset ?_
      rintro _ ⟨⟨j, rfl⟩, hz⟩
      refine ⟨j, ?_, rfl⟩
      by_contra hge
      have hjN₀ : N₀ ≤ j := le_trans (le_max_left _ _) (not_lt.mp hge)
      have hjm : m + 1 ≤ j + 1 := Nat.succ_le_succ (le_trans (le_max_right _ _) (not_lt.mp hge))
      obtain ⟨s, hs⟩ := hV_spec j
      obtain ⟨t, ht⟩ := buildThinTower_subseq u hu_open hu_gam Y' hY'_s1 hjm j s
      exact hz (by
        dsimp only at hs
        rw [← hs]
        change z ∈ u j ((buildThinTower u hu_open hu_gam Y' hY'_s1 (j + 1)).seq j s)
        rw [ht]
        exact hN₀ j hjN₀ t)

/-- Elementary pairing `ℕ × ℕ ↪ ℕ` with zero extra imports. -/
private def pairNat (n m : ℕ) : ℕ :=
  (n + m) * (n + m + 1) / 2 + m

private theorem pairNat_injective {n₁ m₁ n₂ m₂ : ℕ}
    (h : pairNat n₁ m₁ = pairNat n₂ m₂) : n₁ = n₂ ∧ m₁ = m₂ := by
  have hsum : ∀ a b, a < b → a * (a + 1) / 2 + a < b * (b + 1) / 2 := by
    intro a b hab
    have h1 : a + 1 ≤ b := hab
    have h2 : (a + 1) * (a + 2) ≤ b * (b + 1) := Nat.mul_le_mul h1 (by omega)
    have h3 : a * (a + 1) / 2 + a + 1 = (a + 1) * (a + 2) / 2 := by
      have heven1 : 2 ∣ a * (a + 1) := Nat.even_mul_succ_self a |>.two_dvd
      have heven2 : 2 ∣ (a + 1) * (a + 2) := Nat.even_mul_succ_self (a + 1) |>.two_dvd
      have hmul : (a + 1) * (a + 2) = a * (a + 1) + 2 * (a + 1) := by ring
      omega
    have h4 : (a + 1) * (a + 2) / 2 ≤ b * (b + 1) / 2 := Nat.div_le_div_right h2
    omega
  have hs : n₁ + m₁ = n₂ + m₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := hsum (n₁ + m₁) (n₂ + m₂) hlt
      dsimp only [pairNat] at h
      omega
    · have := hsum (n₂ + m₂) (n₁ + m₁) hgt
      dsimp only [pairNat] at h
      omega
  dsimp only [pairNat] at h
  rw [hs] at h
  omega

/-- The real line `ℝ` fails `S₁(Γ, Γ)`: witnessed by complements of compact Cantor cylinder blocks
`F n k = {x ∈ 2^ℕ | (∀ m < k, x (pairNat n m) = false) ∧ x (pairNat n k) = true}` embedded via
`cantorToReal`. -/
private theorem not_s1GammaGamma_real : ¬ SelectionS1 (gammaCovers ℝ) (gammaCovers ℝ) := by
  classical
  intro hR
  let F (n k : ℕ) : Set (ℕ → Bool) :=
    {x | (∀ m < k, x (pairNat n m) = false) ∧ x (pairNat n k) = true}
  have hF_closed : ∀ n k, IsClosed (F n k) := by
    intro n k
    have heq : F n k =
        (⋂ m ∈ Finset.range k, {x : ℕ → Bool | x (pairNat n m) = false}) ∩
        {x : ℕ → Bool | x (pairNat n k) = true} := by
      ext x; simp only [mem_ofPred_eq, Finset.mem_range, mem_inter_iff, mem_iInter, F]
    rw [heq]
    refine (isClosed_biInter fun m _ =>
      isClosed_eq (continuous_apply _) continuous_const).inter
      (isClosed_eq (continuous_apply _) continuous_const)
  have hF_disj : ∀ n k₁ k₂, k₁ ≠ k₂ → Disjoint (F n k₁) (F n k₂) := by
    intro n k₁ k₂ hne
    rw [Set.disjoint_left]
    intro x hx₁ hx₂
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact Bool.false_ne_true ((hx₂.1 k₁ hlt).symm.trans hx₁.2)
    · exact Bool.false_ne_true ((hx₁.1 k₂ hgt).symm.trans hx₂.2)
  have hF_ne : ∀ n k, (F n k).Nonempty := by
    intro n k
    refine ⟨fun i => decide (i = pairNat n k), fun m hm => ?_, by simp only [decide_true]⟩
    simp only [decide_eq_false_iff_not]
    intro heq
    have := (pairNat_injective heq).2
    omega
  let V (n k : ℕ) : Set ℝ := (cantorToReal '' F n k)ᶜ
  have hV_cov : ∀ n, range (V n) ∈ gammaCovers ℝ := by
    intro n
    have hV_inj : Function.Injective (V n) := by
      intro k₁ k₂ heq
      by_contra hne
      obtain ⟨x, hx⟩ := hF_ne n k₁
      have hmem : cantorToReal x ∈ cantorToReal '' F n k₁ := ⟨x, hx, rfl⟩
      have himg : cantorToReal '' F n k₁ = cantorToReal '' F n k₂ := compl_injective heq
      rw [himg] at hmem
      obtain ⟨y, hy, hxy⟩ := hmem
      have hxy' : y = x := injective_cantorToReal hxy
      exact Set.disjoint_left.mp (hF_disj n k₁ k₂ hne) hx (hxy' ▸ hy)
    refine mk_mem_gammaCovers (infinite_range_of_injective hV_inj) ?_ ?_ ?_
    · rintro _ ⟨k, rfl⟩
      exact ((hF_closed n k).isCompact.image continuous_cantorToReal).isClosed.isOpen_compl
    · rintro ⟨k, hk⟩
      obtain ⟨x, hx⟩ := hF_ne n k
      have : cantorToReal x ∈ V n k := hk.symm ▸ mem_univ _
      exact this ⟨x, hx, rfl⟩
    · intro r
      by_cases hr : ∃ x, cantorToReal x = r
      · obtain ⟨x, rfl⟩ := hr
        have hsub : {W ∈ range (V n) | cantorToReal x ∉ W} ⊆
            (V n) '' {k : ℕ | x ∈ F n k} := by
          rintro _ ⟨⟨k, rfl⟩, hnot⟩
          simp only [V, mem_compl_iff, not_not] at hnot
          obtain ⟨y, hy, hxy⟩ := hnot
          exact ⟨k, injective_cantorToReal hxy ▸ hy, rfl⟩
        have hsubsing : {k : ℕ | x ∈ F n k}.Subsingleton := fun k₁ hk₁ k₂ hk₂ => by
          by_contra hne
          exact Set.disjoint_left.mp (hF_disj n k₁ k₂ hne) hk₁ hk₂
        exact (hsubsing.finite.image (V n)).subset hsub
      · have hempty : {W ∈ range (V n) | r ∉ W} = ∅ := by
          ext W
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and, not_not]
          rintro ⟨k, rfl⟩ ⟨x, _, hxr⟩
          exact hr ⟨x, hxr⟩
        rw [hempty]; exact finite_empty
  obtain ⟨W, hWmem, hWgam⟩ := hR (fun n => range (V n)) hV_cov
  choose k hk using hWmem
  -- Construct `x : ℕ → Bool` belonging to `F n (k n)` for EVERY `n : ℕ`!
  let x : ℕ → Bool := fun i =>
    if h : ∃ n, i = pairNat n (k n) then true else false
  have hx_mem : ∀ n, x ∈ F n (k n) := by
    intro n
    refine ⟨fun m hm => ?_, ?_⟩
    · dsimp only [x]
      rw [dite_eq_right]
      rintro ⟨n', hn'⟩
      have ⟨hn, hmk⟩ := pairNat_injective hn'
      subst hn
      omega
    · dsimp only [x]
      rw [dite_eq_left ⟨n, rfl⟩]
  have hnot_all : ∀ A ∈ range W, cantorToReal x ∉ A := by
    rintro _ ⟨n, rfl⟩
    rw [← hk n]
    exact fun h => h ⟨x, hx_mem n, rfl⟩
  have hfin : (range W).Finite := by
    have heq : {A ∈ range W | cantorToReal x ∉ A} = range W :=
      sep_eq_self_iff_mem_true.mpr hnot_all
    rw [← heq]
    exact hWgam.2.finite_missing (cantorToReal x)
  exact hWgam.2.infinite hfin

/-- Under CH (`𝔠 = ℵ₁`), `add(S₁(Γ, Γ)) = 𝔟` (`TBE-OP-1002`). -/
theorem addS1GammaGammaEqualsB_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    AddS1GammaGammaEqualsB := by
  dsimp only [AddS1GammaGammaEqualsB]
  rw [boundingNumber_eq_aleph_one_of_ch hCH]
  let S : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ X ∈ ℱ, SelectionS1 (gammaCovers X) (gammaCovers X)) ∧
      ¬ SelectionS1 (gammaCovers ↥(⋃₀ ℱ)) (gammaCovers ↥(⋃₀ ℱ)) ∧ #ℱ = κ}
  -- Upper bound: the family of singletons `{{r} | r : ℝ}` has cardinality `𝔠 = ℵ₁`,
  -- each singleton satisfies `S₁(Γ, Γ)` vacuously, and their union `univ ≃ₜ ℝ` fails `S₁(Γ, Γ)`.
  have hmem : ℵ₁ ∈ S := by
    let ℱ : Set (Set ℝ) := range fun r : ℝ => ({r} : Set ℝ)
    refine ⟨ℱ, ?_, ?_, ?_⟩
    · rintro _ ⟨r, rfl⟩ 𝒰 h𝒰
      exfalso
      exact (h𝒰 0).2.infinite (Set.toFinite _)
    · have huniv : ⋃₀ ℱ = (Set.univ : Set ℝ) := by
        ext r; simp only [sUnion_range, mem_iUnion, mem_singleton_iff, exists_eq', mem_univ, ℱ]
      intro hs1
      let e : ↥(⋃₀ ℱ) ≃ₜ ℝ :=
        { toFun := Subtype.val
          invFun := fun r => ⟨r, huniv.symm ▸ mem_univ r⟩
          left_inv := fun _ => rfl
          right_inv := fun _ => rfl
          continuous_toFun := continuous_subtypeVal
          continuous_invFun := continuous_id.subtype_mk _ }
      exact not_s1GammaGamma_real (s1GammaGamma_of_homeomorph e hs1)
    · have hcard : #ℱ = #ℝ :=
        Cardinal.mk_range_eq (fun r : ℝ => ({r} : Set ℝ)) singleton_injective
      rw [hcard, Cardinal.mk_real, hCH]
  refine le_antisymm (csInf_le (OrderBot.bddBelow S) hmem) ?_
  refine le_csInf ⟨ℵ₁, hmem⟩ ?_
  rintro κ ⟨ℱ, hℱs1, hℱnot, rfl⟩
  by_contra hlt
  have hlt' : #ℱ < ℵ₁ := not_le.mp hlt
  rw [← Cardinal.succ_aleph0] at hlt'
  have hle : #ℱ ≤ ℵ₀ := Order.le_of_lt_succ hlt'
  have hcount : ℱ.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle
  exact hℱnot (s1GammaGamma_countable_sUnion hcount hℱs1)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5DGamma

end
end _Consolidated_002

-- Source: AgySetTheoryWave7CSierpinski.lean
section _Consolidated_003

/-!
# Wave 7C: CH Sierpiński sets, Borel Menger conjecture, cofinality bounds, and real convergence

This module resolves four open set-theoretic analysis and selection-principle problems under CH
(`𝔠 = ℵ₁`):

1. `TBE-OP-0205` (`HurewiczConsistentlyProductive`, refuted under CH): an `ω₁`-recursion under CH
   builds two Sierpiński sets `X, Y ⊆ (0, 1/2)` with `X + Y = (0, 1) \ ℚ`. By Borel–Cantelli,
   every Sierpiński set in `(0, 1/2)` is Hurewicz (`U_fin(𝒪, Γ)`), while composing addition with
   the continuous Gauss continued-fraction map `cf : (0, 1) \ ℚ → (ℕ → ℕ)` maps `↥X × ↥Y`
   continuously onto a family dominating every `g : ℕ → ℕ`, refuting `IsHurewiczSpace (↥X × ↥Y)`.
2. `TBE-OP-0105` (`BorelConjectureForSfinBorel`, refuted under CH): the same uncountable
   Sierpiński set `X ⊆ (0, 1/2)` satisfies the Borel Menger property `S_fin(ℬ, ℬ)` by Borel–Cantelli
   applied to Lebesgue-measurable lifts of countable Borel covers of `↥X`.
3. `TBE-OP-2172` (`CofCovMeagreLessThanCofAddMeagre`, refuted under CH): under CH, Baire category
   gives `ℵ₁ ≤ add(ℳ) ≤ cov(ℳ) ≤ 𝔠 = ℵ₁`, hence `cov(ℳ).ord.cof = add(ℳ).ord.cof`.
4. `TBE-OP-2622` (`CofCovNullLessThanCofAddNull`, refuted under CH): under CH, countable
   additivity of Lebesgue measure gives `ℵ₁ ≤ add(𝒩) ≤ cov(𝒩) ≤ 𝔠 = ℵ₁`, hence equal cofinalities.
5. `TBE-OP-2175` (`RealConvergenceNumberEqualsTowerNumber`, under CH): an additional CH proof for a
   problem already settled on main. Bolzano–Weierstrass
   diagonalization gives `ℵ₁ ≤ realConvNumber`, while `{0, 1}^ℕ` yields
   `realConvNumber ≤ 𝔠 = ℵ₁ = 𝔱`.

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace MeasureTheory
open TopologyByExample.OpenProblems TopologyByExample.SelectionPrinciples
open scoped Cardinal ENNReal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7CSierpinski

private theorem mk_omegaOne : #(TopologyByExample.OmegaOne) = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #(TopologyByExample.OmegaOne) =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem exists_surj_of_le {α β : Type} [Nonempty α] (h : #α ≤ #β) :
    ∃ f : β → α, Surjective f := by
  obtain ⟨g⟩ := (Cardinal.le_def α β).mp h
  exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩

/-! ### Part 1: Pair of CH Sierpiński sets with sum `(0, 1) \ ℚ` -/

/-- The irrational numbers in `(0, 1)`. -/
private abbrev IrrUnit : Set ℝ :=
  {x : ℝ | 0 < x ∧ x < 1 ∧ x ∉ Set.range ((↑) : ℚ → ℝ)}

/-- A subset `X ⊆ (0, 1/2)` is a Sierpiński set if it is uncountable and meets every Lebesgue null
set in a countable set. -/
private def IsSierpinskiInHalf (X : Set ℝ) : Prop :=
  X ⊆ Set.Ioo (0 : ℝ) (1 / 2) ∧ ¬ X.Countable ∧
    ∀ N : Set ℝ, volume N = 0 → (X ∩ N).Countable

private theorem card_nullGDelta_le_continuum :
    #{G : Set ℝ | volume G = 0 ∧ ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ G = ⋂ n, U n} ≤ 𝔠 := by
  let B : Set (Set ℝ) :=
    Set.range (fun p : ℚ × ℚ => Set.Ioo (p.1 : ℝ) (p.2 : ℝ))
  have hBc : B.Countable := Set.countable_range _
  have hBopen : ∀ U : Set ℝ, IsOpen U → U = ⋃ I ∈ {I ∈ B | I ⊆ U}, I := fun U hUo => by
    ext x
    simp only [mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hx
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo x hx
      obtain ⟨q₁, hq₁l, hq₁r⟩ := exists_rat_btwn (sub_lt_self x hε)
      obtain ⟨q₂, hq₂l, hq₂r⟩ := exists_rat_btwn (lt_add_of_pos_right x hε)
      refine ⟨Set.Ioo (q₁ : ℝ) (q₂ : ℝ), ⟨⟨(q₁, q₂), rfl⟩, ?_⟩, hq₁r, hq₂l⟩
      intro y ⟨hy1, hy2⟩
      apply hball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
    · rintro ⟨I, ⟨_, hIU⟩, hxI⟩
      exact hIU hxI
  have hOpen_le : #{U : Set ℝ | IsOpen U} ≤ 𝔠 := by
    let φ : {U : Set ℝ // IsOpen U} → Set B := fun U => {I : B | I.val ⊆ U.val}
    have hφ : Injective φ := fun U₁ U₂ h => by
      apply Subtype.ext
      rw [hBopen U₁.val U₁.property, hBopen U₂.val U₂.property]
      ext x
      simp only [mem_iUnion, mem_ofPred_eq]
      constructor
      · rintro ⟨I, ⟨hIB, hIU⟩, hxI⟩
        have hmem : (⟨I, hIB⟩ : B) ∈ φ U₁ := hIU
        rw [h] at hmem
        exact ⟨I, ⟨hIB, hmem⟩, hxI⟩
      · rintro ⟨I, ⟨hIB, hIU⟩, hxI⟩
        have hmem : (⟨I, hIB⟩ : B) ∈ φ U₂ := hIU
        rw [← h] at hmem
        exact ⟨I, ⟨hIB, hmem⟩, hxI⟩
    have hBle : #B ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hBc
    refine (Cardinal.mk_le_of_injective hφ).trans ?_
    rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) hBle
  let ψ : (ℕ → {U : Set ℝ // IsOpen U}) → Set ℝ := fun f => ⋂ n, (f n).val
  have hsub : {G : Set ℝ | volume G = 0 ∧ ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ G = ⋂ n, U n} ⊆
      Set.range ψ := by
    rintro G ⟨_, U, hUo, rfl⟩
    exact ⟨fun n => ⟨U n, hUo n⟩, rfl⟩
  refine (Cardinal.mk_le_mk_of_subset hsub).trans (Cardinal.mk_range_le.trans ?_)
  simp only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat]
  have hpow : #{U : Set ℝ // IsOpen U} ^ (ℵ₀ : Cardinal.{0}) ≤ 𝔠 ^ (ℵ₀ : Cardinal.{0}) :=
    Cardinal.power_le_power_right hOpen_le
  refine hpow.trans ?_
  rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]

private theorem exists_null_gdelta_superset {N : Set ℝ} (hN : volume N = 0) :
    ∃ G : Set ℝ, N ⊆ G ∧ volume G = 0 ∧ ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ G = ⋂ n, U n := by
  have hopen : ∀ n : ℕ, ∃ U : Set ℝ, N ⊆ U ∧ IsOpen U ∧
      volume U < ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := fun n => by
    have hpos : volume N < ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := by
      rw [hN]
      exact ENNReal.inv_pos.mpr (ENNReal.natCast_ne_top _)
    exact N.exists_isOpen_lt_of_lt ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ hpos
  choose U hNU hUo hUvol using hopen
  refine ⟨⋂ n, U n, Set.subset_iInter hNU, ?_, U, hUo, rfl⟩
  refine le_antisymm ?_ bot_le
  refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
  rw [zero_add]
  obtain ⟨n, hn⟩ := ENNReal.exists_inv_nat_lt
    (show (ε : ℝ≥0∞) ≠ 0 from ENNReal.coe_ne_zero.mpr hε.ne')
  have h1 : volume (⋂ k, U k) ≤ volume (U n) := measure_mono (Set.iInter_subset U n)
  have h2 : volume (U n) < ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ := hUvol n
  have h3 : ((n + 1 : ℕ) : ℝ≥0∞)⁻¹ ≤ (n : ℝ≥0∞)⁻¹ := by
    by_cases hn0 : n = 0
    · subst hn0; simp only [zero_add, Nat.cast_one, inv_one, CharP.cast_eq_zero, ENNReal.inv_zero,
        le_top]
    · exact ENNReal.inv_le_inv.mpr (by exact_mod_cast Nat.le_succ n)
  exact h1.trans (h2.le.trans (h3.trans hn.le))

private theorem exists_sierpinski_pair_sum_irrational_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ X Y : Set ℝ, IsSierpinskiInHalf X ∧ IsSierpinskiInHalf Y ∧
      {z : ℝ | ∃ x ∈ X, ∃ y ∈ Y, z = x + y} = IrrUnit := by
  let NullG :=
    {G : Set ℝ // volume G = 0 ∧ ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ G = ⋂ n, U n}
  have hNull_ne : Nonempty NullG :=
    ⟨⟨∅, measure_empty, fun _ => ∅, fun _ => isOpen_empty, by ext; simp⟩⟩
  have hNull_le : #NullG ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch]
    exact card_nullGDelta_le_continuum
  obtain ⟨eN, heN⟩ := exists_surj_of_le hNull_le
  have hIrr_ne : Nonempty IrrUnit := by
    refine ⟨⟨Real.sqrt 2 / 2, by positivity, ?_, ?_⟩⟩
    · have h2 : Real.sqrt 2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
      linarith
    · rintro ⟨q, hq⟩
      have hsq : Real.sqrt 2 = ((2 * q : ℚ) : ℝ) := by push_cast; linarith
      exact irrational_sqrt_two ⟨2 * q, hsq.symm⟩
  have hIrr_le : #IrrUnit ≤ #TopologyByExample.OmegaOne := by
    rw [mk_omegaOne, ← hch, ← Cardinal.mk_real]
    exact Cardinal.mk_subtype_le _
  obtain ⟨eR, heR⟩ := exists_surj_of_le hIrr_le
  have hstep : ∀ (α : TopologyByExample.OmegaOne) (prev : ∀ β < α, ℝ × ℝ),
      ∃ p : ℝ × ℝ,
        p.1 ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧ p.2 ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧
        p.1 + p.2 = (eR α).val ∧
        (∀ β < α, p.1 ∉ (eN β).val ∧ p.2 ∉ (eN β).val) ∧
        (∀ β (hβ : β < α), p.1 ≠ (prev β hβ).1 ∧ p.2 ≠ (prev β hβ).2 ∧
          p.1 + (prev β hβ).2 ∉ Set.range ((↑) : ℚ → ℝ) ∧
          (prev β hβ).1 + p.2 ∉ Set.range ((↑) : ℚ → ℝ)) := by
    intro α prev
    let r : ℝ := (eR α).val
    have hr0 : 0 < r := (eR α).property.1
    have hr1 : r < 1 := (eR α).property.2.1
    let a : ℝ := max 0 (r - 1 / 2)
    let b : ℝ := min (1 / 2) r
    have hab : a < b := by
      simp only [a, b, lt_min_iff, max_lt_iff]
      exact ⟨⟨by norm_num, by linarith⟩, ⟨hr0, by linarith⟩⟩
    have hIio := TopologyByExample.OmegaOne.countable_Iio α
    have : Countable (Set.Iio α) := hIio.to_subtype
    let M₁ : Set ℝ := ⋃ β : Set.Iio α, (eN β.val).val
    let M₂ : Set ℝ := (fun x => r - x) ⁻¹' M₁
    let Q₀ : Set ℝ :=
      Set.range (fun β : Set.Iio α => (prev β.val β.property).1) ∪
      Set.range (fun β : Set.Iio α => r - (prev β.val β.property).2)
    let Q₁ : Set ℝ := ⋃ β : Set.Iio α, ⋃ q : ℚ, {(q : ℝ) - (prev β.val β.property).2}
    let Q₂ : Set ℝ := ⋃ β : Set.Iio α, ⋃ q : ℚ, {r + (prev β.val β.property).1 - (q : ℝ)}
    have hM₁ : volume M₁ = 0 := measure_iUnion_null fun β => (eN β.val).property.1
    have hM₂ : volume M₂ = 0 := by
      have h1 : M₂ = (fun x : ℝ => (-1 : ℝ) * x) ⁻¹' ((fun x : ℝ => x + r) ⁻¹' M₁) := by
        ext x; simp only [sub_eq_add_neg, mem_preimage, neg_mul, one_mul, neg_preimage,
            Set.mem_neg, add_comm, M₂]
      rw [h1, Real.volume_preimage_mul_left (by norm_num : (-1 : ℝ) ≠ 0),
        measure_preimage_add_right, hM₁, mul_zero]
    have hQ₀ : volume Q₀ = 0 :=
      ((Set.countable_range _).union (Set.countable_range _)).measure_zero _
    have hQ₁ : volume Q₁ = 0 :=
      (Set.countable_iUnion fun _ => Set.countable_iUnion fun _ =>
        Set.countable_singleton _).measure_zero _
    have hQ₂ : volume Q₂ = 0 :=
      (Set.countable_iUnion fun _ => Set.countable_iUnion fun _ =>
        Set.countable_singleton _).measure_zero _
    let Bad : Set ℝ := M₁ ∪ M₂ ∪ Q₀ ∪ Q₁ ∪ Q₂
    have hBad : volume Bad = 0 :=
      measure_union_null (measure_union_null (measure_union_null (measure_union_null hM₁ hM₂)
        hQ₀) hQ₁) hQ₂
    have hJpos : 0 < volume (Set.Ioo a b) := by
      rw [Real.volume_Ioo]
      exact ENNReal.ofReal_pos.mpr (sub_pos.mpr hab)
    have hne : (Set.Ioo a b \ Bad).Nonempty := by
      by_contra hemp
      have hsub : Set.Ioo a b ⊆ Bad := Set.sdiff_eq_empty.mp (Set.not_nonempty_iff_eq_empty.mp hemp)
      exact hJpos.ne' (measure_mono_null hsub hBad)
    obtain ⟨x, ⟨hax, hxb⟩, hxBad⟩ := hne
    have hx0 : 0 < x := lt_of_le_of_lt (le_max_left _ _) hax
    have hx1 : x < 1 / 2 := lt_of_lt_of_le hxb (min_le_left _ _)
    have hy0 : 0 < r - x := sub_pos.mpr (lt_of_lt_of_le hxb (min_le_right _ _))
    have hy1 : r - x < 1 / 2 := by
      have : r - 1 / 2 < x := lt_of_le_of_lt (le_max_right _ _) hax
      linarith
    refine ⟨(x, r - x), ⟨hx0, hx1⟩, ⟨hy0, hy1⟩, by ring,
      fun β hβ => ⟨?_, ?_⟩, fun β hβ => ⟨?_, ?_, ?_, ?_⟩⟩
    · intro hm; exact hxBad (Or.inl (Or.inl (Or.inl (Or.inl (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, hm⟩)))))
    · intro hm; exact hxBad (Or.inl (Or.inl (Or.inl (Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, hm⟩)))))
    · intro h1; exact hxBad (Or.inl (Or.inl (Or.inr (Or.inl ⟨⟨β, hβ⟩, h1.symm⟩))))
    · intro h2
      have h2' : r - (prev β hβ).2 = x := by linarith
      exact hxBad (Or.inl (Or.inl (Or.inr (Or.inr ⟨⟨β, hβ⟩, h2'⟩))))
    · rintro ⟨q, hq⟩
      have hx_eq : x = (q : ℝ) - (prev β hβ).2 := by linarith
      exact hxBad (Or.inl (Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, Set.mem_iUnion.mpr ⟨q, hx_eq⟩⟩)))
    · rintro ⟨q, hq⟩
      have hx_eq : x = r + (prev β hβ).1 - (q : ℝ) := by linarith
      exact hxBad (Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, Set.mem_iUnion.mpr ⟨q, hx_eq⟩⟩))
  let recP : TopologyByExample.OmegaOne → ℝ × ℝ :=
    WellFoundedLT.fix fun α ih => Classical.choose (hstep α ih)
  have hrec : ∀ α : TopologyByExample.OmegaOne,
      (recP α).1 ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧ (recP α).2 ∈ Set.Ioo (0 : ℝ) (1 / 2) ∧
      (recP α).1 + (recP α).2 = (eR α).val ∧
      (∀ β < α, (recP α).1 ∉ (eN β).val ∧ (recP α).2 ∉ (eN β).val) ∧
      (∀ β < α, (recP α).1 ≠ (recP β).1 ∧ (recP α).2 ≠ (recP β).2 ∧
        (recP α).1 + (recP β).2 ∉ Set.range ((↑) : ℚ → ℝ) ∧
        (recP β).1 + (recP α).2 ∉ Set.range ((↑) : ℚ → ℝ)) := by
    intro α
    have hsp := Classical.choose_spec (hstep α (fun β _ => recP β))
    have heq : recP α = Classical.choose (hstep α (fun β _ => recP β)) := by
      conv_lhs => unfold recP
      rw [WellFoundedLT.fix_eq]
    rw [heq]
    exact hsp
  let X : Set ℝ := Set.range (fun α => (recP α).1)
  let Y : Set ℝ := Set.range (fun α => (recP α).2)
  have h1inj : Injective (fun α => (recP α).1) := fun α β h => by
    rcases lt_trichotomy α β with hlt | heq | hgt
    · exact ((hrec β).2.2.2.2 α hlt).1 h.symm |>.elim
    · exact heq
    · exact ((hrec α).2.2.2.2 β hgt).1 h |>.elim
  have h2inj : Injective (fun α => (recP α).2) := fun α β h => by
    rcases lt_trichotomy α β with hlt | heq | hgt
    · exact ((hrec β).2.2.2.2 α hlt).2.1 h.symm |>.elim
    · exact heq
    · exact ((hrec α).2.2.2.2 β hgt).2.1 h |>.elim
  have hXunc : ¬ X.Countable := fun hc => by
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ h1inj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr hc
    exact not_lt_of_ge (mk_omegaOne ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hYunc : ¬ Y.Countable := fun hc => by
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ h2inj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr hc
    exact not_lt_of_ge (mk_omegaOne ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hXnull : ∀ N : Set ℝ, volume N = 0 → (X ∩ N).Countable := fun N hN => by
    obtain ⟨G, hNG, hGvol, U, hUo, hGeq⟩ := exists_null_gdelta_superset hN
    obtain ⟨β, hβ⟩ := heN ⟨G, hGvol, U, hUo, hGeq⟩
    have hsub : X ∩ N ⊆ (fun α => (recP α).1) '' Set.Iic β := by
      rintro _ ⟨⟨α, rfl⟩, hαN⟩
      refine ⟨α, ?_, rfl⟩
      by_contra hlt
      have hβα : β < α := lt_of_not_ge hlt
      have hmem : (recP α).1 ∈ (eN β).val := by rw [hβ]; exact hNG hαN
      exact ((hrec α).2.2.2.1 β hβα).1 hmem
    exact ((TopologyByExample.OmegaOne.countable_Iic β).image _).mono hsub
  have hYnull : ∀ N : Set ℝ, volume N = 0 → (Y ∩ N).Countable := fun N hN => by
    obtain ⟨G, hNG, hGvol, U, hUo, hGeq⟩ := exists_null_gdelta_superset hN
    obtain ⟨β, hβ⟩ := heN ⟨G, hGvol, U, hUo, hGeq⟩
    have hsub : Y ∩ N ⊆ (fun α => (recP α).2) '' Set.Iic β := by
      rintro _ ⟨⟨α, rfl⟩, hαN⟩
      refine ⟨α, ?_, rfl⟩
      by_contra hlt
      have hβα : β < α := lt_of_not_ge hlt
      have hmem : (recP α).2 ∈ (eN β).val := by rw [hβ]; exact hNG hαN
      exact ((hrec α).2.2.2.1 β hβα).2 hmem
    exact ((TopologyByExample.OmegaOne.countable_Iic β).image _).mono hsub
  refine ⟨X, Y, ⟨by rintro _ ⟨α, rfl⟩; exact (hrec α).1, hXunc, hXnull⟩,
    ⟨by rintro _ ⟨α, rfl⟩; exact (hrec α).2.1, hYunc, hYnull⟩, ?_⟩
  ext z
  constructor
  · rintro ⟨_, ⟨α, rfl⟩, _, ⟨β, rfl⟩, rfl⟩
    refine ⟨by linarith [(hrec α).1.1, (hrec β).2.1.1],
      by linarith [(hrec α).1.2, (hrec β).2.1.2], ?_⟩
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact ((hrec β).2.2.2.2 α hlt).2.2.2
    · rw [(hrec α).2.2.1]; exact (eR α).property.2.2
    · exact ((hrec α).2.2.2.2 β hgt).2.2.1
  · intro hz
    obtain ⟨α, hα⟩ := heR ⟨z, hz⟩
    refine ⟨(recP α).1, ⟨α, rfl⟩, (recP α).2, ⟨α, rfl⟩, ?_⟩
    have := (hrec α).2.2.1
    rw [hα] at this
    exact this.symm

/-! ### Part 2: Borel–Cantelli lemma showing every Sierpiński set is Hurewicz and `S_fin(ℬ, ℬ)` -/

/-- Borel–Cantelli extraction for a sequence of countable measurable covers of a Sierpiński set
`X ⊆ (0, 1/2)`. -/
private theorem sierpinski_borel_cantelli {X : Set ℝ} (hX : IsSierpinskiInHalf X)
    (B : ℕ → ℕ → Set ℝ) (hBm : ∀ n k, MeasurableSet (B n k))
    (hBcov : ∀ n, X ⊆ ⋃ k, B n k) :
    ∃ (m : ℕ → ℕ), (X ∩ ⋂ N : ℕ, ⋃ n ≥ N, (X \ ⋃ k ≤ m n, B n k)).Countable := by
  let I : Set ℝ := Set.Ioo (0 : ℝ) (1 / 2)
  have hIvol : volume I ≠ ⊤ := by
    rw [Real.volume_Ioo]
    exact ENNReal.ofReal_ne_top
  have hpick : ∀ n : ℕ, ∃ k : ℕ,
      volume (((⋃ j, B n j) \ (⋃ j ≤ k, B n j)) ∩ I) < ((2 : ℝ≥0∞) ^ (n + 1))⁻¹ := by
    intro n
    let A : ℕ → Set ℝ := fun k => (⋃ j ≤ k, B n j) ∩ I
    have hAmono : Monotone A := fun a b hab x ⟨hx1, hxI⟩ =>
      ⟨Set.mem_iUnion₂.mpr (let ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.mp hx1; ⟨j, hj.trans hab, hxj⟩),
        hxI⟩
    have hAunion : ⋃ k, A k = (⋃ j, B n j) ∩ I := by
      ext x
      simp only [A, mem_iUnion, mem_inter_iff]
      constructor
      · rintro ⟨k, ⟨j, _, hxj⟩, hxI⟩; exact ⟨⟨j, hxj⟩, hxI⟩
      · rintro ⟨⟨j, hxj⟩, hxI⟩; exact ⟨j, ⟨j, le_rfl, hxj⟩, hxI⟩
    have htend : Tendsto (fun k => volume (A k)) atTop (𝓝 (volume ((⋃ j, B n j) ∩ I))) := by
      rw [← hAunion]
      exact MeasureTheory.tendsto_measure_iUnion_atTop hAmono
    have hfin : volume ((⋃ j, B n j) ∩ I) ≠ ⊤ :=
      ne_top_of_le_ne_top hIvol (measure_mono Set.inter_subset_right)
    have hsub_tend : Tendsto (fun k => volume ((⋃ j, B n j) ∩ I) - volume (A k)) atTop (𝓝 0) := by
      have := ENNReal.Tendsto.sub htend tendsto_const_nhds (Or.inr hfin)
      have h0 : volume ((⋃ j, B n j) ∩ I) - volume ((⋃ j, B n j) ∩ I) = 0 := tsub_self _
      -- Wait: order is const - A k:
      have hsub2 := ENNReal.Tendsto.sub tendsto_const_nhds htend (Or.inl hfin)
      rwa [h0] at hsub2
    have hpos : (0 : ℝ≥0∞) < ((2 : ℝ≥0∞) ^ (n + 1))⁻¹ :=
      ENNReal.inv_pos.mpr (ENNReal.pow_ne_top (by norm_num))
    obtain ⟨k, hk⟩ := (hsub_tend.eventually (gt_mem_nhds hpos)).exists
    refine ⟨k, ?_⟩
    have hAmeas : MeasurableSet (A k) :=
      (MeasurableSet.biUnion (Set.to_countable _) fun j _ => hBm n j).inter measurableSet_Ioo
    have hAsub : A k ⊆ (⋃ j, B n j) ∩ I := fun x ⟨hx1, hxI⟩ =>
      ⟨let ⟨j, _, hxj⟩ := Set.mem_iUnion₂.mp hx1; Set.mem_iUnion.mpr ⟨j, hxj⟩, hxI⟩
    have hAfin : volume (A k) ≠ ⊤ := ne_top_of_le_ne_top hfin (measure_mono hAsub)
    have hdiff_eq : ((⋃ j, B n j) \ (⋃ j ≤ k, B n j)) ∩ I = ((⋃ j, B n j) ∩ I) \ A k := by
      ext x; simp [A]; tauto
    rw [hdiff_eq, measure_sdiff hAsub hAmeas.nullMeasurableSet hAfin]
    exact hk
  choose m hm using hpick
  let E : ℕ → Set ℝ := fun n => ((⋃ j, B n j) \ (⋃ j ≤ m n, B n j)) ∩ I
  have hNull : volume (⋂ N : ℕ, ⋃ n ≥ N, E n) = 0 := by
    refine le_antisymm ?_ bot_le
    refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
    rw [zero_add]
    have htail : Tendsto (fun N : ℕ => ∑' n : ℕ, ((2 : ℝ≥0∞) ^ (N + n + 1))⁻¹) atTop (𝓝 0) := by
      have hgeom : ∀ N : ℕ, (∑' n : ℕ, ((2 : ℝ≥0∞) ^ (N + n + 1))⁻¹) = ((2 : ℝ≥0∞) ^ N)⁻¹ := by
        intro N
        have hfac : ∀ n : ℕ, ((2 : ℝ≥0∞) ^ (N + n + 1))⁻¹ =
            ((2 : ℝ≥0∞) ^ N)⁻¹ * ((2 : ℝ≥0∞)⁻¹ * ((2 : ℝ≥0∞)⁻¹) ^ n) := fun n => by
          rw [ENNReal.inv_pow, ENNReal.inv_pow, pow_add, pow_add, pow_one, mul_assoc]
          ring
        simp_rw [hfac, ENNReal.tsum_mul_left]
        rw [ENNReal.tsum_geometric]
        have h1 : (1 - (2 : ℝ≥0∞)⁻¹)⁻¹ = 2 := by
          have hhalf : (1 : ℝ≥0∞) - 2⁻¹ = 2⁻¹ := by
            rw [ENNReal.sub_eq_of_eq_add (by simp)]
            exact ENNReal.inv_two_add_inv_two.symm
          rw [hhalf, inv_inv]
        rw [h1, ENNReal.inv_mul_cancel (by norm_num) (by norm_num), mul_one]
      simp_rw [hgeom]
      have hlt1 : (2 : ℝ≥0∞)⁻¹ < 1 := ENNReal.inv_lt_one.mpr (by norm_num)
      have := ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one hlt1
      simpa only [ENNReal.inv_pow] using this
    obtain ⟨N, hN⟩ := (htail.eventually (gt_mem_nhds (ENNReal.coe_pos.mpr hε))).exists
    have h1 : volume (⋂ M : ℕ, ⋃ n ≥ M, E n) ≤ volume (⋃ n ≥ N, E n) :=
      measure_mono (Set.iInter_subset _ N)
    have h2 : volume (⋃ n ≥ N, E n) ≤ ∑' n : ℕ, volume (E (N + n)) := by
      have heq : (⋃ n ≥ N, E n) = ⋃ n : ℕ, E (N + n) := by
        ext x
        simp only [mem_iUnion]
        exact ⟨fun ⟨n, hn, hx⟩ => ⟨n - N, by rwa [Nat.add_sub_of_le hn]⟩,
          fun ⟨k, hx⟩ => ⟨N + k, Nat.le_add_right _ _, hx⟩⟩
      rw [heq]
      exact measure_iUnion_le _
    have h3 : (∑' n : ℕ, volume (E (N + n))) ≤ ∑' n : ℕ, ((2 : ℝ≥0∞) ^ (N + n + 1))⁻¹ :=
      tsum_le_tsum fun n => (hm (N + n)).le
    exact h1.trans (h2.trans (h3.trans hN.le))
  refine ⟨m, (hX.2.2 _ hNull).mono ?_⟩
  rintro x ⟨hxX, hxBad⟩
  refine ⟨hxX, Set.mem_iInter.mpr fun N => ?_⟩
  obtain ⟨n, hnN, _, hxnot⟩ := Set.mem_iUnion₂.mp (Set.mem_iInter.mp hxBad N)
  exact Set.mem_iUnion₂.mpr ⟨n, hnN, ⟨hBcov n hxX, hxnot⟩, hX.1 hxX⟩

private theorem isHurewiczSpace_of_sierpinski {X : Set ℝ} (hX : IsSierpinskiInHalf X) :
    IsHurewiczSpace ↥X := by
  intro 𝒰 h𝒰
  have hsub_cnt : ∀ n : ℕ, ∃ (U : ℕ → Set ↥X),
      (∀ k, U k ∈ 𝒰 n) ∧ (⋃ k, U k) = Set.univ := fun n => by
    obtain ⟨𝒞, h𝒞cnt, h𝒞cov⟩ := TopologicalSpace.isOpen_iUnion_countable
      (fun u : 𝒰 n => u.val) (fun u => (h𝒰 n).1.isOpen u.val u.property)
    have hcov_all : (⋃ u : 𝒰 n, u.val) = Set.univ := by
      ext x
      obtain ⟨V, hV, hxV⟩ := (h𝒰 n).1.covers x
      exact ⟨fun _ => mem_univ _, fun _ => Set.mem_iUnion.mpr ⟨⟨V, hV⟩, hxV⟩⟩
    have h𝒞ne : 𝒞.Nonempty := by
      by_contra hemp
      have h0 : 𝒞 = ∅ := Set.not_nonempty_iff_eq_empty.mp hemp
      rw [h0] at h𝒞cov
      have hneX : X.Nonempty := by
        by_contra hXe; exact hX.2.1 (Set.not_nonempty_iff_eq_empty.mp hXe ▸ Set.countable_empty)
      obtain ⟨x, hxX⟩ := hneX
      have : (⟨x, hxX⟩ : ↥X) ∈ (∅ : Set ↥X) := by
        have := hcov_all ▸ mem_univ (⟨x, hxX⟩ : ↥X)
        rw [← h𝒞cov] at this
        simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty] at this
      exact this
    have : Countable 𝒞 := h𝒞cnt.to_subtype
    have : Nonempty 𝒞 := h𝒞ne.to_subtype
    obtain ⟨g, hg⟩ := exists_surjective_nat 𝒞
    refine ⟨fun k => (g k).val.val, fun k => (g k).val.property, ?_⟩
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    have hx : x ∈ ⋃ u ∈ 𝒞, u.val := h𝒞cov.symm ▸ hcov_all ▸ mem_univ x
    obtain ⟨u, hu𝒞, hxu⟩ := Set.mem_iUnion₂.mp hx
    obtain ⟨k, hk⟩ := hg ⟨u, hu𝒞⟩
    exact ⟨k, by rwa [hk]⟩
  choose U hUmem hUcov using hsub_cnt
  have hlift : ∀ n k, ∃ W : Set ℝ, IsOpen W ∧ U n k = ((↑) : ↥X → ℝ) ⁻¹' W := fun n k => by
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp ((h𝒰 n).1.isOpen (U n k) (hUmem n k))
    exact ⟨W, hWo, hWeq.symm⟩
  choose W hWo hWeq using hlift
  obtain ⟨m, hEcnt⟩ := sierpinski_borel_cantelli hX W (fun n k => (hWo n k).measurableSet)
    (fun n x hxX => by
      have : (⟨x, hxX⟩ : ↥X) ∈ ⋃ k, U n k := hUcov n ▸ mem_univ _
      obtain ⟨k, hk⟩ := Set.mem_iUnion.mp this
      rw [hWeq n k] at hk
      exact Set.mem_iUnion.mpr ⟨k, hk⟩)
  let E : Set ↥X := {x : ↥X | x.val ∈ X ∩ ⋂ N : ℕ, ⋃ n ≥ N, (X \ ⋃ k ≤ m n, W n k)}
  have hEcnt' : E.Countable := hEcnt.preimage Subtype.val_injective
  have hEcov : ∀ n (x : ↥X), ∃ V ∈ 𝒰 n, x ∈ V := fun n x => (h𝒰 n).1.covers x
  choose covPt hcovPt_mem hcovPt_in using hEcov
  have hEenum : ∃ eE : ℕ → ↥X, ∀ x ∈ E, ∃ i, eE i = x := by
    by_cases hne : E.Nonempty
    · have : Countable E := hEcnt'.to_subtype
      have : Nonempty E := hne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_nat E
      exact ⟨fun i => (g i).val, fun x hx =>
        let ⟨i, hi⟩ := hg ⟨x, hx⟩; ⟨i, congrArg Subtype.val hi⟩⟩
    · have hneX : X.Nonempty := by
        by_contra hXe; exact hX.2.1 (Set.not_nonempty_iff_eq_empty.mp hXe ▸ Set.countable_empty)
      obtain ⟨x₀, hx₀⟩ := hneX
      exact ⟨fun _ => ⟨x₀, hx₀⟩, fun x hx => (hne ⟨x, hx⟩).elim⟩
  obtain ⟨eE, heE⟩ := hEenum
  classical
  let baseF (n : ℕ) : Finset (Set ↥X) :=
    (Finset.range (m n + 1)).image (U n) ∪ (Finset.range (n + 1)).image (fun i => covPt n (eE i))
  have hbase_sub : ∀ n, (↑(baseF n) : Set (Set ↥X)) ⊆ 𝒰 n := fun n V hV => by
    simp only [baseF, Finset.coe_union, Finset.coe_image, mem_union, mem_image] at hV
    rcases hV with ⟨k, _, rfl⟩ | ⟨i, _, rfl⟩
    · exact hUmem n k
    · exact hcovPt_mem n (eE i)
  have hmiss : ∀ (n : ℕ) (F : Finset (Set ↥X)), (↑F : Set (Set ↥X)) ⊆ 𝒰 n →
      ∃ w : ↥X, w ∉ ⋃₀ (↑F : Set (Set ↥X)) := fun n F hF => by
    have hne : ⋃₀ (↑F : Set (Set ↥X)) ≠ Set.univ := (h𝒰 n).2 F hF
    by_contra hall
    push Not at hall
    exact hne (Set.eq_univ_iff_forall.mpr hall)
  let recStep (n : ℕ) (prev : ∀ j < n, {F : Finset (Set ↥X) // (↑F : Set (Set ↥X)) ⊆ 𝒰 j}) :
      {F : Finset (Set ↥X) // (↑F : Set (Set ↥X)) ⊆ 𝒰 n} :=
    let extra : Finset (Set ↥X) :=
      (Finset.univ : Finset (Fin n)).image fun j =>
        covPt n
          (Classical.choose (hmiss j.val (prev j.val j.isLt).val (prev j.val j.isLt).property))
    ⟨baseF n ∪ extra, by
      rw [Finset.coe_union]
      refine Set.union_subset (hbase_sub n) ?_
      rintro _ hmem
      simp only [extra, Finset.coe_image, mem_image] at hmem
      obtain ⟨j, _, rfl⟩ := hmem
      exact hcovPt_mem n _⟩
  let ℱfin : ∀ n : ℕ, {F : Finset (Set ↥X) // (↑F : Set (Set ↥X)) ⊆ 𝒰 n} :=
    WellFoundedLT.fix recStep
  have hℱeq : ∀ n, (ℱfin n).val = baseF n ∪
      (Finset.univ : Finset (Fin n)).image (fun j =>
        covPt n
          (Classical.choose (hmiss j.val (ℱfin j.val).val (ℱfin j.val).property))) := fun n => by
    conv_lhs => unfold ℱfin
    rw [WellFoundedLT.fix_eq]
  have hℱinj : Injective (fun n => ⋃₀ (↑(ℱfin n).val : Set (Set ↥X))) := fun i j hij => by
    dsimp only at hij
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · let w := Classical.choose (hmiss i (ℱfin i).val (ℱfin i).property)
      have hw_not : w ∉ ⋃₀ (↑(ℱfin i).val : Set (Set ↥X)) :=
        Classical.choose_spec (hmiss i (ℱfin i).val (ℱfin i).property)
      have hw_in : w ∈ ⋃₀ (↑(ℱfin j).val : Set (Set ↥X)) := by
        refine Set.mem_sUnion.mpr ⟨covPt j w, ?_, hcovPt_in j w⟩
        rw [hℱeq j]
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨⟨i, hlt⟩, Finset.mem_univ _, rfl⟩)
      rw [← hij] at hw_in
      exact hw_not hw_in
    · let w := Classical.choose (hmiss j (ℱfin j).val (ℱfin j).property)
      have hw_not : w ∉ ⋃₀ (↑(ℱfin j).val : Set (Set ↥X)) :=
        Classical.choose_spec (hmiss j (ℱfin j).val (ℱfin j).property)
      have hw_in : w ∈ ⋃₀ (↑(ℱfin i).val : Set (Set ↥X)) := by
        refine Set.mem_sUnion.mpr ⟨covPt i w, ?_, hcovPt_in i w⟩
        rw [hℱeq i]
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨⟨j, hgt⟩, Finset.mem_univ _, rfl⟩)
      rw [hij] at hw_in
      exact hw_not hw_in
  have hmem_fin : ∀ x : ↥X, ∃ N : ℕ, ∀ n ≥ N, x ∈ ⋃₀ (↑(ℱfin n).val : Set (Set ↥X)) := fun x => by
    by_cases hxE : x ∈ E
    · obtain ⟨i, hi⟩ := heE x hxE
      refine ⟨i, fun n hn => Set.mem_sUnion.mpr ⟨covPt n (eE i), ?_, hi ▸ hcovPt_in n x⟩⟩
      rw [hℱeq n]
      exact Finset.mem_union_left _ (Finset.mem_union_right _
        (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩))
    · have hnot : ¬ ∀ N : ℕ, ∃ n ≥ N, x.val ∈ X \ ⋃ k ≤ m n, W n k := fun hall =>
        hxE ⟨x.property, Set.mem_iInter.mpr fun N =>
          let ⟨n, hn, hxn⟩ := hall N; Set.mem_iUnion₂.mpr ⟨n, hn, hxn⟩⟩
      push Not at hnot
      obtain ⟨N, hN⟩ := hnot
      refine ⟨N, fun n hn => ?_⟩
      have hxin : x.val ∈ ⋃ k ≤ m n, W n k := by
        by_contra hno; exact hN n hn ⟨x.property, hno⟩
      obtain ⟨k, hk, hxk⟩ := Set.mem_iUnion₂.mp hxin
      refine Set.mem_sUnion.mpr ⟨U n k, ?_, ?_⟩
      · rw [hℱeq n]
        exact Finset.mem_union_left _ (Finset.mem_union_left _
          (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hk), rfl⟩))
      · rw [hWeq n k]; exact hxk
  have hCov : IsCover (Set.range (fun n => ⋃₀ (↑(ℱfin n).val : Set (Set ↥X)))) :=
    ⟨⟨_, 0, rfl⟩,
      fun x => let ⟨N, hN⟩ := hmem_fin x; ⟨_, ⟨N, rfl⟩, hN N le_rfl⟩,
      by rintro ⟨n, hn⟩; exact (h𝒰 n).2 (ℱfin n).val (ℱfin n).property hn⟩
  refine ⟨fun n => (↑(ℱfin n).val : Set (Set ↥X)),
    fun n => ⟨Finset.finite_toSet _, (ℱfin n).property⟩,
    ⟨⟨hCov, by
      rintro _ ⟨n, rfl⟩
      exact isOpen_sUnion fun V hV => (h𝒰 n).1.isOpen V ((ℱfin n).property hV)⟩,
      ⟨hCov, Set.infinite_range_of_injective hℱinj, fun x => ?_⟩⟩⟩
  obtain ⟨N, hN⟩ := hmem_fin x
  have hsub : {V ∈ Set.range (fun n => ⋃₀ (↑(ℱfin n).val : Set (Set ↥X))) | x ∉ V} ⊆
      (fun n => ⋃₀ (↑(ℱfin n).val : Set (Set ↥X))) '' (Finset.range N : Set ℕ) := by
    rintro _ ⟨⟨n, rfl⟩, hnot⟩
    refine ⟨n, ?_, rfl⟩
    simp only [Finset.mem_coe, Finset.mem_range]
    by_contra hge
    push Not at hge
    exact hnot (hN n hge)
  exact ((Finset.finite_toSet _).image _).subset hsub

private theorem borelSfin_of_sierpinski {X : Set ℝ} (hX : IsSierpinskiInHalf X) :
    let borelCovers (Z : Type) [TopologicalSpace Z] : Set (Set (Set Z)) :=
      {𝒰 | IsCover 𝒰 ∧ 𝒰.Countable ∧ ∀ U ∈ 𝒰,
        ∀ 𝒮 : Set (Set Z), (∀ V, IsOpen V → V ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
          (∀ f : ℕ → Set Z, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → U ∈ 𝒮}
    SelectionSfin (borelCovers ↥X) (borelCovers ↥X) := by
  dsimp only
  intro 𝒰 h𝒰
  have hBorelMeas : ∀ U : Set ↥X,
      (∀ 𝒮 : Set (Set ↥X), (∀ V, IsOpen V → V ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
        (∀ f : ℕ → Set ↥X, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → U ∈ 𝒮) →
      ∃ B : Set ℝ, MeasurableSet B ∧ U = ((↑) : ↥X → ℝ) ⁻¹' B := by
    intro U hU
    exact hU {A : Set ↥X | ∃ B : Set ℝ, MeasurableSet B ∧ A = ((↑) : ↥X → ℝ) ⁻¹' B}
      (fun V hVo => let ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hVo;
        ⟨W, hWo.measurableSet, hWeq.symm⟩)
      (fun A ⟨B, hBm, hBeq⟩ => ⟨Bᶜ, hBm.compl, by rw [hBeq]; rfl⟩)
      (fun f hf => by
        choose B hBm hBeq using hf
        refine ⟨⋃ n, B n, MeasurableSet.iUnion hBm, ?_⟩
        ext x; simp only [hBeq, mem_iUnion, mem_preimage, preimage_iUnion])
  have hEnum : ∀ n : ℕ, ∃ U : ℕ → Set ↥X, (∀ k, U k ∈ 𝒰 n) ∧ (⋃ k, U k) = Set.univ := fun n => by
    have : Countable (𝒰 n) := (h𝒰 n).2.1.to_subtype
    have : Nonempty (𝒰 n) := (h𝒰 n).1.nonempty.to_subtype
    obtain ⟨g, hg⟩ := exists_surjective_nat (𝒰 n)
    refine ⟨fun k => (g k).val, fun k => (g k).property, ?_⟩
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨V, hV, hxV⟩ := (h𝒰 n).1.covers x
    obtain ⟨k, hk⟩ := hg ⟨V, hV⟩
    exact ⟨k, by rwa [hk]⟩
  choose U hUmem hUcov using hEnum
  have hlift : ∀ n k, ∃ B : Set ℝ, MeasurableSet B ∧ U n k = ((↑) : ↥X → ℝ) ⁻¹' B :=
    fun n k => hBorelMeas (U n k) ((h𝒰 n).2.2 (U n k) (hUmem n k))
  choose B hBm hBeq using hlift
  obtain ⟨m, hEcnt⟩ := sierpinski_borel_cantelli hX B hBm fun n x hxX => by
    have : (⟨x, hxX⟩ : ↥X) ∈ ⋃ k, U n k := hUcov n ▸ mem_univ _
    obtain ⟨k, hk⟩ := Set.mem_iUnion.mp this
    rw [hBeq n k] at hk
    exact Set.mem_iUnion.mpr ⟨k, hk⟩
  let E : Set ↥X := {x : ↥X | x.val ∈ X ∩ ⋂ N : ℕ, ⋃ n ≥ N, (X \ ⋃ k ≤ m n, B n k)}
  have hEcnt' : E.Countable := hEcnt.preimage Subtype.val_injective
  have hcovPt : ∀ n (x : ↥X), ∃ V ∈ 𝒰 n, x ∈ V := fun n x => (h𝒰 n).1.covers x
  choose covPt hcovPt_mem hcovPt_in using hcovPt
  have hEenum : ∃ eE : ℕ → ↥X, ∀ x ∈ E, ∃ i, eE i = x := by
    by_cases hne : E.Nonempty
    · have : Countable E := hEcnt'.to_subtype
      have : Nonempty E := hne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_nat E
      exact ⟨fun i => (g i).val, fun x hx =>
        let ⟨i, hi⟩ := hg ⟨x, hx⟩; ⟨i, congrArg Subtype.val hi⟩⟩
    · have hneX : X.Nonempty := by
        by_contra hXe; exact hX.2.1 (Set.not_nonempty_iff_eq_empty.mp hXe ▸ Set.countable_empty)
      obtain ⟨x₀, hx₀⟩ := hneX
      exact ⟨fun _ => ⟨x₀, hx₀⟩, fun x hx => (hne ⟨x, hx⟩).elim⟩
  obtain ⟨eE, heE⟩ := hEenum
  let ℱ : ℕ → Set (Set ↥X) := fun n =>
    (U n '' (Finset.range (m n + 1) : Set ℕ)) ∪ {covPt n (eE n)}
  refine ⟨ℱ, fun n => ⟨((Finset.finite_toSet _).image _).union (Set.finite_singleton _), ?_⟩,
    ⟨⟨⟨covPt 0 (eE 0), Set.mem_iUnion.mpr ⟨0, Or.inr rfl⟩⟩, ?_, ?_⟩, Set.countable_iUnion fun n =>
      (((Finset.finite_toSet _).image _).union (Set.finite_singleton _)).countable, ?_⟩⟩
  · rintro _ (⟨k, _, rfl⟩ | rfl)
    · exact hUmem n k
    · exact hcovPt_mem n (eE n)
  · intro x
    by_cases hxE : x ∈ E
    · obtain ⟨n, hn⟩ := heE x hxE
      exact ⟨covPt n (eE n), Set.mem_iUnion.mpr ⟨n, Or.inr rfl⟩, hn ▸ hcovPt_in n x⟩
    · have hnot : ¬ ∀ N : ℕ, ∃ n ≥ N, x.val ∈ X \ ⋃ k ≤ m n, B n k := fun hall =>
        hxE ⟨x.property, Set.mem_iInter.mpr fun N =>
          let ⟨n, hn, hxn⟩ := hall N; Set.mem_iUnion₂.mpr ⟨n, hn, hxn⟩⟩
      push Not at hnot
      obtain ⟨N, hN⟩ := hnot
      have hxin : x.val ∈ ⋃ k ≤ m N, B N k := by
        by_contra hno; exact hN N le_rfl ⟨x.property, hno⟩
      obtain ⟨k, hk, hxk⟩ := Set.mem_iUnion₂.mp hxin
      refine ⟨U N k, Set.mem_iUnion.mpr
        ⟨N, Or.inl ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hk), rfl⟩⟩, ?_⟩
      rw [hBeq N k]; exact hxk
  · rintro hmem
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hmem
    rcases hn with ⟨k, _, hk⟩ | hk
    · exact (h𝒰 n).1.not_univ (hk ▸ hUmem n k)
    · exact (h𝒰 n).1.not_univ (hk ▸ hcovPt_mem n (eE n))
  · intro V hV
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hV
    rcases hn with ⟨k, _, rfl⟩ | rfl
    · exact (h𝒰 n).2.2 _ (hUmem n k)
    · exact (h𝒰 n).2.2 _ (hcovPt_mem n (eE n))

/-! ### Part 3: Continuous Gauss continued-fraction map `IrrUnit → (ℕ → ℕ)` -/

private def gaussMap (x : IrrUnit) : IrrUnit :=
  let y : ℝ := 1 / x.val - (Nat.floor (1 / x.val) : ℝ)
  have hpos : 0 < 1 / x.val := one_div_pos.mpr x.property.1
  have hnotint : 1 / x.val ≠ (Nat.floor (1 / x.val) : ℝ) := fun heq => by
    have hflpos : 0 < Nat.floor (1 / x.val) :=
      Nat.floor_pos.mpr (one_le_one_div x.property.1 x.property.2.1.le)
    have hxrat : x.val = (((Nat.floor (1 / x.val) : ℚ)⁻¹ : ℚ) : ℝ) := by
      have hne : (Nat.floor (1 / x.val) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hflpos.ne'
      have h1 : 1 / x.val = (Nat.floor (1 / x.val) : ℝ) := heq
      have h2 : x.val = (Nat.floor (1 / x.val) : ℝ)⁻¹ := by
        rw [← one_div, ← h1, one_div_one_div]
      simpa only [mem_ofPred_eq, one_div, Rat.cast_inv, Rat.cast_natCast] using h2
    exact x.property.2.2 ⟨(Nat.floor (1 / x.val) : ℚ)⁻¹, hxrat.symm⟩
  have hy0 : 0 < y := sub_pos.mpr (lt_of_le_of_ne (Nat.floor_le hpos.le) hnotint.symm)
  have hy1 : y < 1 := sub_lt_iff_lt_add'.mpr (Nat.lt_floor_add_one _)
  have hyirr : y ∉ Set.range ((↑) : ℚ → ℝ) := by
    rintro ⟨q, hq⟩
    have hqpos : 0 < (q : ℝ) := hq.symm ▸ hy0
    have hinv : 1 / x.val = (q : ℝ) + (Nat.floor (1 / x.val) : ℝ) := by linarith
    have hxrat : x.val = (((q + (Nat.floor (1 / x.val) : ℚ))⁻¹ : ℚ) : ℝ) := by
      have : x.val = ((q : ℝ) + (Nat.floor (1 / x.val) : ℝ))⁻¹ := by
        rw [← one_div, ← hinv, one_div_one_div]
      simpa only [mem_ofPred_eq, one_div, Rat.cast_inv, Rat.cast_add, Rat.cast_natCast] using this
    exact x.property.2.2 ⟨(q + (Nat.floor (1 / x.val) : ℚ))⁻¹, hxrat.symm⟩
  ⟨y, hy0, hy1, hyirr⟩

private theorem continuous_floor_inv_irrUnit :
    Continuous (fun x : IrrUnit => Nat.floor (1 / x.val)) := by
  rw [continuous_discrete_rng]
  intro k
  have hpre : (fun x : IrrUnit => Nat.floor (1 / x.val)) ⁻¹' {k} =
      ((↑) : IrrUnit → ℝ) ⁻¹' ((fun t : ℝ => 1 / t) ⁻¹' Set.Ioo (k : ℝ) (k + 1 : ℝ)) := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, mem_Ioo]
    have hpos : 0 < 1 / x.val := one_div_pos.mpr x.property.1
    constructor
    · intro hfl
      have hle : (k : ℝ) ≤ 1 / x.val := hfl ▸ Nat.floor_le hpos.le
      have hlt : 1 / x.val < (k : ℝ) + 1 := hfl ▸ Nat.lt_floor_add_one _
      have hne : (k : ℝ) ≠ 1 / x.val := fun heq => by
        have hkpos : 0 < k :=
          hfl ▸ Nat.floor_pos.mpr (one_le_one_div x.property.1 x.property.2.1.le)
        have : x.val = ((k : ℚ)⁻¹ : ℚ) := by
          have : x.val = (k : ℝ)⁻¹ := by rw [← one_div, heq, one_div_one_div]
          simpa only [mem_ofPred_eq, Rat.cast_inv, Rat.cast_natCast] using this
        exact x.property.2.2 ⟨(k : ℚ)⁻¹, this.symm⟩
      exact ⟨lt_of_le_of_ne hle hne, hlt⟩
    · rintro ⟨hl, hr⟩
      exact (Nat.floor_eq_iff hpos.le).mpr ⟨hl.le, hr⟩
  rw [hpre]
  have hinv_cont : Continuous (fun x : IrrUnit => 1 / x.val) :=
    continuous_const.div continuous_subtypeVal (fun x => x.property.1.ne')
  exact isOpen_Ioo.preimage hinv_cont

private theorem continuous_gaussMap : Continuous gaussMap := by
  apply Continuous.subtype_mk
  have h1 : Continuous (fun x : IrrUnit => 1 / x.val) :=
    continuous_const.div continuous_subtypeVal (fun x => x.property.1.ne')
  have h2 : Continuous (fun x : IrrUnit => (Nat.floor (1 / x.val) : ℝ)) :=
    continuous_of_discreteTopology.comp continuous_floor_inv_irrUnit
  exact h1.sub h2

private def cfMap (x : IrrUnit) (n : ℕ) : ℕ :=
  Nat.floor (1 / ((gaussMap^[n]) x).val)

private theorem continuous_cfMap : Continuous cfMap := by
  refine continuous_pi fun n => ?_
  exact continuous_floor_inv_irrUnit.comp (continuous_gaussMap.iterate n)

private theorem cfMap_dominates (g : ℕ → ℕ) :
    ∃ x : IrrUnit, ∀ n : ℕ, g n < cfMap x n := by
  let a : ℕ → ℕ := fun n => g n + 2
  let step : ℕ → ℝ → ℝ := fun k t => 1 / ((a k : ℝ) + t)
  let comp : ℕ → ℝ → ℝ := Nat.rec id (fun n f t => f (step n t))
  have hstep_maps : ∀ k, Set.MapsTo (step k) (Set.Icc (0 : ℝ) 1) (Set.Ioo (0 : ℝ) 1) := by
    intro k t ⟨ht0, ht1⟩
    have ha : (2 : ℝ) ≤ (a k : ℝ) := by exact_mod_cast Nat.le_add_left 2 (g k)
    have hden : 0 < (a k : ℝ) + t := by linarith
    refine ⟨one_div_pos.mpr hden, ?_⟩
    rw [div_lt_one hden]
    linarith
  have hcomp_cont : ∀ n, ContinuousOn (comp n) (Set.Icc (0 : ℝ) 1) := by
    intro n
    induction n with
    | zero => exact continuousOn_id
    | succ k ih =>
      have hsc : ContinuousOn (step k) (Set.Icc (0 : ℝ) 1) := by
        refine continuousOn_const.div (continuousOn_const.add continuousOn_id) fun t ht => ?_
        have ha : (2 : ℝ) ≤ (a k : ℝ) := by exact_mod_cast Nat.le_add_left 2 (g k)
        linarith [ht.1]
      exact ih.comp hsc fun t ht => Set.Ioo_subset_Icc_self (hstep_maps k ht)
  let K : ℕ → Set ℝ := fun n => comp n '' Set.Icc (0 : ℝ) 1
  have hKcomp : ∀ n, IsCompact (K n) := fun n => isCompact_Icc.image_of_continuousOn (hcomp_cont n)
  have hKne : ∀ n, (K n).Nonempty := fun n => ⟨comp n 0, 0, ⟨le_rfl, zero_le_one⟩, rfl⟩
  have hKanti : ∀ n, K (n + 1) ⊆ K n := fun n => by
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨step n t, Set.Ioo_subset_Icc_self (hstep_maps n ht), rfl⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    K hKanti hKne (hKcomp 0) (fun n => (hKcomp n).isClosed)
  have hstep_tail : ∀ (k : ℕ) (t : ℝ), t ∈ Set.Ioo (0 : ℝ) 1 →
      Nat.floor (1 / step k t) = a k ∧ 1 / step k t - (Nat.floor (1 / step k t) : ℝ) = t := by
    intro k t ⟨ht0, ht1⟩
    have h1 : 1 / step k t = (a k : ℝ) + t := by simp only [one_div, div_inv_eq_mul, one_mul, step]
    have hfl : Nat.floor (1 / step k t) = a k := by
      rw [h1]
      exact (Nat.floor_eq_iff (by positivity)).mpr ⟨by linarith, by linarith⟩
    exact ⟨hfl, by rw [hfl, h1]; ring⟩
  have hx_open : ∀ n : ℕ, ∃ s : ℝ, s ∈ Set.Ioo (0 : ℝ) 1 ∧ x = comp n s := fun n => by
    obtain ⟨t, ht, hxt⟩ := Set.mem_iInter.mp hx (n + 1)
    exact ⟨step n t, hstep_maps n ht, hxt.symm⟩
  have hstep_iter : ∀ n : ℕ, ∃ s : ℝ, s ∈ Set.Ioo (0 : ℝ) 1 ∧
      (fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ))^[n] x = step n s := by
    intro n
    obtain ⟨s, hs, hxs⟩ := hx_open (n + 1)
    have hshift : ∀ m : ℕ, ∀ f : ℝ → ℝ,
        (∀ k u, u ∈ Set.Ioo (0 : ℝ) 1 →
          (fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ)) (step k u) = u) →
        ∀ u ∈ Set.Ioo (0 : ℝ) 1,
          (fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ))^[m] (comp m u) = u := by
      intro m _ hT
      induction m with
      | zero => intro u _; rfl
      | succ k ih =>
        intro u hu
        change ((fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ))^[k + 1]) (comp k (step k u)) = u
        rw [Function.iterate_succ_apply', ih (step k u) (hstep_maps k (Set.Ioo_subset_Icc_self hu))]
        exact hT k u hu
    have hT : ∀ k u, u ∈ Set.Ioo (0 : ℝ) 1 →
        (fun r : ℝ => 1 / r - (Nat.floor (1 / r) : ℝ)) (step k u) = u :=
      fun k u hu => (hstep_tail k u hu).2
    refine ⟨s, hs, ?_⟩
    rw [hxs]
    exact hshift n id hT (step n s) (hstep_maps n (Set.Ioo_subset_Icc_self hs))
  have hx_unit : 0 < x ∧ x < 1 := by
    obtain ⟨s, hs, hxs⟩ := hstep_iter 0
    change x = step 0 s at hxs
    rw [hxs]
    exact hstep_maps 0 (Set.Ioo_subset_Icc_self hs)
  have hx_irr : x ∉ Set.range ((↑) : ℚ → ℝ) := by
    rintro ⟨q, hq⟩
    have hqpos : 0 < q := by exact_mod_cast (hq.symm ▸ hx_unit.1 : (0 : ℝ) < (q : ℝ))
    have hdesc : ∀ (d : ℕ) (p : ℕ) (r : ℝ),
        0 < p → r = (p : ℝ) / (d : ℝ) → 0 < r → r < 1 →
        ∃ n : ℕ, (fun t : ℝ => 1 / t - (Nat.floor (1 / t) : ℝ))^[n] r = 0 := by
      intro d
      induction d using Nat.strong_induction_on with
      | ind d ih =>
        intro p r hp hr hr0 hr1
        have hd0 : 0 < d := by
          by_contra hd; have hd' : d = 0 := by omega
          rw [hd', Nat.cast_zero, div_zero] at hr; linarith
        have hpd : p < d := by
          rw [hr, div_lt_one (by positivity)] at hr1
          exact_mod_cast hr1
        let rem := d % p
        have hfl : Nat.floor (1 / r) = d / p := by
          rw [hr, one_div_div]
          refine (Nat.floor_eq_iff (by positivity)).mpr ⟨?_, ?_⟩
          · rw [le_div_iff₀ (by positivity)]
            exact_mod_cast Nat.div_mul_le_self d p
          · rw [div_lt_iff₀ (by positivity)]
            have : d < (d / p + 1) * p := by
              have hlt := Nat.mod_lt d hp
              have hdm := Nat.div_add_mod d p
              nlinarith
            exact_mod_cast this
        have hnext : 1 / r - (Nat.floor (1 / r) : ℝ) = (rem : ℝ) / (p : ℝ) := by
          rw [hfl, hr, one_div_div]
          have hdiv : (d : ℝ) = (p : ℝ) * (d / p : ℕ) + (rem : ℝ) := by
            exact_mod_cast (Nat.div_add_mod d p).symm
          have hpne : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne'
          field_simp [hpne]
          linarith
        by_cases hrem : rem = 0
        · refine ⟨1, ?_⟩
          simp only [Function.iterate_one, hnext, hrem, Nat.cast_zero, zero_div]
        · have hrempos : 0 < rem := Nat.pos_of_ne_zero hrem
          have hremlt : rem < p := Nat.mod_lt d hp
          have hr'0 : 0 < (rem : ℝ) / (p : ℝ) := div_pos (by positivity) (by positivity)
          have hr'1 : (rem : ℝ) / (p : ℝ) < 1 := by
            rw [div_lt_one (by positivity)]; exact_mod_cast hremlt
          obtain ⟨n, hn⟩ := ih p hpd rem ((rem : ℝ) / (p : ℝ)) hrempos rfl hr'0 hr'1
          refine ⟨n + 1, ?_⟩
          rw [Function.iterate_succ_apply, hnext]
          exact hn
    have hnum : 0 < q.num := Rat.num_pos.mpr hqpos
    obtain ⟨n, hn⟩ := hdesc q.den q.num.toNat x (by omega) (by
      rw [← hq, Rat.cast_def]
      congr 1
      exact_mod_cast (Int.toNat_of_nonneg hnum.le).symm) hx_unit.1 hx_unit.2
    obtain ⟨s, hs, hxs⟩ := hstep_iter n
    have hpos := (hstep_maps n (Set.Ioo_subset_Icc_self hs)).1
    linarith
  let xIrr : IrrUnit := ⟨x, hx_unit.1, hx_unit.2, hx_irr⟩
  have hval_iter : ∀ n : ℕ, ((gaussMap^[n]) xIrr).val =
      (fun t : ℝ => 1 / t - (Nat.floor (1 / t) : ℝ))^[n] x := by
    intro n
    induction n with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      change 1 / ((gaussMap^[k]) xIrr).val - (Nat.floor (1 / ((gaussMap^[k]) xIrr).val) : ℝ) = _
      rw [ih]
  refine ⟨xIrr, fun n => ?_⟩
  obtain ⟨s, hs, hxs⟩ := hstep_iter n
  change g n < Nat.floor (1 / ((gaussMap^[n]) xIrr).val)
  rw [hval_iter n, hxs, (hstep_tail n s hs).1]
  dsimp only [a]
  omega

/-- Under CH (`𝔠 = ℵ₁`), the Hurewicz property is not productive (`TBE-OP-0205`). -/
theorem hurewiczConsistentlyProductive_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.HurewiczConsistentlyProductive := by
  intro hProd
  obtain ⟨X, Y, hX, hY, hSum⟩ := exists_sierpinski_pair_sum_irrational_of_ch hch
  have hHXY : IsHurewiczSpace (↥X × ↥Y) :=
    hProd X Y (isHurewiczSpace_of_sierpinski hX) (isHurewiczSpace_of_sierpinski hY)
  let addIrr : ↥X × ↥Y → IrrUnit := fun p =>
    ⟨p.1.val + p.2.val, hSum ▸ ⟨p.1.val, p.1.property, p.2.val, p.2.property, rfl⟩⟩
  have hadd_cont : Continuous addIrr :=
    ((continuous_subtypeVal.comp continuous_fst).add
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  let φ : ↥X × ↥Y → (ℕ → ℕ) := cfMap ∘ addIrr
  have hφ_cont : Continuous φ := continuous_cfMap.comp hadd_cont
  have hφ_dom : ∀ g : ℕ → ℕ, ∃ p : ↥X × ↥Y, ∀ n, g n < φ p n := fun g => by
    obtain ⟨z, hz⟩ := cfMap_dominates g
    have hzmem : z.val ∈ {w : ℝ | ∃ x ∈ X, ∃ y ∈ Y, w = x + y} := hSum.symm ▸ z.property
    obtain ⟨x, hxX, y, hyY, hxy⟩ := hzmem
    refine ⟨(⟨x, hxX⟩, ⟨y, hyY⟩), fun n => ?_⟩
    have heq : addIrr (⟨x, hxX⟩, ⟨y, hyY⟩) = z := Subtype.ext hxy.symm
    simpa only [φ, Function.comp_apply, heq] using hz n
  let 𝒰 : ℕ → Set (Set (↥X × ↥Y)) := fun n =>
    Set.range (fun k : ℕ => {p : ↥X × ↥Y | φ p n ≤ k})
  have h𝒰 : ∀ n, 𝒰 n ∈ openCovers (↥X × ↥Y) ∧ NoFiniteSubcover (𝒰 n) := by
    intro n
    refine ⟨⟨⟨⟨_, 0, rfl⟩,
      fun p => ⟨{q | φ q n ≤ φ p n}, ⟨φ p n, rfl⟩, show φ p n ≤ φ p n from le_rfl⟩, ?_⟩, ?_⟩, ?_⟩
    · rintro ⟨k, hk⟩
      dsimp only at hk
      obtain ⟨p, hp⟩ := hφ_dom (fun _ => k)
      have h1 : φ p n ≤ k := by
        have : p ∈ {q : ↥X × ↥Y | φ q n ≤ k} := hk.symm ▸ mem_univ p
        exact this
      have h2 := hp n
      omega
    · rintro _ ⟨k, rfl⟩
      dsimp only
      have hpre : {p : ↥X × ↥Y | φ p n ≤ k} = (fun p => φ p n) ⁻¹' Set.Iic k := rfl
      rw [hpre]
      exact (isOpen_discrete _).preimage ((continuous_apply n).comp hφ_cont)
    · intro F hF hcov
      have hex : ∀ V : F, ∃ k : ℕ, {p : ↥X × ↥Y | φ p n ≤ k} = V.val := fun V => hF V.property
      choose kOf hkOf using hex
      classical
      let M : ℕ := F.attach.sup kOf
      obtain ⟨p, hp⟩ := hφ_dom (fun _ => M)
      have hpmem : p ∈ ⋃₀ (↑F : Set (Set (↥X × ↥Y))) := hcov ▸ mem_univ p
      obtain ⟨V, hVF, hpV⟩ := Set.mem_sUnion.mp hpmem
      have hle : kOf ⟨V, hVF⟩ ≤ M := Finset.le_sup (f := kOf) (Finset.mem_attach _ _)
      have hpk : φ p n ≤ kOf ⟨V, hVF⟩ := by
        have hVeq : {p | φ p n ≤ kOf ⟨V, hVF⟩} = V := hkOf ⟨V, hVF⟩
        rw [← hVeq] at hpV
        exact hpV
      have h2 := hp n
      omega
  obtain ⟨ℱ, hℱ, hΓ⟩ := hHXY 𝒰 h𝒰
  have hbound : ∀ n : ℕ, ∃ M : ℕ, ∀ p ∈ ⋃₀ ℱ n, φ p n ≤ M := fun n => by
    have hfin := (hℱ n).1
    have hex : ∀ V : ℱ n, ∃ k : ℕ, {p : ↥X × ↥Y | φ p n ≤ k} = V.val := fun V => (hℱ n).2 V.property
    choose kOf hkOf using hex
    classical
    let Ffin := hfin.toFinset
    refine ⟨Ffin.attach.sup (fun V => kOf ⟨V.val, hfin.mem_toFinset.mp V.property⟩), fun p hp => ?_⟩
    obtain ⟨V, hVF, hpV⟩ := Set.mem_sUnion.mp hp
    have hle : kOf ⟨V, hVF⟩ ≤
        Ffin.attach.sup (fun W => kOf ⟨W.val, hfin.mem_toFinset.mp W.property⟩) :=
      Finset.le_sup (f := fun W : Ffin => kOf ⟨W.val, hfin.mem_toFinset.mp W.property⟩)
        (Finset.mem_attach _ ⟨V, hfin.mem_toFinset.mpr hVF⟩)
    have hpk : φ p n ≤ kOf ⟨V, hVF⟩ := by
      have hVeq : {p | φ p n ≤ kOf ⟨V, hVF⟩} = V := hkOf ⟨V, hVF⟩
      rw [← hVeq] at hpV
      exact hpV
    exact hpk.trans hle
  choose g hg using hbound
  obtain ⟨p, hp⟩ := hφ_dom g
  have hmiss_all : ∀ n : ℕ, p ∉ ⋃₀ ℱ n := fun n hpm => by
    have h1 := hg n p hpm
    have h2 := hp n
    omega
  obtain ⟨_, ⟨n, rfl⟩, hpn⟩ := hΓ.1.covers p
  exact hmiss_all n hpn

/-- Under CH (`𝔠 = ℵ₁`), Borel's Conjecture for `S_fin(ℬ, ℬ)` fails (`TBE-OP-0105`). -/
theorem borelConjectureForSfinBorel_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.BorelConjectureForSfinBorel := by
  intro hBC
  obtain ⟨X, _, hX, _, _⟩ := exists_sierpinski_pair_sum_irrational_of_ch hch
  exact hX.2.1 (hBC X (borelSfin_of_sierpinski hX))

/-! ### Part 4: Cofinality inequalities under CH (`TBE-OP-2172`, `TBE-OP-2622`) -/

/-- Under CH (`𝔠 = ℵ₁`), `add(ℳ) = cov(ℳ) = ℵ₁`, refuting `cf(cov(ℳ)) < cf(add(ℳ))`
(`TBE-OP-2172`). -/
theorem cofCovMeagreLessThanCofAddMeagre_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.CofCovMeagreLessThanCofAddMeagre := by
  dsimp only [SelectionAndReals.CofCovMeagreLessThanCofAddMeagre]
  have hsing : ∀ x : ℝ, IsNowhereDense ({x} : Set ℝ) := fun x => by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    ext y
    simp only [mem_empty_iff_false, iff_false]
    intro hy
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior y hy
    have hyx : y = x := Set.mem_singleton_iff.mp (interior_subset hy)
    have hmem : y + ε / 2 ∈ Metric.ball y ε := by
      rw [Metric.mem_ball, Real.dist_eq]
      simp only [add_sub_cancel_left, abs_of_pos (half_pos hε), half_lt_self_iff, hε]
    have hEq : y + ε / 2 = x := Set.mem_singleton_iff.mp (interior_subset (hball hmem))
    linarith
  have huniv_not : ¬ IsMeagre (Set.univ : Set ℝ) :=
    not_isMeagre_of_isOpen isOpen_univ Set.univ_nonempty
  have hmeag_sUnion : ∀ ℱ : Set (Set ℝ), ℱ.Countable → (∀ M ∈ ℱ, IsMeagre M) →
      IsMeagre (⋃₀ ℱ) := fun ℱ hℱc hℱm => by
    rw [Set.sUnion_eq_iUnion]
    have : Countable ℱ := hℱc.to_subtype
    exact isMeagre_iUnion fun M => hℱm M.val M.property
  have hcov_le : covMeagre ≤ ℵ₁ := by
    have hw : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} := by
      refine ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)), ?_, ?_, ?_⟩
      · rintro _ ⟨x, rfl⟩
        exact (hsing x).isMeagre
      · ext x; simp only [sUnion_range, mem_iUnion, mem_singleton_iff, exists_eq', mem_univ]
      · exact Cardinal.mk_range_eq _ Set.singleton_injective
    exact (csInf_le' hw).trans (by rw [Cardinal.mk_real, hch])
  have hcov_ge : ℵ₁ ≤ covMeagre := by
    have hne : ({κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ}).Nonempty :=
      ⟨#ℝ, Set.range (fun x : ℝ => ({x} : Set ℝ)),
        by rintro _ ⟨x, rfl⟩; exact (hsing x).isMeagre,
        by ext x; simp, Cardinal.mk_range_eq _ Set.singleton_injective⟩
    refine le_csInf hne ?_
    rintro κ ⟨ℱ, hℱm, hℱcov, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hℱc : ℱ.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    have hmeag : IsMeagre (⋃₀ ℱ) := hmeag_sUnion ℱ hℱc hℱm
    rw [hℱcov] at hmeag
    exact huniv_not hmeag
  have hadd_le : sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ M ∈ ℱ, IsMeagre M) ∧ ¬ IsMeagre (⋃₀ ℱ) ∧ #ℱ = κ} ≤ ℵ₁ := by
    have hw : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ¬ IsMeagre (⋃₀ ℱ) ∧ #ℱ = κ} := by
      refine ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)), ?_, ?_, ?_⟩
      · rintro _ ⟨x, rfl⟩; exact (hsing x).isMeagre
      · have heq : ⋃₀ Set.range (fun x : ℝ => ({x} : Set ℝ)) = Set.univ := by ext x; simp only [
          sUnion_range, mem_iUnion, mem_singleton_iff, exists_eq', mem_univ]
        rw [heq]; exact huniv_not
      · exact Cardinal.mk_range_eq _ Set.singleton_injective
    exact (csInf_le' hw).trans (by rw [Cardinal.mk_real, hch])
  have hadd_ge : ℵ₁ ≤ sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ M ∈ ℱ, IsMeagre M) ∧ ¬ IsMeagre (⋃₀ ℱ) ∧ #ℱ = κ} := by
    have hne : ({κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ¬ IsMeagre (⋃₀ ℱ) ∧ #ℱ = κ}).Nonempty :=
      ⟨#ℝ, Set.range (fun x : ℝ => ({x} : Set ℝ)),
        by rintro _ ⟨x, rfl⟩; exact (hsing x).isMeagre,
        by have heq : ⋃₀ Set.range (fun x : ℝ => ({x} : Set ℝ)) = Set.univ := by ext x; simp only [
            sUnion_range, mem_iUnion, mem_singleton_iff, exists_eq', mem_univ]
           rw [heq]; exact huniv_not,
        Cardinal.mk_range_eq _ Set.singleton_injective⟩
    refine le_csInf hne ?_
    rintro κ ⟨ℱ, hℱm, hnot, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hℱc : ℱ.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    exact hnot (hmeag_sUnion ℱ hℱc hℱm)
  rw [le_antisymm hcov_le hcov_ge, le_antisymm hadd_le hadd_ge]
  exact lt_irrefl _

/-- Under CH (`𝔠 = ℵ₁`), `add(𝒩) = cov(𝒩) = ℵ₁`, refuting `cf(cov(𝒩)) < cf(add(𝒩))`
(`TBE-OP-2622`). -/
theorem cofCovNullLessThanCofAddNull_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.CofCovNullLessThanCofAddNull := by
  dsimp only [SelectionAndReals.CofCovNullLessThanCofAddNull]
  let isNull (N : Set ℝ) : Prop :=
    ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
      ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε
  have hsing_null : ∀ x : ℝ, isNull {x} := fun x ε hε => by
    refine ⟨fun n => if n = 0 then x - ε / 4 else 0,
      fun n => if n = 0 then x + ε / 4 else 0,
      fun n => by dsimp only; split_ifs <;> linarith, ?_, fun k => ?_⟩
    · rintro y rfl
      exact Set.mem_iUnion.mpr ⟨0, by dsimp only; simp only [ite_true]; constructor <;> linarith⟩
    · cases k with
      | zero => simp only [Finset.range_zero, Finset.sum_sub_distrib, Finset.sum_ite_eq',
          Finset.notMem_empty, ↓reduceIte, sub_self, hε]
      | succ m =>
        have hsum : (Finset.range (m + 1)).sum
            (fun n => (if n = 0 then x + ε / 4 else 0) - (if n = 0 then x - ε / 4 else 0)) =
            ε / 2 := by
          rw [Finset.sum_eq_single 0]
          · simp only [↓reduceIte, add_sub_sub_cancel]; ring
          · intro b _ hb; simp only [hb, ↓reduceIte, sub_self]
          · intro h0; exact (h0 (Finset.mem_range.mpr (Nat.zero_lt_succ m))).elim
        linarith
  have hnull_vol : ∀ N : Set ℝ, isNull N → volume N = 0 := fun N hN => by
    refine le_antisymm ?_ bot_le
    refine ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_
    rw [zero_add]
    obtain ⟨a, b, hab, hsub, hsum⟩ := hN (ε : ℝ) hε
    have h1 : volume N ≤ ∑' n : ℕ, volume (Set.Ioo (a n) (b n)) :=
      (measure_mono hsub).trans (measure_iUnion_le _)
    have h2 : (∑' n : ℕ, volume (Set.Ioo (a n) (b n))) ≤ (ε : ℝ≥0∞) := by
      rw [tsum_eq_iSup_sum]
      refine iSup_le fun F => ?_
      let K : ℕ := F.sup id + 1
      have hFK : F ⊆ Finset.range K := fun n hn =>
        Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hn))
      have hle : F.sum (fun n => volume (Set.Ioo (a n) (b n))) ≤
          (Finset.range K).sum (fun n => ENNReal.ofReal (b n - a n)) := by
        refine (Finset.sum_le_sum_of_subset hFK).trans ?_
        exact Finset.sum_le_sum fun n _ => by rw [Real.volume_Ioo]
      rw [← ENNReal.ofReal_sum_of_nonneg (fun n _ => sub_nonneg.mpr (hab n))] at hle
      refine hle.trans ?_
      rw [← ENNReal.ofReal_coe_nnreal]
      exact ENNReal.ofReal_le_ofReal (hsum K).le
    exact h1.trans h2
  have huniv_not : ¬ isNull Set.univ := fun hu => by
    have h0 := hnull_vol Set.univ hu
    have hpos : (0 : ℝ≥0∞) < volume (Set.Ioo (0 : ℝ) 1) := by rw [Real.volume_Ioo]; norm_num
    exact hpos.ne' (measure_mono_null (Set.subset_univ _) h0)
  have hnull_sUnion : ∀ ℱ : Set (Set ℝ), ℱ.Countable → (∀ N ∈ ℱ, isNull N) → isNull (⋃₀ ℱ) := by
    intro ℱ hℱc hℱn ε hε
    by_cases hne : ℱ.Nonempty
    · have : Countable ℱ := hℱc.to_subtype
      have : Nonempty ℱ := hne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_nat ℱ
      have hch : ∀ m : ℕ, ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ (g m).val ⊆ ⋃ n, Ioo (a n) (b n) ∧
          ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε / 2 ^ (m + 1) :=
        fun m => hℱn (g m).val (g m).property (ε / 2 ^ (m + 1)) (by positivity)
      choose a b hab hsub hsum using hch
      let e := Nat.pairEquiv
      refine ⟨fun n => a (e.symm n).1 (e.symm n).2, fun n => b (e.symm n).1 (e.symm n).2,
        fun n => hab _ _, ?_, fun k => ?_⟩
      · rintro x ⟨N, hNℱ, hxN⟩
        obtain ⟨m, hm⟩ := hg ⟨N, hNℱ⟩
        have hxm : x ∈ (g m).val := by rwa [hm]
        obtain ⟨j, hj⟩ := Set.mem_iUnion.mp (hsub m hxm)
        exact Set.mem_iUnion.mpr ⟨e (m, j), by simpa using hj⟩
      · let M : ℕ := (Finset.range k).sup (fun n => (e.symm n).1) + 1
        let J : ℕ := (Finset.range k).sup (fun n => (e.symm n).2) + 1
        have h1 : (Finset.range k).sum (fun n => b (e.symm n).1 (e.symm n).2 -
            a (e.symm n).1 (e.symm n).2) ≤
            (Finset.range M).sum (fun m => (Finset.range J).sum (fun j => b m j - a m j)) := by
          rw [← Finset.sum_product']
          have himg : (Finset.range k).image e.symm ⊆ Finset.range M ×ˢ Finset.range J := by
            intro p hp
            obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hp
            exact Finset.mem_product.mpr
              ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le
                (Finset.le_sup (f := fun n => (e.symm n).1) hn)),
              Finset.mem_range.mpr (Nat.lt_succ_of_le
                (Finset.le_sup (f := fun n => (e.symm n).2) hn))⟩
          calc (Finset.range k).sum (fun n => b (e.symm n).1 (e.symm n).2 -
                a (e.symm n).1 (e.symm n).2)
              = ((Finset.range k).image e.symm).sum (fun p => b p.1 p.2 - a p.1 p.2) :=
                (Finset.sum_image (f := fun p : ℕ × ℕ => b p.1 p.2 - a p.1 p.2)
                  (fun _ _ _ _ h => e.symm.injective h)).symm
            _ ≤ (Finset.range M ×ˢ Finset.range J).sum (fun p => b p.1 p.2 - a p.1 p.2) :=
                Finset.sum_le_sum_of_subset_of_nonneg himg
                  (fun p _ _ => sub_nonneg.mpr (hab p.1 p.2))
        have h2 : (Finset.range M).sum (fun m => (Finset.range J).sum (fun j => b m j - a m j)) <
            (Finset.range M).sum (fun m => ε / 2 ^ (m + 1)) := by
          refine Finset.sum_lt_sum_of_nonempty ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ _)⟩
            (fun m _ => hsum m J)
        have h3 : (Finset.range M).sum (fun m => ε / 2 ^ (m + 1)) ≤ ε := by
          have hgeom : (Finset.range M).sum (fun m => (1 / 2 : ℝ) ^ (m + 1)) ≤ 1 := by
            clear h1 h2
            induction M with
            | zero => simp only [Finset.range_zero, one_div, inv_pow, Finset.sum_empty, zero_le_one]
            | succ r ih =>
              rw [Finset.sum_range_succ]
              have hexact : ∀ t : ℕ,
                  (Finset.range t).sum (fun m => (1 / 2 : ℝ) ^ (m + 1)) = 1 - (1 / 2 : ℝ) ^ t := by
                intro t
                induction t with
                | zero => simp only [Finset.range_zero, one_div, inv_pow, Finset.sum_empty,
                    pow_zero, sub_self]
                | succ s ihs =>
                  rw [Finset.sum_range_succ, ihs, pow_succ]
                  ring
              rw [hexact r, pow_succ]
              have hnn : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ r := by positivity
              linarith
          have hfac : (Finset.range M).sum (fun m => ε / 2 ^ (m + 1)) =
              ε * (Finset.range M).sum (fun m => (1 / 2 : ℝ) ^ (m + 1)) := by
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl fun m _ => ?_
            rw [one_div, inv_pow, div_eq_mul_inv]
          rw [hfac]
          nlinarith
        linarith
    · have hemp : ℱ = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
      rw [hemp, Set.sUnion_empty]
      exact ⟨fun _ => 0, fun _ => 0, fun _ => le_rfl, Set.empty_subset _, fun _ => by simp [hε]⟩
  have hsing_w : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} :=
    ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)),
      by rintro _ ⟨x, rfl⟩; exact hsing_null x,
      by ext x; simp, Cardinal.mk_range_eq _ Set.singleton_injective⟩
  have hcov_le : sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} ≤ ℵ₁ :=
    (csInf_le' hsing_w).trans (by rw [Cardinal.mk_real, hch])
  have hcov_ge : ℵ₁ ≤ sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} := by
    refine le_csInf ⟨#ℝ, hsing_w⟩ ?_
    rintro κ ⟨ℱ, hℱn, hℱcov, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    exact huniv_not (hℱcov ▸ hnull_sUnion ℱ (Cardinal.le_aleph0_iff_set_countable.mp hle0) hℱn)
  have hadd_w : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ¬ isNull (⋃₀ ℱ) ∧ #ℱ = κ} :=
    ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)),
      by rintro _ ⟨x, rfl⟩; exact hsing_null x,
      by have heq : ⋃₀ Set.range (fun x : ℝ => ({x} : Set ℝ)) = Set.univ := by ext x; simp only [
          sUnion_range, mem_iUnion, mem_singleton_iff, exists_eq', mem_univ]
         rw [heq]; exact huniv_not,
      Cardinal.mk_range_eq _ Set.singleton_injective⟩
  have hadd_le : sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ¬ isNull (⋃₀ ℱ) ∧ #ℱ = κ} ≤ ℵ₁ :=
    (csInf_le' hadd_w).trans (by rw [Cardinal.mk_real, hch])
  have hadd_ge : ℵ₁ ≤ sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ N ∈ ℱ, isNull N) ∧ ¬ isNull (⋃₀ ℱ) ∧ #ℱ = κ} := by
    refine le_csInf ⟨#ℝ, hadd_w⟩ ?_
    rintro κ ⟨ℱ, hℱn, hnot, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    exact hnot (hnull_sUnion ℱ (Cardinal.le_aleph0_iff_set_countable.mp hle0) hℱn)
  rw [le_antisymm hcov_le hcov_ge, le_antisymm hadd_le hadd_ge]
  exact lt_irrefl _

/-! ### Part 5: Real convergence number equals `𝔱` under CH (`TBE-OP-2175`) -/

/-- Under CH (`𝔠 = ℵ₁`), the real-valued convergence cardinal equals `𝔱` (`TBE-OP-2175`). -/
theorem realConvergenceNumberEqualsTowerNumber_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SelectionAndReals.RealConvergenceNumberEqualsTowerNumber := by
  dsimp only [SelectionAndReals.RealConvergenceNumberEqualsTowerNumber]
  have ht : TopologyByExample.towerNumber = ℵ₁ :=
    le_antisymm (TopologyByExample.towerNumber_le_continuum.trans hch.le)
      TopologyByExample.aleph_one_le_towerNumber
  rw [ht]
  let S := {κ : Cardinal.{0} | ∃ ℱ : Set (ℕ → ℝ),
    (∀ f ∈ ℱ, ∃ M : ℝ, ∀ n, |f n| ≤ M) ∧
    (¬ ∃ s : ℕ → ℕ, StrictMono s ∧ ∀ f ∈ ℱ, ∃ L : ℝ, Tendsto (f ∘ s) atTop (𝓝 L)) ∧
    #ℱ = κ}
  let ℱ₀ : Set (ℕ → ℝ) := Set.range (fun b : ℕ → Bool => fun n => if b n then (1 : ℝ) else 0)
  have hℱ₀_in : #ℱ₀ ∈ S := by
    refine ⟨ℱ₀, ?_, ?_, rfl⟩
    · rintro _ ⟨b, rfl⟩
      refine ⟨1, fun n => ?_⟩
      cases h : b n <;> simp [h]
    · rintro ⟨s, hs, hconv⟩
      classical
      let b : ℕ → Bool := fun n =>
        if h : ∃ m : ℕ, s m = n then decide (Classical.choose h % 2 = 0) else false
      let f : ℕ → ℝ := fun n => if b n then 1 else 0
      obtain ⟨L, hL⟩ := hconv f ⟨b, rfl⟩
      have hf : ∀ m : ℕ, f (s m) = if m % 2 = 0 then 1 else 0 := fun m => by
        have hex : ∃ m', s m' = s m := ⟨m, rfl⟩
        have hch' : Classical.choose hex = m := hs.injective (Classical.choose_spec hex)
        simp only [f, b, dite_eq_left hex, hch', decide_eq_true_eq]
      have hev : Tendsto (fun m => f (s (2 * m))) atTop (𝓝 L) :=
        hL.comp (tendsto_atTop_mono (fun m => show m ≤ 2 * m by omega) tendsto_id)
      have hod : Tendsto (fun m => f (s (2 * m + 1))) atTop (𝓝 L) :=
        hL.comp (tendsto_atTop_mono (fun m => show m ≤ 2 * m + 1 by omega) tendsto_id)
      have hev1 : Tendsto (fun _ : ℕ => (1 : ℝ)) atTop (𝓝 L) := by
        refine hev.congr fun m => ?_
        rw [hf (2 * m)]; simp only [show (2 * m) % 2 = 0 by omega, ↓reduceIte]
      have hod0 : Tendsto (fun _ : ℕ => (0 : ℝ)) atTop (𝓝 L) := by
        refine hod.congr fun m => ?_
        rw [hf (2 * m + 1)]; simp only [show (2 * m + 1) % 2 = 1 by omega, one_ne_zero, ↓reduceIte]
      have h10 : (1 : ℝ) = 0 :=
        (tendsto_nhds_unique tendsto_const_nhds hev1).trans
          (tendsto_nhds_unique tendsto_const_nhds hod0).symm
      norm_num at h10
  have hle : sInf S ≤ ℵ₁ := by
    refine (csInf_le' hℱ₀_in).trans ?_
    refine (Cardinal.mk_range_le.trans ?_).trans hch.le
    simp only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
      Cardinal.two_power_aleph0, le_rfl]
  have hge : ℵ₁ ≤ sInf S := by
    refine le_csInf ⟨#ℱ₀, hℱ₀_in⟩ ?_
    rintro κ ⟨ℱ, hℱbdd, hnot, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have : Countable ℱ := Cardinal.mk_le_aleph0_iff.mp hle0
    by_cases hne : ℱ.Nonempty
    · have : Nonempty ℱ := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat ℱ
      have hstep : ∀ (n : ℕ) (φ : ℕ → ℕ), StrictMono φ →
          ∃ (σ : ℕ → ℕ) (L : ℝ), StrictMono σ ∧
            Tendsto (fun k => (e n).val (φ (σ k))) atTop (𝓝 L) := by
        intro n φ _
        obtain ⟨M, hM⟩ := hℱbdd (e n).val (e n).property
        have hmem : ∀ k, (e n).val (φ k) ∈ Set.Icc (-M) M := fun k => abs_le.mp (hM (φ k))
        obtain ⟨L, _, σ, hσ, hconv⟩ := isCompact_Icc.isSeqCompact hmem
        exact ⟨σ, L, hσ, hconv⟩
      let nextStep : ℕ → {φ : ℕ → ℕ // StrictMono φ} → {φ : ℕ → ℕ // StrictMono φ} :=
        fun n prev =>
          ⟨prev.val ∘ Classical.choose (hstep n prev.val prev.property),
            prev.property.comp
              (Classical.choose_spec (Classical.choose_spec (hstep n prev.val prev.property))).1⟩
      let build : ℕ → {φ : ℕ → ℕ // StrictMono φ} := Nat.rec ⟨id, strictMono_id⟩ nextStep
      have hbuild_conv : ∀ n : ℕ, ∃ L : ℝ,
          Tendsto (fun k => (e n).val ((build (n + 1)).val k)) atTop (𝓝 L) := fun n => by
        let prev := build n
        exact ⟨Classical.choose (Classical.choose_spec (hstep n prev.val prev.property)),
          (Classical.choose_spec (Classical.choose_spec (hstep n prev.val prev.property))).2⟩
      have hbuild_sub : ∀ n m : ℕ, n ≤ m →
          ∃ τ : ℕ → ℕ, StrictMono τ ∧ (build m).val = (build n).val ∘ τ := by
        intro n m hnm
        induction hnm with
        | refl => exact ⟨id, strictMono_id, rfl⟩
        | @step k _ ih =>
          obtain ⟨τ, hτ, hτeq⟩ := ih
          let prev := build k
          let σ := Classical.choose (hstep k prev.val prev.property)
          have hσ : StrictMono σ :=
            (Classical.choose_spec (Classical.choose_spec (hstep k prev.val prev.property))).1
          refine ⟨τ ∘ σ, hτ.comp hσ, ?_⟩
          change prev.val ∘ σ = (build n).val ∘ (τ ∘ σ)
          rw [hτeq]; rfl
      let ψ : ℕ → ℕ := fun k => (build k).val k
      have hψmono : StrictMono ψ := strictMono_nat_of_lt_succ fun k => by
        obtain ⟨τ, hτ, hτeq⟩ := hbuild_sub k (k + 1) (Nat.le_succ k)
        change (build k).val k < (build (k + 1)).val (k + 1)
        rw [hτeq]
        exact (build k).property (lt_of_lt_of_le (Nat.lt_succ_self k) (hτ.id_le (k + 1)))
      refine hnot ⟨ψ, hψmono, fun f hf => ?_⟩
      obtain ⟨n, hn⟩ := he ⟨f, hf⟩
      obtain ⟨L, hL⟩ := hbuild_conv n
      refine ⟨L, ?_⟩
      have htail : ∀ k : ℕ, ∃ j : ℕ, k + (n + 1) ≤ j ∧
          ψ (k + (n + 1)) = (build (n + 1)).val j := fun k => by
        obtain ⟨τ, hτ, hτeq⟩ := hbuild_sub (n + 1) (k + (n + 1)) (Nat.le_add_left _ _)
        refine ⟨τ (k + (n + 1)), hτ.id_le _, ?_⟩
        change (build (k + (n + 1))).val (k + (n + 1)) = _
        rw [hτeq]; rfl
      choose j hjle hjeq using htail
      have hjtop : Tendsto j atTop atTop :=
        tendsto_atTop_mono hjle (tendsto_add_atTop_nat (n + 1))
      have hshift : Tendsto (fun k => f (ψ (k + (n + 1)))) atTop (𝓝 L) := by
        have hcomp := hL.comp hjtop
        have hfeq : (e n).val = f := congrArg Subtype.val hn
        simpa only [Function.comp_def, hfeq, ← hjeq] using hcomp
      exact (tendsto_add_atTop_iff_nat (n + 1)).mp hshift
    · exact hnot ⟨id, strictMono_id, fun f hf => (hne ⟨f, hf⟩).elim⟩
  exact le_antisymm hle hge

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7CSierpinski

end
end _Consolidated_003

-- Source: TbeOp0145.lean
section _Consolidated_004


/-!
# Failure of productivity of the Menger property under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0145

open CoverGames SelectionPrinciples

/-- The two formulations differ in their treatment of covers containing the whole
space. Such a cover allows a single move to cover everything. -/
theorem isMengerSpace_iff_wins {X : Type*} [TopologicalSpace X] :
    IsMengerSpace X ↔ Wins .point .fin .sequence X := by
  classical
  constructor
  · intro h
    have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
        ∃ F : ℕ → Set (Set X), (∀ n, F n ⊆ U n ∧ (F n).Finite) ∧ Covers .point (⋃ n, F n) := by
      by_cases hp : ∀ n, univ ∉ U n
      · have ho (n : ℕ) : IsOpenCover (U n) := by
          refine ⟨⟨(hu n).1, fun x ↦ ?_, hp n⟩, (hu n).2.1⟩
          obtain ⟨v, hv, hx⟩ := (hu n).2.2.2 {x} ⟨x, rfl⟩
          exact ⟨v, hv, hx (mem_singleton x)⟩
        obtain ⟨F, hF, hc⟩ := h U ho
        refine ⟨F, fun n ↦ (hF n).symm, ?_⟩
        rintro _ ⟨x, rfl⟩
        obtain ⟨v, hv, hx⟩ := (show IsOpenCover _ from hc).covers x
        exact ⟨v, hv, singleton_subset_iff.mpr hx⟩
      push Not at hp
      obtain ⟨i, hi⟩ := hp
      refine ⟨fun n ↦ if n = i then {univ} else ∅, fun n ↦ ?_, fun s _ ↦
        ⟨univ, mem_iUnion.mpr ⟨i, by simp only [↓reduceIte, mem_singleton_iff]⟩, subset_univ s⟩⟩
      by_cases hn : n = i
      · subst n
        simpa only [↓reduceIte, singleton_subset_iff, finite_singleton, and_true] using hi
      simp only [hn, ↓reduceIte, empty_subset, finite_empty, and_self]
    choose! F hs hc using aux
    refine ⟨F, ?_, fun U hu ↦ ⟨hs U hu, hc U hu⟩⟩
    intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro h U hu
    change ∀ n, IsOpenCover (U n) at hu
    have hl (n : ℕ) : Legal .point (U n) := by
      refine ⟨(hu n).nonempty, (hu n).isOpen, fun he ↦ (he rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨v, hv, hx⟩ := (hu n).covers x
      exact ⟨v, hv, singleton_subset_iff.mpr hx⟩
    obtain ⟨F, _, hw⟩ := h.out
    obtain ⟨hs, hc⟩ := hw U hl
    have cov (x : X) : ∃ v ∈ ⋃ n, F U n, x ∈ v := by
      obtain ⟨v, hv, hx⟩ := hc {x} ⟨x, rfl⟩
      exact ⟨v, hv, hx (mem_singleton x)⟩
    refine ⟨F U, fun n ↦ ⟨(hs n).2, (hs n).1⟩, ⟨⟨?_, cov, ?_⟩, ?_⟩⟩
    · obtain ⟨v, hv⟩ := (hu 0).nonempty
      obtain ⟨x, _⟩ := not_forall.mp (fun h ↦ (hu 0).not_univ
        ((eq_univ_of_forall (s := v) h) ▸ hv))
      obtain ⟨w, hw, _⟩ := cov x
      exact ⟨w, hw⟩
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact (hu n).not_univ ((hs n).1 hn)
    · intro v hv
      obtain ⟨n, hn⟩ := mem_iUnion.mp hv
      exact (hu n).isOpen v ((hs n).1 hn)

/-- Under CH, taking the two factors equal already refutes productivity for
Menger subsets of the real line. -/
theorem not_menger_productive (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ SelectionAndReals.MengerConsistentlyProductive := by
  intro h
  obtain ⟨S, hS, hs⟩ := ForbiddenTriples.special_luzin_real_counter hCH
  have hm := isMengerSpace_iff_wins.mpr hS.finite
  exact hs (isMengerSpace_iff_wins.mp (h S S hm hm))

end TopologyByExample.OpenProblems.Solutions.TbeOp0145

end
end _Consolidated_004

-- Source: TbeOp4287.lean
section _Consolidated_005

/-!
# TBE-OP-4287: increasing countable unions of `Ω_Γ` sets of reals

TBE-OP-4287 (Tsaban, *Selection principles and special sets of reals*, Problem 5.2) asks whether
the union of an increasing sequence of subsets of `ℝ`, each with the property `Ω_Γ` (every open
`ω`-cover contains an open `γ`-cover), again has `Ω_Γ`. The answer is yes: this is Jordan's
theorem, in the form proved by Orenshtein and Tsaban (Theorem 2.8), and is recorded as the
solution of the problem in Update 5 of the arXiv version of Tsaban's survey.

The general statement for increasing unions of subspaces of a `T₁` space is
`TopologyByExample.SelectionPrinciples.omegaGamma_of_monotone_of_t1`; here it is applied inside
the subspace `⋃ n, X n` of `ℝ`, after identifying each `X n` with its copy in that subspace.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Theorem 2.8.
* F. Jordan, *There are no hereditary productive γ-spaces*, Topology Appl. 155 (2008),
  1786–1791 (not consulted).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems.SelectionAndReals

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4287

/-- Each `X n` is a continuous surjective image of its copy inside the union. -/
theorem omegaGamma_preimage_val {X : ℕ → Set ℝ} (n : ℕ) (h : OmegaGamma (X n)) :
    OmegaGamma ((Subtype.val : (⋃ k, X k) → ℝ) ⁻¹' X n) :=
  h.of_surjective (f := fun x : X n => ⟨⟨x.val, mem_iUnion_of_mem n x.property⟩, x.property⟩)
    (by fun_prop) fun y => ⟨⟨y.val.val, y.property⟩, rfl⟩

/-- **TBE-OP-4287** (Jordan; Orenshtein–Tsaban, Theorem 2.8): the union of an increasing sequence
of `Ω_Γ` subsets of `ℝ` is `Ω_Γ`. -/
theorem proved : OmegaGammaIncreasingUnion := by
  intro X hmono hX
  have hmono' : Monotone fun n => (Subtype.val : (⋃ k, X k) → ℝ) ⁻¹' X n :=
    fun _ _ h => preimage_mono (monotone_nat_of_le_succ hmono h)
  have hunion : ⋃ n, (Subtype.val : (⋃ k, X k) → ℝ) ⁻¹' X n = univ := by
    rw [← preimage_iUnion, Subtype.coe_preimage_self]
  exact omegaGamma_of_monotone_of_t1 hmono' hunion fun n => omegaGamma_preimage_val n (hX n)

end TopologyByExample.OpenProblems.Solutions.TbeOp4287

end
end _Consolidated_005

-- Source: TbeOp4093.lean
section _Consolidated_006

/-!
# `S_fin(Γ, Ω)` is hereditary for `F_σ` subsets

Problem TBE-OP-4093 (Tsaban's Problem 6.2, `S_fin` part) asks whether the selection property
`S_fin(Γ, Ω)` of a set of reals passes to its relatively `F_σ` subsets. Orenshtein and Tsaban
answered this positively (Trans. Amer. Math. Soc. 363 (2011), Corollary 2.4): the property is
hereditary for closed subsets and preserved by increasing countable unions, and an `F_σ` subset
is the increasing union of finitely many of its closed pieces at a time.

The general results, for arbitrary topological spaces, are in
`TopologyByExample.OpenProblems.Solutions.SelectionAdditivity.IncreasingUnion`; this file only
specializes them. Section 2 of the paper of Orenshtein and Tsaban was read directly in writing
these files; the statement of Tsaban's problem was checked only through an OpenAI Codex literature
search.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4093

/-- `S_fin(Γ, Ω)` is hereditary for `F_σ` subsets of sets of reals. -/
theorem proved : SelectionAndReals.SfinGammaOmegaFsigmaHereditary :=
  fun _ _ hF hX => selectionSfin_gamma_omega_iUnion_isClosed hF hX

end TopologyByExample.OpenProblems.Solutions.TbeOp4093

end
end _Consolidated_006

-- Source: TbeOp1003/BoxNull.lean
section _Consolidated_007

/-!
# Box-counting null sets are null-additive

Machinery for TBE-OP-1003 (the sufficiency half), in the form adapted to the
known proofs of the converse direction, where the pieces of a cover may depend on the scales.

`IsBoxNull X` says: for every sequence of scales `δ k > 0` and every sequence of bounds
`B k → ∞`, the set `X` is a countable union of pieces `S j` each of which, for all large `k`, is
covered by at most `B k` balls of radius `δ k`. `IsBoxNull2` is the planar analogue, with
coordinatewise distances (open squares). We prove

* `HasSmallCovers.isBoxNull`: small covers with bound `id` give `IsBoxNull`;
* `IsBoxNull.prod`: `IsBoxNull X → IsBoxNull Y → IsBoxNull2 (X ×ˢ Y)` (bounds `Nat.sqrt (B k)`);
* `isNull2_add_of_isBoxNull2`: `IsBoxNull2 Z → IsNull2 N → IsNull2 (Z + N)`;
* `nullAdditiveProduct_of_isBoxNull`: the conclusion of the catalogue statement of TBE-OP-1003
  for `X` and `Y` with `IsBoxNull X` and `IsBoxNull Y`.

That every null-additive subset of the line satisfies `IsBoxNull` is proved in the file
`Necessity`, by our own adaptation to the reals of the scheme of S. Shelah, *Every null-additive
set is meager-additive*, together with the counting step of O. Zindulka, *Null-additive sets and
packing measures* (preprint).
The proofs below are our own direct arguments; the Borel–Cantelli step is
`isNull2_add_core`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- `IsBoxNull X`: for all scales `δ k > 0` and all bounds `B k → ∞`, `X` is covered by
countably many pieces `S j`, each covered for all large `k` by at most `B k` balls of radius
`δ k`. -/
def IsBoxNull (X : Set ℝ) : Prop :=
  ∀ δ : ℕ → ℝ, (∀ k, 0 < δ k) → ∀ B : ℕ → ℕ, Tendsto B atTop atTop →
    ∃ S : ℕ → Set ℝ, X ⊆ ⋃ j, S j ∧
      ∀ j, ∀ᶠ k in atTop, ∃ F : Finset ℝ, F.card ≤ B k ∧ S j ⊆ ⋃ y ∈ F, ball y (δ k)

/-- The planar analogue of `IsBoxNull`, with distances measured coordinatewise: each piece is,
for all large `k`, covered by at most `B k` open squares of half-side `δ k`. -/
def IsBoxNull2 (Z : Set (ℝ × ℝ)) : Prop :=
  ∀ δ : ℕ → ℝ, (∀ k, 0 < δ k) → ∀ B : ℕ → ℕ, Tendsto B atTop atTop →
    ∃ S : ℕ → Set (ℝ × ℝ), Z ⊆ ⋃ j, S j ∧
      ∀ j, ∀ᶠ k in atTop, ∃ F : Finset (ℝ × ℝ), F.card ≤ B k ∧
        S j ⊆ ⋃ y ∈ F, {z | |z.1 - y.1| < δ k ∧ |z.2 - y.2| < δ k}

/-- Small covers with bound `id` give `IsBoxNull`: the pieces are the sets of points covered
from stage `j` on, and at scale `k` one uses the net of stage `B k`. -/
theorem HasSmallCovers.isBoxNull {X : Set ℝ} (H : HasSmallCovers id X) : IsBoxNull X := by
  intro δ hδ B hB
  have hK : ∀ n, ∃ K, ∀ k ≥ K, n < B k := fun n =>
    eventually_atTop.1 (tendsto_atTop.1 hB (n + 1))
  choose K hK using hK
  have hε := fun n => exists_pos_le_finset (range (K n)) δ hδ
  choose ε hεpos hεle using hε
  obtain ⟨F, hF, hcov⟩ := H ε hεpos
  refine ⟨fun j => {x | ∀ n ≥ j, ∃ y ∈ F n, |x - y| < ε n}, fun x hx => ?_, fun j => ?_⟩
  · obtain ⟨j, hj⟩ := eventually_atTop.1 (hcov x hx)
    exact mem_iUnion.2 ⟨j, hj⟩
  · filter_upwards [tendsto_atTop.1 hB j] with k hk
    refine ⟨F (B k), hF (B k), fun x hx => ?_⟩
    obtain ⟨y, hy, hxy⟩ := hx (B k) hk
    have hkK : k < K (B k) := by
      by_contra hcon
      exact lt_irrefl _ (hK (B k) k (not_lt.1 hcon))
    have := hεle (B k) k (Finset.mem_range.2 hkK)
    exact mem_iUnion₂.2 ⟨y, hy, by rw [mem_ball, Real.dist_eq]; linarith⟩

/-- `Nat.sqrt` of a sequence tending to infinity tends to infinity. -/
theorem tendsto_sqrt_comp {B : ℕ → ℕ} (hB : Tendsto B atTop atTop) :
    Tendsto (fun k => Nat.sqrt (B k)) atTop atTop := by
  refine tendsto_atTop.2 fun m => ?_
  filter_upwards [tendsto_atTop.1 hB (m * m)] with k hk
  exact Nat.le_sqrt.2 hk

/-- Products of box-null sets of reals are box-null in the plane. -/
theorem IsBoxNull.prod {X Y : Set ℝ} (hX : IsBoxNull X) (hY : IsBoxNull Y) :
    IsBoxNull2 (X ×ˢ Y) := by
  intro δ hδ B hB
  obtain ⟨S, hXS, hS⟩ := hX δ hδ _ (tendsto_sqrt_comp hB)
  obtain ⟨T, hYT, hT⟩ := hY δ hδ _ (tendsto_sqrt_comp hB)
  refine ⟨fun j => S (Nat.unpair j).1 ×ˢ T (Nat.unpair j).2, fun z hz => ?_, fun j => ?_⟩
  · obtain ⟨m, hm⟩ := mem_iUnion.1 (hXS hz.1)
    obtain ⟨m', hm'⟩ := mem_iUnion.1 (hYT hz.2)
    exact mem_iUnion.2 ⟨Nat.pair m m', by simpa [Nat.unpair_pair] using And.intro hm hm'⟩
  · filter_upwards [hS (Nat.unpair j).1, hT (Nat.unpair j).2] with k ⟨F, hF, hFS⟩ ⟨G, hG, hGT⟩
    refine ⟨F ×ˢ G, ?_, fun z hz => ?_⟩
    · rw [Finset.card_product]
      exact (Nat.mul_le_mul hF hG).trans (Nat.sqrt_le _)
    · obtain ⟨f, hf, hzf⟩ := mem_iUnion₂.1 (hFS hz.1)
      obtain ⟨g, hg, hzg⟩ := mem_iUnion₂.1 (hGT hz.2)
      rw [mem_ball, Real.dist_eq] at hzf hzg
      exact mem_iUnion₂.2 ⟨(f, g), Finset.mem_product.2 ⟨hf, hg⟩, hzf, hzg⟩

/-- A set covered for all large `k` by finite sets `F` with at most `h k` points (within `ε k`
coordinatewise) is covered in the indexed form used by `isNull2_add_core`. -/
theorem exists_seq_of_eventually {Z : Set (ℝ × ℝ)} {h : ℕ → ℕ} {ε : ℕ → ℝ}
    (H : ∀ᶠ k in atTop, ∃ F : Finset (ℝ × ℝ), F.card ≤ h k ∧
      Z ⊆ ⋃ y ∈ F, {z | |z.1 - y.1| < ε k ∧ |z.2 - y.2| < ε k}) :
    ∃ y : ℕ → ℕ → ℝ × ℝ, ∀ z ∈ Z, ∀ᶠ k in atTop,
      ∃ i < h k, |z.1 - (y k i).1| < ε k ∧ |z.2 - (y k i).2| < ε k := by
  obtain ⟨K, hK⟩ := eventually_atTop.1 H
  have hex : ∀ k, ∃ F : Finset (ℝ × ℝ), K ≤ k → F.card ≤ h k ∧
      Z ⊆ ⋃ y ∈ F, {z | |z.1 - y.1| < ε k ∧ |z.2 - y.2| < ε k} := by
    intro k
    by_cases hk : K ≤ k
    · obtain ⟨F, hF⟩ := hK k hk
      exact ⟨F, fun _ => hF⟩
    · exact ⟨∅, fun h' => absurd h' hk⟩
  choose G hGspec using hex
  refine ⟨fun k i => (G k).toList.getD i 0, fun z hz => ?_⟩
  filter_upwards [eventually_ge_atTop K] with k hk
  have hG := hGspec k hk
  obtain ⟨w, hw, h₁, h₂⟩ := mem_iUnion₂.1 (hG.2 hz)
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 (Finset.mem_toList.2 hw)
  refine ⟨i, lt_of_lt_of_le (by simpa only [length_toList] using hi) hG.1, ?_⟩
  rw [List.getD_eq_getElem _ _ hi]
  exact ⟨h₁, h₂⟩

/-- **Box-null sets are null-additive.** If `IsBoxNull2 Z`, then `Z + N` is null for every
planar null set `N`. -/
theorem isNull2_add_of_isBoxNull2 {Z N : Set (ℝ × ℝ)} (hZ : IsBoxNull2 Z) (hN : IsNull2 N) :
    IsNull2 {p : ℝ × ℝ | ∃ q ∈ Z, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} := by
  obtain ⟨ε, hεpos, hcore⟩ := isNull2_add_core (fun k => k + 1) hN
  obtain ⟨S, hZS, hS⟩ := hZ ε hεpos (fun k => k + 1) (tendsto_add_atTop_nat 1)
  have hpiece : ∀ j, IsNull2 {p : ℝ × ℝ | ∃ q ∈ S j, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} :=
    fun j => by
      obtain ⟨y, hy⟩ := exists_seq_of_eventually (hS j)
      exact hcore (S j) y hy
  refine (isNull2_iUnion hpiece).mono ?_
  rintro _ ⟨q, hq, t, ht, rfl⟩
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hZS hq)
  exact mem_iUnion.2 ⟨j, q, hj, t, ht, rfl⟩

/-- **Box-null sets have null-additive products.** If `IsBoxNull X` and `IsBoxNull Y`, then
`X ×ˢ Y + N` is null for every planar null set `N`: the conclusion of the catalogue statement of
TBE-OP-1003 for such `X` and `Y`. -/
theorem nullAdditiveProduct_of_isBoxNull {X Y : Set ℝ} (hX : IsBoxNull X) (hY : IsBoxNull Y)
    {N : Set (ℝ × ℝ)} (hN : IsNull2 N) :
    IsNull2 {p : ℝ × ℝ | ∃ q ∈ X ×ˢ Y, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} :=
  isNull2_add_of_isBoxNull2 (hX.prod hY) hN

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_007
