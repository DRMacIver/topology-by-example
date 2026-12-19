/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeBounded
import all TopologyByExample.Theorems.MarkovFreeGenerators
import TopologyByExample.Theorems.CpInterpolation
import Mathlib.Analysis.Convex.PathConnected

/-!
# The word length of a free abelian group element

The sum of the absolute values of the coefficients counts the letters in
a shortest word. On a Tychonoff space the evaluation functional attains
this norm by interpolation on the finite support. This bounds the lengths
of all elements of a compact set by a common integer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Multiplicative
open scoped BoundedContinuousFunction Pointwise

namespace TopologyByExample

open MarkovFree

variable {X : Type*}

namespace FreeAbelianTopGroup

/-- The integer coefficients of a formal sum. -/
def coefficients (g : FreeAbelianTopGroup X) : X →₀ ℤ := (toFinsupp g).toAdd

/-- Number of letters in the expansion with no cancelling pairs. -/
def wordLength (g : FreeAbelianTopGroup X) : ℕ :=
  ∑ x ∈ (coefficients g).support, (coefficients g x).natAbs

/-- Expand an element in the basis of generators. -/
theorem eq_prod_ι (g : FreeAbelianTopGroup X) :
    g = ∏ x ∈ (coefficients g).support, ι x ^ coefficients g x := by
  apply toFinsupp.injective
  rw [map_prod]
  let a := coefficients g
  change ofAdd a = ∏ x ∈ a.support, toFinsupp (ι x ^ a x)
  conv_lhs => rw [← Finsupp.sum_single a, Finsupp.sum, ofAdd_sum]
  refine Finset.prod_congr rfl fun x _ ↦ ?_
  rw [map_zpow, ι, MulEquiv.apply_symm_apply, ← ofAdd_zsmul, Finsupp.smul_single,
    smul_eq_mul, mul_one]

private theorem zpow_mem (x : X) (m : ℤ) :
    ι x ^ m ∈ wordStage ι m.natAbs := by
  unfold wordStage
  cases m with
  | ofNat n =>
    rw [Int.ofNat_eq_natCast, zpow_natCast]
    apply Set.pow_mem_pow
    exact Or.inr (Or.inl (mem_range_self x))
  | negSucc n =>
    rw [zpow_negSucc, ← inv_pow]
    apply Set.pow_mem_pow
    exact Or.inr (Or.inr (by simp))

/-- The expansion as a product of powers uses exactly `wordLength` letters. -/
theorem mem_wordStage_wordLength (g : FreeAbelianTopGroup X) :
    g ∈ wordStage ι (wordLength g) := by
  conv_rhs => rw [eq_prod_ι g]
  unfold wordLength
  generalize (coefficients g).support = s
  classical
  induction s using Finset.induction_on with
  | empty => simp [wordStage]
  | @insert x s hx ih =>
    rw [Finset.prod_insert hx, Finset.sum_insert hx, wordStage, pow_add]
    exact mul_mem_mul (zpow_mem x _) ih

variable [TopologicalSpace X]

/-- The evaluation norm is bounded by the number of letters in any presentation. -/
theorem norm_evaluation_le_of_mem {g : FreeAbelianTopGroup X} {n : ℕ}
    (hg : g ∈ wordStage ι n) : ‖evaluation g‖ ≤ (n : ℝ) := by
  have hι (x : X) : ‖evaluation (ι x)‖ ≤ 1 := by
    rw [evaluation_ι]
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro f
    rw [one_mul]
    exact f.norm_coe_le_norm x
  induction n generalizing g with
  | zero =>
    simp only [wordStage, pow_zero, Set.mem_one] at hg
    simp [hg, evaluation_one]
  | succ n ih =>
    rw [wordStage, pow_succ, mem_mul] at hg
    obtain ⟨a, ha, b, hb, rfl⟩ := hg
    rw [evaluation_mul, Nat.cast_succ]
    refine (norm_add_le _ _).trans (add_le_add (ih ha) ?_)
    rcases hb with rfl | ⟨x, rfl⟩ | hb
    · simp [evaluation_one]
    · exact hι x
    obtain ⟨x, hx⟩ := (show b⁻¹ ∈ range ι from hb)
    rw [← norm_neg, ← evaluation_inv, ← hx]
    exact hι x

