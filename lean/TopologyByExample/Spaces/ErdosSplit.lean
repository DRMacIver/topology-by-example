/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitIter
public import TopologyByExample.Spaces.NormDispersion
public import TopologyByExample.Spaces.CantorDoubledFinitePoints
public import TopologyByExample.Spaces.CantorPlusCofinitePoint
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CompleteErdosSpaceSwaps
public import TopologyByExample.Spaces.ErdosInfinity
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.ErdosNormExtensionHomeomorphisms
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.LeafBundle020
public import TopologyByExample.Spaces.SparseTwin002
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.TinyBundle001
public import TopologyByExample.Spaces.TinyBundle005
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Spaces.TinyBundle008
public import TopologyByExample.Spaces.TinyBundle010
public import TopologyByExample.Spaces.TinyBundle012
public import TopologyByExample.Spaces.TinyBundle013
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.GridProperties

/-!
# Transfinite splitting of Erdős spaces and sequentially discrete dispersion-point spaces

This module instantiates `SplitIter` and `NormDispersion` on `ErdosSpace`, `CompleteErdosSpace`,
and `ErdosNormExtension × ℚ` to obtain five Lindelöf, separable, paracompact Hausdorff (hence
fully normal), sequentially discrete spaces of cardinality `2^𝔠` containing `βℕ`:

* `ErdosSplit.Erdos`: meagre, totally separated, not zero-dimensional.
* `ErdosSplit.CompleteErdos`: Baire, totally separated, not zero-dimensional.
* `ErdosSplit.NormExtRat`: meagre, totally disconnected, not totally separated.
* `ErdosSplit.DispersionMeagre`: meagre, biconnected with a dispersion point, not locally connected.
* `ErdosSplit.DispersionBaire`: Baire, biconnected with a dispersion point, not locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal MeasureTheory
open scoped ENNReal

namespace TopologyByExample.ErdosSplit

/-! ### Reusable `ℓ²` even/odd splicing lemmas -/

/-- Even-indexed dyadic tail starting at offset `N` with amplitude `2^(-M)`. -/
def evenTailFun (N M : ℕ) (a : ℕ → Bool) (k : ℕ) : ℝ :=
  if N ≤ k ∧ (k - N) % 2 = 0 then
    if a ((k - N) / 2) then (1 / 2 : ℝ) ^ ((k - N) / 2 + M) else 0
  else 0

