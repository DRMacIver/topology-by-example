/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues, David R. MacIver
-/
module

public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Analysis.InnerProductSpace.Orthonormal
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Tactic
public import Mathlib.Tactic.Convert
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.InfiniteSum.Order
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin087

/-!
# `TopologyByExample.Theorems.RearrangementNumber.Catalogue`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.RearrangementNumber.Walsh
section _Consolidated_001

/-!
# Walsh

Ported from `vo-rodrigues/rr-equals-nonmeager-paper` (`lean/NonMRR/Walsh.lean`).
-/

@[expose] public section

open scoped BigOperators
open Finset

noncomputable section

namespace TopologyByExample.RearrangementNumber

/-- The sum of the first `j` coordinates of a finite real vector. -/
def vectorPrefix {L : ℕ} (v : Fin L → ℝ) (j : ℕ) : ℝ :=
  ∑ i ∈ univ.filter (fun i : Fin L => i.val < j), v i

private def sign (b : Bool) : ℝ := if b then 1 else -1

private lemma sign_sq (b : Bool) : sign b ^ 2 = 1 := by cases b <;> norm_num [sign]
private lemma sign_not (b : Bool) : sign (!b) = - sign b := by cases b <;> norm_num [sign]

private def flipCoord {m : ℕ} (k : Fin m) : (Fin m → Bool) ≃ (Fin m → Bool) :=
  Function.Involutive.toPerm (fun x => Function.update x k (!(x k))) (by
    intro x
    ext l
    by_cases h : l = k
    · subst l; simp
    · simp [Function.update_of_ne h])

private lemma sign_sum_zero {m : ℕ} (k : Fin m) :
    ∑ x : Fin m → Bool, sign (x k) = 0 := by
  have h := (flipCoord k).sum_comp (fun x : Fin m → Bool => sign (x k))
  have hf : ∀ x, sign ((flipCoord k x) k) = - sign (x k) := by
    intro x
    change sign (Function.update x k (!(x k)) k) = - sign (x k)
    simp [sign_not]
  simp_rw [hf, sum_neg_distrib] at h
  linarith

private lemma sign_pair_sum_zero {m : ℕ} {k l : Fin m} (hkl : k ≠ l) :
    ∑ x : Fin m → Bool, sign (x k) * sign (x l) = 0 := by
  have h := (flipCoord k).sum_comp (fun x : Fin m → Bool => sign (x k) * sign (x l))
  have hf : ∀ x, sign ((flipCoord k x) k) * sign ((flipCoord k x) l) =
      -(sign (x k) * sign (x l)) := by
    intro x
    change sign (Function.update x k (!(x k)) k) * sign (Function.update x k (!(x k)) l) =
      -(sign (x k) * sign (x l))
    simp [sign_not, Function.update_of_ne hkl.symm]
  simp_rw [hf, sum_neg_distrib] at h
  linarith

private def cubeSize (m : ℕ) : ℕ := Fintype.card (Fin m → Bool)

private lemma cubeSize_pos (m : ℕ) : 0 < cubeSize m := Fintype.card_pos

private def character {m : ℕ} (k : Fin m) : EuclideanSpace ℝ (Fin m → Bool) :=
  WithLp.toLp 2 (fun x => sign (x k) / Real.sqrt (cubeSize m))

private lemma character_orthonormal (m : ℕ) :
    Orthonormal ℝ (character (m := m)) := by
  classical
  have hL : (0 : ℝ) < cubeSize m := by exact_mod_cast cubeSize_pos m
  rw [orthonormal_iff_ite]
  intro k l
  simp only [PiLp.inner_apply, character, RCLike.inner_apply,
    conj_trivial]
  simp_rw [div_mul_div_comm]
  rw [← sum_div]
  by_cases h : k = l
  · subst l
    simp_rw [← pow_two, sign_sq]
    simp [cubeSize]
  · rw [sign_pair_sum_zero (Ne.symm h)]
    simp [h]

private def cubeVector {m : ℕ} (k : Fin m) (x : Fin m → Bool) : ℝ :=
  sign (x k) / cubeSize m

private lemma cubeVector_subset_sq_le (m : ℕ) (s : Finset (Fin m → Bool)) :
    ∑ k : Fin m, (∑ x ∈ s, cubeVector k x) ^ 2 ≤ 1 := by
  classical
  have hL : (0 : ℝ) < cubeSize m := by exact_mod_cast cubeSize_pos m
  have hs : Real.sqrt (cubeSize m) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hL)
  let b : EuclideanSpace ℝ (Fin m → Bool) := WithLp.toLp 2
    (fun x => if x ∈ s then 1 / Real.sqrt (cubeSize m) else 0)
  have hb (k : Fin m) : inner ℝ (character k) b = ∑ x ∈ s, cubeVector k x := by
    simp only [PiLp.inner_apply, character, b, RCLike.inner_apply,
      conj_trivial]
    simp_rw [ite_mul, zero_mul, div_mul_div_comm, one_mul,
      ← pow_two, Real.sq_sqrt hL.le]
    simp [cubeVector, sum_ite_mem]
  have hn : ‖b‖ ^ 2 ≤ 1 := by
    rw [EuclideanSpace.real_norm_sq_eq]
    simp only [b, ite_pow, zero_pow (by decide : 2 ≠ 0),
      div_pow, one_pow, Real.sq_sqrt hL.le]
    simp only [sum_ite_mem, sum_const, nsmul_eq_mul]
    simp only [univ_inter, mul_one_div]
    rw [div_le_one hL]
    exact_mod_cast (card_le_card (subset_univ s))
  have h := (character_orthonormal m).sum_inner_products_le (s := univ) b
  simp_rw [hb, Real.norm_eq_abs, sq_abs] at h
  exact h.trans hn

/-- Walsh sign vectors are balanced and satisfy Bessel's bound on every subset
of coordinates. The length is the cardinality of the Boolean cube. -/
theorem exists_walsh_subset_vectors (m : ℕ) :
    ∃ L : ℕ, 0 < L ∧ ∃ v : Fin m → Fin L → ℝ,
      (∀ k, ∑ i, v k i = 0) ∧
      (∀ k i, |v k i| = 1 / (L : ℝ)) ∧
      (∀ s : Finset (Fin L), ∑ k, (∑ i ∈ s, v k i) ^ 2 ≤ 1) := by
  classical
  let e : Fin (cubeSize m) ≃ (Fin m → Bool) := (Fintype.equivFin _).symm
  let v : Fin m → Fin (cubeSize m) → ℝ := fun k i => cubeVector k (e i)
  refine ⟨cubeSize m, cubeSize_pos m, v, ?_, ?_, ?_⟩
  · intro k
    change ∑ i, cubeVector k (e i) = 0
    rw [e.sum_comp]
    simp [cubeVector, ← sum_div, sign_sum_zero]
  · intro k i
    have habs : |sign ((e i) k)| = 1 := by cases (e i) k <;> norm_num [sign]
    simp [v, cubeVector, abs_div, habs]
  · intro s
    have h := cubeVector_subset_sq_le m (s.image e)
    simpa only [sum_image (fun _ _ _ _ h => e.injective h), v] using h

/-- The Walsh vectors satisfy the prefix-square estimate in every ordering. -/
theorem exists_walsh_vectors (m : ℕ) :
    ∃ L : ℕ, 0 < L ∧ ∃ v : Fin m → Fin L → ℝ,
      (∀ k, ∑ i, v k i = 0) ∧
      (∀ k i, |v k i| = 1 / (L : ℝ)) ∧
      (∀ (σ : Equiv.Perm (Fin L)) (j : ℕ),
        ∑ k, (vectorPrefix (v k ∘ σ) j) ^ 2 ≤ 1) := by
  classical
  obtain ⟨L, hL, v, hv0, hvabs, hvsubset⟩ := exists_walsh_subset_vectors m
  refine ⟨L, hL, v, hv0, hvabs, ?_⟩
  intro σ j
  have h := hvsubset ((univ.filter (fun i : Fin L => i.val < j)).image σ)
  simpa only [sum_image (fun _ _ _ _ h => σ.injective h), vectorPrefix,
    Function.comp_apply] using h

