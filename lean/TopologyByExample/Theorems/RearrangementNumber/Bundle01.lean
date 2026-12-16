/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues, David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Preimage
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Analysis.InnerProductSpace.Orthonormal
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.PSeries
public import Mathlib.Analysis.Real.OfDigits
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Logic.Encodable.Lattice
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.Tactic
public import Mathlib.Tactic.Convert
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.InfiniteSum.Order
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.LiminfLimsup
public import Mathlib.Topology.Perfect

/-!
# `TopologyByExample.Theorems.RearrangementNumber.Bundle01`

Consolidated from 27 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.RearrangementNumber.BlockAnalysis
section _Consolidated_001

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

end _Consolidated_001

-- Source: TopologyByExample.Theorems.RearrangementNumber.Category
section _Consolidated_002

/-!
# The uniformity of the meagre ideal

The definition `nonM` below uses the usual topology on the real numbers.
In particular it does not define this cardinal by means of slaloms.

This file also proves the elementary countable-family slalom avoidance
lemma. The category comparison used in the final proof is developed in
`TopologyByExample.RearrangementNumber.CategoryBound`; the general Bartoszyński
characterization is not assumed.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Category.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.RearrangementNumber

universe u

/-- The least size of a nonmeagre subset of a topological space. -/
noncomputable def nonMeagreCardinal (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ | ∃ s : Set X, ¬ IsMeagre s ∧ Cardinal.mk s = κ}

/-- The uniformity of the meagre ideal on the real line, as in the manuscript. -/
noncomputable def nonM : Cardinal := nonMeagreCardinal ℝ

/-- The corresponding cardinal for Baire space; no identification is postulated. -/
noncomputable def nonMBaire : Cardinal := nonMeagreCardinal (ℕ → ℕ)

theorem nonMeagreCardinal_le_mk {X : Type u} [TopologicalSpace X]
    {s : Set X} (hs : ¬ IsMeagre s) : nonMeagreCardinal X ≤ Cardinal.mk s := by
  exact csInf_le (OrderBot.bddBelow _) ⟨s, hs, rfl⟩

/-- Every set smaller than the uniformity of the meagre ideal is meagre. -/
theorem isMeagre_of_mk_lt_nonMeagreCardinal {X : Type u} [TopologicalSpace X]
    {s : Set X} (hs : Cardinal.mk s < nonMeagreCardinal X) : IsMeagre s := by
  by_contra h
  exact (not_lt_of_ge (nonMeagreCardinal_le_mk h)) hs

theorem isMeagre_of_mk_lt_nonM {s : Set ℝ} (hs : Cardinal.mk s < nonM) :
    IsMeagre s := isMeagre_of_mk_lt_nonMeagreCardinal hs

/-- In a nonempty Baire space, the defining minimum has an actual witness. -/
theorem exists_nonmeagre_minimizer (X : Type u) [TopologicalSpace X]
    [BaireSpace X] [Nonempty X] :
    ∃ s : Set X, ¬ IsMeagre s ∧ Cardinal.mk s = nonMeagreCardinal X := by
  have hne : {κ : Cardinal.{u} | ∃ s : Set X, ¬ IsMeagre s ∧ Cardinal.mk s = κ}.Nonempty :=
    ⟨Cardinal.mk (univ : Set X), univ,
      not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  exact csInf_mem hne

theorem nonMeagreCardinal_le_mk_space (X : Type u) [TopologicalSpace X]
    [BaireSpace X] [Nonempty X] : nonMeagreCardinal X ≤ Cardinal.mk X := by
  have h := nonMeagreCardinal_le_mk
    (not_isMeagre_of_isOpen (X := X) isOpen_univ univ_nonempty)
  simpa using h

/-- Countable sets are meagre in a perfect T₁ space. -/
theorem isMeagre_of_countable {X : Type u} [TopologicalSpace X] [T1Space X]
    [PerfectSpace X] {s : Set X} (hs : s.Countable) : IsMeagre s := by
  have hsingle : ∀ x : X, IsMeagre ({x} : Set X) := fun x => by
    apply IsNowhereDense.isMeagre
    simpa only [IsNowhereDense, isClosed_singleton.closure_eq] using interior_singleton x
  simpa only [biUnion_of_singleton] using isMeagre_biUnion hs (fun x _ => hsingle x)

/-- The real uniformity is strictly larger than the countable cardinal. -/
theorem aleph0_lt_nonM : ℵ₀ < nonM := by
  obtain ⟨s, hs, hcard⟩ := exists_nonmeagre_minimizer ℝ
  by_contra h
  have hc : Cardinal.mk s ≤ ℵ₀ := by rw [hcard]; exact le_of_not_gt h
  exact hs (isMeagre_of_countable ((Cardinal.mk_le_aleph0_iff).mp hc))

/-- A countable collection of finite slaloms has a common eventual avoider.
No uniform width bound is needed for this elementary diagonal argument. -/
theorem exists_eventually_avoids_of_countable
    {Φ : Set (ℕ → Finset ℕ)} (hΦ : Φ.Countable) :
    ∃ x : ℕ → ℕ, ∀ φ ∈ Φ, ∀ᶠ n in atTop, x n ∉ φ n := by
  classical
  obtain ⟨f, hf⟩ := Set.countable_iff_exists_subset_range.mp hΦ
  let forbidden (n : ℕ) : Finset ℕ := (Finset.range (n + 1)).biUnion (fun i => f i n)
  let x (n : ℕ) : ℕ := (forbidden n).sup id + 1
  refine ⟨x, ?_⟩
  intro φ hφ
  obtain ⟨i, rfl⟩ := hf hφ
  filter_upwards [eventually_ge_atTop i] with n hn
  intro hmem
  have hin : x n ∈ forbidden n :=
    Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (by omega), hmem⟩
  have hle : x n ≤ (forbidden n).sup id := Finset.le_sup (f := id) hin
  change (forbidden n).sup id + 1 ≤ (forbidden n).sup id at hle
  omega