theorem memℓp_evenTailFun (N M : ℕ) (a : ℕ → Bool) :
    Memℓp (evenTailFun N M a) 2 := by
  rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)]
  have hgeom : Summable (fun j : ℕ ↦ ((1 / 4 : ℝ) ^ j)) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  let g : ℕ → ℕ := fun j ↦ N + 2 * j
  have hg : Function.Injective g := fun j₁ j₂ h ↦ by dsimp [g] at h; omega
  have hcomp : Summable (Function.extend g (fun j ↦ (1 / 4 : ℝ) ^ j) (fun _ ↦ 0)) := by
    rw [← hg.summable_iff (fun k hk ↦ Function.extend_apply' (fun j ↦ (1 / 4 : ℝ) ^ j)
      (fun _ ↦ 0) k hk)]
    simpa only [Function.comp_def, hg.extend_apply] using hgeom
  refine Summable.of_nonneg_of_le (fun k ↦ by positivity) (fun k ↦ ?_) hcomp
  simp only [ENNReal.toReal_ofNat, Real.rpow_two, evenTailFun]
  by_cases hk : N ≤ k ∧ (k - N) % 2 = 0
  · have hkg : g ((k - N) / 2) = k := by dsimp [g]; omega
    rw [← hkg, hg.extend_apply, hkg, ite_eq_left hk]
    split_ifs
    · rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), sq, ← pow_add]
      have hpow : (1 / 2 : ℝ) ^ (((k - N) / 2 + M) + ((k - N) / 2 + M)) ≤
          (1 / 2 : ℝ) ^ (2 * ((k - N) / 2)) :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      calc (1 / 2 : ℝ) ^ ((k - N) / 2 + M + ((k - N) / 2 + M))
          ≤ (1 / 2 : ℝ) ^ (2 * ((k - N) / 2)) := hpow
        _ = ((1 / 2 : ℝ) ^ 2) ^ ((k - N) / 2) := pow_mul _ _ _
        _ = (1 / 4 : ℝ) ^ ((k - N) / 2) := by norm_num
    · rw [norm_zero, zero_pow (by norm_num : 2 ≠ 0)]; positivity
  · have hnotr : k ∉ range g := by
      rintro ⟨j, rfl⟩
      exact hk ⟨by dsimp [g]; omega, by dsimp [g]; omega⟩
    rw [ite_eq_right hk, norm_zero, zero_pow (by norm_num : 2 ≠ 0),
      Function.extend_apply' _ _ _ hnotr]

/-- Even-indexed dyadic tail as an element of `ℓ²(ℕ, ℝ)`. -/
def evenTail (N M : ℕ) (a : ℕ → Bool) : lp (fun _ : ℕ ↦ ℝ) 2 :=
  ⟨evenTailFun N M a, memℓp_evenTailFun N M a⟩

theorem norm_evenTail_le (N M : ℕ) (a : ℕ → Bool) :
    ‖evenTail N M a‖ ≤ 2 * (1 / 2 : ℝ) ^ M := by
  have hsq : ‖evenTail N M a‖ ^ 2 ≤ (2 * (1 / 2 : ℝ) ^ M) ^ 2 := by
    have hr := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) (evenTail N M a)
    simp only [ENNReal.toReal_ofNat, Real.rpow_two] at hr
    rw [hr]
    let g : ℕ → ℕ := fun j ↦ N + 2 * j
    have hg : Function.Injective g := fun j₁ j₂ h ↦ by dsimp [g] at h; omega
    have hterm : ∀ k : ℕ, ‖evenTail N M a k‖ ^ 2 ≤
        Function.extend g (fun j ↦ (1 / 4 : ℝ) ^ M * (1 / 4 : ℝ) ^ j) (fun _ ↦ 0) k := by
      intro k
      by_cases hk : N ≤ k ∧ (k - N) % 2 = 0
      · have hkg : g ((k - N) / 2) = k := by dsimp [g]; omega
        rw [← hkg, hg.extend_apply]
        change ‖evenTailFun N M a (g ((k - N) / 2))‖ ^ 2 ≤ _
        rw [hkg]
        simp only [evenTailFun, ite_eq_left hk]
        split_ifs
        · rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), sq, ← pow_add]
          have h1 : (1 / 2 : ℝ) ^ ((k - N) / 2 + M + ((k - N) / 2 + M)) =
              ((1 / 2 : ℝ) ^ 2) ^ (M + (k - N) / 2) := by
            rw [← pow_mul]; congr 1; omega
          rw [h1, show ((1 / 2 : ℝ) ^ 2) = (1 / 4 : ℝ) by norm_num, pow_add]
        · simp only [norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, one_div,
            inv_pow, inv_pos, Nat.ofNat_pos, pow_pos, mul_nonneg_iff_of_pos_left, inv_nonneg,
            Nat.ofNat_nonneg, pow_nonneg]
      · have hnotr : k ∉ range g := by
          rintro ⟨j, rfl⟩
          exact hk ⟨by dsimp [g]; omega, by dsimp [g]; omega⟩
        rw [Function.extend_apply' _ _ _ hnotr]
        change ‖evenTailFun N M a k‖ ^ 2 ≤ 0
        simp only [evenTailFun, hk, ↓reduceIte, norm_zero, ne_eq, OfNat.ofNat_ne_zero,
            not_false_eq_true, zero_pow, Std.le_refl]
    have hgeom : Summable (fun j : ℕ ↦ (1 / 4 : ℝ) ^ M * (1 / 4 : ℝ) ^ j) :=
      (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
    have hs1 : Summable (fun k : ℕ ↦ ‖evenTail N M a k‖ ^ 2) := by
      have h := (memℓp_evenTailFun N M a).summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
      change Summable (fun k : ℕ ↦ ‖evenTailFun N M a k‖ ^ 2)
      simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
    have hs2 : Summable (Function.extend g (fun j ↦ (1 / 4 : ℝ) ^ M * (1 / 4 : ℝ) ^ j)
        (fun _ ↦ 0)) := by
      rw [← hg.summable_iff (fun k hk ↦ Function.extend_apply'
        (fun j ↦ (1 / 4 : ℝ) ^ M * (1 / 4 : ℝ) ^ j) (fun _ ↦ 0) k hk)]
      simpa only [Function.comp_def, hg.extend_apply] using hgeom
    calc ∑' k : ℕ, ‖evenTail N M a k‖ ^ 2
        ≤ ∑' k : ℕ, Function.extend g (fun j ↦ (1 / 4 : ℝ) ^ M * (1 / 4 : ℝ) ^ j)
            (fun _ ↦ 0) k := hs1.tsum_le_tsum hterm hs2
      _ = ∑' j : ℕ, (1 / 4 : ℝ) ^ M * (1 / 4 : ℝ) ^ j := by
          rw [← hg.tsum_eq (fun k hk ↦ by
            by_contra hnot
            exact hk (Function.extend_apply'
              (fun j ↦ (1 / 4 : ℝ) ^ M * (1 / 4 : ℝ) ^ j) (fun _ ↦ 0) k hnot))]
          simp only [hg.extend_apply]
      _ = (1 / 4 : ℝ) ^ M * ∑' j : ℕ, (1 / 4 : ℝ) ^ j := tsum_mul_left
      _ = (1 / 4 : ℝ) ^ M * (1 - 1 / 4)⁻¹ := by
          rw [tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
      _ ≤ 4 * (1 / 4 : ℝ) ^ M := by nlinarith [pow_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 4) M]
      _ = (2 * (1 / 2 : ℝ) ^ M) ^ 2 := by
          rw [mul_pow, ← pow_mul, mul_comm M 2, pow_mul]; norm_num
  have hnonneg : 0 ≤ 2 * (1 / 2 : ℝ) ^ M := by positivity
  nlinarith [norm_nonneg (evenTail N M a)]

/-- Odd-indexed reindexing of a vector `z ∈ ℓ²(ℕ, ℝ)` starting at offset `N`. -/
def oddShiftFun (N : ℕ) (z : lp (fun _ : ℕ ↦ ℝ) 2) (k : ℕ) : ℝ :=
  if N ≤ k ∧ (k - N) % 2 = 1 then z ((k - N) / 2) else 0

private theorem oddShiftFun_eq_extend (N : ℕ) (z : lp (fun _ : ℕ ↦ ℝ) 2) :
    oddShiftFun N z = Function.extend (fun j : ℕ ↦ N + 2 * j + 1) (fun j ↦ z j) (fun _ ↦ 0) := by
  let g : ℕ → ℕ := fun j ↦ N + 2 * j + 1
  have hg : Function.Injective g := fun j₁ j₂ h ↦ by dsimp [g] at h; omega
  ext k
  by_cases hk : N ≤ k ∧ (k - N) % 2 = 1
  · have hkg : g ((k - N) / 2) = k := by dsimp [g]; omega
    rw [← hkg, hg.extend_apply]
    simp only [oddShiftFun, hkg, ite_eq_left hk]
  · have hnotr : k ∉ range g := by
      rintro ⟨j, rfl⟩
      exact hk ⟨by dsimp [g]; omega, by dsimp [g]; omega⟩
    rw [Function.extend_apply' _ _ _ hnotr]
    simp only [oddShiftFun, hk, ↓reduceIte]

theorem memℓp_oddShiftFun (N : ℕ) (z : lp (fun _ : ℕ ↦ ℝ) 2) :
    Memℓp (oddShiftFun N z) 2 := by
  rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)]
  simp only [ENNReal.toReal_ofNat, Real.rpow_two]
  let g : ℕ → ℕ := fun j ↦ N + 2 * j + 1
  have hg : Function.Injective g := fun j₁ j₂ h ↦ by dsimp [g] at h; omega
  have hzs : Summable (fun j : ℕ ↦ ‖z j‖ ^ 2) := by
    have h := z.property.summable (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal)
    simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h
  have heq : (fun k : ℕ ↦ ‖oddShiftFun N z k‖ ^ 2) =
      Function.extend g (fun j ↦ ‖z j‖ ^ 2) (fun _ ↦ 0) := by
    ext k
    rw [oddShiftFun_eq_extend]
    by_cases hk : k ∈ range g
    · obtain ⟨j, rfl⟩ := hk
      rw [hg.extend_apply, hg.extend_apply]
    · rw [Function.extend_apply' _ _ _ hk, Function.extend_apply' _ _ _ hk]
      simp only [norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]
  rw [heq]
  rw [← hg.summable_iff (fun k hk ↦ Function.extend_apply' (fun j ↦ ‖z j‖ ^ 2) (fun _ ↦ 0) k hk)]
  simpa only [Function.comp_def, hg.extend_apply] using hzs

/-- Odd-indexed shift operator on `ℓ²(ℕ, ℝ)`. -/
def oddShift (N : ℕ) (z : lp (fun _ : ℕ ↦ ℝ) 2) : lp (fun _ : ℕ ↦ ℝ) 2 :=
  ⟨oddShiftFun N z, memℓp_oddShiftFun N z⟩

theorem norm_oddShift (N : ℕ) (z : lp (fun _ : ℕ ↦ ℝ) 2) : ‖oddShift N z‖ = ‖z‖ := by
  have hsq : ‖oddShift N z‖ ^ 2 = ‖z‖ ^ 2 := by
    have h1 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) (oddShift N z)
    have h2 := lp.norm_rpow_eq_tsum (by norm_num : (0 : ℝ) < (2 : ℝ≥0∞).toReal) z
    simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1 h2
    rw [h1, h2]
    let g : ℕ → ℕ := fun j ↦ N + 2 * j + 1
    have hg : Function.Injective g := fun j₁ j₂ h ↦ by dsimp [g] at h; omega
    have heq : (fun k : ℕ ↦ ‖oddShift N z k‖ ^ 2) =
        Function.extend g (fun j ↦ ‖z j‖ ^ 2) (fun _ ↦ 0) := by
      ext k
      change ‖oddShiftFun N z k‖ ^ 2 = _
      rw [oddShiftFun_eq_extend]
      by_cases hk : k ∈ range g
      · obtain ⟨j, rfl⟩ := hk
        rw [hg.extend_apply, hg.extend_apply]
      · rw [Function.extend_apply' _ _ _ hk, Function.extend_apply' _ _ _ hk]
        simp only [norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]
    rw [heq, ← hg.tsum_eq (fun k hk ↦ by
      by_contra hnot
      exact hk (Function.extend_apply' (fun j ↦ ‖z j‖ ^ 2) (fun _ ↦ 0) k hnot))]
    simp only [hg.extend_apply]
  nlinarith [norm_nonneg (oddShift N z), norm_nonneg z]

private theorem oddShift_sub (N : ℕ) (z₁ z₂ : lp (fun _ : ℕ ↦ ℝ) 2) :
    oddShift N z₁ - oddShift N z₂ = oddShift N (z₁ - z₂) := by
  apply lp.ext; funext k
  change oddShiftFun N z₁ k - oddShiftFun N z₂ k = oddShiftFun N (z₁ - z₂) k
  simp only [oddShiftFun]
  split_ifs <;> simp

theorem oddShift_zero (N : ℕ) : oddShift N 0 = 0 := by
  apply lp.ext; funext k
  change oddShiftFun N 0 k = 0
  simp only [oddShiftFun, ZeroMemClass.coe_zero, PreLp.zero_apply, ite_self]

/-- Splicing a prefix `p` (supported on `< N`), an even dyadic tail `a`, and an odd tail `z`
into `ErdosSpace`. -/
def spliceErdos (N M : ℕ) (p : ErdosSpace) (hp : ∀ k ≥ N, ErdosSpace.inclusion p k = 0)
    (a : ℕ → Bool) (z : CompleteErdosSpace) : ErdosSpace :=
  ⟨ErdosSpace.inclusion p + evenTail N M a + oddShift N z.val, fun k ↦ by
    change ∃ q : ℚ, ErdosSpace.inclusion p k + evenTailFun N M a k + oddShiftFun N z.val k = (q : ℝ)
    by_cases hk : k < N
    · have he : evenTailFun N M a k = 0 := by simp only [evenTailFun, not_le.mpr hk, false_and,
        ↓reduceIte]
      have ho : oddShiftFun N z.val k = 0 := by simp only [oddShiftFun, not_le.mpr hk, false_and,
          ↓reduceIte]
      rw [he, ho, add_zero, add_zero]
      exact p.property k
    · have hp0 : ErdosSpace.inclusion p k = 0 := hp k (not_lt.mp hk)
      rw [hp0, zero_add]
      by_cases heven : (k - N) % 2 = 0
      · have ho : oddShiftFun N z.val k = 0 := by
          simp only [oddShiftFun, heven, zero_ne_one, and_false, ↓reduceIte]
        rw [ho, add_zero]
        simp only [evenTailFun, ite_eq_left (And.intro (not_lt.mp hk) heven)]
        split_ifs
        · exact ⟨(1 / 2 : ℚ) ^ ((k - N) / 2 + M), by push_cast; rfl⟩
        · exact ⟨0, by simp⟩
      · have hodd : (k - N) % 2 = 1 := by omega
        have he : evenTailFun N M a k = 0 := by
          simp only [evenTailFun, heven, and_false, ↓reduceIte]
        rw [he, zero_add]
        simp only [oddShiftFun, ite_eq_left (And.intro (not_lt.mp hk) hodd)]
        rcases z.property ((k - N) / 2) with h0 | ⟨m, hm⟩
        · exact ⟨0, by rw [h0]; simp⟩
        · exact ⟨(1 / 2 : ℚ) ^ m, by rw [← hm]; push_cast; rfl⟩⟩

/-- `spliceErdos` is an isometry from `CompleteErdosSpace` into `ErdosSpace`. -/
theorem isometry_spliceErdos (N M : ℕ) (p : ErdosSpace)
    (hp : ∀ k ≥ N, ErdosSpace.inclusion p k = 0) (a : ℕ → Bool) :
    Isometry (spliceErdos N M p hp a) := by
  intro z₁ z₂
  rw [edist_dist, edist_dist]
  congr 1
  rw [← ErdosSpace.isometry_inclusion.dist_eq, ← CompleteErdosSpace.isometry_inclusion.dist_eq,
    ← ErdosSpace.isometry_inclusion.dist_eq, dist_eq_norm, dist_eq_norm]
  change ‖(ErdosSpace.inclusion p + evenTail N M a + oddShift N z₁.val) -
    (ErdosSpace.inclusion p + evenTail N M a + oddShift N z₂.val)‖ = ‖z₁.val - z₂.val‖
  rw [add_sub_add_left_eq_sub, oddShift_sub, norm_oddShift]

/-- Distinct even-tail selectors produce disjoint `spliceErdos` ranges. -/
theorem spliceErdos_disjoint (N M : ℕ) (p : ErdosSpace)
    (hp : ∀ k ≥ N, ErdosSpace.inclusion p k = 0) {a₁ a₂ : ℕ → Bool} (hne : a₁ ≠ a₂)
    (z₁ z₂ : CompleteErdosSpace) :
    spliceErdos N M p hp a₁ z₁ ≠ spliceErdos N M p hp a₂ z₂ := by
  intro heq
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hne
  have hk := congrArg (fun x : ErdosSpace ↦ ErdosSpace.inclusion x (N + 2 * j)) heq
  change ErdosSpace.inclusion p (N + 2 * j) + evenTailFun N M a₁ (N + 2 * j) +
      oddShiftFun N z₁.val (N + 2 * j) =
    ErdosSpace.inclusion p (N + 2 * j) + evenTailFun N M a₂ (N + 2 * j) +
      oddShiftFun N z₂.val (N + 2 * j) at hk
  have hp0 : ErdosSpace.inclusion p (N + 2 * j) = 0 := hp (N + 2 * j) (by omega)
  have h1 : N ≤ N + 2 * j ∧ (N + 2 * j - N) % 2 = 0 := ⟨by omega, by omega⟩
  have h2 : ¬ (N ≤ N + 2 * j ∧ (N + 2 * j - N) % 2 = 1) := by omega
  have hdiv : (N + 2 * j - N) / 2 = j := by omega
  simp only [hp0, zero_add, evenTailFun, ite_eq_left h1, oddShiftFun, ite_eq_right h2, add_zero,
    hdiv] at hk
  cases h₁ : a₁ j <;> cases h₂ : a₂ j
  · exact hj (h₁.trans h₂.symm)
  · simp only [h₁, Bool.false_eq_true, ↓reduceIte, h₂, one_div, inv_pow, zero_eq_inv] at hk
    linarith [show (0 : ℝ) < (2 : ℝ) ^ (j + M) by positivity]
  · simp only [h₁, ↓reduceIte, one_div, inv_pow, h₂, Bool.false_eq_true, inv_eq_zero,
      pow_eq_zero_iff', OfNat.ofNat_ne_zero, ne_eq, Nat.add_eq_zero_iff, not_and, false_and] at hk
  · exact hj (h₁.trans h₂.symm)

/-- Splicing a truncated prefix `p` of `CompleteErdosSpace`, an even dyadic tail `a`, and an odd
tail `z` into `CompleteErdosSpace`. -/
def spliceComplete (N M : ℕ) (p : CompleteErdosSpace) (hp : ∀ k ≥ N, p.val k = 0)
    (a : ℕ → Bool) (z : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨p.val + evenTail N M a + oddShift N z.val, fun k ↦ by
    change p.val k + evenTailFun N M a k + oddShiftFun N z.val k ∈ dyadicValues
    by_cases hk : k < N
    · have he : evenTailFun N M a k = 0 := by simp only [evenTailFun, not_le.mpr hk, false_and,
        ↓reduceIte]
      have ho : oddShiftFun N z.val k = 0 := by simp only [oddShiftFun, not_le.mpr hk, false_and,
          ↓reduceIte]
      rw [he, ho, add_zero, add_zero]
      exact p.property k
    · have hp0 : p.val k = 0 := hp k (not_lt.mp hk)
      rw [hp0, zero_add]
      by_cases heven : (k - N) % 2 = 0
      · have ho : oddShiftFun N z.val k = 0 := by simp only [oddShiftFun, heven, zero_ne_one,
          and_false, ↓reduceIte]
        rw [ho, add_zero]
        simp only [evenTailFun, ite_eq_left (And.intro (not_lt.mp hk) heven)]
        split_ifs
        · exact Or.inr ⟨(k - N) / 2 + M, rfl⟩
        · exact Or.inl rfl
      · have hodd : (k - N) % 2 = 1 := by omega
        have he : evenTailFun N M a k = 0 := by simp only [evenTailFun, heven, and_false,
            ↓reduceIte]
        rw [he, zero_add]
        simp only [oddShiftFun, ite_eq_left (And.intro (not_lt.mp hk) hodd)]
        exact z.property ((k - N) / 2)⟩

theorem isometry_spliceComplete (N M : ℕ) (p : CompleteErdosSpace)
    (hp : ∀ k ≥ N, p.val k = 0) (a : ℕ → Bool) :
    Isometry (spliceComplete N M p hp a) := by
  intro z₁ z₂
  rw [edist_dist, edist_dist]
  congr 1
  rw [← CompleteErdosSpace.isometry_inclusion.dist_eq, ← ErdosSpace.isometry_inclusion.dist_eq,
    ← CompleteErdosSpace.isometry_inclusion.dist_eq, ← ErdosSpace.isometry_inclusion.dist_eq,
    dist_eq_norm, dist_eq_norm]
  change ‖(p.val + evenTail N M a + oddShift N z₁.val) -
    (p.val + evenTail N M a + oddShift N z₂.val)‖ = ‖z₁.val - z₂.val‖
  rw [add_sub_add_left_eq_sub, oddShift_sub, norm_oddShift]

theorem spliceComplete_disjoint (N M : ℕ) (p : CompleteErdosSpace)
    (hp : ∀ k ≥ N, p.val k = 0) {a₁ a₂ : ℕ → Bool} (hne : a₁ ≠ a₂)
    (z₁ z₂ : CompleteErdosSpace) :
    spliceComplete N M p hp a₁ z₁ ≠ spliceComplete N M p hp a₂ z₂ := by
  intro heq
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hne
  have hk := congrArg (fun x : CompleteErdosSpace ↦ x.val (N + 2 * j)) heq
  change p.val (N + 2 * j) + evenTailFun N M a₁ (N + 2 * j) + oddShiftFun N z₁.val (N + 2 * j) =
    p.val (N + 2 * j) + evenTailFun N M a₂ (N + 2 * j) + oddShiftFun N z₂.val (N + 2 * j) at hk
  have hp0 : p.val (N + 2 * j) = 0 := hp (N + 2 * j) (by omega)
  have h1 : N ≤ N + 2 * j ∧ (N + 2 * j - N) % 2 = 0 := ⟨by omega, by omega⟩
  have h2 : ¬ (N ≤ N + 2 * j ∧ (N + 2 * j - N) % 2 = 1) := by omega
  have hdiv : (N + 2 * j - N) / 2 = j := by omega
  simp only [hp0, zero_add, evenTailFun, ite_eq_left h1, oddShiftFun, ite_eq_right h2, add_zero,
    hdiv] at hk
  cases h₁ : a₁ j <;> cases h₂ : a₂ j
  · exact hj (h₁.trans h₂.symm)
  · simp only [h₁, Bool.false_eq_true, ↓reduceIte, h₂, one_div, inv_pow, zero_eq_inv] at hk
    linarith [show (0 : ℝ) < (2 : ℝ) ^ (j + M) by positivity]
  · simp only [h₁, ↓reduceIte, one_div, inv_pow, h₂, Bool.false_eq_true, inv_eq_zero,
      pow_eq_zero_iff', OfNat.ofNat_ne_zero, ne_eq, Nat.add_eq_zero_iff, not_and, false_and] at hk
  · exact hj (h₁.trans h₂.symm)

theorem exists_avoiding_bool {X : Type*} {S : Set X} (hS : S.Countable)
    (g : (ℕ → Bool) → CompleteErdosSpace → X)
    (hdisj : ∀ {a₁ a₂}, a₁ ≠ a₂ → ∀ z₁ z₂, g a₁ z₁ ≠ g a₂ z₂) :
    ∃ a : ℕ → Bool, ∀ z : CompleteErdosSpace, g a z ∉ S := by
  classical
  by_contra hall
  push Not at hall
  choose z hz using hall
  have hinj : Function.Injective (fun a : ℕ → Bool ↦ (⟨g a (z a), hz a⟩ : S)) := by
    intro a₁ a₂ heq
    by_contra hne
    exact hdisj hne (z a₁) (z a₂) (congrArg Subtype.val heq)
  have hcnt : Countable (ℕ → Bool) := by
    have : Countable S := hS.to_subtype
    exact hinj.countable
  have hmk : #(ℕ → Bool) ≤ ℵ₀ := mk_le_aleph0_iff.mpr hcnt
  rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0] at hmk
  exact (not_le_of_gt aleph0_lt_continuum) hmk

/-- Erdős Slice Lemma: after deleting any countable subset `S`, `ErdosSpace \ S` has no nonempty
bounded clopen subset. -/
theorem erdos_slice_no_bounded_clopen {S : Set ErdosSpace} (hS : S.Countable)
    {W : Set {x : ErdosSpace // x ∉ S}} (hW : IsClopen W) (hne : W.Nonempty)
    {R : ℝ} (hbd : ∀ x ∈ W, ‖x.val‖ < R) : False := by
  obtain ⟨⟨x₀, hx₀S⟩, hx₀W⟩ := hne
  obtain ⟨U, hU_open, hU_eq⟩ := isOpen_induced_iff.mp hW.isOpen
  have hx₀U : x₀ ∈ U := show (⟨x₀, hx₀S⟩ : {x // x ∉ S}) ∈ Subtype.val ⁻¹' U from hU_eq.symm ▸ hx₀W
  obtain ⟨ε, hε_pos, hball⟩ := Metric.isOpen_iff.mp hU_open x₀ hx₀U
  -- Truncate `x₀` to `p` within `ε / 2` of `x₀`
  have hlim : Tendsto (fun N ↦ ErdosSpace.initialSum (ErdosSpace.coordinate x₀) N) atTop
      (𝓝 x₀) := by
    rw [ErdosSpace.isometry_inclusion.isEmbedding.tendsto_nhds_iff]
    have h := (lp.hasSum_single (p := 2) (by norm_num) (ErdosSpace.inclusion x₀)).tendsto_sum_nat
    simpa only [Function.comp_def, ErdosSpace.initialSum, ErdosSpace.inclusion_sum,
      ErdosSpace.inclusion_single, ErdosSpace.coordinate_cast] using h
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim (Metric.ball_mem_nhds x₀ (half_pos hε_pos)))
  let p : ErdosSpace := ErdosSpace.initialSum (ErdosSpace.coordinate x₀) N
  have hp_dist : dist p x₀ < ε / 2 := Metric.mem_ball.mp (hN N le_rfl)
  have hp_supp : ∀ k ≥ N, ErdosSpace.inclusion p k = 0 := fun k hk ↦ by
    simp only [p, ErdosSpace.initialSum, ErdosSpace.inclusion_sum, ErdosSpace.inclusion_single,
      lp.coeFn_sum, Finset.sum_apply]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    have hlt : i < N := Finset.mem_range.mp hi
    simp only [ErdosSpace.coordinate_cast, lp.single_apply, ne_eq, show k ≠ i by omega,
        not_false_eq_true, Pi.single_eq_of_ne]
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < ε / 4 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨a, ha⟩ := exists_avoiding_bool hS (spliceErdos N M p hp_supp)
    (fun hne z₁ z₂ ↦ spliceErdos_disjoint N M p hp_supp hne z₁ z₂)
  let φ : CompleteErdosSpace → {x : ErdosSpace // x ∉ S} :=
    fun z ↦ ⟨spliceErdos N M p hp_supp a z, ha z⟩
  have hφ_cont : Continuous φ := (isometry_spliceErdos N M p hp_supp a).continuous.subtype_mk _
  let Wc : Set CompleteErdosSpace := φ ⁻¹' W
  have hWc_clopen : IsClopen Wc := hW.preimage hφ_cont
  have h0_mem : (0 : CompleteErdosSpace) ∈ Wc := by
    change φ 0 ∈ W
    rw [← hU_eq]
    apply hball
    rw [Metric.mem_ball]
    have hdist0 : dist (spliceErdos N M p hp_supp a 0) p = ‖evenTail N M a‖ := by
      rw [dist_eq_norm]
      change ‖(ErdosSpace.inclusion p + evenTail N M a + oddShift N 0) -
        ErdosSpace.inclusion p‖ = ‖evenTail N M a‖
      rw [oddShift_zero, add_zero, add_sub_cancel_left]
    calc dist (spliceErdos N M p hp_supp a 0) x₀
        ≤ dist (spliceErdos N M p hp_supp a 0) p + dist p x₀ := dist_triangle _ _ _
      _ = ‖evenTail N M a‖ + dist p x₀ := by rw [hdist0]
      _ ≤ 2 * (1 / 2 : ℝ) ^ M + dist p x₀ := add_le_add (norm_evenTail_le N M a) le_rfl
      _ < ε / 2 + ε / 2 := add_lt_add (by linarith) hp_dist
      _ = ε := add_halves ε
  refine CompleteErdosSpace.not_clopen_bounded_zero hWc_clopen h0_mem
    (R + ‖p‖ + 2 * (1 / 2 : ℝ) ^ M) fun z hz ↦ ?_
  have hnorm_spl : ‖spliceErdos N M p hp_supp a z‖ < R := hbd (φ z) hz
  change ‖z.val‖ ≤ R + ‖p‖ + 2 * (1 / 2 : ℝ) ^ M
  rw [← norm_oddShift N z.val]
  have heq : oddShift N z.val =
      ErdosSpace.inclusion (spliceErdos N M p hp_supp a z) -
        (ErdosSpace.inclusion p + evenTail N M a) := by
    change oddShift N z.val =
      (ErdosSpace.inclusion p + evenTail N M a + oddShift N z.val) -
        (ErdosSpace.inclusion p + evenTail N M a)
    abel
  rw [heq]
  have h1 : ‖ErdosSpace.inclusion (spliceErdos N M p hp_supp a z)‖ =
      ‖spliceErdos N M p hp_supp a z‖ := rfl
  have h2 : ‖ErdosSpace.inclusion p‖ = ‖p‖ := rfl
  linarith [norm_sub_le (ErdosSpace.inclusion (spliceErdos N M p hp_supp a z))
      (ErdosSpace.inclusion p + evenTail N M a),
    norm_add_le (ErdosSpace.inclusion p) (evenTail N M a),
    norm_evenTail_le N M a]

/-- Complete Erdős Slice Lemma: after deleting any countable subset `S`,
`CompleteErdosSpace \ S` has no nonempty bounded clopen subset. -/
theorem completeErdos_slice_no_bounded_clopen {S : Set CompleteErdosSpace} (hS : S.Countable)
    {W : Set {x : CompleteErdosSpace // x ∉ S}} (hW : IsClopen W) (hne : W.Nonempty)
    {R : ℝ} (hbd : ∀ x ∈ W, ‖x.val.val‖ < R) : False := by
  obtain ⟨⟨x₀, hx₀S⟩, hx₀W⟩ := hne
  obtain ⟨U, hU_open, hU_eq⟩ := isOpen_induced_iff.mp hW.isOpen
  have hx₀U : x₀ ∈ U := show (⟨x₀, hx₀S⟩ : {x // x ∉ S}) ∈ Subtype.val ⁻¹' U from hU_eq.symm ▸ hx₀W
  obtain ⟨ε, hε_pos, hball⟩ := Metric.isOpen_iff.mp hU_open x₀ hx₀U
  have hlim := CompleteErdosSpace.tendsto_truncate x₀
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim (Metric.ball_mem_nhds x₀ (half_pos hε_pos)))
  let p : CompleteErdosSpace := CompleteErdosSpace.truncate N x₀
  have hp_dist : dist p x₀ < ε / 2 := Metric.mem_ball.mp (hN N le_rfl)
  have hp_supp : ∀ k ≥ N, p.val k = 0 := fun k hk ↦ by
    simp only [CompleteErdosSpace.truncate_apply, not_lt.mpr hk, ↓reduceIte, p]
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < ε / 4 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨a, ha⟩ := exists_avoiding_bool hS (spliceComplete N M p hp_supp)
    (fun hne z₁ z₂ ↦ spliceComplete_disjoint N M p hp_supp hne z₁ z₂)
  let φ : CompleteErdosSpace → {x : CompleteErdosSpace // x ∉ S} :=
    fun z ↦ ⟨spliceComplete N M p hp_supp a z, ha z⟩
  have hφ_cont : Continuous φ := (isometry_spliceComplete N M p hp_supp a).continuous.subtype_mk _
  let Wc : Set CompleteErdosSpace := φ ⁻¹' W
  have hWc_clopen : IsClopen Wc := hW.preimage hφ_cont
  have h0_mem : (0 : CompleteErdosSpace) ∈ Wc := by
    change φ 0 ∈ W
    rw [← hU_eq]
    apply hball
    rw [Metric.mem_ball]
    have hdist0 : dist (spliceComplete N M p hp_supp a 0) p = ‖evenTail N M a‖ := by
      rw [← CompleteErdosSpace.isometry_inclusion.dist_eq,
        ← ErdosSpace.isometry_inclusion.dist_eq, dist_eq_norm]
      change ‖(p.val + evenTail N M a + oddShift N 0) - p.val‖ = ‖evenTail N M a‖
      rw [oddShift_zero, add_zero, add_sub_cancel_left]
    calc dist (spliceComplete N M p hp_supp a 0) x₀
        ≤ dist (spliceComplete N M p hp_supp a 0) p + dist p x₀ := dist_triangle _ _ _
      _ = ‖evenTail N M a‖ + dist p x₀ := by rw [hdist0]
      _ ≤ 2 * (1 / 2 : ℝ) ^ M + dist p x₀ := add_le_add (norm_evenTail_le N M a) le_rfl
      _ < ε / 2 + ε / 2 := add_lt_add (by linarith) hp_dist
      _ = ε := add_halves ε
  refine CompleteErdosSpace.not_clopen_bounded_zero hWc_clopen h0_mem
    (R + ‖p.val‖ + 2 * (1 / 2 : ℝ) ^ M) fun z hz ↦ ?_
  have hnorm_spl : ‖(spliceComplete N M p hp_supp a z).val‖ < R := hbd (φ z) hz
  change ‖z.val‖ ≤ R + ‖p.val‖ + 2 * (1 / 2 : ℝ) ^ M
  rw [← norm_oddShift N z.val]
  have heq : oddShift N z.val =
      (spliceComplete N M p hp_supp a z).val - (p.val + evenTail N M a) := by
    change oddShift N z.val = (p.val + evenTail N M a + oddShift N z.val) - (p.val + evenTail N M a)
    abel
  rw [heq]
  linarith [norm_sub_le (spliceComplete N M p hp_supp a z).val (p.val + evenTail N M a),
    norm_add_le p.val (evenTail N M a), norm_evenTail_le N M a]

/-! ### Nonempty open sets are uncountable -/

/-- Every nonempty open subset of `ErdosSpace` is uncountable. -/
theorem erdos_open_uncountable (U : Set ErdosSpace) (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  intro hcnt
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x₀ hx₀
  have hlim : Tendsto (fun N ↦ ErdosSpace.initialSum (ErdosSpace.coordinate x₀) N) atTop
      (𝓝 x₀) := by
    rw [ErdosSpace.isometry_inclusion.isEmbedding.tendsto_nhds_iff]
    have h := (lp.hasSum_single (p := 2) (by norm_num) (ErdosSpace.inclusion x₀)).tendsto_sum_nat
    simpa only [Function.comp_def, ErdosSpace.initialSum, ErdosSpace.inclusion_sum,
      ErdosSpace.inclusion_single, ErdosSpace.coordinate_cast] using h
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim (Metric.ball_mem_nhds x₀ (half_pos hε)))
  let p : ErdosSpace := ErdosSpace.initialSum (ErdosSpace.coordinate x₀) N
  have hp_dist : dist p x₀ < ε / 2 := Metric.mem_ball.mp (hN N le_rfl)
  have hp_supp : ∀ k ≥ N, ErdosSpace.inclusion p k = 0 := fun k hk ↦ by
    simp only [p, ErdosSpace.initialSum, ErdosSpace.inclusion_sum, ErdosSpace.inclusion_single,
      lp.coeFn_sum, Finset.sum_apply]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    have hlt : i < N := Finset.mem_range.mp hi
    simp only [ErdosSpace.coordinate_cast, lp.single_apply, ne_eq, show k ≠ i by omega,
        not_false_eq_true, Pi.single_eq_of_ne]
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < ε / 4 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨a, ha⟩ := exists_avoiding_bool hcnt (spliceErdos N M p hp_supp)
    (fun hne z₁ z₂ ↦ spliceErdos_disjoint N M p hp_supp hne z₁ z₂)
  apply ha 0
  apply hball
  rw [Metric.mem_ball]
  have hdist0 : dist (spliceErdos N M p hp_supp a 0) p = ‖evenTail N M a‖ := by
    rw [dist_eq_norm]
    change ‖(ErdosSpace.inclusion p + evenTail N M a + oddShift N 0) -
      ErdosSpace.inclusion p‖ = ‖evenTail N M a‖
    rw [oddShift_zero, add_zero, add_sub_cancel_left]
  calc dist (spliceErdos N M p hp_supp a 0) x₀
      ≤ dist (spliceErdos N M p hp_supp a 0) p + dist p x₀ := dist_triangle _ _ _
    _ = ‖evenTail N M a‖ + dist p x₀ := by rw [hdist0]
    _ ≤ 2 * (1 / 2 : ℝ) ^ M + dist p x₀ := add_le_add (norm_evenTail_le N M a) le_rfl
    _ < ε / 2 + ε / 2 := add_lt_add (by linarith) hp_dist
    _ = ε := add_halves ε

theorem completeErdos_open_uncountable (U : Set CompleteErdosSpace) (hU : IsOpen U)
    (hne : U.Nonempty) : ¬ U.Countable := by
  intro hcnt
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x₀ hx₀
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (CompleteErdosSpace.tendsto_truncate x₀ (Metric.ball_mem_nhds x₀ (half_pos hε)))
  let p : CompleteErdosSpace := CompleteErdosSpace.truncate N x₀
  have hp_dist : dist p x₀ < ε / 2 := Metric.mem_ball.mp (hN N le_rfl)
  have hp_supp : ∀ k ≥ N, p.val k = 0 := fun k hk ↦ by
    simp only [CompleteErdosSpace.truncate_apply, not_lt.mpr hk, ↓reduceIte, p]
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < ε / 4 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨a, ha⟩ := exists_avoiding_bool hcnt (spliceComplete N M p hp_supp)
    (fun hne z₁ z₂ ↦ spliceComplete_disjoint N M p hp_supp hne z₁ z₂)
  apply ha 0
  apply hball
  rw [Metric.mem_ball]
  have hdist0 : dist (spliceComplete N M p hp_supp a 0) p = ‖evenTail N M a‖ := by
    rw [← CompleteErdosSpace.isometry_inclusion.dist_eq,
      ← ErdosSpace.isometry_inclusion.dist_eq, dist_eq_norm]
    change ‖(p.val + evenTail N M a + oddShift N 0) - p.val‖ = ‖evenTail N M a‖
    rw [oddShift_zero, add_zero, add_sub_cancel_left]
  calc dist (spliceComplete N M p hp_supp a 0) x₀
      ≤ dist (spliceComplete N M p hp_supp a 0) p + dist p x₀ := dist_triangle _ _ _
    _ = ‖evenTail N M a‖ + dist p x₀ := by rw [hdist0]
    _ ≤ 2 * (1 / 2 : ℝ) ^ M + dist p x₀ := add_le_add (norm_evenTail_le N M a) le_rfl
    _ < ε / 2 + ε / 2 := add_lt_add (by linarith) hp_dist
    _ = ε := add_halves ε

/-! ### Space 1: `ErdosSplit.Erdos` (`SplitIter` on `ErdosSpace` — Row 2634) -/

/-- Coordinate map from `ErdosSpace` to `ℕ → ℚ`. -/
def erdosCoordMap : C(ErdosSpace, ℕ → ℚ) :=
  ⟨fun x n ↦ ErdosSpace.coordinate x n, continuous_pi ErdosSpace.continuous_rat_coordinate⟩

theorem erdosCoordMap_injective : Function.Injective erdosCoordMap := by
  intro x y h
  apply ErdosSpace.isometry_inclusion.injective
  apply lp.ext; funext n
  have hn := congrFun h n
  rw [← ErdosSpace.coordinate_cast x n, ← ErdosSpace.coordinate_cast y n]
  exact congrArg (fun q : ℚ ↦ (q : ℝ)) hn

theorem erdosCoordMap_finite_fibres (c : ℕ → ℚ) : (erdosCoordMap ⁻¹' {c}).Finite :=
  (finite_singleton c).preimage erdosCoordMap_injective.injOn

/-- Chosen countable clopen basis for `ℕ → ℚ`. -/
def ratSeqBasis : SplitIter.Basis (ℕ → ℚ) := by
  have hu : (Set.univ : Set ℚ).Countable := Set.countable_univ
  letI : ZeroDimensionalSpace (Set.univ : Set ℚ) := hu.zeroDimensionalSpace
  let : ZeroDimensionalSpace ℚ := (Homeomorph.zeroDimensionalSpace_iff (Homeomorph.Set.univ ℚ)).mp
    inferInstance
  exact (SplitIter.Basis.exists_of_zeroDim (ℕ → ℚ)).some

/-- Transfinite binary splitting of `ErdosSpace`. -/
abbrev Erdos : Type := SplitIter.Space ErdosSpace ratSeqBasis erdosCoordMap

namespace Erdos

instance : Nonempty Erdos :=
  let ⟨x, _⟩ := SplitIter.proj_surjective ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable 0
  ⟨x⟩

instance : Nontrivial Erdos :=
  let ⟨x, hx⟩ := SplitIter.proj_surjective ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable 0
  let ⟨y, hy⟩ := SplitIter.proj_surjective ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable (ErdosSpace.single 0 1)
  ⟨x, y, fun h ↦ by
    have h01 : (0 : ErdosSpace) = ErdosSpace.single 0 1 :=
      hx.symm.trans ((congrArg _ h).trans hy)
    have hval := congrArg (fun z : ErdosSpace ↦ ErdosSpace.inclusion z 0) h01
    simp [ErdosSpace.inclusion_single] at hval⟩

instance : SeparableSpace Erdos :=
  SplitIter.separableSpace ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable

instance : SequentiallyDiscreteSpace Erdos :=
  SplitIter.sequentiallyDiscreteSpace ratSeqBasis erdosCoordMap erdosCoordMap_finite_fibres

theorem containsBetaNat : ContainsBetaNat Erdos := by
  let seq : ℕ → ErdosSpace := fun n ↦ ErdosSpace.single n ((1 / 2 : ℚ) ^ n)
  have hlim : Tendsto seq atTop (𝓝 (0 : ErdosSpace)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have hnorm : (fun n ↦ ‖seq n - 0‖) = fun n ↦ (1 / 2 : ℝ) ^ n := by
      ext n
      rw [sub_zero, ErdosSpace.norm_single]
      have h2 : ‖((1 / 2 : ℚ) ^ n)‖ = ((1 / 2 : ℚ) ^ n : ℝ) := by
        rw [← Rat.norm_cast_real]
        push_cast
        exact Real.norm_of_nonneg (by positivity)
      rw [h2]; push_cast; rfl
    rw [hnorm]
    exact tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  refine SplitIter.containsBetaNat ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable seq 0 hlim fun n h ↦ ?_
  have heq : seq n = 0 := erdosCoordMap_injective h
  have h1 := congrArg (fun x : ErdosSpace ↦ ErdosSpace.inclusion x n) heq
  simp only [one_div, inv_pow, ErdosSpace.inclusion_single, Rat.cast_inv, Rat.cast_pow,
      Rat.cast_ofNat, lp.single_apply, Pi.single_eq_same, ErdosSpace.inclusion_zero,
      ZeroMemClass.coe_zero, PreLp.zero_apply, inv_eq_zero, pow_eq_zero_iff', OfNat.ofNat_ne_zero,
      ne_eq, false_and, seq] at h1

theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace Erdos :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_completelyNormal

theorem not_countablyTightSpace : ¬ CountablyTightSpace Erdos :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_countablyTight

theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum Erdos :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

theorem card_le : #Erdos ≤ 2 ^ 𝔠 :=
  SplitIter.card_le_two_power_continuum ratSeqBasis erdosCoordMap

theorem isMeagre_univ : IsMeagre (Set.univ : Set Erdos) :=
  SplitIter.isMeagre_univ ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable ErdosSpace.isMeagre_univ

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set Erdos) :=
  not_not_intro isMeagre_univ

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace Erdos := by
  intro hsc
  exact ErdosSpace.not_sigmaCompactSpace
    (sigmaCompactSpace_of_surjective (SplitIter.proj ratSeqBasis erdosCoordMap).continuous
      (SplitIter.proj_surjective ratSeqBasis erdosCoordMap
        erdosCoordMap_finite_fibres erdos_open_uncountable))

theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace Erdos := by
  intro hzd
  obtain ⟨x₀, hx₀⟩ := SplitIter.proj_surjective ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable 0
  let B₁ : Set Erdos := SplitIter.proj ratSeqBasis erdosCoordMap ⁻¹' Metric.ball 0 1
  have hB₁_open : IsOpen B₁ := Metric.isOpen_ball.preimage (SplitIter.proj _ _).continuous
  have hx₀B₁ : x₀ ∈ B₁ := by change SplitIter.proj _ _ x₀ ∈ Metric.ball 0 1; rw [hx₀]; simp only [
      Metric.mem_ball, dist_self, zero_lt_one]
  obtain ⟨A, hA_cl, hx₀A, hAB₁⟩ := exists_isClopen_mem_of_isOpen hB₁_open hx₀B₁
  obtain ⟨T, hTcnt, W, hW_cl, hW_iff⟩ := SplitIter.clopen_factors_off_countable
    ratSeqBasis erdosCoordMap erdosCoordMap_finite_fibres erdos_open_uncountable hA_cl
  have hd := SplitIter.dense_preimage_compl_countable ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable hTcnt
  obtain ⟨y, hyA, hyT⟩ := hd.inter_open_nonempty A hA_cl.isOpen ⟨x₀, hx₀A⟩
  have hST_cnt : (erdosCoordMap ⁻¹' T).Countable := by
    have : erdosCoordMap ⁻¹' T = ⋃ c ∈ T, erdosCoordMap ⁻¹' {c} := by ext z; simp only [
        mem_preimage, biUnion_preimage_singleton]
    rw [this]
    exact hTcnt.biUnion fun c _ ↦ (erdosCoordMap_finite_fibres c).countable
  refine erdos_slice_no_bounded_clopen hST_cnt
    (W := (W : Set {b : ErdosSpace // b ∉ erdosCoordMap ⁻¹' T})) hW_cl
    ⟨⟨SplitIter.proj _ _ y, hyT⟩, (hW_iff y hyT).mp hyA⟩ (R := 1) fun b hbW ↦ ?_
  obtain ⟨x, hxproj⟩ := SplitIter.proj_surjective ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable b.val
  have hxT : erdosCoordMap (SplitIter.proj _ _ x) ∉ T := by rw [hxproj]; exact b.property
  have hsubeq : (⟨SplitIter.proj ratSeqBasis erdosCoordMap x, hxT⟩ :
      {b : ErdosSpace // erdosCoordMap b ∉ T}) = ⟨b.val, b.property⟩ := Subtype.ext hxproj
  have hxA : x ∈ A := (hW_iff x hxT).mpr (hsubeq.symm ▸ hbW)
  have hxB₁ : SplitIter.proj _ _ x ∈ Metric.ball (0 : ErdosSpace) 1 := hAB₁ hxA
  rw [hxproj, Metric.mem_ball, dist_zero_right] at hxB₁
  exact hxB₁

theorem not_hasIsolatedPoint : ∀ x : Erdos, ¬ IsOpen ({x} : Set Erdos) := by
  intro x hx
  have hTcnt : ({erdosCoordMap (SplitIter.proj _ _ x)} : Set (ℕ → ℚ)).Countable :=
    countable_singleton _
  have hd := SplitIter.dense_preimage_compl_countable ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable hTcnt
  obtain ⟨y, hyx, hyT⟩ := hd.inter_open_nonempty {x} hx ⟨x, rfl⟩
  rw [mem_singleton_iff] at hyx
  subst hyx
  exact hyT rfl

theorem no_small_clopen (C : Set Erdos) (hC : IsClopen C) (hne : C.Nonempty)
    (F : Set ℝ) (hF : NormDispersion.IsSmallClosed F)
    (hsub : ∀ x ∈ C, ‖SplitIter.proj ratSeqBasis erdosCoordMap x‖ ∈ F) : False := by
  obtain ⟨T, hTcnt, W, hW_cl, hW_iff⟩ := SplitIter.clopen_factors_off_countable
    ratSeqBasis erdosCoordMap erdosCoordMap_finite_fibres erdos_open_uncountable hC
  have hd := SplitIter.dense_preimage_compl_countable ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable hTcnt
  obtain ⟨y, hyC, hyT⟩ := hd.inter_open_nonempty C hC.isOpen hne
  let r₀ : ℝ := ‖SplitIter.proj ratSeqBasis erdosCoordMap y‖
  have hR_ex : ∃ R : ℝ, r₀ < R ∧ R ∉ F := by
    by_contra hall
    push Not at hall
    have hsubIoi : Ioi r₀ ⊆ F := fun r hr ↦ hall r hr
    have hvol : volume (Ioi r₀) ≤ volume F := measure_mono hsubIoi
    rw [Real.volume_Ioi] at hvol
    exact (not_lt_of_ge hvol) hF.2
  obtain ⟨R, hr₀R, hRF⟩ := hR_ex
  let W' : Set {b : ErdosSpace // erdosCoordMap b ∉ T} := W ∩ {b | ‖b.val‖ < R}
  have hW'_open : IsOpen W' :=
    hW_cl.isOpen.inter (isOpen_Iio.preimage (continuous_norm.comp continuous_subtypeVal))
  have hW'_eq : W' = W ∩ {b | ‖b.val‖ ≤ R} := by
    ext b; constructor
    · rintro ⟨hbW, hlt⟩; exact ⟨hbW, le_of_lt (show ‖b.val‖ < R from hlt)⟩
    · rintro ⟨hbW, hle⟩
      refine ⟨hbW, lt_of_le_of_ne (show ‖b.val‖ ≤ R from hle) fun heq ↦ hRF ?_⟩
      obtain ⟨x, hxproj⟩ := SplitIter.proj_surjective ratSeqBasis erdosCoordMap
        erdosCoordMap_finite_fibres erdos_open_uncountable b.val
      have hxT : erdosCoordMap (SplitIter.proj _ _ x) ∉ T := by rw [hxproj]; exact b.property
      have hsubeq : (⟨SplitIter.proj ratSeqBasis erdosCoordMap x, hxT⟩ :
          {b : ErdosSpace // erdosCoordMap b ∉ T}) = b := Subtype.ext hxproj
      have hxC : x ∈ C := (hW_iff x hxT).mpr (hsubeq.symm ▸ hbW)
      have hmemF := hsub x hxC
      rwa [hxproj, heq] at hmemF
  have hW'_closed : IsClosed W' := by
    rw [hW'_eq]
    exact hW_cl.isClosed.inter (isClosed_Iic.preimage (continuous_norm.comp continuous_subtypeVal))
  have hST_cnt : (erdosCoordMap ⁻¹' T).Countable := by
    have : erdosCoordMap ⁻¹' T = ⋃ c ∈ T, erdosCoordMap ⁻¹' {c} := by ext z; simp only [
        mem_preimage, biUnion_preimage_singleton]
    rw [this]
    exact hTcnt.biUnion fun c _ ↦ (erdosCoordMap_finite_fibres c).countable
  exact erdos_slice_no_bounded_clopen hST_cnt
    (W := (W' : Set {b : ErdosSpace // b ∉ erdosCoordMap ⁻¹' T})) ⟨hW'_closed, hW'_open⟩
    ⟨⟨SplitIter.proj _ _ y, hyT⟩, (hW_iff y hyT).mp hyC, hr₀R⟩ (R := R) fun _ hb ↦ hb.2

end Erdos

/-! ### Space 2: `ErdosSplit.CompleteErdos` (`SplitIter` on `CompleteErdosSpace`) -/

/-- Coordinate map from `CompleteErdosSpace` to `ℕ → dyadicValues`. -/
def completeCoordMap : C(CompleteErdosSpace, ℕ → dyadicValues) :=
  ⟨fun x n ↦ ⟨x.val n, x.property n⟩,
    continuous_pi fun n ↦
      ((ErdosSpace.continuous_coordinate n).comp
        CompleteErdosSpace.isometry_inclusion.continuous).subtype_mk _⟩

theorem completeCoordMap_injective : Function.Injective completeCoordMap := by
  intro x y h
  apply Subtype.ext; apply lp.ext; funext n
  exact congrArg Subtype.val (congrFun h n)

theorem completeCoordMap_finite_fibres (c : ℕ → dyadicValues) :
    (completeCoordMap ⁻¹' {c}).Finite :=
  (finite_singleton c).preimage completeCoordMap_injective.injOn

/-- Chosen countable clopen basis for `ℕ → dyadicValues`. -/
def dyadicSeqBasis : SplitIter.Basis (ℕ → dyadicValues) := by
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  exact (SplitIter.Basis.exists_of_zeroDim (ℕ → dyadicValues)).some

/-- Transfinite binary splitting of `CompleteErdosSpace`. -/
abbrev CompleteErdos : Type :=
  SplitIter.Space CompleteErdosSpace dyadicSeqBasis completeCoordMap

namespace CompleteErdos

instance : Nonempty CompleteErdos :=
  let ⟨x, _⟩ := SplitIter.proj_surjective dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable 0
  ⟨x⟩

instance : Nontrivial CompleteErdos := by
  have h0 (n : ℕ) : (0 : CompleteErdosSpace).val n = 0 := by
    change (0 : lp (fun _ : ℕ ↦ ℝ) 2) n = 0; simp only [ZeroMemClass.coe_zero, PreLp.zero_apply]
  let p : CompleteErdosSpace := CompleteErdosSpace.append 0 0 0 (h0 0)
  obtain ⟨x, hx⟩ := SplitIter.proj_surjective dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable 0
  obtain ⟨y, hy⟩ := SplitIter.proj_surjective dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable p
  refine ⟨x, y, fun h ↦ ?_⟩
  have h01 : (0 : CompleteErdosSpace) = p := hx.symm.trans ((congrArg _ h).trans hy)
  have h1 := congrArg CompleteErdosSpace.inclusion h01
  dsimp only [p] at h1
  rw [CompleteErdosSpace.inclusion_append, CompleteErdosSpace.inclusion_zero, zero_add] at h1
  have h2 := congrArg (fun z : ErdosSpace ↦ ErdosSpace.inclusion z 0) h1
  simp only [ErdosSpace.inclusion_zero, ZeroMemClass.coe_zero, PreLp.zero_apply, one_div, pow_zero,
      ErdosSpace.inclusion_single, Rat.cast_one, lp.single_apply, Pi.single_eq_same,
      zero_ne_one] at h2

instance : SeparableSpace CompleteErdos :=
  SplitIter.separableSpace dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable

instance : SequentiallyDiscreteSpace CompleteErdos :=
  SplitIter.sequentiallyDiscreteSpace dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres

instance : BaireSpace CompleteErdos :=
  SplitIter.baireSpace dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable

theorem containsBetaNat : ContainsBetaNat CompleteErdos := by
  have h0 (n : ℕ) : (0 : CompleteErdosSpace).val n = 0 := by
    change (0 : lp (fun _ : ℕ ↦ ℝ) 2) n = 0
    simp only [ZeroMemClass.coe_zero, PreLp.zero_apply]
  let seq : ℕ → CompleteErdosSpace := fun n ↦
    CompleteErdosSpace.append 0 n n (h0 n)
  have hlim : Tendsto seq atTop (𝓝 (0 : CompleteErdosSpace)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    have hdist : (fun n ↦ dist (seq n) 0) = fun n ↦ (1 / 2 : ℝ) ^ n := by
      ext n
      dsimp only [seq]
      rw [← CompleteErdosSpace.isometry_inclusion.dist_eq, CompleteErdosSpace.inclusion_append,
        CompleteErdosSpace.inclusion_zero, zero_add, dist_zero_right, ErdosSpace.norm_single]
      have h2 : ‖((1 / 2 : ℚ) ^ n)‖ = ((1 / 2 : ℚ) ^ n : ℝ) := by
        rw [← Rat.norm_cast_real]
        push_cast
        exact Real.norm_of_nonneg (by positivity)
      rw [h2]; push_cast; rfl
    rw [hdist]
    exact tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  refine SplitIter.containsBetaNat dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable seq 0 hlim fun n h ↦ ?_
  have heq : seq n = 0 := completeCoordMap_injective h
  have h1 := congrArg (fun x : CompleteErdosSpace ↦ (CompleteErdosSpace.inclusion x)) heq
  dsimp only [seq] at h1
  rw [CompleteErdosSpace.inclusion_append, CompleteErdosSpace.inclusion_zero, zero_add] at h1
  have h2 := congrArg (fun x : ErdosSpace ↦ ErdosSpace.inclusion x n) h1
  simp only [one_div, inv_pow, ErdosSpace.inclusion_single, Rat.cast_inv, Rat.cast_pow,
      Rat.cast_ofNat, lp.single_apply, Pi.single_eq_same, ErdosSpace.inclusion_zero,
      ZeroMemClass.coe_zero, PreLp.zero_apply, inv_eq_zero, pow_eq_zero_iff', OfNat.ofNat_ne_zero,
      ne_eq, false_and] at h2

theorem card_le : #CompleteErdos ≤ 2 ^ 𝔠 :=
  SplitIter.card_le_two_power_continuum dyadicSeqBasis completeCoordMap

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace CompleteErdos := by
  intro hsc
  exact CompleteErdosSpace.not_sigmaCompactSpace
    (sigmaCompactSpace_of_surjective (SplitIter.proj dyadicSeqBasis completeCoordMap).continuous
      (SplitIter.proj_surjective dyadicSeqBasis completeCoordMap
        completeCoordMap_finite_fibres completeErdos_open_uncountable))

theorem not_hasIsolatedPoint : ∀ x : CompleteErdos, ¬ IsOpen ({x} : Set CompleteErdos) := by
  intro x hx
  have hTcnt : ({completeCoordMap (SplitIter.proj _ _ x)} : Set (ℕ → dyadicValues)).Countable :=
    countable_singleton _
  have hd := SplitIter.dense_preimage_compl_countable dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable hTcnt
  obtain ⟨y, hyx, hyT⟩ := hd.inter_open_nonempty {x} hx ⟨x, rfl⟩
  rw [mem_singleton_iff] at hyx
  subst hyx
  exact hyT rfl

theorem no_small_clopen (C : Set CompleteErdos) (hC : IsClopen C) (hne : C.Nonempty)
    (F : Set ℝ) (hF : NormDispersion.IsSmallClosed F)
    (hsub : ∀ x ∈ C, ‖(SplitIter.proj dyadicSeqBasis completeCoordMap x).val‖ ∈ F) : False := by
  obtain ⟨T, hTcnt, W, hW_cl, hW_iff⟩ := SplitIter.clopen_factors_off_countable
    dyadicSeqBasis completeCoordMap completeCoordMap_finite_fibres
    completeErdos_open_uncountable hC
  have hd := SplitIter.dense_preimage_compl_countable dyadicSeqBasis completeCoordMap
    completeCoordMap_finite_fibres completeErdos_open_uncountable hTcnt
  obtain ⟨y, hyC, hyT⟩ := hd.inter_open_nonempty C hC.isOpen hne
  let r₀ : ℝ := ‖(SplitIter.proj dyadicSeqBasis completeCoordMap y).val‖
  have hR_ex : ∃ R : ℝ, r₀ < R ∧ R ∉ F := by
    by_contra hall
    push Not at hall
    have hvol : volume (Ioi r₀) ≤ volume F := measure_mono fun r hr ↦ hall r hr
    rw [Real.volume_Ioi] at hvol
    exact (not_lt_of_ge hvol) hF.2
  obtain ⟨R, hr₀R, hRF⟩ := hR_ex
  let fnorm : {b : CompleteErdosSpace // completeCoordMap b ∉ T} → ℝ :=
    fun b ↦ ‖CompleteErdosSpace.inclusion b.val‖
  have hfnorm_cont : Continuous fnorm :=
    continuous_norm.comp
      (CompleteErdosSpace.isometry_inclusion.continuous.comp continuous_subtypeVal)
  let W' : Set {b : CompleteErdosSpace // completeCoordMap b ∉ T} := W ∩ fnorm ⁻¹' Iio R
  have hW'_open : IsOpen W' := hW_cl.isOpen.inter (isOpen_Iio.preimage hfnorm_cont)
  have hW'_eq : W' = W ∩ fnorm ⁻¹' Iic R := by
    ext b; constructor
    · rintro ⟨hbW, hlt⟩; exact ⟨hbW, le_of_lt (show fnorm b < R from hlt)⟩
    · rintro ⟨hbW, hle⟩
      refine ⟨hbW, lt_of_le_of_ne (show fnorm b ≤ R from hle) fun heq ↦ hRF ?_⟩
      obtain ⟨x, hxproj⟩ := SplitIter.proj_surjective dyadicSeqBasis completeCoordMap
        completeCoordMap_finite_fibres completeErdos_open_uncountable b.val
      have hxT : completeCoordMap (SplitIter.proj _ _ x) ∉ T := by rw [hxproj]; exact b.property
      have hsubeq : (⟨SplitIter.proj dyadicSeqBasis completeCoordMap x, hxT⟩ :
          {b : CompleteErdosSpace // completeCoordMap b ∉ T}) = b := Subtype.ext hxproj
      have hxC : x ∈ C := (hW_iff x hxT).mpr (hsubeq.symm ▸ hbW)
      have hmemF := hsub x hxC
      have hfn : fnorm b = ‖b.val.val‖ := rfl
      rw [hfn] at heq
      rwa [hxproj, heq] at hmemF
  have hW'_closed : IsClosed W' := by
    rw [hW'_eq]
    exact hW_cl.isClosed.inter (isClosed_Iic.preimage hfnorm_cont)
  have hST_cnt : (completeCoordMap ⁻¹' T).Countable := by
    have : completeCoordMap ⁻¹' T = ⋃ c ∈ T, completeCoordMap ⁻¹' {c} := by ext z; simp only [
        mem_preimage, biUnion_preimage_singleton]
    rw [this]
    exact hTcnt.biUnion fun c _ ↦ (completeCoordMap_finite_fibres c).countable
  exact completeErdos_slice_no_bounded_clopen hST_cnt
    (W := (W' : Set {b : CompleteErdosSpace // b ∉ completeCoordMap ⁻¹' T})) ⟨hW'_closed, hW'_open⟩
    ⟨⟨SplitIter.proj _ _ y, hyT⟩, (hW_iff y hyT).mp hyC, hr₀R⟩ (R := R) fun _ hb ↦ hb.2

end CompleteErdos

/-! ### Spaces 3 & 4: `DispersionMeagre` (Row 8032) & `DispersionBaire` (Row 8034) -/

/-- Continuous norm function on `ErdosSplit.Erdos`. -/
def erdosNorm : C(Erdos, ℝ) :=
  ⟨fun x ↦ ‖SplitIter.proj ratSeqBasis erdosCoordMap x‖,
    continuous_norm.comp (SplitIter.proj _ _).continuous⟩

/-- Continuous norm function on `ErdosSplit.CompleteErdos`. -/
def completeErdosNorm : C(CompleteErdos, ℝ) :=
  ⟨fun x ↦ ‖(SplitIter.proj dyadicSeqBasis completeCoordMap x).val‖,
    continuous_norm.comp (continuous_subtypeVal.comp (SplitIter.proj _ _).continuous)⟩

private theorem erdosNorm_nonneg (x : Erdos) : 0 ≤ erdosNorm x :=
  norm_nonneg (SplitIter.proj ratSeqBasis erdosCoordMap x)

private theorem completeErdosNorm_nonneg (x : CompleteErdos) : 0 ≤ completeErdosNorm x :=
  norm_nonneg (SplitIter.proj dyadicSeqBasis completeCoordMap x).val

private theorem erdosNorm_unbounded (F : Set ℝ) (hF : NormDispersion.IsSmallClosed F) :
    ∃ x : Erdos, erdosNorm x ∉ F := by
  by_contra hall
  push Not at hall
  exact Erdos.no_small_clopen Set.univ isClopen_univ ⟨Classical.arbitrary Erdos, trivial⟩
    F hF (fun x _ ↦ hall x)

private theorem completeErdosNorm_unbounded (F : Set ℝ) (hF : NormDispersion.IsSmallClosed F) :
    ∃ x : CompleteErdos, completeErdosNorm x ∉ F := by
  by_contra hall
  push Not at hall
  exact CompleteErdos.no_small_clopen Set.univ isClopen_univ
    ⟨Classical.arbitrary CompleteErdos, trivial⟩ F hF (fun x _ ↦ hall x)

/-- Meagre, Lindelöf, separable, paracompact Hausdorff, sequentially discrete, biconnected space
with a dispersion point (witnessing Row 8032). -/
abbrev DispersionMeagre : Type := NormDispersion.Space Erdos erdosNorm

namespace DispersionMeagre

instance : Nonempty DispersionMeagre := ⟨NormDispersion.infty _ _⟩

instance : Nontrivial DispersionMeagre :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary Erdos),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space DispersionMeagre := NormDispersion.t2Space _ _
instance : RegularSpace DispersionMeagre :=
  NormDispersion.regularSpace _ _ erdosNorm_nonneg
instance : LindelofSpace DispersionMeagre := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace DispersionMeagre :=
  NormDispersion.paracompactSpace _ _ erdosNorm_nonneg
instance : NormalSpace DispersionMeagre :=
  NormDispersion.normalSpace _ _ erdosNorm_nonneg
instance : SeparableSpace DispersionMeagre :=
  NormDispersion.separableSpace _ _ erdosNorm_unbounded
instance : SequentiallyDiscreteSpace DispersionMeagre :=
  NormDispersion.sequentiallyDiscreteSpace _ _ erdosNorm_nonneg
instance : ConnectedSpace DispersionMeagre :=
  NormDispersion.connectedSpace _ _ Erdos.no_small_clopen

theorem hasDispersionPoint : HasDispersionPoint DispersionMeagre :=
  NormDispersion.hasDispersionPoint _ _ Erdos.no_small_clopen

theorem containsBetaNat : ContainsBetaNat DispersionMeagre :=
  NormDispersion.containsBetaNat _ _ Erdos.containsBetaNat

theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace DispersionMeagre :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_completelyNormal

theorem not_countablyTightSpace : ¬ CountablyTightSpace DispersionMeagre :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_countablyTight

theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum DispersionMeagre :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

theorem card_le : #DispersionMeagre ≤ 2 ^ 𝔠 :=
  NormDispersion.card_le _ _ Erdos.card_le

theorem isMeagre_univ : IsMeagre (Set.univ : Set DispersionMeagre) :=
  NormDispersion.isMeagre_univ _ _ erdosNorm_unbounded Erdos.isMeagre_univ

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set DispersionMeagre) :=
  not_not_intro isMeagre_univ

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace DispersionMeagre :=
  NormDispersion.not_sigmaCompactSpace _ _ erdosNorm_nonneg Erdos.not_sigmaCompactSpace

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace DispersionMeagre :=
  NormDispersion.not_locallyConnectedSpace _ _ Erdos.not_hasIsolatedPoint

end DispersionMeagre

/-- Baire, Lindelöf, separable, paracompact Hausdorff, sequentially discrete, biconnected space
with a dispersion point (witnessing Row 8034). -/
abbrev DispersionBaire : Type := NormDispersion.Space CompleteErdos completeErdosNorm

namespace DispersionBaire

instance : Nonempty DispersionBaire := ⟨NormDispersion.infty _ _⟩

instance : Nontrivial DispersionBaire :=
  ⟨NormDispersion.infty _ _, NormDispersion.embed _ _ (Classical.arbitrary CompleteErdos),
    fun h ↦ by have := congrArg NormDispersion.Space.val h; cases this⟩
instance : T2Space DispersionBaire := NormDispersion.t2Space _ _
instance : RegularSpace DispersionBaire :=
  NormDispersion.regularSpace _ _ completeErdosNorm_nonneg
instance : LindelofSpace DispersionBaire := NormDispersion.lindelofSpace _ _
instance : ParacompactSpace DispersionBaire :=
  NormDispersion.paracompactSpace _ _ completeErdosNorm_nonneg
instance : NormalSpace DispersionBaire :=
  NormDispersion.normalSpace _ _ completeErdosNorm_nonneg
instance : SeparableSpace DispersionBaire :=
  NormDispersion.separableSpace _ _ completeErdosNorm_unbounded
instance : SequentiallyDiscreteSpace DispersionBaire :=
  NormDispersion.sequentiallyDiscreteSpace _ _ completeErdosNorm_nonneg
instance : BaireSpace DispersionBaire :=
  NormDispersion.baireSpace _ _ completeErdosNorm_unbounded
instance : ConnectedSpace DispersionBaire :=
  NormDispersion.connectedSpace _ _ CompleteErdos.no_small_clopen

theorem hasDispersionPoint : HasDispersionPoint DispersionBaire :=
  NormDispersion.hasDispersionPoint _ _ CompleteErdos.no_small_clopen

theorem containsBetaNat : ContainsBetaNat DispersionBaire :=
  NormDispersion.containsBetaNat _ _ CompleteErdos.containsBetaNat

theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace DispersionBaire :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_completelyNormal

theorem not_countablyTightSpace : ¬ CountablyTightSpace DispersionBaire :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_countablyTight

theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum DispersionBaire :=
  letI := containsBetaNat
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

theorem card_le : #DispersionBaire ≤ 2 ^ 𝔠 :=
  NormDispersion.card_le _ _ CompleteErdos.card_le

theorem secondCategory : ¬ IsMeagre (Set.univ : Set DispersionBaire) :=
  not_isMeagre_univ_of_baireSpace

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace DispersionBaire :=
  NormDispersion.not_sigmaCompactSpace _ _ completeErdosNorm_nonneg
    CompleteErdos.not_sigmaCompactSpace

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace DispersionBaire :=
  NormDispersion.not_locallyConnectedSpace _ _ CompleteErdos.not_hasIsolatedPoint

end DispersionBaire

end TopologyByExample.ErdosSplit