end TopologyByExample.RearrangementNumber

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.RearrangementNumber.BlockAnalysis
section _Consolidated_002

/-!
# Analytic lemmas for the block construction

Convergence of a real series is expressed through its ordered partial sums.
In particular, the conclusion below is deliberately a `Tendsto` statement:
`Summable` for real series would assert unconditional (absolute) convergence.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/BlockAnalysis.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Topology

namespace TopologyByExample.RearrangementNumber

/-- The partial sum of a series in the order specified by a permutation. -/
def rearrangedPartialSum (a : ℕ → ℝ) (π : Equiv.Perm ℕ) (j : ℕ) : ℝ :=
  ∑ i ∈ range j, a (π i)

/-- A coordinate belongs to at most one member of a disjoint block family. -/
theorem summable_blocks_at_coordinate
    (u : ℕ → ℕ → ℝ) (I : ℕ → Finset ℕ)
    (hdisjoint : Pairwise (fun n m ↦ Disjoint (I n) (I m)))
    (hsupport : ∀ n i, i ∉ I n → u n i = 0) (i : ℕ) :
    Summable (fun n ↦ u n i) := by
  apply summable_of_hasFiniteSupport
  apply Set.Subsingleton.finite
  intro n hn m hm
  by_contra hne
  have hin : i ∈ I n := by
    by_contra hni
    exact hn (hsupport n i hni)
  have him : i ∈ I m := by
    by_contra hmi
    exact hm (hsupport m i hmi)
  exact (Finset.disjoint_left.mp (hdisjoint hne)) hin him