/-- Eventual disagreement with a fixed function is a meagre condition
in Baire space. -/
theorem isMeagre_eventually_ne (x : ℕ → ℕ) :
    IsMeagre {f : ℕ → ℕ | ∀ᶠ n in atTop, f n ≠ x n} := by
  classical
  let F (N : ℕ) : Set (ℕ → ℕ) := {f | ∀ n, N ≤ n → f n ≠ x n}
  have hclosed (N : ℕ) : IsClosed (F N) := by
    have heq : F N = ⋂ n, ⋂ (_ : N ≤ n), {f : ℕ → ℕ | f n ≠ x n} := by
      ext f
      simp [F]
    rw [heq]
    apply isClosed_iInter
    intro n
    apply isClosed_iInter
    intro _
    have hc : IsClosed ((fun f : ℕ → ℕ => f n) ⁻¹' ({x n}ᶜ : Set ℕ)) :=
      IsClosed.preimage (continuous_apply n) (isClosed_discrete _)
    convert hc using 1
    ext f
    simp
  have hnowhere (N : ℕ) : IsNowhereDense (F N) := by
    rw [(hclosed N).isNowhereDense_iff]
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro f hf
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp isOpen_interior f hf
    let n : ℕ := max N (I.sup id + 1)
    have hnN : N ≤ n := le_max_left _ _
    have hnI : n ∉ I := by
      intro h
      have hle := Finset.le_sup (f := id) h
      change n ≤ I.sup id at hle
      have hgt : I.sup id + 1 ≤ n := le_max_right _ _
      omega
    have hupdated : Function.update f n (x n) ∈ interior (F N) := by
      apply hsub
      intro i hi
      have hin : i ≠ n := by rintro rfl; exact hnI hi
      simpa only [Function.update_of_ne hin] using (hu i hi).2
    have hbad := interior_subset hupdated n hnN
    simp at hbad
  have heq : {f : ℕ → ℕ | ∀ᶠ n in atTop, f n ≠ x n} = ⋃ N, F N := by
    ext f
    simp only [Set.mem_ofPred_eq, eventually_atTop, Set.mem_iUnion, F]
  rw [heq]
  exact isMeagre_iUnion (fun N => (hnowhere N).isMeagre)

/-- Every nonmeagre family in Baire space agrees infinitely often with
each prescribed function somewhere in the family. -/
theorem exists_frequently_eq_of_not_isMeagre {s : Set (ℕ → ℕ)}
    (hs : ¬ IsMeagre s) (x : ℕ → ℕ) :
    ∃ f ∈ s, ∃ᶠ n in atTop, f n = x n := by
  by_contra h
  push Not at h
  apply hs
  apply (isMeagre_eventually_ne x).mono
  intro f hf
  exact h f hf

end TopologyByExample.RearrangementNumber

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.RearrangementNumber.CategoryBlocks
section _Consolidated_003

/-!
# Finite-block descriptions of meagre sets in Cantor space

This is the topological coding ingredient of the Bartoszyński–Miller
characterisation. It does not identify any cardinal invariant by definition.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/CategoryBlocks.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.RearrangementNumber

/-- Replace the first `n` coordinates by a prescribed finite word. -/
def replacePrefix (n : ℕ) (s : Fin n → Bool) (x : ℕ → Bool) : ℕ → Bool :=
  fun i => if hi : i < n then s ⟨i, hi⟩ else x i

theorem continuous_replacePrefix (n : ℕ) (s : Fin n → Bool) :
    Continuous (replacePrefix n s) := by
  apply continuous_pi
  intro i
  by_cases hi : i < n
  · simpa only [replacePrefix, dite_eq_left hi] using
      (continuous_const : Continuous (fun _ : ℕ → Bool => s ⟨i, hi⟩))
  · simpa only [replacePrefix, dite_eq_right hi] using
      (continuous_apply i : Continuous (fun x : ℕ → Bool => x i))

/-- Fixing finitely many coordinates pulls a dense set back to a dense set. -/
theorem dense_preimage_replacePrefix (n : ℕ) (s : Fin n → Bool)
    {U : Set (ℕ → Bool)} (hU : Dense U) : Dense (replacePrefix n s ⁻¹' U) := by
  classical
  apply dense_iff_inter_open.mpr
  intro O hO hOne
  obtain ⟨f, hf⟩ := hOne
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hO f hf
  let v (i : ℕ) : Set Bool := if hi : i < n then {s ⟨i, hi⟩} else u i
  let J : Finset ℕ := Finset.range n ∪ I
  have hVopen : IsOpen ((J : Set ℕ).pi v) := by
    apply isOpen_set_pi J.finite_toSet
    intro i hi
    by_cases hin : i < n
    · simp only [v, dite_eq_left hin]
      exact isOpen_discrete _
    · simp only [v, dite_eq_right hin]
      apply (hu i ?_).1
      have hi' : i ∈ Finset.range n ∪ I := hi
      simpa [Finset.mem_union, Finset.mem_range, hin] using hi'
  have hVne : ((J : Set ℕ).pi v).Nonempty := by
    refine ⟨replacePrefix n s f, ?_⟩
    intro i hi
    by_cases hin : i < n
    · simp [replacePrefix, v, hin]
    · have hiI : i ∈ I := by
        have hi' : i ∈ Finset.range n ∪ I := hi
        simpa [Finset.mem_union, Finset.mem_range, hin] using hi'
      simpa only [replacePrefix, v, dite_eq_right hin] using (hu i hiI).2
  obtain ⟨y, hyU, hyV⟩ := hU.exists_mem_open hVopen hVne
  let z : ℕ → Bool := fun i => if i < n then f i else y i
  refine ⟨z, hsub ?_, ?_⟩
  · intro i hi
    by_cases hin : i < n
    · simpa only [z, ite_eq_left hin] using (hu i hi).2
    · have hy := hyV i (Finset.mem_union_right (Finset.range n) hi)
      simpa only [z, ite_eq_right hin, v, dite_eq_right hin] using hy
  · have heq : replacePrefix n s z = y := by
      funext i
      by_cases hin : i < n
      · have hy := hyV i (Finset.mem_union_left I (Finset.mem_range.mpr hin))
        have hys : y i = s ⟨i, hin⟩ := by
          simpa only [v, dite_eq_left hin, Set.mem_singleton_iff] using hy
        simp only [replacePrefix, dite_eq_left hin, hys]
      · simp only [replacePrefix, dite_eq_right hin, z, ite_eq_right hin]
    simpa only [Set.mem_preimage, heq] using hyU

/-- A dense open subset of Cantor space contains a cylinder determined
by a finite block starting at any prescribed coordinate. -/
theorem exists_tail_block_subset_of_dense_open (n : ℕ)
    {U : Set (ℕ → Bool)} (hUopen : IsOpen U) (hUdense : Dense U) :
    ∃ m > n, ∃ a : ℕ → Bool,
      ∀ x : ℕ → Bool, (∀ i, n ≤ i → i < m → x i = a i) → x ∈ U := by
  classical
  let V : Set (ℕ → Bool) := ⋂ s : Fin n → Bool, replacePrefix n s ⁻¹' U
  have hVopen : IsOpen V := isOpen_iInter_of_finite fun s =>
    hUopen.preimage (continuous_replacePrefix n s)
  have hVdense : Dense V := dense_iInter_of_isOpen
    (fun s => hUopen.preimage (continuous_replacePrefix n s))
    (fun s => dense_preimage_replacePrefix n s hUdense)
  obtain ⟨a, ha⟩ := hVdense.nonempty
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hVopen a ha
  let m := max (n + 1) (I.sup id + 1)
  have hnm : n < m := lt_of_lt_of_le (Nat.lt_succ_self n) (le_max_left _ _)
  refine ⟨m, hnm, a, ?_⟩
  intro x hx
  let z : ℕ → Bool := fun i => if i < n then a i else x i
  have hz : z ∈ V := by
    apply hsub
    intro i hi
    by_cases hin : i < n
    · simpa only [z, ite_eq_left hin] using (hu i hi).2
    · have him : i < m := by
        have hle : i ≤ I.sup id := Finset.le_sup (f := id) hi
        exact lt_of_lt_of_le (Nat.lt_succ_of_le hle) (le_max_right _ _)
      simpa only [z, ite_eq_right hin, hx i (Nat.le_of_not_gt hin) him] using (hu i hi).2
  have heq : replacePrefix n (fun i : Fin n => x i) z = x := by
    funext i
    by_cases hin : i < n <;> simp [replacePrefix, z, hin]
  have hzx : replacePrefix n (fun i : Fin n => x i) z ∈ U :=
    Set.mem_iInter.mp hz (fun i => x i)
  rwa [heq] at hzx

/-- Every meagre set in Cantor space is contained in a set described by
eventual failure to match prescribed finite blocks. -/
theorem meagre_subset_eventually_misses_blocks {M : Set (ℕ → Bool)}
    (hM : IsMeagre M) :
    ∃ g : ℕ → ℕ, ∃ a : ℕ → ℕ → Bool,
      (∀ n, n < g n) ∧ ∀ x ∈ M, ∀ᶠ n in atTop,
        ¬ (∀ i, n ≤ i → i < g n → x i = a n i) := by
  classical
  obtain ⟨S, hS, hc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
  let F : ℕ → Set (ℕ → Bool) := Set.enumerateCountable hc ∅
  have hF (n : ℕ) : IsNowhereDense (F n) := by
    have hn : F n ∈ insert ∅ S :=
      Set.range_enumerateCountable_subset hc ∅ (Set.mem_range_self n)
    rcases Set.mem_insert_iff.mp hn with he | hs
    · rw [he]
      exact isNowhereDense_empty
    · exact hS _ hs
  let U (n : ℕ) : Set (ℕ → Bool) := ⋂ i : Fin (n + 1), (closure (F i))ᶜ
  have hUopen (n : ℕ) : IsOpen (U n) :=
    isOpen_iInter_of_finite fun _ => isClosed_closure.isOpen_compl
  have hUdense (n : ℕ) : Dense (U n) := by
    apply dense_iInter_of_isOpen (fun _ => isClosed_closure.isOpen_compl)
    intro i
    exact ((isClosed_isNowhereDense_iff_compl).mp
      ⟨isClosed_closure, (hF i).closure⟩).2
  choose g hg a ha using fun n =>
    exists_tail_block_subset_of_dense_open n (hUopen n) (hUdense n)
  refine ⟨g, a, hg, ?_⟩
  intro x hx
  obtain ⟨s, hsS, hxs⟩ := Set.mem_sUnion.mp (hcover hx)
  obtain ⟨j, hj⟩ := Set.subset_range_enumerate hc ∅ hsS
  have hxF : x ∈ F j := by simpa only [F, hj] using hxs
  filter_upwards [eventually_ge_atTop j] with n hn
  intro hmatches
  have hxU := ha n x hmatches
  have hxnot : x ∉ closure (F j) :=
    Set.mem_iInter.mp hxU ⟨j, by omega⟩
  exact hxnot (subset_closure hxF)

/-- A set of eventual failures to match blocks is itself meagre. -/
theorem isMeagre_eventually_misses_blocks (g : ℕ → ℕ) (a : ℕ → ℕ → Bool) :
    IsMeagre {x : ℕ → Bool | ∀ᶠ n in atTop,
      ¬ (∀ i, n ≤ i → i < g n → x i = a n i)} := by
  classical
  let B (n : ℕ) : Set (ℕ → Bool) :=
    {x | ∀ i, n ≤ i → i < g n → x i = a n i}
  have hBopen (n : ℕ) : IsOpen (B n) := by
    have heq : B n = (Finset.Ico n (g n) : Set ℕ).pi (fun i => {a n i}) := by
      ext x
      simp [B, Set.mem_pi, and_imp]
    rw [heq]
    exact isOpen_set_pi (Finset.finite_toSet _) (fun _ _ => isOpen_discrete _)
  let F (N : ℕ) : Set (ℕ → Bool) := {x | ∀ n, N ≤ n → x ∉ B n}
  have hFclosed (N : ℕ) : IsClosed (F N) := by
    have heq : F N = ⋂ n, ⋂ (_ : N ≤ n), (B n)ᶜ := by
      ext x
      simp [F]
    rw [heq]
    exact isClosed_iInter fun n => isClosed_iInter fun _ => (hBopen n).isClosed_compl
  have hFnowhere (N : ℕ) : IsNowhereDense (F N) := by
    rw [(hFclosed N).isNowhereDense_iff]
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro f hf
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp isOpen_interior f hf
    let n := max N (I.sup id + 1)
    let y : ℕ → Bool := fun i => if n ≤ i ∧ i < g n then a n i else f i
    have hy : y ∈ interior (F N) := by
      apply hsub
      intro i hi
      have hin : ¬ n ≤ i := by
        have hi' : i ≤ I.sup id := Finset.le_sup (f := id) hi
        have hn' : I.sup id + 1 ≤ n := le_max_right _ _
        omega
      simpa only [y, hin, false_and, ite_false] using (hu i hi).2
    have hyB : y ∈ B n := by
      intro i hi hig
      simp only [y, hi, hig, and_self, ite_true]
    exact interior_subset hy n (le_max_left _ _) hyB
  have heq : {x : ℕ → Bool | ∀ᶠ n in atTop,
      ¬ (∀ i, n ≤ i → i < g n → x i = a n i)} = ⋃ N, F N := by
    ext x
    simp only [Set.mem_ofPred_eq, eventually_atTop, Set.mem_iUnion, F, B]
  rw [heq]
  exact isMeagre_iUnion fun N => (hFnowhere N).isMeagre

/-- The finite-block coding characterisation of meagre sets in Cantor space. -/
theorem isMeagre_iff_eventually_misses_blocks {M : Set (ℕ → Bool)} :
    IsMeagre M ↔ ∃ g : ℕ → ℕ, ∃ a : ℕ → ℕ → Bool,
      (∀ n, n < g n) ∧ ∀ x ∈ M, ∀ᶠ n in atTop,
        ¬ (∀ i, n ≤ i → i < g n → x i = a n i) := by
  constructor
  · exact meagre_subset_eventually_misses_blocks
  · rintro ⟨g, a, _, h⟩
    exact IsMeagre.mono (fun x hx ↦ h x hx) (isMeagre_eventually_misses_blocks g a)

/-- Blocks fitting between consecutive points of a strictly increasing
sequence can be pasted into one element of Cantor space. -/
theorem exists_pasted_blocks (t : ℕ → ℕ) (ht : StrictMono t)
    (g : ℕ → ℕ) (a : ℕ → ℕ → Bool) :
    ∃ x : ℕ → Bool, ∀ k, g (t k) < t (k + 1) →
      ∀ i, t k ≤ i → i < g (t k) → x i = a (t k) i := by
  classical
  let P (i k : ℕ) : Prop := g (t k) < t (k + 1) ∧ t k ≤ i ∧ i < g (t k)
  have huniq {i k l : ℕ} (hk : P i k) (hl : P i l) : k = l := by
    rcases lt_trichotomy k l with hkl | hkl | hkl
    · have hle : t (k + 1) ≤ t l := ht.monotone (Nat.succ_le_of_lt hkl)
      have hki : i < t (k + 1) := hk.2.2.trans hk.1
      exact False.elim ((not_lt_of_ge (hle.trans hl.2.1)) hki)
    · exact hkl
    · have hle : t (l + 1) ≤ t k := ht.monotone (Nat.succ_le_of_lt hkl)
      have hli : i < t (l + 1) := hl.2.2.trans hl.1
      exact False.elim ((not_lt_of_ge (hle.trans hk.2.1)) hli)
  let x : ℕ → Bool := fun i =>
    if hi : ∃ k, P i k then a (t (Classical.choose hi)) i else false
  refine ⟨x, ?_⟩
  intro k hk i hki hig
  have hex : ∃ l, P i l := ⟨k, hk, hki, hig⟩
  have heq : Classical.choose hex = k := huniq (Classical.choose_spec hex) ⟨hk, hki, hig⟩
  simp only [x, dite_eq_left hex, heq]

/-- Infinitely many shared fitting blocks force the pasted point outside
the meagre set coded by the second collection of blocks. -/
theorem pasted_blocks_frequently_match
    {t : ℕ → ℕ} (ht : StrictMono t) {g h : ℕ → ℕ}
    {a b : ℕ → ℕ → Bool} {x : ℕ → Bool}
    (hxpaste : ∀ k, g (t k) < t (k + 1) →
      ∀ i, t k ≤ i → i < g (t k) → x i = a (t k) i)
    (hmatch : ∃ᶠ k in atTop, h (t k) < t (k + 1) ∧
      g (t k) = h (t k) ∧
      (∀ i, t k ≤ i → i < h (t k) → a (t k) i = b (t k) i)) :
    ∃ᶠ n in atTop, ∀ i, n ≤ i → i < h n → x i = b n i := by
  rw [frequently_atTop] at hmatch ⊢
  intro N
  obtain ⟨k, hkN, hkgap, hkend, hkbits⟩ := hmatch N
  refine ⟨t k, hkN.trans (ht.id_le k), ?_⟩
  intro i hki hig
  have hgap : g (t k) < t (k + 1) := by rwa [hkend]
  have hig' : i < g (t k) := by rwa [hkend]
  exact (hxpaste k hgap i hki hig').trans (hkbits i hki hig)

end TopologyByExample.RearrangementNumber

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.RearrangementNumber.CategoryReduction
section _Consolidated_004

/-!
# From coincidence families to a nonmeagre set

The finite-block description is combined with the explicit pasting of
separated blocks. All cardinal estimates use images of actual families.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/CategoryReduction.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.RearrangementNumber

/-- A family meeting each prescribed function infinitely often along
each infinite set of coordinates. -/
def StronglyCoincident (F : Set (ℕ → ℕ)) : Prop :=
  ∀ W : Set ℕ, W.Infinite → ∀ c : ℕ → ℕ,
    ∃ f ∈ F, ∃ᶠ n in atTop, n ∈ W ∧ f n = c n

/-- A family of increasing sequences with gaps escaping each bound. -/
def GapUnbounded (B : Set (ℕ → ℕ)) : Prop :=
  (∀ t ∈ B, StrictMono t) ∧ ∀ g : ℕ → ℕ,
    ∃ t ∈ B, ∃ᶠ k in atTop, g (t k) < t (k + 1)

/-- Finite binary words, including the empty word. -/
abbrev FiniteBinaryWord := Σ m : ℕ, Fin m → Bool

/-- The endpoint of a word placed at coordinate `n`. -/
def wordEnd (n : ℕ) (w : FiniteBinaryWord) : ℕ := n + w.1

/-- Read a word at offset `i - n`, returning `false` past its endpoint. -/
def wordValue (n : ℕ) (w : FiniteBinaryWord) (i : ℕ) : Bool :=
  if hi : i - n < w.1 then w.2 ⟨i - n, hi⟩ else false

/-- Encode a finite restriction of a binary sequence as a word. -/
def restrictWord (n m : ℕ) (a : ℕ → Bool) : FiniteBinaryWord :=
  ⟨m - n, fun i => a (n + i)⟩

theorem wordEnd_restrictWord {n m : ℕ} (hnm : n ≤ m) (a : ℕ → Bool) :
    wordEnd n (restrictWord n m a) = m := by
  simp only [wordEnd, restrictWord]
  omega

theorem wordValue_restrictWord {n m i : ℕ} (hni : n ≤ i) (him : i < m)
    (a : ℕ → Bool) : wordValue n (restrictWord n m a) i = a i := by
  have hlen : i - n < m - n := by omega
  simp only [wordValue, restrictWord, hlen, ↓reduceDIte]
  congr 1
  omega

/-- The central category reduction: pasting a gap-unbounded family and
a strong coincidence family yields a nonmeagre set of the expected size. -/
theorem exists_nonmeagre_of_gap_and_coincidence
    {B F : Set (ℕ → ℕ)} (hB : GapUnbounded B) (hF : StronglyCoincident F) :
    ∃ Y : Set (ℕ → Bool), ¬ IsMeagre Y ∧
      Cardinal.mk Y ≤ Cardinal.mk B * Cardinal.mk F := by
  classical
  obtain ⟨decode, hdecode⟩ := exists_surjective_nat FiniteBinaryWord
  let endOf (f : ℕ → ℕ) (n : ℕ) := wordEnd n (decode (f n))
  let bitsOf (f : ℕ → ℕ) (n i : ℕ) := wordValue n (decode (f n)) i
  choose paste hpaste using fun (t : B) (f : F) =>
    exists_pasted_blocks t (hB.1 t t.property) (endOf f) (bitsOf f)
  let Y : Set (ℕ → Bool) := Set.range (fun p : B × F => paste p.1 p.2)
  refine ⟨Y, ?_, ?_⟩
  · intro hY
    obtain ⟨g, a, hg, hcover⟩ := meagre_subset_eventually_misses_blocks hY
    choose c hc using fun n => hdecode (restrictWord n (g n) (a n))
    obtain ⟨t, htB, htgap⟩ := hB.2 g
    have ht : StrictMono t := hB.1 t htB
    let W : Set ℕ := t '' {k | g (t k) < t (k + 1)}
    have hWinf : W.Infinite :=
      (Nat.frequently_atTop_iff_infinite.mp htgap).image ht.injective.injOn
    obtain ⟨f, hfF, hfreq⟩ := hF W hWinf c
    let x : ℕ → Bool := paste ⟨t, htB⟩ ⟨f, hfF⟩
    have hxY : x ∈ Y := ⟨(⟨t, htB⟩, ⟨f, hfF⟩), rfl⟩
    have hmiss := hcover x hxY
    obtain ⟨n, ⟨hnW, hnc⟩, hnmiss⟩ := (hfreq.and_eventually hmiss).exists
    obtain ⟨k, hkgap, hkn⟩ := hnW
    subst n
    have hword : decode (f (t k)) = restrictWord (t k) (g (t k)) (a (t k)) := by
      rw [hnc]
      exact hc (t k)
    have hend : endOf f (t k) = g (t k) := by
      simp only [endOf, hword]
      exact wordEnd_restrictWord (hg (t k)).le _
    apply hnmiss
    intro i hki hig
    have hp := hpaste ⟨t, htB⟩ ⟨f, hfF⟩ k
      (show endOf f (t k) < t (k + 1) by rwa [hend]) i hki
      (show i < endOf f (t k) by rwa [hend])
    change x i = bitsOf f (t k) i at hp
    rw [hp]
    change wordValue (t k) (decode (f (t k))) i = a (t k) i
    rw [hword]
    exact wordValue_restrictWord hki hig _
  · have hcard : Cardinal.mk Y ≤ Cardinal.mk (B × F) := Cardinal.mk_range_le
    simpa only [Cardinal.mk_prod, Cardinal.lift_id] using hcard

theorem nonMeagreCardinal_le_product_of_gap_and_coincidence
    {B F : Set (ℕ → ℕ)} (hB : GapUnbounded B) (hF : StronglyCoincident F) :
    nonMeagreCardinal (ℕ → Bool) ≤ Cardinal.mk B * Cardinal.mk F := by
  obtain ⟨Y, hY, hcard⟩ := exists_nonmeagre_of_gap_and_coincidence hB hF
  exact (nonMeagreCardinal_le_mk hY).trans hcard

end TopologyByExample.RearrangementNumber

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.RearrangementNumber.CategoryTransfer
section _Consolidated_005

/-!
# Transferring category from binary sequences to the real line

Binary expansion is a continuous map from the space of binary sequences onto
the unit interval. Each nonempty open set of sequences has an image with
nonempty real interior. This suffices to preserve nonmeagreness of images;
injectivity and an identification of the spaces are unnecessary.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/CategoryTransfer.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Set Filter Finset Cardinal Topology

namespace TopologyByExample.RearrangementNumber

universe u

/-- A continuous map whose nonempty open images have nonempty interior pulls
meagre sets back to meagre sets. -/
theorem tendsto_residual_of_image_interior
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f)
    (himage : ∀ U : Set X, IsOpen U → U.Nonempty → (interior (f '' U)).Nonempty) :
    Tendsto f (residual X) (residual Y) := by
  apply le_countableGenerate_iff_of_countableInterFilter.mpr
  rintro V ⟨hVopen, hVdense⟩
  apply residual_of_dense_open (hVopen.preimage hf)
  apply dense_iff_inter_open.mpr
  intro U hU hUne
  obtain ⟨y, hyimage, hyV⟩ :=
    hVdense.inter_open_nonempty (interior (f '' U)) isOpen_interior (himage U hU hUne)
  obtain ⟨x, hxU, rfl⟩ := interior_subset hyimage
  exact ⟨x, hxU, hyV⟩

/-- Category-preserving maps give the corresponding inequality of uniformities. -/
theorem nonMeagreCardinal_le_of_tendsto_residual
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [BaireSpace X] [Nonempty X]
    (f : X → Y) (hf : Tendsto f (residual X) (residual Y)) :
    nonMeagreCardinal Y ≤ nonMeagreCardinal X := by
  obtain ⟨s, hs, hcard⟩ := exists_nonmeagre_minimizer X
  have himage : ¬ IsMeagre (f '' s) := by
    intro h
    have hpre : IsMeagre (f ⁻¹' (f '' s)) := hf h
    exact hs (hpre.mono (subset_preimage_image f s))
  calc
    nonMeagreCardinal Y ≤ #(f '' s) := nonMeagreCardinal_le_mk himage
    _ ≤ #s := Cardinal.mk_image_le
    _ = nonMeagreCardinal X := hcard

/-- Fixing any finite binary prefix still leaves a nondegenerate real interval
in its image under binary expansion. -/
theorem binary_ofDigits_image_interior_nonempty
    (U : Set (ℕ → Fin 2)) (hU : IsOpen U) (hUne : U.Nonempty) :
    (interior (Real.ofDigits '' U)).Nonempty := by
  classical
  obtain ⟨f, hf⟩ := hUne
  obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.mp hU f hf
  let N : ℕ := I.sup id + 1
  let c : ℝ := ∑ i ∈ range N, Real.ofDigitsTerm f i
  let d : ℝ := ((2 : ℝ) ^ N)⁻¹
  have hd : 0 < d := by dsimp [d]; positivity
  have hinterval : Ioo c (c + d) ⊆ Real.ofDigits '' U := by
    intro x hx
    let y : ℝ := (x - c) / d
    have hy : y ∈ Ico (0 : ℝ) 1 := by
      constructor
      · exact (div_nonneg (sub_nonneg.mpr hx.1.le) hd.le)
      · exact (div_lt_one hd).mpr (by linarith [hx.2])
    let tail : ℕ → Fin 2 := Real.digits y 2
    have htailValue : Real.ofDigits tail = y :=
      Real.ofDigits_digits (by norm_num) hy
    let a : ℕ → Fin 2 := fun i ↦ if i < N then f i else tail (i - N)
    have haU : a ∈ U := by
      apply hsub
      intro i hi
      have hin : i < N := by
        have hle := Finset.le_sup (f := id) hi
        change i ≤ I.sup id at hle
        dsimp [N]
        omega
      simpa only [a, ite_eq_left hin] using (hv i hi).2
    refine ⟨a, haU, ?_⟩
    have hprefix : ∑ i ∈ range N, Real.ofDigitsTerm a i = c := by
      apply sum_congr rfl
      intro i hi
      simp only [Real.ofDigitsTerm, a, ite_eq_left (mem_range.mp hi)]
    have htail : (fun i ↦ a (i + N)) = tail := by
      funext i
      simp [a]
    rw [Real.ofDigits_eq_sum_add_ofDigits a N, hprefix, htail, htailValue]
    change c + d * ((x - c) / d) = x
    field_simp
    ring
  have hin : Ioo c (c + d) ⊆ interior (Real.ofDigits '' U) :=
    interior_maximal hinterval isOpen_Ioo
  exact ⟨c + d / 2, hin ⟨by linarith, by linarith⟩⟩

/-- The literal real uniformity is at most the uniformity on binary digit space. -/
theorem nonM_le_nonMeagreCardinal_finTwo :
    nonM ≤ nonMeagreCardinal (ℕ → Fin 2) := by
  apply nonMeagreCardinal_le_of_tendsto_residual (Real.ofDigits (b := 2))
  exact tendsto_residual_of_image_interior _ Real.continuous_ofDigits
    binary_ofDigits_image_interior_nonempty

/-- The coordinatewise identification of Boolean sequences with binary digits. -/
def boolSequenceHomeomorphFinTwo : (ℕ → Bool) ≃ₜ (ℕ → Fin 2) :=
  Homeomorph.piCongrRight (fun _ ↦ Homeomorph.ofDiscrete finTwoEquiv.symm)

/-- Category on Cantor space bounds category on the actual real line. -/
theorem nonM_le_nonMeagreCardinal_bool :
    nonM ≤ nonMeagreCardinal (ℕ → Bool) := by
  apply nonM_le_nonMeagreCardinal_finTwo.trans
  apply nonMeagreCardinal_le_of_tendsto_residual boolSequenceHomeomorphFinTwo
  exact tendsto_residual_of_isOpenMap boolSequenceHomeomorphFinTwo.continuous
    boolSequenceHomeomorphFinTwo.isOpenMap

end TopologyByExample.RearrangementNumber

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.RearrangementNumber.FiniteAnalytic
section _Consolidated_006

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

end _Consolidated_006

-- Source: TopologyByExample.Theorems.RearrangementNumber.Relations
section _Consolidated_007

/-!
# Relation norms and Galois–Tukey morphisms

The definitions and inequalities in the preliminary section of the manuscript.
The direction of a morphism agrees with that section: a morphism from `A` to `B`
gives `B.norm ≤ A.norm`.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Relations.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

universe u

namespace TopologyByExample.RearrangementNumber

/-- A relation whose every challenge has a response. -/
structure Relation where
  /-- The type of challenges. -/
  Challenge : Type u
  /-- The type of responses. -/
  Response : Type u
  /-- The relation specifying when a response solves a challenge. -/
  relates : Challenge → Response → Prop
  total : ∀ x, ∃ y, relates x y

namespace Relation

/-- A family of responses solving every challenge. -/
def Dominating (A : Relation.{u}) (s : Set A.Response) : Prop :=
  ∀ x, ∃ y ∈ s, A.relates x y

/-- The least cardinality of a dominating family. -/
noncomputable def norm (A : Relation.{u}) : Cardinal.{u} :=
  sInf {κ | ∃ s : Set A.Response, A.Dominating s ∧ #s = κ}

theorem dominating_univ (A : Relation.{u}) : A.Dominating univ := by
  intro x
  obtain ⟨y, hy⟩ := A.total x
  exact ⟨y, mem_univ _, hy⟩

theorem norm_le (A : Relation.{u}) {s : Set A.Response} (hs : A.Dominating s) :
    A.norm ≤ #s :=
  csInf_le' ⟨s, hs, rfl⟩

theorem exists_dominating_of_norm (A : Relation.{u}) :
    ∃ s : Set A.Response, A.Dominating s ∧ #s = A.norm := by
  change sInf {κ | ∃ s : Set A.Response, A.Dominating s ∧ #s = κ} ∈
    {κ | ∃ s : Set A.Response, A.Dominating s ∧ #s = κ}
  apply csInf_mem
  exact ⟨#(univ : Set A.Response), univ, A.dominating_univ, rfl⟩

/-- The contravariant challenge map and covariant response map of a morphism. -/
structure Morphism (A B : Relation.{u}) where
  /-- Contravariant map on challenges. -/
  challenge : B.Challenge → A.Challenge
  /-- Covariant map on responses. -/
  response : A.Response → B.Response
  map_rel : ∀ x y, A.relates (challenge x) y → B.relates x (response y)

theorem Morphism.dominating_image {A B : Relation.{u}} (f : Morphism A B)
    {s : Set A.Response} (hs : A.Dominating s) : B.Dominating (f.response '' s) := by
  intro x
  obtain ⟨y, hys, hy⟩ := hs (f.challenge x)
  exact ⟨f.response y, mem_image_of_mem _ hys, f.map_rel x y hy⟩

/-- Morphisms reverse the ordering of norms. -/
theorem Morphism.norm_le {A B : Relation.{u}} (f : Morphism A B) : B.norm ≤ A.norm := by
  obtain ⟨s, hs, hcard⟩ := A.exists_dominating_of_norm
  calc
    B.norm ≤ #(f.response '' s) := B.norm_le (f.dominating_image hs)
    _ ≤ #s := Cardinal.mk_image_le
    _ = A.norm := hcard

/-- The second challenge in a sequential composition depends on the first response. -/
def sequential (A B : Relation.{u}) : Relation.{u} where
  Challenge := A.Challenge × (A.Response → B.Challenge)
  Response := A.Response × B.Response
  relates x y := A.relates x.1 y.1 ∧ B.relates (x.2 y.1) y.2
  total x := by
    obtain ⟨a, ha⟩ := A.total x.1
    obtain ⟨b, hb⟩ := B.total (x.2 a)
    exact ⟨(a, b), ha, hb⟩

theorem dominating_product {A B : Relation.{u}} {s : Set A.Response}
    {t : Set B.Response} (hs : A.Dominating s) (ht : B.Dominating t) :
    (A.sequential B).Dominating (s ×ˢ t) := by
  intro x
  obtain ⟨a, has, ha⟩ := hs x.1
  obtain ⟨b, hbt, hb⟩ := ht (x.2 a)
  exact ⟨(a, b), ⟨has, hbt⟩, ha, hb⟩

/-- The upper bound for sequential composition used in the manuscript. -/
theorem sequential_norm_le (A B : Relation.{u}) :
    (A.sequential B).norm ≤ A.norm * B.norm := by
  obtain ⟨s, hs, hsc⟩ := A.exists_dominating_of_norm
  obtain ⟨t, ht, htc⟩ := B.exists_dominating_of_norm
  calc
    (A.sequential B).norm ≤ #(s ×ˢ t) :=
      (A.sequential B).norm_le (dominating_product hs ht)
    _ = #s * #t := by
      simpa only [Cardinal.mk_prod, Cardinal.lift_id] using
        Cardinal.mk_congr (Equiv.Set.prod s t)
    _ = A.norm * B.norm := by rw [hsc, htc]

/-- The purely cardinal final step of the argument. -/
theorem norm_le_of_sequential_morphism {A B C : Relation.{u}}
    (f : Morphism (A.sequential B) C) (hB : ℵ₀ ≤ B.norm) (hAB : A.norm ≤ B.norm) :
    C.norm ≤ B.norm := by
  calc
    C.norm ≤ (A.sequential B).norm := f.norm_le
    _ ≤ A.norm * B.norm := sequential_norm_le A B
    _ ≤ B.norm * B.norm := mul_le_mul_left hAB _
    _ = B.norm := Cardinal.mul_eq_self hB

end Relation

end TopologyByExample.RearrangementNumber

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.RearrangementNumber.Bounding
section _Consolidated_008

/-!
# The bounding relation

The relation `boundingRelation` has `f` related to `g` when `f n < g n`
infinitely often. Its norm is the bounding number in the manuscript.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Bounding.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Cardinal Set

namespace TopologyByExample.RearrangementNumber

/-- Eventual domination of natural-valued sequences. -/
def EventuallyLE (f g : ℕ → ℕ) : Prop := ∀ᶠ n in atTop, f n ≤ g n

/-- The strict comparison holding at arbitrarily large coordinates. -/
def FrequentlyLT (f g : ℕ → ℕ) : Prop := ∃ᶠ n in atTop, f n < g n

theorem frequentlyLT_iff_not_eventuallyLE (f g : ℕ → ℕ) :
    FrequentlyLT f g ↔ ¬ EventuallyLE g f := by
  simp only [FrequentlyLT, EventuallyLE, Filter.Frequently, not_lt]

/-- The usual relation whose norm is the bounding number. -/
def boundingRelation : Relation where
  Challenge := ℕ → ℕ
  Response := ℕ → ℕ
  relates := FrequentlyLT
  total f := ⟨fun n ↦ f n + 1, Filter.Eventually.frequently (by
    filter_upwards [] with n
    exact Nat.lt_succ_self _)⟩

/-- The least cardinality of an eventually unbounded family. -/
noncomputable def boundingNumber : Cardinal := boundingRelation.norm

theorem dominating_boundingRelation_iff (s : Set (ℕ → ℕ)) :
    boundingRelation.Dominating s ↔ ¬ ∃ f, ∀ g ∈ s, EventuallyLE g f := by
  simp only [Relation.Dominating, boundingRelation, frequentlyLT_iff_not_eventuallyLE]
  push Not
  rfl

/-- Every countable family of functions is eventually bounded. -/
theorem exists_eventually_bounds_of_countable {s : Set (ℕ → ℕ)} (hs : s.Countable) :
    ∃ f, ∀ g ∈ s, EventuallyLE g f := by
  classical
  obtain ⟨e, he⟩ := Set.countable_iff_exists_subset_range.mp hs
  refine ⟨fun n ↦ (Finset.range (n + 1)).sup (fun i ↦ e i n), ?_⟩
  intro g hg
  obtain ⟨i, rfl⟩ := he hg
  filter_upwards [eventually_ge_atTop i] with n hn
  exact Finset.le_sup (f := fun i ↦ e i n) (Finset.mem_range.mpr (by omega))

/-- The bounding number is uncountable. -/
theorem aleph0_lt_boundingNumber : ℵ₀ < boundingNumber := by
  obtain ⟨s, hs, hcard⟩ := boundingRelation.exists_dominating_of_norm
  by_contra h
  have hc : #s ≤ ℵ₀ := by rw [hcard]; exact le_of_not_gt h
  exact (dominating_boundingRelation_iff s).mp hs
    (exists_eventually_bounds_of_countable (Cardinal.mk_le_aleph0_iff.mp hc))

end TopologyByExample.RearrangementNumber

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.RearrangementNumber.PermutationBounds
section _Consolidated_009

/-!
# A common sparse set ordered eventually by a small family of permutations

An eventually bounded family of permutation controls admits a common increasing
sequence whose tail is preserved in order by the inverse of each permutation.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/PermutationBounds.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Cardinal

namespace TopologyByExample.RearrangementNumber

/-- A cutoff after which all inverse images exceed the inverse images of
`0, ..., n`. -/
def permutationControl (π : Equiv.Perm ℕ) (n : ℕ) : ℕ :=
  (range ((range (n + 1)).sup π.symm + 1)).sup π + 1

theorem permutationControl_separates (π : Equiv.Perm ℕ) {n x y : ℕ}
    (hx : x ≤ n) (hy : permutationControl π n ≤ y) : π.symm x < π.symm y := by
  have hx' : π.symm x ≤ (range (n + 1)).sup π.symm :=
    le_sup (f := π.symm) (mem_range.mpr (by omega))
  by_contra h
  have hy' : π.symm y < (range (n + 1)).sup π.symm + 1 := by omega
  have hy'' := le_sup (f := π) (mem_range.mpr hy')
  rw [π.apply_symm_apply] at hy''
  unfold permutationControl at hy
  omega

/-- Insert enough space after each point to pass the next cutoff. -/
def spacedSequence (g : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => max (spacedSequence g n + 1) (g (spacedSequence g n))

theorem spacedSequence_strictMono (g : ℕ → ℕ) : StrictMono (spacedSequence g) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)

theorem id_le_spacedSequence (g : ℕ → ℕ) (n : ℕ) : n ≤ spacedSequence g n := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n hn =>
    exact (Nat.add_le_add_right hn 1).trans (le_max_left _ _)

theorem spacedSequence_eventually_ordered (g : ℕ → ℕ) (π : Equiv.Perm ℕ)
    (hπ : EventuallyLE (permutationControl π) g) :
    ∀ᶠ n in atTop, ∀ m, n < m →
      π.symm (spacedSequence g n) < π.symm (spacedSequence g m) := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 hπ
  filter_upwards [eventually_ge_atTop N] with n hn m hnm
  apply permutationControl_separates π le_rfl
  calc
    permutationControl π (spacedSequence g n) ≤ g (spacedSequence g n) :=
      hN _ (hn.trans (id_le_spacedSequence g n))
    _ ≤ spacedSequence g (n + 1) := le_max_right _ _
    _ ≤ spacedSequence g m :=
      (spacedSequence_strictMono g).monotone (by omega)

/-- A family with cardinality below the bounding number has a common eventual
bound for all of its permutation controls. -/
theorem exists_bound_permutationControls (P : Set (Equiv.Perm ℕ))
    (hP : #P < boundingNumber) :
    ∃ g, ∀ π ∈ P, EventuallyLE (permutationControl π) g := by
  classical
  have hb : ∃ g, ∀ f ∈ permutationControl '' P, EventuallyLE f g := by
    by_contra h
    have hd := (dominating_boundingRelation_iff (permutationControl '' P)).2 h
    have hle : boundingNumber ≤ #(permutationControl '' P) :=
      boundingRelation.norm_le hd
    exact (not_le_of_gt hP) (hle.trans Cardinal.mk_image_le)
  obtain ⟨g, hg⟩ := hb
  exact ⟨g, fun π hπ => hg _ (Set.mem_image_of_mem _ hπ)⟩

/-- Every family of fewer than `boundingNumber` permutations has a common
infinite set on which the inverse of each permutation is eventually increasing. -/
theorem exists_common_eventually_ordered_subsequence (P : Set (Equiv.Perm ℕ))
    (hP : #P < boundingNumber) :
    ∃ l : ℕ → ℕ, StrictMono l ∧ ∀ π ∈ P,
      ∀ᶠ n in atTop, ∀ m, n < m → π.symm (l n) < π.symm (l m) := by
  obtain ⟨g, hg⟩ := exists_bound_permutationControls P hP
  exact ⟨spacedSequence g, spacedSequence_strictMono g,
    fun π hπ => spacedSequence_eventually_ordered g π (hg π hπ)⟩

end TopologyByExample.RearrangementNumber

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.RearrangementNumber.GapBounding
section _Consolidated_010

/-!
# Unbounded families of interval gaps

An eventually unbounded family gives, without increasing its cardinality, a
family of increasing sequences whose successive gaps escape any prescribed
function. This is the bounding-number ingredient in the category reduction.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/GapBounding.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Cardinal

namespace TopologyByExample.RearrangementNumber

/-- A monotone pointwise majorant of an arbitrary function. -/
def monotoneMajorant (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  max (n + 1) ((range (n + 1)).sup f)

theorem le_monotoneMajorant (f : ℕ → ℕ) (n : ℕ) : f n ≤ monotoneMajorant f n :=
  (le_sup (f := f) (mem_range.mpr (Nat.lt_succ_self n))).trans (le_max_right _ _)

theorem monotone_monotoneMajorant (f : ℕ → ℕ) : Monotone (monotoneMajorant f) := by
  intro m n hmn
  exact max_le_max (Nat.add_le_add_right hmn 1)
    (Finset.sup_mono (range_mono (Nat.add_le_add_right hmn 1)))

/-- Locate an integer between consecutive terms of an increasing sequence starting at zero. -/
theorem exists_between_consecutive {t : ℕ → ℕ} (ht : StrictMono t) (hzero : t 0 = 0)
    (n : ℕ) : ∃ k, t k ≤ n ∧ n < t (k + 1) := by
  induction n with
  | zero => exact ⟨0, hzero.le, by simpa only [hzero] using ht (Nat.zero_lt_succ 0)⟩
  | succ n ih =>
    obtain ⟨k, hkn, hnk⟩ := ih
    by_cases h : n + 1 < t (k + 1)
    · exact ⟨k, hkn.trans (Nat.le_succ n), h⟩
    · have heq : t (k + 1) = n + 1 := by omega
      exact ⟨k + 1, heq.le, by simpa only [heq] using ht (Nat.lt_succ_self (k + 1))⟩

/-- Tame successive gaps force eventual domination of the original function. -/
theorem eventuallyLE_of_tame_gaps (f h : ℕ → ℕ)
    (htame : ∀ᶠ k in atTop,
      spacedSequence (monotoneMajorant f) (k + 1) ≤
        h (spacedSequence (monotoneMajorant f) k)) :
    EventuallyLE f (monotoneMajorant h ∘ monotoneMajorant h) := by
  let t := spacedSequence (monotoneMajorant f)
  let H := monotoneMajorant h
  have ht : StrictMono t := spacedSequence_strictMono _
  have hH : Monotone H := monotone_monotoneMajorant _
  obtain ⟨N, hN⟩ := eventually_atTop.mp htame
  filter_upwards [eventually_ge_atTop (t N)] with n hn
  obtain ⟨k, hkn, hnk⟩ := exists_between_consecutive ht rfl n
  have hNk : N ≤ k := by
    by_contra h
    have hkN : k + 1 ≤ N := by omega
    have := ht.monotone hkN
    omega
  have hstep (j : ℕ) : monotoneMajorant f (t j) ≤ t (j + 1) := le_max_right _ _
  change f n ≤ H (H n)
  calc
    f n ≤ monotoneMajorant f n := le_monotoneMajorant f n
    _ ≤ monotoneMajorant f (t (k + 1)) := monotone_monotoneMajorant f hnk.le
    _ ≤ t (k + 1 + 1) := hstep (k + 1)
    _ ≤ h (t (k + 1)) := hN (k + 1) (by omega)
    _ ≤ H (t (k + 1)) := le_monotoneMajorant _ _
    _ ≤ H (h (t k)) := hH (hN k hNk)
    _ ≤ H (H (t k)) := hH (le_monotoneMajorant _ _)
    _ ≤ H (H n) := hH (hH hkn)

/-- There is a family of increasing sequences of size at most `b` whose gaps
escape every natural-valued function infinitely often. -/
theorem exists_gap_unbounded_family :
    ∃ B : Set (ℕ → ℕ), #B ≤ boundingNumber ∧
      (∀ t ∈ B, StrictMono t) ∧
      ∀ h : ℕ → ℕ, ∃ t ∈ B, ∃ᶠ k in atTop, h (t k) < t (k + 1) := by
  obtain ⟨G, hG, hcard⟩ := boundingRelation.exists_dominating_of_norm
  let Φ : (ℕ → ℕ) → (ℕ → ℕ) := fun f ↦ spacedSequence (monotoneMajorant f)
  refine ⟨Φ '' G, ?_, ?_, ?_⟩
  · exact Cardinal.mk_image_le.trans_eq hcard
  · rintro t ⟨f, hf, rfl⟩
    exact spacedSequence_strictMono _
  · intro h
    obtain ⟨f, hf, hescape⟩ := hG (monotoneMajorant h ∘ monotoneMajorant h)
    refine ⟨Φ f, Set.mem_image_of_mem _ hf, ?_⟩
    by_contra hnot
    have htame : ∀ᶠ k in atTop, Φ f (k + 1) ≤ h (Φ f k) := by
      simpa only [Filter.not_frequently, not_lt] using hnot
    exact (frequentlyLT_iff_not_eventuallyLE _ _).mp hescape
      (eventuallyLE_of_tame_gaps f h htame)

end TopologyByExample.RearrangementNumber

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.RearrangementNumber.Selection
section _Consolidated_011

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

end _Consolidated_011

-- Source: TopologyByExample.Theorems.RearrangementNumber.Series
section _Consolidated_012

/-!
# The rearrangement number

Convergence is taken along the natural partial sums. In particular, ordinary
`Summable a` would be the wrong definition of conditional convergence over `ℝ`.
We use mathlib's `SummationFilter.conditional ℕ` explicitly.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Series.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Cardinal
open scoped Topology

namespace TopologyByExample.RearrangementNumber

/-- The sum of the first `n` terms. -/
def partialSum (a : ℕ → ℝ) (n : ℕ) : ℝ := ∑ i ∈ range n, a i

theorem hasSum_conditional_iff {a : ℕ → ℝ} {s : ℝ} :
    HasSum a s (SummationFilter.conditional ℕ) ↔
      Tendsto (partialSum a) atTop (𝓝 s) := by
  simp only [HasSum, SummationFilter.conditional_filter_eq_map_range, tendsto_map'_iff]
  rfl

/-- A real series together with its unique natural sum and conditional convergence proofs. -/
structure ConditionalSeries where
  /-- The sequence of real terms of the series. -/
  term : ℕ → ℝ
  /-- The conditional sum of the series. -/
  sum : ℝ
  converges : HasSum term sum (SummationFilter.conditional ℕ)
  not_absolute : ¬ Summable (fun n ↦ |term n|)

/-- A permutation rearranges a series when it fails to preserve its natural sum. -/
def Rearranges (a : ConditionalSeries) (π : Equiv.Perm ℕ) : Prop :=
  ¬ HasSum (a.term ∘ π) a.sum (SummationFilter.conditional ℕ)

/-- A family which rearranges every conditionally convergent real series. -/
def IsRearranging (s : Set (Equiv.Perm ℕ)) : Prop :=
  ∀ a : ConditionalSeries, ∃ π ∈ s, Rearranges a π

/-- The rearrangement number, with the cardinal-minimum definition in the manuscript. -/
noncomputable def rr : Cardinal :=
  sInf {κ | ∃ s : Set (Equiv.Perm ℕ), IsRearranging s ∧ #s = κ}

theorem rr_le_cardinal {s : Set (Equiv.Perm ℕ)} (hs : IsRearranging s) : rr ≤ #s :=
  csInf_le' ⟨s, hs, rfl⟩

/-- A common preserved series witnesses that a family is not rearranging. -/
theorem not_isRearranging_of_preserves {s : Set (Equiv.Perm ℕ)} (a : ConditionalSeries)
    (h : ∀ π ∈ s, HasSum (a.term ∘ π) a.sum (SummationFilter.conditional ℕ)) :
    ¬ IsRearranging s := by
  intro hs
  obtain ⟨π, hπ, hbad⟩ := hs a
  exact hbad (h π hπ)

/-- A witness whose natural and rearranged sums are zero has the required semantics. -/
theorem not_isRearranging_of_zero_witness {s : Set (Equiv.Perm ℕ)} {a : ℕ → ℝ}
    (ha : Tendsto (partialSum a) atTop (𝓝 0))
    (hab : ¬ Summable (fun n ↦ |a n|))
    (hπ : ∀ π ∈ s, Tendsto (partialSum (a ∘ π)) atTop (𝓝 0)) :
    ¬ IsRearranging s := by
  let series : ConditionalSeries := ⟨a, 0, hasSum_conditional_iff.mpr ha, hab⟩
  apply not_isRearranging_of_preserves series
  intro π hmem
  exact hasSum_conditional_iff.mpr (hπ π hmem)

/-- The alternating harmonic series supplies an actual challenge. -/
theorem conditionalSeries_nonempty : Nonempty ConditionalSeries := by
  have hanti : Antitone (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) := by
    intro m n hmn
    apply one_div_le_one_div_of_le
    · positivity
    · exact_mod_cast Nat.add_le_add_right hmn 1
  obtain ⟨s, hs⟩ := hanti.tendsto_alternating_series_of_tendsto_zero
    tendsto_one_div_add_atTop_nhds_zero_nat
  refine ⟨⟨(fun n ↦ (-1 : ℝ) ^ n * (1 / ((n : ℝ) + 1))), s,
    hasSum_conditional_iff.mpr hs, ?_⟩⟩
  have heq (n : ℕ) : |(-1 : ℝ) ^ n * (1 / ((n : ℝ) + 1))| =
      1 / ((n : ℝ) + 1) := by
    rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
    exact abs_of_nonneg (by positivity)
  simp only [heq]
  intro hab
  apply Real.not_summable_one_div_natCast
  apply (summable_nat_add_iff 1).mp
  simpa only [Nat.cast_add, Nat.cast_one] using hab

end TopologyByExample.RearrangementNumber

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.RearrangementNumber.Padding
section _Consolidated_013

/-!
# Inserting zero terms along an eventually increasing injection

An arbitrary reordering of finitely many initial terms is harmless. Consequently
an injective placement that is increasing beyond a finite index preserves the
natural sum of a series, and inserting zeros preserves failure of absolute
convergence.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Padding.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Topology

namespace TopologyByExample.RearrangementNumber

private theorem eq_range_card_of_downward_closed (s : Finset ℕ)
    (hs : ∀ n ∈ s, ∀ m ≤ n, m ∈ s) : s = range s.card := by
  apply eq_of_subset_of_card_le _ (by simp)
  intro n hn
  apply mem_range.mpr
  have hsub : range (n + 1) ⊆ s := by
    intro m hm
    exact hs n hn m (Nat.le_of_lt_succ (mem_range.mp hm))
  have hcard := card_le_card hsub
  simpa using hcard

/-- The finite set of original indices visited before position `j`. -/
noncomputable def paddingPreimage (t : ℕ → ℕ) (ht : Function.Injective t) (j : ℕ) :
    Finset ℕ := (range j).preimage t ht.injOn

@[simp] theorem mem_paddingPreimage (t : ℕ → ℕ) (ht : Function.Injective t) (j n : ℕ) :
    n ∈ paddingPreimage t ht j ↔ t n < j := by
  simp [paddingPreimage]

theorem eventually_range_subset_paddingPreimage
    (t : ℕ → ℕ) (ht : Function.Injective t) (N : ℕ) :
    ∀ᶠ j in atTop, range N ⊆ paddingPreimage t ht j := by
  apply (eventually_all_finset (range N)).mpr
  intro n _
  simpa using (eventually_gt_atTop (t n))

theorem tendsto_card_paddingPreimage (t : ℕ → ℕ) (ht : Function.Injective t) :
    Tendsto (fun j ↦ (paddingPreimage t ht j).card) atTop atTop := by
  apply tendsto_atTop.2
  intro N
  filter_upwards [eventually_range_subset_paddingPreimage t ht N] with j hj
  simpa using card_le_card hj

/-- Beyond the finitely many exceptional positions, the original indices already
visited form an initial segment. -/
theorem eventually_paddingPreimage_eq_range
    (t : ℕ → ℕ) (ht : Function.Injective t) (N : ℕ)
    (hmono : ∀ n ≥ N, ∀ m, n < m → t n < t m) :
    ∀ᶠ j in atTop,
      paddingPreimage t ht j = range (paddingPreimage t ht j).card := by
  filter_upwards [eventually_range_subset_paddingPreimage t ht N] with j hj
  apply eq_range_card_of_downward_closed
  intro n hn m hmn
  by_cases hm : m < N
  · exact hj (mem_range.mpr hm)
  · rcases hmn.eq_or_lt with rfl | hmn
    · exact hn
    · apply (mem_paddingPreimage t ht j m).mpr
      exact lt_trans (hmono m (Nat.le_of_not_lt hm) n hmn)
        ((mem_paddingPreimage t ht j n).mp hn)

theorem partialSum_extend_eq_preimage
    (b : ℕ → ℝ) (t : ℕ → ℕ) (ht : Function.Injective t) (j : ℕ) :
    partialSum (Function.extend t b 0) j = ∑ n ∈ paddingPreimage t ht j, b n := by
  simpa only [partialSum, paddingPreimage, ht.extend_apply] using
    (sum_preimage t (range j) ht.injOn (Function.extend t b 0)
      (fun x _ hx ↦ by
        have hx' : ¬ ∃ n, t n = x := hx
        simp [hx'])).symm

/-- Inserting zeros along an eventually increasing injection preserves the natural sum. -/
theorem tendsto_partialSum_extend
    (b : ℕ → ℝ) (t : ℕ → ℕ) (ht : Function.Injective t) (N : ℕ)
    (hmono : ∀ n ≥ N, ∀ m, n < m → t n < t m)
    (s : ℝ) (hb : Tendsto (partialSum b) atTop (𝓝 s)) :
    Tendsto (partialSum (Function.extend t b 0)) atTop (𝓝 s) := by
  have hbase := hb.comp (tendsto_card_paddingPreimage t ht)
  apply hbase.congr'
  filter_upwards [eventually_paddingPreimage_eq_range t ht N hmono] with j hj
  rw [partialSum_extend_eq_preimage b t ht j, hj]
  rfl

/-- Inserting zeros along an injection preserves failure of absolute convergence. -/
theorem not_summable_abs_extend
    (b : ℕ → ℝ) (t : ℕ → ℕ) (ht : Function.Injective t)
    (hb : ¬ Summable (fun n ↦ |b n|)) :
    ¬ Summable (fun n ↦ |Function.extend t b 0 n|) := by
  intro ha
  apply hb
  simpa only [Function.comp_def, ht.extend_apply] using ha.comp_injective ht

end TopologyByExample.RearrangementNumber

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.RearrangementNumber.LowerBound
section _Consolidated_014

/-!
# The classical lower bound by the bounding number

Every family of fewer than `boundingNumber` permutations preserves a common
conditionally convergent real series. Thus every rearranging family has size at
least the bounding number. This statement does not presume that a rearranging
family has already been constructed.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/LowerBound.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Cardinal Topology

namespace TopologyByExample.RearrangementNumber

/-- Permuting a zero-padded series changes its placement to the inverse-permuted
placement. -/
theorem extend_comp_perm (b : ℕ → ℝ) (l : ℕ → ℕ) (hl : Function.Injective l)
    (π : Equiv.Perm ℕ) :
    Function.extend l b 0 ∘ π = Function.extend (π.symm ∘ l) b 0 := by
  funext i
  by_cases hi : ∃ k, l k = π i
  · obtain ⟨k, hk⟩ := hi
    have hk' : (π.symm ∘ l) k = i := by simp [hk]
    rw [Function.comp_apply, ← hk, hl.extend_apply, ← hk', (π.symm.injective.comp hl).extend_apply]
  · have hi' : ¬ ∃ k, (π.symm ∘ l) k = i :=
      fun ⟨k, hk⟩ ↦ hi ⟨k, by simpa using congrArg π hk⟩
    rw [Function.comp_apply, Function.extend_apply' _ _ _ hi, Function.extend_apply' _ _ _ hi']
    rfl

/-- A small family of permutations cannot rearrange every conditionally
convergent real series. -/
theorem not_isRearranging_of_cardinal_lt_boundingNumber
    (P : Set (Equiv.Perm ℕ)) (hP : #P < boundingNumber) : ¬ IsRearranging P := by
  classical
  obtain ⟨l, hl, horder⟩ := exists_common_eventually_ordered_subsequence P hP
  let b : ConditionalSeries := Classical.choice conditionalSeries_nonempty
  have hb : Tendsto (partialSum b.term) atTop (𝓝 b.sum) :=
    hasSum_conditional_iff.mp b.converges
  let a : ConditionalSeries := {
    term := Function.extend l b.term 0
    sum := b.sum
    converges := hasSum_conditional_iff.mpr
      (tendsto_partialSum_extend b.term l hl.injective 0
        (fun _ _ _ hnm ↦ hl hnm) b.sum hb)
    not_absolute := not_summable_abs_extend b.term l hl.injective b.not_absolute }
  apply not_isRearranging_of_preserves a
  intro π hπ
  obtain ⟨N, hN⟩ := eventually_atTop.1 (horder π hπ)
  apply hasSum_conditional_iff.mpr
  change Tendsto (partialSum (Function.extend l b.term 0 ∘ π)) atTop (𝓝 b.sum)
  rw [extend_comp_perm b.term l hl.injective π]
  exact tendsto_partialSum_extend b.term (π.symm ∘ l)
    (π.symm.injective.comp hl.injective) N hN b.sum hb

/-- Every rearranging family has cardinality at least the bounding number. -/
theorem boundingNumber_le_cardinal_of_isRearranging
    {P : Set (Equiv.Perm ℕ)} (hP : IsRearranging P) : boundingNumber ≤ #P := by
  by_contra h
  exact not_isRearranging_of_cardinal_lt_boundingNumber P (lt_of_not_ge h) hP

/-- In particular, every rearranging family is infinite. -/
theorem aleph0_le_cardinal_of_isRearranging
    {P : Set (Equiv.Perm ℕ)} (hP : IsRearranging P) : ℵ₀ ≤ #P :=
  aleph0_lt_boundingNumber.le.trans (boundingNumber_le_cardinal_of_isRearranging hP)

end TopologyByExample.RearrangementNumber

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.RearrangementNumber.Riemann
section _Consolidated_015

/-!
# Riemann

Ported from `vo-rodrigues/rr-equals-nonmeager-paper` (`lean/NonMRR/Riemann.lean`).
-/

@[expose] public section

open Filter Finset Set Topology
open scoped BigOperators

namespace TopologyByExample.RearrangementNumber

/-- A real family with bounded sums on all finite subsets is absolutely summable. -/
theorem summable_abs_of_bounded_finite_sums (a : ℕ → ℝ) (c : ℝ)
    (h : ∀ s : Finset ℕ, |∑ i ∈ s, a i| ≤ c) : Summable (fun i => |a i|) := by
  classical
  have hpos (b : ℕ → ℝ) (hb : ∀ s : Finset ℕ, |∑ i ∈ s, b i| ≤ c) :
      Summable (fun i => max (b i) 0) := by
    apply summable_of_sum_le (fun _ => le_max_right _ _) (c := c)
    intro s
    have heq : ∑ i ∈ s, max (b i) 0 = ∑ i ∈ s.filter (fun i => 0 ≤ b i), b i := by
      rw [sum_filter]
      apply sum_congr rfl
      intro i _hi
      split_ifs with hi
      · exact max_eq_left hi
      · exact max_eq_right (le_of_not_ge hi)
    change (∑ i ∈ s, max (b i) 0) ≤ c
    rw [heq]
    exact (le_abs_self _).trans (hb _)
  have hp := hpos a h
  have hn := hpos (fun i => -a i) (fun s => by simpa using h s)
  convert hp.add hn using 1
  ext i
  by_cases hi : 0 ≤ a i
  · simp [abs_of_nonneg hi, max_eq_left hi, max_eq_right (neg_nonpos.mpr hi)]
  · have hi' : a i ≤ 0 := le_of_not_ge hi
    simp [abs_of_nonpos hi', max_eq_right hi', max_eq_left (neg_nonneg.mpr hi')]

/-- Nonabsolute summability forces arbitrarily large finite sums. -/
theorem exists_large_finite_sum (a : ℕ → ℝ) (ha : ¬ Summable (fun i => |a i|)) (c : ℝ) :
    ∃ s : Finset ℕ, c < |∑ i ∈ s, a i| := by
  by_contra h
  push Not at h
  exact ha (summable_abs_of_bounded_finite_sums a c h)

/-- The same unboundedness holds after excluding any prescribed finite set. -/
theorem exists_large_finite_sum_disjoint (a : ℕ → ℝ)
    (ha : ¬ Summable (fun i => |a i|)) (F : Finset ℕ) (c : ℝ) :
    ∃ s : Finset ℕ, Disjoint s F ∧ c < |∑ i ∈ s, a i| := by
  obtain ⟨s, hs⟩ := exists_large_finite_sum a ha (c + ∑ i ∈ F, |a i|)
  refine ⟨s \ F, sdiff_disjoint, ?_⟩
  have htriangle : |∑ i ∈ s, a i| ≤ |∑ i ∈ s \ F, a i| + ∑ i ∈ F, |a i| := by
    have heq := sum_sdiff (show s ∩ F ⊆ s from inter_subset_left) (f := a)
    have heq' : (∑ i ∈ s \ F, a i) + ∑ i ∈ s ∩ F, a i = ∑ i ∈ s, a i := by
      simpa using heq
    rw [← heq']
    apply (abs_add_le _ _).trans
    apply add_le_add le_rfl
    exact (abs_sum_le_sum_abs _ _).trans
      (sum_le_sum_of_subset_of_nonneg inter_subset_right (fun _ _ _ => abs_nonneg _))
  linarith

/-- Extend any finite initial segment of an injection to a permutation having
an arbitrarily large partial sum. -/
theorem exists_perm_large_partialSum (a : ℕ → ℝ)
    (ha : ¬ Summable (fun i => |a i|)) (f : ℕ → ℕ) (hf : Function.Injective f)
    (N : ℕ) (c : ℝ) :
    ∃ π : Equiv.Perm ℕ, (∀ i < N, π i = f i) ∧
      ∃ M, c < |partialSum (a ∘ π) M| := by
  classical
  obtain ⟨s, hs, hlarge⟩ := exists_large_finite_sum_disjoint a ha
    ((range N).image f) (c + |∑ i ∈ range N, a (f i)|)
  let e : Fin s.card ≃ s := (s.orderIsoOfFin rfl).toEquiv
  let b : Fin (N + s.card) → ℕ :=
    Fin.addCases (fun i : Fin N => f i.val) (fun i : Fin s.card => (e i).val)
  have hb : Function.Injective b := by
    intro i j
    refine Fin.addCases (fun i => ?_) (fun i => ?_) i <;>
      refine Fin.addCases (fun j => ?_) (fun j => ?_) j <;>
      intro h <;> simp only [b, Fin.addCases_left, Fin.addCases_right] at h
    · congr 1
      exact Fin.ext (hf h)
    · exfalso
      exact (disjoint_left.mp hs) (e j).property
        (mem_image.mpr ⟨i.val, mem_range.mpr i.is_lt, h⟩)
    · exfalso
      exact (disjoint_left.mp hs) (e i).property
        (mem_image.mpr ⟨j.val, mem_range.mpr j.is_lt, h.symm⟩)
    · congr 1
      exact e.injective (Subtype.ext h)
  obtain ⟨π, hπ⟩ := Equiv.Perm.exists_extending_pair
    (fun i : Fin (N + s.card) => i.val) b Fin.val_injective hb
  refine ⟨π, ?_, N + s.card, ?_⟩
  · intro i hi
    simpa only [b, Fin.addCases_left, Fin.val_castAdd] using hπ (Fin.castAdd s.card ⟨i, hi⟩)
  · have heq : partialSum (a ∘ π) (N + s.card) =
        (∑ i ∈ range N, a (f i)) + ∑ i ∈ s, a i := by
      rw [partialSum, ← Fin.sum_univ_eq_sum_range]
      simp only [Function.comp_apply, hπ]
      rw [Fin.sum_univ_add]
      simp only [b, Fin.addCases_left, Fin.addCases_right]
      rw [Fin.sum_univ_eq_sum_range (fun i => a (f i)) N]
      congr 1
      exact (Equiv.sum_comp e (fun i : s => a i)).trans (sum_attach s a)
    rw [heq]
    have htri := abs_add_le (-(∑ i ∈ range N, a (f i)))
      ((∑ i ∈ range N, a (f i)) + ∑ i ∈ s, a i)
    simp only [neg_add_cancel_left, abs_neg] at htri
    linarith

/-- The Baire-space subspace of injective maps `ℕ → ℕ`. -/
abbrev InjectionSpace := {f : ℕ → ℕ // Function.Injective f}

theorem isClosed_injections : IsClosed {f : ℕ → ℕ | Function.Injective f} := by
  have heq : {f : ℕ → ℕ | Function.Injective f} =
      ⋂ i : ℕ, ⋂ j : ℕ, ⋂ (_ : i ≠ j), {f : ℕ → ℕ | f i ≠ f j} := by
    ext f
    simp only [mem_ofPred_eq, mem_iInter]
    constructor
    · exact fun hf i j hij => fun h => hij (hf h)
    · intro h i j hij
      by_contra hne
      exact h i j hne hij
  rw [heq]
  apply isClosed_iInter
  intro i
  apply isClosed_iInter
  intro j
  apply isClosed_iInter
  intro _
  have hdisc : IsClosed ({p : ℕ × ℕ | p.1 ≠ p.2} : Set (ℕ × ℕ)) := isClosed_discrete _
  exact hdisc.preimage
    (show Continuous (fun f : ℕ → ℕ => (f i, f j)) from
      (continuous_apply i).prodMk (continuous_apply j))

instance : TopologicalSpace.IsCompletelyMetrizableSpace InjectionSpace :=
  isClosed_injections.isCompletelyMetrizableSpace

instance : Nonempty InjectionSpace := ⟨⟨id, Function.injective_id⟩⟩

/-- A useful density criterion for the closed space of injections. -/
theorem dense_injections_of_extension (P : Set InjectionSpace)
    (h : ∀ f : InjectionSpace, ∀ N : ℕ,
      ∃ g ∈ P, ∀ i < N, g.val i = f.val i) : Dense P := by
  apply dense_iff_inter_open.mpr
  intro O hO hOne
  obtain ⟨f, hf⟩ := hOne
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU f.val hf
  obtain ⟨g, hg, hgf⟩ := h f (I.sup id + 1)
  refine ⟨g, hsub ?_, hg⟩
  intro i hi
  rw [hgf i (Nat.lt_succ_of_le (le_sup (f := id) hi))]
  exact (hu i hi).2

end TopologyByExample.RearrangementNumber

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.RearrangementNumber.RiemannBaire
section _Consolidated_016

/-!
# A rearrangement with unbounded partial sums

The finite extension lemma supplies dense open conditions in the complete
space of injections. Simultaneously requiring each integer in the range
turns the resulting injection into a permutation.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/RiemannBaire.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Set Topology

namespace TopologyByExample.RearrangementNumber

theorem continuous_partialSum_on_injections (a : ℕ → ℝ) (M : ℕ) :
    Continuous (fun f : InjectionSpace => partialSum (a ∘ f.val) M) := by
  apply continuous_finsetSum
  intro i _hi
  exact (continuous_of_discreteTopology : Continuous a).comp
    ((continuous_apply i).comp continuous_subtypeVal)

/-- Every real sequence which is not absolutely summable has a permutation
with unbounded absolute partial sums. -/
theorem exists_perm_unbounded_partialSum (a : ℕ → ℝ)
    (ha : ¬ Summable (fun i => |a i|)) :
    ∃ π : Equiv.Perm ℕ, ∀ k : ℕ,
      ∃ M, (k : ℝ) < |partialSum (a ∘ π) M| := by
  classical
  let U (k : ℕ) : Set InjectionSpace :=
    {f | (∃ M, (k : ℝ) < |partialSum (a ∘ f.val) M|) ∧ k ∈ Set.range f.val}
  have hUopen (k : ℕ) : IsOpen (U k) := by
    have hpartial : IsOpen {f : InjectionSpace |
        ∃ M, (k : ℝ) < |partialSum (a ∘ f.val) M|} := by
      simp only [Set.ofPred_exists]
      exact isOpen_iUnion fun M => isOpen_lt continuous_const
        (continuous_partialSum_on_injections a M).abs
    have hrange : IsOpen {f : InjectionSpace | k ∈ Set.range f.val} := by
      change IsOpen {f : InjectionSpace | ∃ j, f.val j = k}
      simp only [Set.ofPred_exists]
      apply isOpen_iUnion
      intro j
      have hpre : IsOpen ((fun f : InjectionSpace => f.val j) ⁻¹' ({k} : Set ℕ)) :=
        (isOpen_discrete _).preimage ((continuous_apply j).comp continuous_subtypeVal)
      convert hpre using 1
      ext f
      simp
    exact hpartial.inter hrange
  have hUdense (k : ℕ) : Dense (U k) := by
    apply dense_injections_of_extension
    intro f N
    obtain ⟨π, hπextend, hπlarge⟩ :=
      exists_perm_large_partialSum a ha f.val f.property N k
    exact ⟨⟨π, π.injective⟩, ⟨hπlarge, π.surjective k⟩, hπextend⟩
  obtain ⟨f, hf⟩ := (dense_iInter_of_isOpen hUopen hUdense).nonempty
  have hsurj : Function.Surjective f.val := fun k => (Set.mem_iInter.mp hf k).2
  let π : Equiv.Perm ℕ := Equiv.ofBijective f.val ⟨f.property, hsurj⟩
  refine ⟨π, ?_⟩
  intro k
  exact (Set.mem_iInter.mp hf k).1

/-- Every conditionally convergent series is rearranged by some permutation. -/
theorem exists_rearranges (a : ConditionalSeries) :
    ∃ π : Equiv.Perm ℕ, Rearranges a π := by
  obtain ⟨π, hπ⟩ := exists_perm_unbounded_partialSum a.term a.not_absolute
  refine ⟨π, ?_⟩
  intro hpreserves
  have hbounded := (hasSum_conditional_iff.mp hpreserves).norm.bddAbove_range
  obtain ⟨C, hC⟩ := hbounded
  obtain ⟨k, hk⟩ := exists_nat_gt C
  obtain ⟨M, hM⟩ := hπ k
  have hCM : |partialSum (a.term ∘ π) M| ≤ C := by
    simpa only [Real.norm_eq_abs] using hC (Set.mem_range_self M)
  exact (not_lt_of_ge hCM) (hk.trans hM)

theorem forall_exists_rearranges :
    ∀ a : ConditionalSeries, ∃ π : Equiv.Perm ℕ, Rearranges a π :=
  exists_rearranges

/-- All permutations form a rearranging family. -/
theorem isRearranging_univ : IsRearranging (Set.univ : Set (Equiv.Perm ℕ)) := by
  intro a
  obtain ⟨π, hπ⟩ := exists_rearranges a
  exact ⟨π, Set.mem_univ π, hπ⟩

theorem exists_rearranging_family :
    ∃ P : Set (Equiv.Perm ℕ), IsRearranging P :=
  ⟨Set.univ, isRearranging_univ⟩

end TopologyByExample.RearrangementNumber

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.RearrangementNumber.Slaloms
section _Consolidated_017

/-!
# Bounded slaloms as a relation

This defines the actual finite-set-valued slaloms of the manuscript.
Their relation norm is not identified with `nonM` by definition.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Slaloms.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Cardinal

namespace TopologyByExample.RearrangementNumber

/-- A slalom with the pointwise width bound `r`. -/
def Slalom (r : ℕ → ℕ) := {φ : ℕ → Finset ℕ // ∀ n, (φ n).card ≤ r n}

/-- The slalom relation: the response catches the challenge infinitely often. -/
def slalomRelation (r : ℕ → ℕ) (hr : ∀ n, 0 < r n) : Relation where
  Challenge := ℕ → ℕ
  Response := Slalom r
  relates e φ := ∃ᶠ n in atTop, e n ∈ φ.val n
  total e := by
    refine ⟨⟨fun n ↦ {e n}, ?_⟩, ?_⟩
    · intro n
      rw [Finset.card_singleton]
      exact hr n
    · exact Filter.Eventually.frequently
        (Filter.Eventually.of_forall (fun n ↦ Finset.mem_singleton_self (e n)))

/-- A slalom family is dominating exactly when it has no common eventual avoider. -/
theorem dominating_slalomRelation_iff (r : ℕ → ℕ) (hr : ∀ n, 0 < r n)
    (s : Set (Slalom r)) :
    (slalomRelation r hr).Dominating s ↔
      ¬ ∃ e : ℕ → ℕ, ∀ φ ∈ s, ∀ᶠ n in atTop, e n ∉ φ.val n := by
  simp only [Relation.Dominating, slalomRelation, Filter.Frequently]
  push Not
  rfl

end TopologyByExample.RearrangementNumber

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.RearrangementNumber.Construction
section _Consolidated_018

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

end _Consolidated_018

-- Source: TopologyByExample.Theorems.RearrangementNumber.SlalomCoding
section _Consolidated_019

/-!
# Coding a slalom cover into strong infinite coincidence

Finite graphs are coded by natural numbers. Candidate `j` at coordinate `n` is
read at stage `Nat.pair n j`; at each stage the decoder chooses a fresh argument.
A sufficiently large graph coded by a caught value therefore yields a fresh
correct coincidence, even on any prescribed infinite subset of the naturals.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/SlalomCoding.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Finset Filter Cardinal

noncomputable section

namespace TopologyByExample.RearrangementNumber

private def graphDecode (a : ℕ) : Finset (ℕ × ℕ) :=
  (Encodable.decode (α := Finset (ℕ × ℕ)) a).getD ∅

private theorem graphDecode_encode (s : Finset (ℕ × ℕ)) :
    graphDecode (Encodable.encode s) = s := by
  simp [graphDecode]

private def freshPair (s : Finset (ℕ × ℕ)) (u : Finset ℕ) : ℕ × ℕ := by
  classical
  exact if h : ∃ p ∈ s, p.1 ∉ u then h.choose else (u.sup id + 1, 0)

private theorem freshPair_fresh (s : Finset (ℕ × ℕ)) (u : Finset ℕ) :
    (freshPair s u).1 ∉ u := by
  classical
  unfold freshPair
  split_ifs with h
  · exact h.choose_spec.2
  · intro hu
    have hh := le_sup (f := id) hu
    simp only [id_eq] at hh
    omega

private theorem freshPair_mem (s : Finset (ℕ × ℕ)) (u : Finset ℕ)
    (hcard : u.card < (s.image Prod.fst).card) : freshPair s u ∈ s := by
  classical
  have hex : ∃ p ∈ s, p.1 ∉ u := by
    by_contra h
    push Not at h
    have hsub : s.image Prod.fst ⊆ u := by
      intro x hx
      obtain ⟨p, hp, rfl⟩ := mem_image.1 hx
      exact h p hp
    exact (not_le_of_gt hcard) (card_le_card hsub)
  simp only [freshPair, dite_eq_left hex]
  exact hex.choose_spec.1

private def graphHistory (a : ℕ → ℕ) : ℕ → Finset (ℕ × ℕ)
  | 0 => ∅
  | n + 1 => insert (freshPair (graphDecode (a n)) ((graphHistory a n).image Prod.fst))
    (graphHistory a n)

private def graphChoice (a : ℕ → ℕ) (n : ℕ) : ℕ × ℕ :=
  freshPair (graphDecode (a n)) ((graphHistory a n).image Prod.fst)

private theorem graphHistory_card (a : ℕ → ℕ) (n : ℕ) : (graphHistory a n).card ≤ n := by
  induction n with
  | zero => simp [graphHistory]
  | succ n hn => exact (card_insert_le _ _).trans (Nat.add_le_add_right hn 1)

private theorem graphHistory_mono (a : ℕ → ℕ) : Monotone (graphHistory a) := by
  apply monotone_nat_of_le_succ
  intro n
  exact subset_insert _ _

private theorem graphChoice_mem_history (a : ℕ → ℕ) (n : ℕ) :
    graphChoice a n ∈ graphHistory a (n + 1) := mem_insert_self _ _

private theorem graphChoice_fresh (a : ℕ → ℕ) (n : ℕ) :
    (graphChoice a n).1 ∉ (graphHistory a n).image Prod.fst :=
  freshPair_fresh _ _

private theorem graphChoice_injective (a : ℕ → ℕ) :
    Function.Injective (fun n => (graphChoice a n).1) := by
  intro n m hnm
  dsimp only at hnm
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have hm := graphChoice_fresh a m
    apply hm
    rw [← hnm]
    exact mem_image_of_mem _ ((graphHistory_mono a (by omega)) (graphChoice_mem_history a n))
  · have hn := graphChoice_fresh a n
    apply hn
    rw [hnm]
    exact mem_image_of_mem _ ((graphHistory_mono a (by omega)) (graphChoice_mem_history a m))

private def graphResponse (a : ℕ → ℕ) : ℕ → ℕ :=
  Function.extend (fun n => (graphChoice a n).1) (fun n => (graphChoice a n).2) 0

private theorem graphResponse_choice (a : ℕ → ℕ) (n : ℕ) :
    graphResponse a (graphChoice a n).1 = (graphChoice a n).2 := by
  exact (graphChoice_injective a).extend_apply _ _ n

private def candidateAt (s : Finset ℕ) (j : ℕ) : ℕ :=
  if hj : j < s.card then ((s.orderIsoOfFin rfl) ⟨j, hj⟩).val else 0

private theorem candidateAt_covers (s : Finset ℕ) {a : ℕ} (ha : a ∈ s) :
    ∃ j < s.card, candidateAt s j = a := by
  let e := s.orderIsoOfFin rfl
  let i := e.symm ⟨a, ha⟩
  refine ⟨i.val, i.isLt, ?_⟩
  simp only [candidateAt, dite_eq_left i.isLt]
  exact congrArg Subtype.val (e.apply_symm_apply ⟨a, ha⟩)

private def slalomStages (φ : ℕ → Finset ℕ) (x : ℕ) : ℕ :=
  candidateAt (φ (Nat.unpair x).1) (Nat.unpair x).2

private theorem slalomStages_pair (φ : ℕ → Finset ℕ) (n j : ℕ) :
    slalomStages φ (Nat.pair n j) = candidateAt (φ n) j := by
  simp [slalomStages]

/-- The coincidence response associated with a finite-set-valued slalom. -/
private def slalomCoincidenceResponse (φ : ℕ → Finset ℕ) : ℕ → ℕ :=
  graphResponse (slalomStages φ)

private def graphSize (r : ℕ → ℕ) (n : ℕ) : ℕ :=
  (range (r n)).sup (Nat.pair n) + 1

private theorem pair_lt_graphSize (r : ℕ → ℕ) {n j : ℕ} (hj : j < r n) :
    Nat.pair n j < graphSize r n := by
  have h := le_sup (f := Nat.pair n) (mem_range.2 hj)
  exact Nat.lt_succ_of_le h

private def finiteGraph (w : ℕ ↪ ℕ) (c : ℕ → ℕ) (N : ℕ) : Finset (ℕ × ℕ) :=
  (range N).image (fun i => (w i, c (w i)))

private theorem finiteGraph_domain_card (w : ℕ ↪ ℕ) (c : ℕ → ℕ) (N : ℕ) :
    ((finiteGraph w c N).image Prod.fst).card = N := by
  simp only [finiteGraph, image_image, Function.comp_def]
  rw [card_image_of_injective _ w.injective, card_range]

private theorem graphChoice_of_correct_code (a : ℕ → ℕ) (w : ℕ ↪ ℕ)
    (c : ℕ → ℕ) {x N : ℕ} (hx : x < N)
    (hcode : a x = Encodable.encode (finiteGraph w c N)) :
    ∃ i < N, graphChoice a x = (w i, c (w i)) := by
  have hdecode : graphDecode (a x) = finiteGraph w c N := by
    rw [hcode, graphDecode_encode]
  have hcard : ((graphHistory a x).image Prod.fst).card <
      ((graphDecode (a x)).image Prod.fst).card := by
    rw [hdecode, finiteGraph_domain_card]
    exact (card_image_le.trans (graphHistory_card a x)).trans_lt hx
  have hmem := freshPair_mem (graphDecode (a x)) ((graphHistory a x).image Prod.fst) hcard
  rw [hdecode] at hmem
  obtain ⟨i, hi, hip⟩ := mem_image.1 hmem
  refine ⟨i, mem_range.1 hi, ?_⟩
  simpa only [graphChoice, hdecode] using hip.symm

/-- A dominating family of slaloms can be coded, without increasing its
cardinality, into a family that agrees infinitely often with every prescribed
function on every prescribed infinite set of coordinates. -/
theorem slalom_cover_to_strong_coincidence (r : ℕ → ℕ) (hr : ∀ n, 0 < r n)
    (Φ : Set (Slalom r)) (hΦ : (slalomRelation r hr).Dominating Φ) :
    ∃ F : Set (ℕ → ℕ), #F ≤ #Φ ∧
      ∀ W : Set ℕ, W.Infinite → ∀ c : ℕ → ℕ,
        ∃ f ∈ F, ∃ᶠ n in atTop, n ∈ W ∧ f n = c n := by
  classical
  refine ⟨(fun φ : Slalom r => slalomCoincidenceResponse φ.val) '' Φ,
    Cardinal.mk_image_le, ?_⟩
  intro W hW c
  let w : ℕ ↪ ℕ := (hW.natEmbedding).trans (Function.Embedding.subtype (· ∈ W))
  have hw (i : ℕ) : w i ∈ W := (hW.natEmbedding W i).property
  let e : ℕ → ℕ := fun n => Encodable.encode (finiteGraph w c (graphSize r n))
  obtain ⟨φ, hφ, hcatch⟩ := hΦ e
  refine ⟨slalomCoincidenceResponse φ.val, Set.mem_image_of_mem _ hφ, ?_⟩
  have hc : ∃ᶠ n in atTop, e n ∈ φ.val n := hcatch
  rw [frequently_atTop] at hc ⊢
  intro M
  have ht := (graphChoice_injective (slalomStages φ.val)).nat_tendsto_atTop
  obtain ⟨K, hK⟩ := eventually_atTop.1 ((tendsto_atTop.1 ht) M)
  obtain ⟨n, hn, hcn⟩ := hc K
  obtain ⟨j, hj, hej⟩ := candidateAt_covers (φ.val n) hcn
  have hjr : j < r n := hj.trans_le (φ.property n)
  have hcode : slalomStages φ.val (Nat.pair n j) =
      Encodable.encode (finiteGraph w c (graphSize r n)) := by
    rw [slalomStages_pair, hej]
  obtain ⟨i, _hi, hchoice⟩ := graphChoice_of_correct_code
    (slalomStages φ.val) w c (pair_lt_graphSize r hjr) hcode
  have hM := hK (Nat.pair n j) (hn.trans (Nat.left_le_pair n j))
  refine ⟨w i, ?_, hw i, ?_⟩
  · simpa only [hchoice] using hM
  · change graphResponse (slalomStages φ.val) (w i) = c (w i)
    simpa only [hchoice] using graphResponse_choice (slalomStages φ.val) (Nat.pair n j)

end TopologyByExample.RearrangementNumber

end
end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.RearrangementNumber.Walsh
section _Consolidated_020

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

end _Consolidated_020

-- Source: TopologyByExample.Theorems.RearrangementNumber.FiniteVectors
section _Consolidated_021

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

end _Consolidated_021

-- Source: TopologyByExample.Theorems.RearrangementNumber.FiniteEmbedding
section _Consolidated_022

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

end _Consolidated_022

-- Source: TopologyByExample.Theorems.RearrangementNumber.Catalogue
section _Consolidated_023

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

end _Consolidated_023

-- Source: TopologyByExample.Theorems.RearrangementNumber.Morphism
section _Consolidated_024

/-!
# The morphism into the slaloms

This is the explicit Galois–Tukey morphism of Lemma 4.1 in the manuscript.
Its challenge map sends `e` to `e` together with the conditional series selected
from each catalogue indexed by `g`. Its response map records the exceptional
blocks of a growth function and a permutation.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Morphism.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter

namespace TopologyByExample.RearrangementNumber

/-- The rearrangement relation on conditionally convergent real series.
The rearrangement theorem supplies a response to every challenge. -/
def rearrangementRelation : Relation where
  Challenge := ConditionalSeries
  Response := Equiv.Perm ℕ
  relates := Rearranges
  total := exists_rearranges

/-- The relation norm agrees with the cardinal-minimum definition of `rr`. -/
theorem rearrangementRelation_norm_eq_rr : rearrangementRelation.norm = rr := rfl

/-- The explicit morphism from the sequential bounding/rearrangement relation
to slaloms of width `8 * (2^(n+1))^4`. -/
noncomputable def blockMorphism :
    Relation.Morphism (boundingRelation.sequential rearrangementRelation)
      (slalomRelation blockCapacity blockCapacity_pos) where
  challenge e := (e, fun g => walshCatalogue.challengeSeries e g)
  response := walshCatalogue.response
  map_rel e p h :=
    walshCatalogue.catches_of_rearranges blockTolerance_summable blockTolerance_nonneg
      e p.1 p.2 h.1 h.2

/-- The concrete width bound of the block construction tends to infinity. -/
theorem blockCapacity_tendsto_atTop : Tendsto blockCapacity atTop atTop := by
  have hge (n : ℕ) : n ≤ blockCapacity n := by
    have hden : n ≤ blockDenominator n :=
      (Nat.le_succ n).trans (Nat.lt_two_pow_self (n := n + 1)).le
    have hpow : blockDenominator n ≤ blockDenominator n ^ 4 :=
      le_self_pow₀ (blockDenominator_pos n) (by decide)
    exact (hden.trans hpow).trans (Nat.le_mul_of_pos_left _ (by decide : 0 < 8))
  apply tendsto_atTop.2
  intro N
  filter_upwards [eventually_ge_atTop N] with n hn
  exact hn.trans (hge n)

/-- Lemma 4.1: a positive width tending to infinity admits a morphism from
the sequential bounding/rearrangement relation into its slalom relation. -/
theorem exists_divergent_slalom_morphism :
    ∃ r : ℕ → ℕ, ∃ hr : ∀ n, 0 < r n,
      Tendsto r atTop atTop ∧
        Nonempty (Relation.Morphism (boundingRelation.sequential rearrangementRelation)
          (slalomRelation r hr)) :=
  ⟨blockCapacity, blockCapacity_pos, blockCapacity_tendsto_atTop, ⟨blockMorphism⟩⟩

end TopologyByExample.RearrangementNumber

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.RearrangementNumber.SlalomBound
section _Consolidated_025

/-!
# The cardinal conclusion for the concrete slalom relation

This is the analytic/combinatorial reduction of the manuscript, including the
classical bounding-number lower bound. The category comparison needed for
the topological cardinal `nonM` is proved in `TopologyByExample.RearrangementNumber.CategoryBound`.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/SlalomBound.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RearrangementNumber

/-- The norm of the specific bounded-slalom relation used in the construction. -/
noncomputable def blockSlalomNumber : Cardinal :=
  (slalomRelation blockCapacity blockCapacity_pos).norm

/-- Every rearranging family has size at least the norm of the block slaloms. -/
theorem blockSlalomNumber_le_cardinal_of_isRearranging
    {P : Set (Equiv.Perm ℕ)} (hP : IsRearranging P) : blockSlalomNumber ≤ #P := by
  have hbP := boundingNumber_le_cardinal_of_isRearranging hP
  calc
    blockSlalomNumber ≤ boundingNumber * #P :=
      walshCatalogue.slalom_norm_le_bounding_mul_cardinal blockCapacity_pos
        blockTolerance_summable blockTolerance_nonneg hP
    _ ≤ #P * #P := mul_le_mul_left hbP _
    _ = #P := Cardinal.mul_eq_self (aleph0_le_cardinal_of_isRearranging hP)

/-- A family smaller than the block-slalom norm preserves some conditional series. -/
theorem exists_preserved_series_of_cardinal_lt_blockSlalomNumber
    {P : Set (Equiv.Perm ℕ)} (hP : #P < blockSlalomNumber) :
    ∃ a : ConditionalSeries, ∀ π ∈ P,
      HasSum (a.term ∘ π) a.sum (SummationFilter.conditional ℕ) := by
  have h : ¬ IsRearranging P := fun hr ↦
    (not_le_of_gt hP) (blockSlalomNumber_le_cardinal_of_isRearranging hr)
  simpa only [IsRearranging, Rearranges, not_forall, not_exists, not_and,
    Classical.not_not] using h

end TopologyByExample.RearrangementNumber

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.RearrangementNumber.CategoryBound
section _Consolidated_026

/-!
# The lower bound by the real meagre-ideal uniformity

The proof constructs a nonmeagre set of real numbers of cardinality at most
that of any rearranging family. All block, coding and category ingredients
are instantiated by the constructions in the preceding modules.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/CategoryBound.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RearrangementNumber

/-- The category lower bound for the concrete slalom relation. -/
theorem nonM_le_bounding_mul_blockSlalomNumber :
    nonM ≤ boundingNumber * blockSlalomNumber := by
  obtain ⟨Φ, hΦ, hΦcard⟩ :=
    (slalomRelation blockCapacity blockCapacity_pos).exists_dominating_of_norm
  obtain ⟨F, hFcard, hF⟩ :=
    slalom_cover_to_strong_coincidence blockCapacity blockCapacity_pos Φ hΦ
  obtain ⟨B, hBcard, hBmono, hBgap⟩ := exists_gap_unbounded_family
  calc
    nonM ≤ nonMeagreCardinal (ℕ → Bool) := nonM_le_nonMeagreCardinal_bool
    _ ≤ #B * #F := nonMeagreCardinal_le_product_of_gap_and_coincidence
      ⟨hBmono, hBgap⟩ hF
    _ ≤ boundingNumber * #Φ := mul_le_mul' hBcard hFcard
    _ = boundingNumber * blockSlalomNumber := by rw [hΦcard]; rfl

/-- Every rearranging family has cardinality at least `nonM`, with `nonM`
defined using the actual meagre ideal on the real line. -/
theorem nonM_le_cardinal_of_isRearranging {P : Set (Equiv.Perm ℕ)}
    (hP : IsRearranging P) : nonM ≤ #P := by
  calc
    nonM ≤ boundingNumber * blockSlalomNumber := nonM_le_bounding_mul_blockSlalomNumber
    _ ≤ #P * #P := mul_le_mul'
      (boundingNumber_le_cardinal_of_isRearranging hP)
      (blockSlalomNumber_le_cardinal_of_isRearranging hP)
    _ = #P := Cardinal.mul_eq_self (aleph0_le_cardinal_of_isRearranging hP)

/-- The simultaneous witnessing formulation of the lower bound. -/
theorem exists_preserved_series_of_cardinal_lt_nonM
    {P : Set (Equiv.Perm ℕ)} (hP : #P < nonM) :
    ∃ a : ConditionalSeries, ∀ π ∈ P,
      HasSum (a.term ∘ π) a.sum (SummationFilter.conditional ℕ) := by
  have h : ¬ IsRearranging P := fun hr ↦
    (not_le_of_gt hP) (nonM_le_cardinal_of_isRearranging hr)
  simpa only [IsRearranging, Rearranges, not_forall, not_exists, not_and,
    Classical.not_not] using h

end TopologyByExample.RearrangementNumber

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.RearrangementNumber.Main
section _Consolidated_027

/-!
# The uniformity of the meagre ideal is at most the rearrangement number

Both cardinals have their literal definitions: `nonM` uses nonmeagre subsets
of the real line, and `rr` uses rearranging families of permutations of ℕ.
All preceding construction and category lemmas have been proved over mathlib.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Main.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RearrangementNumber

/-- The defining minimum of the rearrangement number has an actual witness. -/
theorem exists_rearranging_family_of_cardinal_rr :
    ∃ P : Set (Equiv.Perm ℕ), IsRearranging P ∧ #P = rr := by
  have hnonempty : {κ : Cardinal |
      ∃ P : Set (Equiv.Perm ℕ), IsRearranging P ∧ #P = κ}.Nonempty :=
    ⟨#(Set.univ : Set (Equiv.Perm ℕ)), Set.univ, isRearranging_univ, rfl⟩
  exact csInf_mem hnonempty

/-- The uniformity of the meagre ideal on the real line is at most the
rearrangement number. There are no additional hypotheses. -/
theorem nonM_le_rr : nonM ≤ rr := by
  obtain ⟨P, hP, hcard⟩ := exists_rearranging_family_of_cardinal_rr
  exact (nonM_le_cardinal_of_isRearranging hP).trans_eq hcard

end TopologyByExample.RearrangementNumber

end

end _Consolidated_027