/-- Interpolate any finite pattern in the closed unit ball of bounded real functions. -/
theorem exists_unit_interpolant [T35Space X] (s : Finset X) (v : X → ℝ)
    (hv : ∀ x ∈ s, ‖v x‖ ≤ 1) :
    ∃ f : X →ᵇ ℝ, ‖f‖ ≤ 1 ∧ ∀ x ∈ s, f x = v x := by
  obtain ⟨u, hu⟩ := PointwiseFunctionSpace.exists_interpolant s.finite_toSet v
  let g : X → ℝ := fun x ↦ max (-1) (min 1 (u.toFun x))
  have hc : Continuous g := continuous_const.max
    (continuous_const.min u.toContinuousMap.continuous)
  have hb (x : X) : ‖g x‖ ≤ 1 := by
    rw [Real.norm_eq_abs, abs_le]
    exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩
  refine ⟨BoundedContinuousFunction.ofNormedAddCommGroup g hc 1 hb,
    BoundedContinuousFunction.norm_ofNormedAddCommGroup_le hc zero_le_one hb, fun x hx ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := abs_le.mp (show |v x| ≤ 1 by simpa using hv x hx)
  change max (-1) (min 1 (u.toFun x)) = v x
  rw [hu x hx, min_eq_right h₂, max_eq_right h₁]

/-- Evaluation on a word is the integer linear combination of the values. -/
theorem evaluation_apply (g : FreeAbelianTopGroup X) (f : X →ᵇ ℝ) :
    evaluation g f = ∑ x ∈ (coefficients g).support, (coefficients g x : ℝ) * f x := by
  conv_lhs => rw [eq_prod_ι g]
  rw [evaluation, map_prod, toAdd_prod, sum_apply]
  refine Finset.sum_congr rfl fun x _ ↦ ?_
  rw [map_zpow, lift_ι, toAdd_zpow, smul_apply, zsmul_eq_mul]
  rfl

/-- On a Tychonoff space finite sign interpolation recovers the full word length. -/
theorem norm_evaluation [T35Space X] (g : FreeAbelianTopGroup X) :
    ‖evaluation g‖ = (wordLength g : ℝ) := by
  apply le_antisymm (norm_evaluation_le_of_mem (mem_wordStage_wordLength g))
  let v (x : X) : ℝ := if 0 ≤ coefficients g x then 1 else -1
  have hv (x : X) : ‖v x‖ ≤ 1 := by unfold v; split <;> simp
  obtain ⟨f, hf, he⟩ := exists_unit_interpolant (coefficients g).support v (fun x _ ↦ hv x)
  have h : evaluation g f = (wordLength g : ℝ) := by
    rw [evaluation_apply, wordLength, Nat.cast_sum]
    refine Finset.sum_congr rfl fun x hx ↦ ?_
    rw [he x hx, Nat.cast_natAbs]
    unfold v
    split
    · next h => rw [abs_of_nonneg h, mul_one]
    · next h => rw [abs_of_neg (lt_of_not_ge h), Int.cast_neg, mul_neg_one]
  calc
    (wordLength g : ℝ) = evaluation g f := h.symm
    _ ≤ ‖evaluation g f‖ := le_abs_self _
    _ ≤ ‖evaluation g‖ := by simpa using (evaluation g).le_opNorm_of_le hf

/-- The word stage consists exactly of elements of length at most the index. -/
theorem mem_wordStage_iff [T35Space X] {g : FreeAbelianTopGroup X} {n : ℕ} :
    g ∈ wordStage ι n ↔ wordLength g ≤ n := by
  constructor
  · intro h
    have hl := norm_evaluation_le_of_mem h
    rw [norm_evaluation] at hl
    exact_mod_cast hl
  exact fun h ↦ monotone_wordStage ι h (mem_wordStage_wordLength g)

/-- The sets of words of bounded length are closed on Tychonoff generators. -/
theorem isClosed_wordStage [T35Space X] (n : ℕ) :
    IsClosed (wordStage (ι : X → FreeAbelianTopGroup X) n) := by
  convert isClosed_norm_evaluation_le (X := X) (Nat.cast_nonneg (α := ℝ) n) using 1
  ext g
  simp only [mem_wordStage_iff, mem_ofPred_eq, norm_evaluation, Nat.cast_le]

/-- Compact subsets of the free abelian group have bounded word length. -/
theorem isCompact_subset_wordStage [T35Space X] {K : Set (FreeAbelianTopGroup X)}
    (hk : IsCompact K) : ∃ n : ℕ, K ⊆ wordStage ι n := by
  obtain ⟨C, hc⟩ := exists_bound_of_isCompact hk
  obtain ⟨n, hn⟩ := exists_nat_gt C
  refine ⟨n, fun g hg ↦ mem_wordStage_iff.mpr ?_⟩
  have hl := (hc g hg).trans hn.le
  rw [norm_evaluation] at hl
  exact_mod_cast hl

end FreeAbelianTopGroup

/-- The abelianised words of a compact subset of the free group have bounded length. -/
theorem FreeTopGroup.isCompact_abelianization_subset_wordStage [TopologicalSpace X]
    [T35Space X] {K : Set (FreeTopGroup X)} (hk : IsCompact K) :
    ∃ n : ℕ, FreeTopGroup.abelianization '' K ⊆ wordStage FreeAbelianTopGroup.ι n :=
  FreeAbelianTopGroup.isCompact_subset_wordStage (hk.image FreeTopGroup.continuous_abelianization)

end TopologyByExample