/-- The coordinatewise sum of disjoint blocks equals the unique relevant block. -/
theorem tsum_blocks_eq_of_mem
    (u : ℕ → ℕ → ℝ) (I : ℕ → Finset ℕ)
    (hdisjoint : Pairwise (fun n m ↦ Disjoint (I n) (I m)))
    (hsupport : ∀ n i, i ∉ I n → u n i = 0)
    (n i : ℕ) (hi : i ∈ I n) :
    (∑' m, u m i) = u n i := by
  apply tsum_eq_single n
  intro m hmn
  apply hsupport m i
  intro hm
  exact (Finset.disjoint_left.mp (hdisjoint hmn)) hm hi

/-- Summably dominated blocks with sum zero have total ordered sum zero.

The domination may fail at finitely many block indices. The local summability
hypothesis is automatic for pairwise disjoint finite supports. -/
theorem tendsto_zero_of_dominated_blocks
    (u : ℕ → ℕ → ℝ) (π : Equiv.Perm ℕ)
    (hzero : ∀ n, HasSum (u n) 0)
    (hlocal : ∀ i, Summable (fun n ↦ u n i))
    (b : ℕ → ℝ) (hb : Summable b)
    (hbound : ∀ᶠ n in atTop, ∀ j, ‖rearrangedPartialSum (u n) π j‖ ≤ b n) :
    Tendsto (rearrangedPartialSum (fun i ↦ ∑' n, u n i) π) atTop (𝓝 0) := by
  classical
  have hconv (n : ℕ) :
      Tendsto (rearrangedPartialSum (u n) π) atTop (𝓝 0) := by
    exact (π.hasSum_iff.mpr (hzero n)).tendsto_sum_nat
  obtain ⟨N, hN⟩ := eventually_atTop.1 hbound
  let bound : ℕ → ℝ := fun n ↦ if n < N then 1 else b n
  have hsum : Summable bound := hb.congr_atTop (by
    filter_upwards [eventually_ge_atTop N] with n hn
    simp [bound, not_lt.mpr hn])
  have hfinite : ∀ᶠ j in atTop, ∀ n ∈ range N,
      ‖rearrangedPartialSum (u n) π j‖ ≤ (1 : ℝ) := by
    apply (eventually_all_finset (range N)).mpr
    intro n _
    have hn : ∀ᶠ j in atTop, dist (rearrangedPartialSum (u n) π j) 0 < 1 :=
      Metric.tendsto_nhds.mp (hconv n) 1 zero_lt_one
    exact hn.mono fun j h ↦ (dist_zero_right (rearrangedPartialSum (u n) π j) ▸ h).le
  have hdom : ∀ᶠ j in atTop, ∀ n,
      ‖rearrangedPartialSum (u n) π j‖ ≤ bound n := by
    filter_upwards [hfinite] with j hj n
    by_cases hn : n < N
    · simpa [bound, hn] using hj n (mem_range.mpr hn)
    · simpa [bound, hn] using hN n (not_lt.mp hn) j
  have ht := tendsto_tsum_of_dominated_convergence hsum hconv hdom
  simp only [tsum_zero] at ht
  convert ht using 1
  ext j
  exact (Summable.tsum_finsetSum (fun i (_ : i ∈ range j) ↦ hlocal (π i))).symm

/-- Infinitely many disjoint blocks of absolute mass at least one prevent
absolute convergence. The blocks need not be intervals. -/
theorem not_summable_norm_of_disjoint_blocks
    (a : ℕ → ℝ) (I : ℕ → Finset ℕ) (A : Set ℕ)
    (hA : A.Infinite) (hdisjoint : A.PairwiseDisjoint I)
    (hmass : ∀ n ∈ A, 1 ≤ ∑ i ∈ I n, ‖a i‖) :
    ¬ Summable (fun i ↦ ‖a i‖) := by
  classical
  intro ha
  obtain ⟨N, hN⟩ := exists_nat_gt (∑' i, ‖a i‖)
  obtain ⟨s, hs, hcard⟩ := hA.exists_subset_card_eq N
  have hpair : (↑s : Set ℕ).PairwiseDisjoint I :=
    fun _ hn _ hm hne ↦ hdisjoint (hs hn) (hs hm) hne
  have hle : (N : ℝ) ≤ ∑' i, ‖a i‖ := calc
    (N : ℝ) = ∑ _n ∈ s, (1 : ℝ) := by simp [hcard]
    _ ≤ ∑ n ∈ s, ∑ i ∈ I n, ‖a i‖ :=
      sum_le_sum fun n hn ↦ hmass n (hs hn)
    _ = ∑ i ∈ s.biUnion I, ‖a i‖ := (sum_biUnion hpair).symm
    _ ≤ ∑' i, ‖a i‖ := ha.sum_le_tsum _ (fun _ _ ↦ norm_nonneg _)
  exact (not_le_of_gt hN) hle

/-- The analytic conclusion used in the slalom construction: disjoint balanced
finite blocks, uniformly small outside finitely many indices in both relevant
orders, give a conditionally convergent series whose sum the permutation preserves. -/
theorem conditional_series_of_disjoint_balanced_blocks
    (u : ℕ → ℕ → ℝ) (I : ℕ → Finset ℕ) (A : Set ℕ)
    (π : Equiv.Perm ℕ)
    (hdisjoint : Pairwise (fun n m ↦ Disjoint (I n) (I m)))
    (hsupport : ∀ n i, i ∉ I n → u n i = 0)
    (hbalance : ∀ n, ∑ i ∈ I n, u n i = 0)
    (hA : A.Infinite)
    (hmass : ∀ n ∈ A, 1 ≤ ∑ i ∈ I n, ‖u n i‖)
    (b : ℕ → ℝ) (hb : Summable b)
    (hid : ∀ᶠ n in atTop, ∀ j,
      ‖rearrangedPartialSum (u n) (Equiv.refl ℕ) j‖ ≤ b n)
    (hπ : ∀ᶠ n in atTop, ∀ j, ‖rearrangedPartialSum (u n) π j‖ ≤ b n) :
    let a : ℕ → ℝ := fun i ↦ ∑' n, u n i
    Tendsto (rearrangedPartialSum a (Equiv.refl ℕ)) atTop (𝓝 0) ∧
    Tendsto (rearrangedPartialSum a π) atTop (𝓝 0) ∧
    ¬ Summable (fun i ↦ ‖a i‖) := by
  classical
  dsimp only
  have hz (n : ℕ) : HasSum (u n) 0 := by
    rw [← hbalance n]
    exact hasSum_sum_of_ne_finset_zero (hsupport n)
  have hl := summable_blocks_at_coordinate u I hdisjoint hsupport
  refine ⟨tendsto_zero_of_dominated_blocks u _ hz hl b hb hid,
    tendsto_zero_of_dominated_blocks u π hz hl b hb hπ, ?_⟩
  apply not_summable_norm_of_disjoint_blocks _ I A hA
  · exact fun _ _ _ _ hne ↦ hdisjoint hne
  · intro n hn
    convert hmass n hn using 1
    apply sum_congr rfl
    intro i hi
    rw [tsum_blocks_eq_of_mem u I hdisjoint hsupport n i hi]

end TopologyByExample.RearrangementNumber

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.RearrangementNumber.Selection
section _Consolidated_003

/-!
# Selecting the good blocks

This file formalizes the implication from eventual avoidance of the bad-value
slalom to a common zero-sum witness. All hypotheses describe the concrete finite
blocks and the chosen functions; no cardinal-invariant inequality is assumed.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Selection.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Topology

namespace TopologyByExample.RearrangementNumber

/-- Choose block `e n` if it is available, and use the zero block otherwise. -/
def selectedBlock (u : ℕ → ℕ → ℕ → ℝ) (e g : ℕ → ℕ) (n i : ℕ) : ℝ :=
  if e n < g n then u n (e n) i else 0

/-- Values with a large prefix in the natural or the permuted order. -/
noncomputable def badValues (u : ℕ → ℕ → ℕ → ℝ) (g : ℕ → ℕ)
    (π : Equiv.Perm ℕ) (b : ℕ → ℝ) (n : ℕ) : Finset ℕ := by
  classical
  exact (range (g n)).filter (fun k ↦
    (∃ j, b n < ‖rearrangedPartialSum (u n k) (Equiv.refl ℕ) j‖) ∨
    (∃ j, b n < ‖rearrangedPartialSum (u n k) π j‖))

/-- Avoiding a bad value bounds every prefix in both orders. -/
theorem prefix_bounds_of_not_mem_badValues
    (u : ℕ → ℕ → ℕ → ℝ) (g : ℕ → ℕ) (π : Equiv.Perm ℕ) (b : ℕ → ℝ)
    (n k : ℕ) (hk : k < g n) (hgood : k ∉ badValues u g π b n) :
    (∀ j, ‖rearrangedPartialSum (u n k) (Equiv.refl ℕ) j‖ ≤ b n) ∧
    (∀ j, ‖rearrangedPartialSum (u n k) π j‖ ≤ b n) := by
  classical
  constructor
  · intro j
    by_contra h
    exact hgood (mem_filter.mpr ⟨mem_range.mpr hk, Or.inl ⟨j, lt_of_not_ge h⟩⟩)
  · intro j
    by_contra h
    exact hgood (mem_filter.mpr ⟨mem_range.mpr hk, Or.inr ⟨j, lt_of_not_ge h⟩⟩)

/-- Infinitely many selected blocks and eventual avoidance of the bad-value
slalom produce a conditionally convergent series with natural and permuted sum zero. -/
theorem selected_blocks_give_zero_witness
    (u : ℕ → ℕ → ℕ → ℝ) (I : ℕ → Finset ℕ) (e g : ℕ → ℕ)
    (π : Equiv.Perm ℕ)
    (hdisjoint : Pairwise (fun n m ↦ Disjoint (I n) (I m)))
    (hsupport : ∀ n k, k < g n → ∀ i, i ∉ I n → u n k i = 0)
    (hbalance : ∀ n k, k < g n → ∑ i ∈ I n, u n k i = 0)
    (hmass : ∀ n k, k < g n → 1 ≤ ∑ i ∈ I n, ‖u n k i‖)
    (b : ℕ → ℝ) (hb : Summable b) (hbnonneg : ∀ n, 0 ≤ b n)
    (hinfinite : ∃ᶠ n in atTop, e n < g n)
    (havoid : ∀ᶠ n in atTop, e n ∉ badValues u g π b n) :
    let a : ℕ → ℝ := fun i ↦ ∑' n, selectedBlock u e g n i
    Tendsto (rearrangedPartialSum a (Equiv.refl ℕ)) atTop (𝓝 0) ∧
    Tendsto (rearrangedPartialSum a π) atTop (𝓝 0) ∧
    ¬ Summable (fun i ↦ ‖a i‖) := by
  classical
  apply conditional_series_of_disjoint_balanced_blocks
    (selectedBlock u e g) I {n | e n < g n} π hdisjoint
  · intro n i hi
    by_cases hn : e n < g n
    · exact (ite_eq_left hn).trans (hsupport n (e n) hn i hi)
    · exact ite_eq_right hn
  · intro n
    by_cases hn : e n < g n
    · simpa only [selectedBlock, ite_eq_left hn] using hbalance n (e n) hn
    · simp [selectedBlock, hn]
  · exact Nat.frequently_atTop_iff_infinite.mp hinfinite
  · intro n hn
    change e n < g n at hn
    simpa only [selectedBlock, ite_eq_left hn] using hmass n (e n) hn
  · exact hb
  · filter_upwards [havoid] with n hn j
    by_cases he : e n < g n
    · simpa only [rearrangedPartialSum, selectedBlock, ite_eq_left he] using
        (prefix_bounds_of_not_mem_badValues u g π b n (e n) he hn).1 j
    · simpa [rearrangedPartialSum, selectedBlock, he] using hbnonneg n
  · filter_upwards [havoid] with n hn j
    by_cases he : e n < g n
    · simpa only [rearrangedPartialSum, selectedBlock, ite_eq_left he] using
        (prefix_bounds_of_not_mem_badValues u g π b n (e n) he hn).2 j
    · simpa [rearrangedPartialSum, selectedBlock, he] using hbnonneg n

end TopologyByExample.RearrangementNumber

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.RearrangementNumber.FiniteAnalytic
section _Consolidated_004

/-!
# FiniteAnalytic

Ported from `vo-rodrigues/rr-equals-nonmeager-paper` (`lean/NonMRR/FiniteAnalytic.lean`).
-/

@[expose] public section

open scoped BigOperators

namespace TopologyByExample.RearrangementNumber

/-- A closed real walk with increments bounded by `d` has this energy bound. -/
theorem walk_square_le {L j : ℕ} (S : ℕ → ℝ) {d : ℝ}
    (hd : 0 ≤ d) (h0 : S 0 = 0) (hL : S L = 0)
    (hstep : ∀ i < L, |S (i + 1) - S i| ≤ d) (hj : j ≤ L) :
    (S j) ^ 2 ≤ 2 * d * ∑ i ∈ Finset.range L, |S i| := by
  have htel : ∑ i ∈ Finset.range j, ((S (i + 1)) ^ 2 - (S i) ^ 2) = (S j) ^ 2 := by
    induction j with
    | zero => simp [h0]
    | succ j ih =>
      rw [Finset.sum_range_succ]
      have ih' := ih (Nat.le_trans (Nat.le_succ j) hj)
      rw [ih']
      ring
  have hterm (i : ℕ) (hi : i < L) :
      (S (i + 1)) ^ 2 - (S i) ^ 2 ≤ d * (|S (i + 1)| + |S i|) := by
    calc
      _ = (S (i + 1) - S i) * (S (i + 1) + S i) := by ring
      _ ≤ |(S (i + 1) - S i) * (S (i + 1) + S i)| := le_abs_self _
      _ = |S (i + 1) - S i| * |S (i + 1) + S i| := abs_mul _ _
      _ ≤ d * (|S (i + 1)| + |S i|) :=
        mul_le_mul (hstep i hi) (abs_add_le _ _) (abs_nonneg _) hd
  have hshift : ∑ i ∈ Finset.range L, |S (i + 1)| =
      ∑ i ∈ Finset.range L, |S i| := by
    have hs := Finset.sum_range_succ' (fun i => |S i|) L
    rw [Finset.sum_range_succ, h0, hL] at hs
    simpa using hs.symm
  calc
    (S j) ^ 2 = ∑ i ∈ Finset.range j, ((S (i + 1)) ^ 2 - (S i) ^ 2) := htel.symm
    _ ≤ ∑ i ∈ Finset.range j, d * (|S (i + 1)| + |S i|) :=
      Finset.sum_le_sum fun i hi => hterm i (lt_of_lt_of_le (Finset.mem_range.mp hi) hj)
    _ ≤ ∑ i ∈ Finset.range L, d * (|S (i + 1)| + |S i|) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hj)
        (fun _ _ _ => mul_nonneg hd (add_nonneg (abs_nonneg _) (abs_nonneg _)))
    _ = 2 * d * ∑ i ∈ Finset.range L, |S i| := by
      rw [← Finset.mul_sum, Finset.sum_add_distrib, hshift]
      ring

/-- A fourth-moment estimate for one closed walk. -/
theorem walk_fourth_le {L j : ℕ} (S : ℕ → ℝ) {d : ℝ}
    (hd : 0 ≤ d) (h0 : S 0 = 0) (hL : S L = 0)
    (hstep : ∀ i < L, |S (i + 1) - S i| ≤ d) (hj : j ≤ L) :
    (S j) ^ 4 ≤ 4 * d ^ 2 * (L : ℝ) * ∑ i ∈ Finset.range L, (S i) ^ 2 := by
  have hsq := walk_square_le S hd h0 hL hstep hj
  have hcs : (∑ i ∈ Finset.range L, |S i|) ^ 2 ≤
      (L : ℝ) * ∑ i ∈ Finset.range L, (S i) ^ 2 := by
    simpa using Finset.sum_mul_sq_le_sq_mul_sq (Finset.range L)
      (fun _ => (1 : ℝ)) (fun i => |S i|)
  calc
    (S j) ^ 4 = ((S j) ^ 2) ^ 2 := by ring
    _ ≤ (2 * d * ∑ i ∈ Finset.range L, |S i|) ^ 2 :=
      pow_le_pow_left₀ (sq_nonneg _) hsq 2
    _ = 4 * d ^ 2 * (∑ i ∈ Finset.range L, |S i|) ^ 2 := by ring
    _ ≤ 4 * d ^ 2 * ((L : ℝ) * ∑ i ∈ Finset.range L, (S i) ^ 2) :=
      mul_le_mul_of_nonneg_left hcs (by positivity)
    _ = _ := by ring

/-- The normalized version used for balanced sign vectors. -/
theorem walk_fourth_le_normalized {L j : ℕ} (hLpos : 0 < L) (S : ℕ → ℝ)
    (h0 : S 0 = 0) (hL : S L = 0)
    (hstep : ∀ i < L, |S (i + 1) - S i| ≤ 1 / (L : ℝ)) (hj : j ≤ L) :
    (S j) ^ 4 ≤ (4 / (L : ℝ)) * ∑ i ∈ Finset.range L, (S i) ^ 2 := by
  have hLne : (L : ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hLpos
  have hcoef : 4 * (1 / (L : ℝ)) ^ 2 * (L : ℝ) = 4 / (L : ℝ) := by
    field_simp
  simpa only [hcoef] using walk_fourth_le S (by positivity) h0 hL hstep hj

/-- A family with prefix-square sums at most one has total fourth moment at most four,
even when a different time is selected in each walk. -/
theorem sum_walk_fourth_le {ι : Type*} [Fintype ι] {L : ℕ} (hLpos : 0 < L)
    (S : ι → ℕ → ℝ) (h0 : ∀ k, S k 0 = 0) (hL : ∀ k, S k L = 0)
    (hstep : ∀ k i, i < L → |S k (i + 1) - S k i| ≤ 1 / (L : ℝ))
    (hprefix : ∀ i < L, ∑ k, (S k i) ^ 2 ≤ 1)
    (j : ι → ℕ) (hj : ∀ k, j k ≤ L) :
    ∑ k, (S k (j k)) ^ 4 ≤ 4 := by
  have hLne : (L : ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hLpos
  calc
    ∑ k, (S k (j k)) ^ 4 ≤
        ∑ k, (4 / (L : ℝ)) * ∑ i ∈ Finset.range L, (S k i) ^ 2 :=
      Finset.sum_le_sum fun k _ =>
        walk_fourth_le_normalized hLpos (S k) (h0 k) (hL k) (hstep k) (hj k)
    _ = (4 / (L : ℝ)) * ∑ i ∈ Finset.range L, ∑ k, (S k i) ^ 2 := by
      rw [← Finset.mul_sum, Finset.sum_comm]
    _ ≤ (4 / (L : ℝ)) * ∑ _i ∈ Finset.range L, (1 : ℝ) := by
      apply mul_le_mul_of_nonneg_left
      · exact Finset.sum_le_sum fun i hi => hprefix i (Finset.mem_range.mp hi)
      · positivity
    _ = 4 := by simp [hLne]

/-- The walks that at some time exceed the threshold `1/q`. -/
noncomputable def badWalks {ι : Type*} [Fintype ι]
    (S : ι → ℕ → ℝ) (L q : ℕ) : Finset ι := by
  classical
  exact Finset.univ.filter fun k => ∃ j ≤ L, 1 / (q : ℝ) < |S k j|

/-- The finite counting estimate, in terms of the prefix walks. -/
theorem card_badWalks_le {ι : Type*} [Fintype ι] {L q : ℕ}
    (hLpos : 0 < L) (hqpos : 0 < q)
    (S : ι → ℕ → ℝ) (h0 : ∀ k, S k 0 = 0) (hL : ∀ k, S k L = 0)
    (hstep : ∀ k i, i < L → |S k (i + 1) - S k i| ≤ 1 / (L : ℝ))
    (hprefix : ∀ i < L, ∑ k, (S k i) ^ 2 ≤ 1) :
    (badWalks S L q).card ≤ 4 * q ^ 4 := by
  classical
  have hqreal : (0 : ℝ) < q := by exact_mod_cast hqpos
  have hex (k : ι) : ∃ j, j ≤ L ∧
      (k ∈ badWalks S L q → 1 / (q : ℝ) < |S k j|) := by
    by_cases hk : k ∈ badWalks S L q
    · obtain ⟨j, hj, hlarge⟩ := (Finset.mem_filter.mp hk).2
      exact ⟨j, hj, fun _ => hlarge⟩
    · exact ⟨0, Nat.zero_le _, fun h => (hk h).elim⟩
  choose j hj hlarge using hex
  have hall := sum_walk_fourth_le hLpos S h0 hL hstep hprefix j hj
  have hterm (k : ι) (hk : k ∈ badWalks S L q) :
      1 / (q : ℝ) ^ 4 ≤ (S k (j k)) ^ 4 := by
    have hp := pow_le_pow_left₀ (by positivity : 0 ≤ 1 / (q : ℝ))
      (hlarge k hk).le 4
    simpa only [div_pow, one_pow, (by decide : Even 4).pow_abs] using hp
  have hbound : ((badWalks S L q).card : ℝ) / (q : ℝ) ^ 4 ≤ 4 := by
    calc
      ((badWalks S L q).card : ℝ) / (q : ℝ) ^ 4 =
          ∑ _k ∈ badWalks S L q, (1 : ℝ) / (q : ℝ) ^ 4 := by simp [div_eq_mul_inv]
      _ ≤ ∑ k ∈ badWalks S L q, (S k (j k)) ^ 4 := Finset.sum_le_sum hterm
      _ ≤ ∑ k, (S k (j k)) ^ 4 :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
          (fun _ _ _ => pow_nonneg (sq_nonneg _) 2 |>.trans_eq (by ring))
      _ ≤ 4 := hall
  have hreal := (div_le_iff₀ (by positivity : 0 < (q : ℝ) ^ 4)).mp hbound
  exact_mod_cast hreal

end TopologyByExample.RearrangementNumber

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.RearrangementNumber.FiniteVectors
section _Consolidated_005

/-!
# FiniteVectors

Ported from `vo-rodrigues/rr-equals-nonmeager-paper` (`lean/NonMRR/FiniteVectors.lean`).
-/

@[expose] public section

open scoped BigOperators

noncomputable section

namespace TopologyByExample.RearrangementNumber

@[simp] theorem prefix_zero {L : ℕ} (v : Fin L → ℝ) : vectorPrefix v 0 = 0 := by
  simp [vectorPrefix]

@[simp] theorem prefix_length {L : ℕ} (v : Fin L → ℝ) :
    vectorPrefix v L = ∑ i, v i := by
  simp [vectorPrefix]

theorem prefix_succ_sub {L i : ℕ} (v : Fin L → ℝ) (hi : i < L) :
    vectorPrefix v (i + 1) - vectorPrefix v i = v ⟨i, hi⟩ := by
  classical
  have hs : (Finset.univ.filter fun k : Fin L => k.val < i + 1) =
      insert ⟨i, hi⟩ (Finset.univ.filter fun k : Fin L => k.val < i) := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
    constructor
    · intro h
      by_cases hki : k.val = i
      · exact Or.inl (Fin.ext hki)
      · exact Or.inr (by omega)
    · rintro (rfl | h)
      · exact Nat.lt_succ_self _
      · exact Nat.lt_succ_of_lt h
  unfold vectorPrefix
  rw [hs, Finset.sum_insert (by simp)]
  ring

/-- The counting estimate for every ordering of a family satisfying the Walsh identities. -/
theorem card_bad_prefixes_le {m L q : ℕ} (hL : 0 < L) (hq : 0 < q)
    (v : Fin m → Fin L → ℝ)
    (hbalanced : ∀ k, ∑ i, v k i = 0)
    (habs : ∀ k i, |v k i| = 1 / (L : ℝ))
    (hprefix : ∀ (σ : Equiv.Perm (Fin L)) (j : ℕ),
      ∑ k, (vectorPrefix (v k ∘ σ) j) ^ 2 ≤ 1)
    (σ : Equiv.Perm (Fin L)) :
    (Finset.univ.filter fun k : Fin m =>
      ∃ j ≤ L, 1 / (q : ℝ) < |vectorPrefix (v k ∘ σ) j|).card ≤ 4 * q ^ 4 := by
  classical
  apply card_badWalks_le hL hq (fun k j => vectorPrefix (v k ∘ σ) j)
  · intro k
    exact prefix_zero _
  · intro k
    rw [prefix_length]
    exact (Equiv.sum_comp σ (v k)).trans (hbalanced k)
  · intro k i hi
    rw [prefix_succ_sub _ hi]
    exact (habs k (σ ⟨i, hi⟩)).le
  · intro j _hj
    exact hprefix σ j

/-- For each `m` and positive `q`, there are balanced sign vectors such that every
permutation has at most `4*q^4` vectors with a vectorPrefix exceeding `1/q`.
This is the finite counting estimate in Section 3 of
`Determining the Rearrangement Number`. -/
theorem finite_counting_estimate (m : ℕ) {q : ℕ} (hq : 0 < q) :
    ∃ L : ℕ, 0 < L ∧ ∃ v : Fin m → Fin L → ℝ,
      (∀ k, ∑ i, v k i = 0) ∧
      (∀ k i, |v k i| = 1 / (L : ℝ)) ∧
      (∀ σ : Equiv.Perm (Fin L),
        (Finset.univ.filter fun k : Fin m =>
          ∃ j ≤ L, 1 / (q : ℝ) < |vectorPrefix (v k ∘ σ) j|).card ≤ 4 * q ^ 4) := by
  classical
  obtain ⟨L, hL, v, hbalanced, habs, hprefix⟩ := exists_walsh_vectors m
  exact ⟨L, hL, v, hbalanced, habs,
    fun σ => card_bad_prefixes_le hL hq v hbalanced habs hprefix σ⟩

end TopologyByExample.RearrangementNumber

end
end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.RearrangementNumber.FiniteEmbedding
section _Consolidated_006

/-!
# FiniteEmbedding

Ported from `vo-rodrigues/rr-equals-nonmeager-paper` (`lean/NonMRR/FiniteEmbedding.lean`).
-/

@[expose] public section

open scoped BigOperators
open Finset

noncomputable section

attribute [local instance] Classical.propDecidable

namespace TopologyByExample.RearrangementNumber

/-- A finite injective sequence can be ordered by a permutation of its labels. -/
theorem exists_strictMono_perm {L : ℕ} (f : Fin L → ℕ) (hf : Function.Injective f) :
    ∃ σ : Equiv.Perm (Fin L), StrictMono (f ∘ σ) := by
  classical
  let s : Finset ℕ := univ.image f
  have hc : s.card = L := by simp [s, card_image_of_injective _ hf]
  let e : Fin L ≃ s := Equiv.ofBijective
    (fun i => ⟨f i, mem_image.mpr ⟨i, mem_univ _, rfl⟩⟩)
    ⟨fun _ _ h => hf (congrArg Subtype.val h), by
      intro x
      obtain ⟨i, _hi, hix⟩ := mem_image.mp x.property
      exact ⟨i, Subtype.ext hix⟩⟩
  let o : Fin L ≃o s := s.orderIsoOfFin hc
  let σ : Equiv.Perm (Fin L) := o.toEquiv.trans e.symm
  refine ⟨σ, ?_⟩
  have heq (i : Fin L) : f (σ i) = (o i).val :=
    congrArg Subtype.val (e.apply_symm_apply (o i))
  intro i k hik
  rw [Function.comp_apply, Function.comp_apply, heq, heq]
  exact Subtype.coe_lt_coe.mpr (o.strictMono hik)

/-- A cut through an increasing finite sequence is an initial segment of its labels. -/
theorem strictMono_cut {L : ℕ} (f : Fin L → ℕ) (hf : StrictMono f) (j : ℕ) :
    ∃ r ≤ L, ∀ i : Fin L, f i < j ↔ i.val < r := by
  classical
  let s : Finset (Fin L) := univ.filter fun i => j ≤ f i
  by_cases hs : s.Nonempty
  · let i₀ : Fin L := s.min' hs
    have hi₀ : j ≤ f i₀ := (mem_filter.mp (min'_mem s hs)).2
    refine ⟨i₀.val, i₀.is_lt.le, ?_⟩
    intro i
    constructor
    · intro hi
      have hil : i < i₀ := by
        by_contra h
        have := hf.monotone (le_of_not_gt h)
        omega
      exact hil
    · intro hi
      by_contra h
      have his : i ∈ s := mem_filter.mpr ⟨mem_univ _, le_of_not_gt h⟩
      have := min'_le s i his
      change i₀ ≤ i at this
      exact (not_le_of_gt hi) this
  · refine ⟨L, le_rfl, ?_⟩
    intro i
    have hi : f i < j := by
      by_contra h
      exact hs ⟨i, mem_filter.mpr ⟨mem_univ _, le_of_not_gt h⟩⟩
    exact iff_of_true hi i.is_lt

/-- Put a finite vector on an arbitrary injectively labelled subset of the naturals. -/
def embedVector {L : ℕ} (e : Fin L ↪ ℕ) (v : Fin L → ℝ) (i : ℕ) : ℝ :=
  ∑ k, if e k = i then v k else 0

theorem rearrangedPartialSum_embedVector {L : ℕ} (e : Fin L ↪ ℕ)
    (v : Fin L → ℝ) (π : Equiv.Perm ℕ) (j : ℕ) :
    rearrangedPartialSum (embedVector e v) π j =
      ∑ k ∈ univ.filter (fun k : Fin L => π.symm (e k) < j), v k := by
  classical
  unfold rearrangedPartialSum embedVector
  rw [sum_comm, sum_filter]
  apply sum_congr rfl
  intro k _hk
  have heq (i : ℕ) : e k = π i ↔ π.symm (e k) = i := by
    constructor
    · intro h
      rw [h, π.symm_apply_apply]
    · intro h
      rw [← h, π.apply_symm_apply]
  simp_rw [heq]
  simp

/-- A permutation visits a finite support in one fixed finite ordering. Each global
partial sum is a prefix of that ordering, with the same cut for every vector. -/
theorem exists_perm_embedVector_prefix {L : ℕ} (e : Fin L ↪ ℕ)
    (π : Equiv.Perm ℕ) :
    ∃ σ : Equiv.Perm (Fin L), ∀ j : ℕ, ∃ r ≤ L, ∀ v : Fin L → ℝ,
      rearrangedPartialSum (embedVector e v) π j = vectorPrefix (v ∘ σ) r := by
  classical
  obtain ⟨σ, hσ⟩ := exists_strictMono_perm (π.symm ∘ e) (π.symm.injective.comp e.injective)
  refine ⟨σ, ?_⟩
  intro j
  obtain ⟨r, hr, hcut⟩ := strictMono_cut ((π.symm ∘ e) ∘ σ) hσ j
  refine ⟨r, hr, ?_⟩
  intro v
  rw [rearrangedPartialSum_embedVector, vectorPrefix, sum_filter, sum_filter]
  have h := Equiv.sum_comp σ (fun k : Fin L => if π.symm (e k) < j then v k else 0)
  rw [← h]
  apply sum_congr rfl
  intro k _hk
  simp only [Function.comp_apply] at hcut ⊢
  simp only [hcut k]

@[simp] theorem embedVector_apply {L : ℕ} (e : Fin L ↪ ℕ)
    (v : Fin L → ℝ) (k : Fin L) : embedVector e v (e k) = v k := by
  classical
  simp [embedVector, e.injective.eq_iff]

theorem embedVector_eq_zero {L : ℕ} (e : Fin L ↪ ℕ)
    (v : Fin L → ℝ) (i : ℕ) (hi : i ∉ univ.image e) : embedVector e v i = 0 := by
  classical
  apply sum_eq_zero
  intro k _hk
  have hki : e k ≠ i := fun h => hi (mem_image.mpr ⟨k, mem_univ _, h⟩)
  simp [hki]

theorem sum_embedVector {L : ℕ} (e : Fin L ↪ ℕ) (v : Fin L → ℝ) :
    ∑ i ∈ univ.image e, embedVector e v i = ∑ k, v k := by
  classical
  rw [sum_image (fun _ _ _ _ h => e.injective h)]
  simp

theorem sum_norm_embedVector {L : ℕ} (e : Fin L ↪ ℕ) (v : Fin L → ℝ) :
    ∑ i ∈ univ.image e, ‖embedVector e v i‖ = ∑ k, ‖v k‖ := by
  classical
  rw [sum_image (fun _ _ _ _ h => e.injective h)]
  simp

theorem sum_norm_embedVector_eq_one {L : ℕ} (hL : 0 < L)
    (e : Fin L ↪ ℕ) (v : Fin L → ℝ) (habs : ∀ k, |v k| = 1 / (L : ℝ)) :
    ∑ i ∈ univ.image e, ‖embedVector e v i‖ = 1 := by
  have hLne : (L : ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hL
  rw [sum_norm_embedVector]
  simp [Real.norm_eq_abs, habs, hLne]

/-- The finite counting bound is unchanged when the coordinates are put on any
finite subset of the naturals and visited by an arbitrary infinite permutation. -/
theorem card_bad_embedVector_le {m L q : ℕ} (e : Fin L ↪ ℕ)
    (v : Fin m → Fin L → ℝ)
    (hbad : ∀ σ : Equiv.Perm (Fin L),
      (univ.filter fun k : Fin m =>
        ∃ r ≤ L, 1 / (q : ℝ) < |vectorPrefix (v k ∘ σ) r|).card ≤ 4 * q ^ 4)
    (π : Equiv.Perm ℕ) :
    (univ.filter fun k : Fin m =>
      ∃ j, 1 / (q : ℝ) < ‖rearrangedPartialSum (embedVector e (v k)) π j‖).card
        ≤ 4 * q ^ 4 := by
  classical
  obtain ⟨σ, hσ⟩ := exists_perm_embedVector_prefix e π
  apply le_trans (card_le_card ?_) (hbad σ)
  intro k hk
  obtain ⟨j, hj⟩ := (mem_filter.mp hk).2
  obtain ⟨r, hr, hprefix⟩ := hσ j
  apply mem_filter.mpr
  refine ⟨mem_univ _, r, hr, ?_⟩
  simpa only [hprefix (v k), Real.norm_eq_abs] using hj

/-- The union of the exceptional values in the natural and permuted orders
has cardinality at most `8*q^4`. -/
theorem card_bad_embedVector_two_orders_le {m L q : ℕ} (e : Fin L ↪ ℕ)
    (v : Fin m → Fin L → ℝ)
    (hbad : ∀ σ : Equiv.Perm (Fin L),
      (univ.filter fun k : Fin m =>
        ∃ r ≤ L, 1 / (q : ℝ) < |vectorPrefix (v k ∘ σ) r|).card ≤ 4 * q ^ 4)
    (π : Equiv.Perm ℕ) :
    (univ.filter fun k : Fin m =>
      (∃ j, 1 / (q : ℝ) < ‖rearrangedPartialSum (embedVector e (v k)) (Equiv.refl ℕ) j‖) ∨
      (∃ j, 1 / (q : ℝ) < ‖rearrangedPartialSum (embedVector e (v k)) π j‖)).card
        ≤ 8 * q ^ 4 := by
  classical
  rw [filter_or]
  have h₁ := card_bad_embedVector_le e v hbad (Equiv.refl ℕ)
  have h₂ := card_bad_embedVector_le e v hbad π
  exact (card_union_le _ _).trans (by omega)

end TopologyByExample.RearrangementNumber

end
end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.RearrangementNumber.Construction
section _Consolidated_007

/-!
# The challenge and response maps

This file proves the reduction from concrete finite block catalogues to slaloms.
The analytic hypotheses are precisely the conclusions of the finite construction;
they do not assume an inequality between cardinal characteristics.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Construction.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Cardinal Set
open scoped Topology

namespace TopologyByExample.RearrangementNumber

/-- The concrete finite block data needed by the construction, for every `g`. -/
structure BlockCatalogue (r : ℕ → ℕ) (b : ℕ → ℝ) where
  /-- The disjoint finite support intervals for each `g` and stage `n`. -/
  interval : (ℕ → ℕ) → ℕ → Finset ℕ
  /-- The indexed block vectors for each `g`, stage `n`, and choice `k`. -/
  vector : (ℕ → ℕ) → ℕ → ℕ → ℕ → ℝ
  disjoint : ∀ g, Pairwise (fun n m ↦ Disjoint (interval g n) (interval g m))
  support : ∀ g n k, k < g n → ∀ i, i ∉ interval g n → vector g n k i = 0
  balance : ∀ g n k, k < g n → ∑ i ∈ interval g n, vector g n k i = 0
  mass : ∀ g n k, k < g n → 1 ≤ ∑ i ∈ interval g n, ‖vector g n k i‖
  bad_card : ∀ g π n, (badValues (vector g) g π b n).card ≤ r n

namespace BlockCatalogue

variable {r : ℕ → ℕ} {b : ℕ → ℝ}

/-- The selected series, before testing its convergence. -/
noncomputable def candidate (C : BlockCatalogue r b) (e g : ℕ → ℕ) (i : ℕ) : ℝ :=
  ∑' n, selectedBlock (C.vector g) e g n i

/-- The exceptional-value slalom assigned to a growth function and a permutation. -/
noncomputable def response (C : BlockCatalogue r b) (p : (ℕ → ℕ) × Equiv.Perm ℕ) :
    Slalom r := ⟨badValues (C.vector p.1) p.1 p.2 b, C.bad_card p.1 p.2⟩

/-- A property used to select the genuine challenge or a fixed fallback challenge. -/
def CandidateGood (C : BlockCatalogue r b) (e g : ℕ → ℕ) : Prop :=
  Tendsto (partialSum (C.candidate e g)) atTop (𝓝 0) ∧
    ¬ Summable (fun i ↦ |C.candidate e g i|)

/-- The fallback ensures that the challenge map is defined even for bad choices of `g`. -/
noncomputable def challengeSeries (C : BlockCatalogue r b) (e g : ℕ → ℕ) :
    ConditionalSeries := by
  classical
  exact if h : C.CandidateGood e g then
    ⟨C.candidate e g, 0, hasSum_conditional_iff.mpr h.1, h.2⟩
  else Classical.choice conditionalSeries_nonempty

/-- Eventual avoidance gives the required common zero-sum witness. -/
theorem candidate_good_of_avoids (C : BlockCatalogue r b)
    (hb : Summable b) (hbnonneg : ∀ n, 0 ≤ b n)
    (e g : ℕ → ℕ) (π : Equiv.Perm ℕ)
    (hinfinite : FrequentlyLT e g)
    (havoid : ∀ᶠ n in atTop, e n ∉ (C.response (g, π)).val n) :
    C.CandidateGood e g ∧
      Tendsto (partialSum (C.candidate e g ∘ π)) atTop (𝓝 0) := by
  obtain ⟨hid, hπ, habs⟩ := selected_blocks_give_zero_witness
    (C.vector g) (C.interval g) e g π (C.disjoint g) (C.support g)
    (C.balance g) (C.mass g) b hb hbnonneg hinfinite havoid
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · exact hid
  · simpa only [Real.norm_eq_abs, BlockCatalogue.candidate] using habs
  · exact hπ

/-- The central implication in the morphism: a rearrangement forces infinitely
many catches by its exceptional-value slalom. -/
theorem catches_of_rearranges (C : BlockCatalogue r b)
    (hb : Summable b) (hbnonneg : ∀ n, 0 ≤ b n)
    (e g : ℕ → ℕ) (π : Equiv.Perm ℕ)
    (hinfinite : FrequentlyLT e g) (hπ : Rearranges (C.challengeSeries e g) π) :
    ∃ᶠ n in atTop, e n ∈ (C.response (g, π)).val n := by
  classical
  by_contra h
  have havoid : ∀ᶠ n in atTop, e n ∉ (C.response (g, π)).val n := by
    simpa only [Filter.not_frequently] using h
  obtain ⟨hgood, hsum⟩ := C.candidate_good_of_avoids hb hbnonneg e g π hinfinite havoid
  apply hπ
  simpa only [challengeSeries, dite_eq_left hgood] using hasSum_conditional_iff.mpr hsum

/-- Images of an unbounded family and a rearranging family dominate the slalom relation. -/
theorem dominating_response_image (C : BlockCatalogue r b)
    (hr : ∀ n, 0 < r n) (hb : Summable b) (hbnonneg : ∀ n, 0 ≤ b n)
    {G : Set (ℕ → ℕ)} {P : Set (Equiv.Perm ℕ)}
    (hG : boundingRelation.Dominating G) (hP : IsRearranging P) :
    (slalomRelation r hr).Dominating (C.response '' (G ×ˢ P)) := by
  intro e
  obtain ⟨g, hg, heg⟩ := hG e
  obtain ⟨π, hπ, hbad⟩ := hP (C.challengeSeries e g)
  exact ⟨C.response (g, π), Set.mem_image_of_mem _ ⟨hg, hπ⟩,
    C.catches_of_rearranges hb hbnonneg e g π heg hbad⟩

/-- The cardinal bound before applying the classical inequality `b ≤ rr`. -/
theorem slalom_norm_le_bounding_mul_cardinal (C : BlockCatalogue r b)
    (hr : ∀ n, 0 < r n) (hb : Summable b) (hbnonneg : ∀ n, 0 ≤ b n)
    {P : Set (Equiv.Perm ℕ)} (hP : IsRearranging P) :
    (slalomRelation r hr).norm ≤ boundingNumber * #P := by
  obtain ⟨G, hG, hcard⟩ := boundingRelation.exists_dominating_of_norm
  calc
    (slalomRelation r hr).norm ≤ #(C.response '' (G ×ˢ P)) :=
      Relation.norm_le _ (C.dominating_response_image hr hb hbnonneg hG hP)
    _ ≤ #(G ×ˢ P) := Cardinal.mk_image_le
    _ = #G * #P := by
      simpa only [Cardinal.mk_prod, Cardinal.lift_id] using
        Cardinal.mk_congr (Equiv.Set.prod G P)
    _ = boundingNumber * #P := by rw [hcard]; rfl

end BlockCatalogue

end TopologyByExample.RearrangementNumber

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.RearrangementNumber.Catalogue
section _Consolidated_008

/-!
# The concrete catalogue of balanced finite blocks

The blocks are Walsh vectors supported on consecutive disjoint intervals. The
geometrically decaying error bound makes their eventual prefix bounds summable.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Catalogue.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Finset Filter
open scoped BigOperators

noncomputable section

namespace TopologyByExample.RearrangementNumber

/-- The denominators of the prescribed prefix tolerances. -/
def blockDenominator (n : ℕ) : ℕ := 2 ^ (n + 1)

theorem blockDenominator_pos (n : ℕ) : 0 < blockDenominator n := by
  unfold blockDenominator
  positivity

/-- A summable sequence of allowed prefix errors. -/
def blockTolerance (n : ℕ) : ℝ := 1 / (blockDenominator n : ℝ)

/-- The number of exceptional choices allowed at each stage. -/
def blockCapacity (n : ℕ) : ℕ := 8 * blockDenominator n ^ 4

theorem blockCapacity_pos (n : ℕ) : 0 < blockCapacity n := by
  have := blockDenominator_pos n
  unfold blockCapacity
  positivity

theorem blockTolerance_nonneg (n : ℕ) : 0 ≤ blockTolerance n := by
  unfold blockTolerance
  positivity

theorem blockTolerance_summable : Summable blockTolerance := by
  change Summable (fun n => 1 / (blockDenominator n : ℝ))
  simpa only [blockTolerance, blockDenominator, Nat.cast_pow, Nat.cast_ofNat] using
    (summable_one_div_pow_of_le (m := (2 : ℝ)) (f := fun n => n + 1)
      (by norm_num) (fun n => Nat.le_succ n))

/-- A finite balanced family together with its uniform counting estimate. -/
structure FiniteBlock (m q : ℕ) where
  /-- The length of the finite block. -/
  length : ℕ
  length_pos : 0 < length
  /-- The balanced vectors in the block. -/
  value : Fin m → Fin length → ℝ
  balance : ∀ k, ∑ i, value k i = 0
  abs_value : ∀ k i, |value k i| = 1 / (length : ℝ)
  bad_card : ∀ σ : Equiv.Perm (Fin length),
    (univ.filter fun k : Fin m => ∃ j ≤ length,
      1 / (q : ℝ) < |vectorPrefix (value k ∘ σ) j|).card ≤ 4 * q ^ 4

theorem finiteBlock_nonempty (m q : ℕ) (hq : 0 < q) : Nonempty (FiniteBlock m q) := by
  obtain ⟨L, hL, v, hv0, hvabs, hvbad⟩ := finite_counting_estimate m hq
  exact ⟨⟨L, hL, v, hv0, hvabs, hvbad⟩⟩

/-- Choose one of the finite families supplied by the counting lemma. -/
def chosenBlock (g : ℕ → ℕ) (n : ℕ) : FiniteBlock (g n) (blockDenominator n) :=
  Classical.choice (finiteBlock_nonempty (g n) (blockDenominator n) (blockDenominator_pos n))

/-- The left endpoints of consecutive blocks. -/
def blockStart (g : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => blockStart g n + (chosenBlock g n).length

theorem blockStart_monotone (g : ℕ → ℕ) : Monotone (blockStart g) := by
  apply monotone_nat_of_le_succ
  intro n
  exact Nat.le_add_right _ _

/-- The order-preserving embedding of a finite block into its assigned interval. -/
def blockEmbedding (g : ℕ → ℕ) (n : ℕ) : Fin (chosenBlock g n).length ↪ ℕ where
  toFun i := blockStart g n + i.val
  inj' := by intro i j hij; exact Fin.ext (Nat.add_left_cancel hij)

/-- The finite support assigned to block `n`. -/
def blockInterval (g : ℕ → ℕ) (n : ℕ) : Finset ℕ :=
  univ.map (blockEmbedding g n)

theorem blockInterval_pairwise_disjoint (g : ℕ → ℕ) :
    Pairwise (fun n m => Disjoint (blockInterval g n) (blockInterval g m)) := by
  intro n m hnm
  apply disjoint_left.2
  intro x hxn hxm
  obtain ⟨i, -, hi⟩ := mem_map.1 hxn
  obtain ⟨j, -, hj⟩ := mem_map.1 hxm
  have heq : blockStart g n + i.val = blockStart g m + j.val := hi.trans hj.symm
  rcases lt_or_gt_of_ne hnm with h | h
  · have hstart := blockStart_monotone g (show n + 1 ≤ m by omega)
    change blockStart g n + (chosenBlock g n).length ≤ blockStart g m at hstart
    have hi' := i.isLt
    omega
  · have hstart := blockStart_monotone g (show m + 1 ≤ n by omega)
    change blockStart g m + (chosenBlock g m).length ≤ blockStart g n at hstart
    have hj' := j.isLt
    omega

/-- Use the selected finite vector on the assigned interval, and zero for an
unavailable choice. -/
def catalogueVector (g : ℕ → ℕ) (n k : ℕ) : ℕ → ℝ :=
  if hk : k < g n then
    embedVector (blockEmbedding g n) ((chosenBlock g n).value ⟨k, hk⟩)
  else fun _ => 0

theorem catalogueVector_support (g : ℕ → ℕ) (n k : ℕ) (hk : k < g n)
    (i : ℕ) (hi : i ∉ blockInterval g n) : catalogueVector g n k i = 0 := by
  rw [catalogueVector, dite_eq_left hk]
  apply embedVector_eq_zero
  simpa only [blockInterval, map_eq_image] using hi

theorem catalogueVector_balance (g : ℕ → ℕ) (n k : ℕ) (hk : k < g n) :
    ∑ i ∈ blockInterval g n, catalogueVector g n k i = 0 := by
  simp only [catalogueVector, dite_eq_left hk, blockInterval, map_eq_image]
  rw [sum_embedVector]
  exact (chosenBlock g n).balance ⟨k, hk⟩

theorem catalogueVector_mass (g : ℕ → ℕ) (n k : ℕ) (hk : k < g n) :
    1 ≤ ∑ i ∈ blockInterval g n, ‖catalogueVector g n k i‖ := by
  simp only [catalogueVector, dite_eq_left hk, blockInterval, map_eq_image]
  exact (sum_norm_embedVector_eq_one (chosenBlock g n).length_pos
    (blockEmbedding g n) ((chosenBlock g n).value ⟨k, hk⟩)
    ((chosenBlock g n).abs_value ⟨k, hk⟩)).ge

theorem catalogueVector_bad_card (g : ℕ → ℕ) (π : Equiv.Perm ℕ) (n : ℕ) :
    (badValues (catalogueVector g) g π blockTolerance n).card ≤ blockCapacity n := by
  classical
  let s : Finset (Fin (g n)) := univ.filter fun k =>
    (∃ j, 1 / (blockDenominator n : ℝ) <
      ‖rearrangedPartialSum (embedVector (blockEmbedding g n) ((chosenBlock g n).value k))
        (Equiv.refl ℕ) j‖) ∨
    (∃ j, 1 / (blockDenominator n : ℝ) <
      ‖rearrangedPartialSum (embedVector (blockEmbedding g n) ((chosenBlock g n).value k)) π j‖)
  have hs : badValues (catalogueVector g) g π blockTolerance n = s.image Fin.val := by
    ext k
    constructor
    · intro hk
      obtain ⟨hkg, hbad⟩ := mem_filter.1 hk
      have hkn : k < g n := mem_range.1 hkg
      refine mem_image.2 ⟨⟨k, hkn⟩, mem_filter.2 ⟨mem_univ _, ?_⟩, rfl⟩
      simpa only [blockTolerance, catalogueVector, dite_eq_left hkn] using hbad
    · intro hk
      obtain ⟨i, hi, rfl⟩ := mem_image.1 hk
      apply mem_filter.2
      refine ⟨mem_range.2 i.isLt, ?_⟩
      simpa only [blockTolerance, catalogueVector, dite_eq_left i.isLt] using (mem_filter.1 hi).2
  rw [hs, card_image_of_injective _ Fin.val_injective]
  exact card_bad_embedVector_two_orders_le (blockEmbedding g n)
    (chosenBlock g n).value (chosenBlock g n).bad_card π

/-- The explicit catalogue supplying all concrete data for the rearrangement
construction. Its only choices select the finite Walsh families already proved
to exist. -/
def walshCatalogue : BlockCatalogue blockCapacity blockTolerance where
  interval := blockInterval
  vector := catalogueVector
  disjoint := blockInterval_pairwise_disjoint
  support := catalogueVector_support
  balance := catalogueVector_balance
  mass := catalogueVector_mass
  bad_card := catalogueVector_bad_card

end TopologyByExample.RearrangementNumber

end
end
end _Consolidated_008
