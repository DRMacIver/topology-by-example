/-
Copyright (c) 2026 Juliane Trianon Fraga et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Group.Finsupp
public import Mathlib.Algebra.Group.Units.Defs
public import Mathlib.Algebra.Module.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Algebra.Order.GroupWithZero.Submonoid
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Finsupp.Defs
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Sigma
public import Mathlib.Data.Int.Interval
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Set.Countable
public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.Logic.Encodable.Pi
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.TransfiniteIteration
public import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.RingTheory.Localization.Integer
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Tactic.DeriveFintype
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.ZPow
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Instances.AddCircle.Real

/-!
# `TopologyByExample.Spaces.Wallace.Bundle01`

Consolidated from 18 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.Wallace.CountableClosure
section _Consolidated_001

/-!
# Countable closure under triangular dependencies

For a code `c`, `dependency c` is the countable set of basis coordinates occurring in its
prepared sequence.  Because code indices are injective, closing a countable set under all codes
whose indices it contains still takes only countably many new coordinates at each finite stage.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/CountableClosure.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
no further changes were needed; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

universe u v

namespace TopologyByExample.Wallace

noncomputable section

variable {I : Type u} {Code : Type v}

/-- One closure step under a family of countable dependencies. -/
def dependencyClosureStep (index : Code ↪ I) (dependency : Code → Set I)
    (D : Set I) : Set I :=
  D ∪ ⋃ c, ⋃ (_h : index c ∈ D), dependency c

/-- Finite stages of the dependency closure. -/
def dependencyClosureStages (index : Code ↪ I) (dependency : Code → Set I)
    (D₀ : Set I) : ℕ → Set I
  | 0 => D₀
  | n + 1 => dependencyClosureStep index dependency (dependencyClosureStages index dependency D₀ n)

/-- Closure after all finite stages. -/
def dependencyClosure (index : Code ↪ I) (dependency : Code → Set I)
    (D₀ : Set I) : Set I :=
  ⋃ n, dependencyClosureStages index dependency D₀ n

theorem subset_dependencyClosureStep (index : Code ↪ I) (dependency : Code → Set I)
    (D : Set I) : D ⊆ dependencyClosureStep index dependency D :=
  subset_union_left

theorem dependencyClosureStages_mono (index : Code ↪ I) (dependency : Code → Set I)
    (D₀ : Set I) : Monotone (dependencyClosureStages index dependency D₀) := by
  intro m n hmn
  induction n, hmn using Nat.le_induction with
  | base => exact Subset.rfl
  | succ n _ ih =>
      exact ih.trans (subset_dependencyClosureStep index dependency _)

theorem subset_dependencyClosure (index : Code ↪ I) (dependency : Code → Set I)
    (D₀ : Set I) : D₀ ⊆ dependencyClosure index dependency D₀ := by
  intro x hx
  exact Set.mem_iUnion.mpr ⟨0, hx⟩

/-- The closure is closed under every dependency whose code index it contains. -/
theorem dependency_subset_closure_of_index_mem
    (index : Code ↪ I) (dependency : Code → Set I) (D₀ : Set I)
    {c : Code} (hc : index c ∈ dependencyClosure index dependency D₀) :
    dependency c ⊆ dependencyClosure index dependency D₀ := by
  obtain ⟨n, hcn⟩ := Set.mem_iUnion.mp hc
  intro x hx
  refine Set.mem_iUnion.mpr ⟨n + 1, ?_⟩
  exact Or.inr (Set.mem_iUnion.mpr ⟨c, Set.mem_iUnion.mpr ⟨hcn, hx⟩⟩)

theorem countable_preimage_of_injective
    (index : Code ↪ I) {D : Set I} (hD : D.Countable) :
    {c : Code | index c ∈ D}.Countable := by
  exact hD.preimage index.injective

/-- A countable set remains countable after one dependency-closure step. -/
theorem countable_dependencyClosureStep
    (index : Code ↪ I) (dependency : Code → Set I)
    (hdep : ∀ c, (dependency c).Countable)
    {D : Set I} (hD : D.Countable) :
    (dependencyClosureStep index dependency D).Countable := by
  apply hD.union
  have hcodes : {c : Code | index c ∈ D}.Countable :=
    countable_preimage_of_injective index hD
  exact hcodes.biUnion fun c _hc ↦ hdep c

/-- Closing a countable set under countable triangular dependencies is countable. -/
theorem countable_dependencyClosure
    (index : Code ↪ I) (dependency : Code → Set I)
    (hdep : ∀ c, (dependency c).Countable)
    {D₀ : Set I} (hD₀ : D₀.Countable) :
    (dependencyClosure index dependency D₀).Countable := by
  apply Set.countable_iUnion
  intro n
  induction n with
  | zero => exact hD₀
  | succ n ih => exact countable_dependencyClosureStep index dependency hdep ih

end

end TopologyByExample.Wallace

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.Wallace.FiniteCombinatorics
section _Consolidated_002

/-!
# Finite combinatorics used in the Wallace construction

This file formalizes the finite torsion-free-group bookkeeping used in Sections 4 and 5 of the
current paper:

* the reindexing part of the triangular enumeration;
* extraction of finite bounded-independent sets;
* uniform integer dependence for bounded finite vectors;
* bounded deletion of at most `|A|` points.

The paper writes integer bounds as `|c| ≤ M`.  We use `Int.natAbs c ≤ M`, which is
definitionally the corresponding natural-number inequality.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FiniteCombinatorics.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; one proof
repaired (`zsmul_right_injective` now needs `HasUniqueDiv`; replaced by
`AddCommute.zsmul_right_inj`) and deprecated `if_pos`/`if_neg`/`dif_pos` renamed; upstream's `import
Mathlib` replaced by specific Mathlib imports; no statement changed. For this repository's linters,
docstrings were added to `equationSolution`, `BoundedVectorFamily.size`, `BoundedVectorFamily.vec`,
`chosenIntegerDependence`, `familyDependenceBound` and `MixedRelationFree`, and
`boundedIndependent_insert_of_not_forbidden` and `bounded_deletion` marked `@[nolint
unusedArguments]` (their `[IsAddTorsionFree G]` argument is unused but kept).

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped BigOperators
open Set

universe u v

namespace TopologyByExample.Wallace
namespace FiniteCombinatorics

noncomputable section

section Triangular

variable {I : Type u} {T : Type v} [LinearOrder I]

/-- The support condition in the triangular enumeration: every coordinate occurring in a term of
the sequence lies strictly below its assigned index. -/
def SupportedBelow (s : ℕ → I →₀ ℤ) (i : I) : Prop :=
  ∀ n j, j ∈ (s n).support → j < i

/-- Reindex a family by the range of an injective assignment of fresh upper bounds.

This is the final reindexing step of the triangular-coding lemma in the paper.  The genuinely
set-theoretic input of that lemma—that continuum many countable supports admit distinct upper
bounds below the initial ordinal of the continuum—is deliberately visible as `hbound`; it is not
silently postulated here. -/
theorem triangular_reindex
    (t : T → ℕ → I →₀ ℤ) (index : T ↪ I)
    (ht : Function.Injective t)
    (hbound : ∀ a, SupportedBelow (t a) (index a)) :
    ∃ (Λ : Set I) (s : Λ → ℕ → I →₀ ℤ),
      Function.Injective s ∧ Set.range s = Set.range t ∧
        ∀ α : Λ, SupportedBelow (s α) α := by
  let Λ : Set I := Set.range index
  let e : T ≃ Λ := Equiv.ofInjective index index.injective
  let s : Λ → ℕ → I →₀ ℤ := t ∘ e.symm
  refine ⟨Λ, s, ?_, ?_, ?_⟩
  · exact ht.comp e.symm.injective
  · ext z
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨e.symm a, rfl⟩
    · rintro ⟨a, rfl⟩
      exact ⟨e a, by simp [s]⟩
  · intro α
    have hα : (index (e.symm α) : I) = α := by
      exact Subtype.ext_iff.mp (e.apply_symm_apply α)
    simpa [s, SupportedBelow, hα] using hbound (e.symm α)

end Triangular

section Relations

variable {G : Type u} [AddCommGroup G]

/-- A finite set is `M`-independent if every integer relation whose coefficients have absolute
value at most `M` is trivial.  This is the paper's definition, specialized to a finite set. -/
def BoundedIndependent (M : ℕ) (X : Finset G) : Prop :=
  ∀ c : G → ℤ, (∀ x ∈ X, Int.natAbs (c x) ≤ M) →
    (∑ x ∈ X, c x • x) = 0 → ∀ x ∈ X, c x = 0

/-- A point is forbidden over `B` if it satisfies one of the finitely many bounded equations used
in the bounded-independence extraction argument. -/
def Forbidden (M : ℕ) (B : Finset G) (x : G) : Prop :=
  ∃ (q : ℤ) (c : B → ℤ), q ≠ 0 ∧ Int.natAbs q ≤ M ∧
    (∀ b, Int.natAbs (c b) ≤ M) ∧
      q • x + ∑ b, c b • (b : G) = 0

/-- The finite interval of integer coefficients of absolute value at most `M`. -/
def boundedIntFinset (M : ℕ) : Finset ℤ :=
  Finset.Icc (-(M : ℤ)) (M : ℤ)

@[simp]
theorem mem_boundedIntFinset_iff {M : ℕ} {z : ℤ} :
    z ∈ boundedIntFinset M ↔ Int.natAbs z ≤ M := by
  simp only [boundedIntFinset, Finset.mem_Icc]
  constructor
  · intro h
    have habs : |z| ≤ (M : ℤ) := abs_le.mpr h
    have hcast : (Int.natAbs z : ℤ) ≤ (M : ℤ) := by
      rw [Int.abs_eq_natAbs] at habs
      exact habs
    exact Int.ofNat_le.mp hcast
  · intro h
    apply abs_le.mp
    have hcast : (Int.natAbs z : ℤ) ≤ (M : ℤ) := Int.ofNat_le.mpr h
    rw [Int.abs_eq_natAbs]
    exact hcast

/-- All bounded coefficient functions on a finite set. -/
def coefficientPatterns (M : ℕ) (B : Finset G) : Finset (B → ℤ) := by
  classical
  exact Fintype.piFinset fun _ ↦ boundedIntFinset M

omit [AddCommGroup G] in
@[simp] theorem mem_coefficientPatterns_iff {M : ℕ} {B : Finset G} {c : B → ℤ} :
    c ∈ coefficientPatterns M B ↔ ∀ b, Int.natAbs (c b) ≤ M := by
  classical
  rw [coefficientPatterns, Fintype.mem_piFinset]
  simp only [mem_boundedIntFinset_iff]

/-- A solution `x` of `q • x + ∑ b, c b • b = 0`, if one exists, and `0` otherwise. -/
noncomputable def equationSolution (B : Finset G) (q : ℤ) (c : B → ℤ) : G :=
  by
    classical
    exact if h : ∃ x : G, q • x + ∑ b, c b • (b : G) = 0 then Classical.choose h else 0

theorem equationSolution_spec {B : Finset G} {q : ℤ} {c : B → ℤ}
    (h : ∃ x : G, q • x + ∑ b, c b • (b : G) = 0) :
    q • equationSolution B q c + ∑ b, c b • (b : G) = 0 := by
  classical
  simp only [equationSolution, dite_eq_left h]
  exact Classical.choose_spec h

/-- A concrete finite set containing every forbidden point. -/
noncomputable def forbiddenFinset (M : ℕ) (B : Finset G) : Finset G :=
  by
    classical
    exact ((boundedIntFinset M).erase 0 ×ˢ coefficientPatterns M B).image
      (fun p ↦ equationSolution B p.1 p.2)

theorem forbidden_mem_forbiddenFinset [IsAddTorsionFree G]
    {M : ℕ} {B : Finset G} {x : G} (hx : Forbidden M B x) :
    x ∈ forbiddenFinset M B := by
  classical
  rcases hx with ⟨q, c, hq0, hqM, hcM, hx⟩
  have hqmem : q ∈ (boundedIntFinset M).erase 0 := by
    simp [hq0, hqM]
  have hcmem : c ∈ coefficientPatterns M B :=
    mem_coefficientPatterns_iff.mpr hcM
  have hw := equationSolution_spec (B := B) (q := q) (c := c) ⟨x, hx⟩
  have hqx : q • x = q • equationSolution B q c := by
    calc
      q • x = -(∑ b, c b • (b : G)) := eq_neg_of_add_eq_zero_left hx
      _ = q • equationSolution B q c := (eq_neg_of_add_eq_zero_left hw).symm
  have hxeq : x = equationSolution B q c :=
    ((AddCommute.all _ _).zsmul_right_inj hq0).mp hqx
  rw [hxeq]
  exact Finset.mem_image.mpr ⟨(q, c), Finset.mem_product.mpr ⟨hqmem, hcmem⟩, rfl⟩

@[nolint unusedArguments]
theorem boundedIndependent_insert_of_not_forbidden [IsAddTorsionFree G] [DecidableEq G]
    {M : ℕ} {Y : Finset G} {x : G}
    (hY : BoundedIndependent M Y) (hxY : x ∉ Y)
    (hx : ¬ Forbidden M Y x) : BoundedIndependent M (insert x Y) := by
  classical
  intro c hc hsum
  have hsum' : c x • x + ∑ y ∈ Y, c y • y = 0 := by
    simpa [Finset.sum_insert, hxY] using hsum
  have hcx : c x = 0 := by
    by_contra hcx0
    apply hx
    let cY : Y → ℤ := fun y ↦ c y
    refine ⟨c x, cY, hcx0, hc x (Finset.mem_insert_self x Y), ?_, ?_⟩
    · intro y
      exact hc y (Finset.mem_insert_of_mem y.property)
    · rw [← Finset.sum_finset_coe] at hsum'
      exact hsum'
  have hsumY : ∑ y ∈ Y, c y • y = 0 := by
    simpa [hcx] using hsum'
  have hcY : ∀ y ∈ Y, c y = 0 :=
    hY c (fun y hy ↦ hc y (Finset.mem_insert_of_mem hy)) hsumY
  intro z hz
  rcases Finset.mem_insert.mp hz with rfl | hzY
  · exact hcx
  · exact hcY z hzY

/-- **Bounded-independence extraction** (Lemma `lem:finite-extraction` in the paper).

Every infinite subset of a torsion-free Abelian group contains an `M`-independent finite subset
of any prescribed cardinality `N`. -/
theorem exists_boundedIndependent_finset [IsAddTorsionFree G]
    {S : Set G} (hS : S.Infinite) (M N : ℕ) :
    ∃ X : Finset G, (X : Set G) ⊆ S ∧ X.card = N ∧ BoundedIndependent M X := by
  classical
  induction N with
  | zero =>
      refine ⟨∅, by simp, by simp, ?_⟩
      intro c _ _ x hx
      simp at hx
  | succ N ih =>
      obtain ⟨Y, hYS, hYcard, hYind⟩ := ih
      obtain ⟨x, hxS, hxout⟩ :=
        hS.exists_notMem_finset (Y ∪ forbiddenFinset M Y)
      have hxY : x ∉ Y := fun hx ↦ hxout (Finset.mem_union_left _ hx)
      have hxforbidden : ¬ Forbidden M Y x := by
        intro hx
        exact hxout (Finset.mem_union_right _ (forbidden_mem_forbiddenFinset hx))
      refine ⟨insert x Y, ?_, ?_,
        boundedIndependent_insert_of_not_forbidden hYind hxY hxforbidden⟩
      · intro z hz
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hxS
        · exact hYS hz
      · simp [Finset.card_insert_of_notMem hxY, hYcard]

section IntegerDependence

/-- `s+1` integer vectors in `ℤ^s` have a nontrivial integer dependence.

We first obtain a rational dependence by the dimension theorem and then clear all denominators
using mathlib's localization API. -/
theorem exists_integer_dependence (s : ℕ) (b : Fin (s + 1) → Fin s → ℤ) :
    ∃ coeff : Fin (s + 1) → ℤ,
      (∃ i, coeff i ≠ 0) ∧ ∀ j, ∑ i, coeff i * b i j = 0 := by
  classical
  let v : Fin (s + 1) → (Fin s → ℚ) := fun i j ↦ (b i j : ℚ)
  have hv : ¬ LinearIndependent ℚ v := by
    intro hli
    have hcard := hli.fintype_card_le_finrank
    simp at hcard
  obtain ⟨g, hgsum, i₀, hgi₀⟩ := Fintype.not_linearIndependent_iff.mp hv
  let D : Submonoid.pos ℤ :=
    IsLocalization.commonDenom (Submonoid.pos ℤ) Finset.univ g
  let coeff : Fin (s + 1) → ℤ := fun i ↦
    IsLocalization.integerMultiple (Submonoid.pos ℤ) Finset.univ g
      ⟨i, Finset.mem_univ i⟩
  have hcoeffCast (i : Fin (s + 1)) : (coeff i : ℚ) = (D : ℤ) • g i := by
    exact IsLocalization.map_integerMultiple (Submonoid.pos ℤ) Finset.univ g
      ⟨i, Finset.mem_univ i⟩
  have hD0 : (D : ℤ) ≠ 0 := ne_of_gt D.property
  have hcoeffi₀ : coeff i₀ ≠ 0 := by
    intro hzero
    have hz : (D : ℤ) • g i₀ = 0 := by
      rw [← hcoeffCast]
      simp [hzero]
    have : g i₀ = 0 := by
      simpa [hD0] using hz
    exact hgi₀ this
  refine ⟨coeff, ⟨i₀, hcoeffi₀⟩, ?_⟩
  intro j
  have hcoord : ∑ i, g i * (b i j : ℚ) = 0 := by
    have := congrFun hgsum j
    simpa [v, smul_eq_mul] using this
  have hcast : ((∑ i, coeff i * b i j : ℤ) : ℚ) = 0 := by
    simp only [Int.cast_sum, Int.cast_mul]
    simp_rw [hcoeffCast]
    simp_rw [← Int.cast_smul_eq_zsmul ℚ, smul_eq_mul]
    simp_rw [mul_assoc]
    rw [← Finset.mul_sum]
    simp [hcoord]
  exact_mod_cast hcast

/-- Integer coefficients in `[-Q,Q]`, as a finite type. -/
abbrev BoundedInt (Q : ℕ) := ↑(boundedIntFinset Q)

/-- All bounded vector families of every dimension at most `r`. -/
structure BoundedVectorFamily (r Q : ℕ) where
  /-- The dimension `s ≤ r`. -/
  size : Fin (r + 1)
  /-- The `s + 1` vectors of `ℤ^s`, with entries in `[-Q, Q]`. -/
  vec : Fin (size + 1) → Fin size → BoundedInt Q
deriving Fintype

/-- A chosen nontrivial integer dependence among the vectors of `B`. -/
noncomputable def chosenIntegerDependence {r Q : ℕ} (B : BoundedVectorFamily r Q) :
    Fin (B.size + 1) → ℤ :=
  Classical.choose <| exists_integer_dependence B.size fun i j ↦ B.vec i j

theorem chosenIntegerDependence_spec {r Q : ℕ} (B : BoundedVectorFamily r Q) :
    (∃ i, chosenIntegerDependence B i ≠ 0) ∧
      ∀ j, ∑ i, chosenIntegerDependence B i * (B.vec i j : ℤ) = 0 :=
  Classical.choose_spec <| exists_integer_dependence B.size fun i j ↦ B.vec i j

/-- The largest absolute value of a coefficient of `chosenIntegerDependence B`. -/
noncomputable def familyDependenceBound {r Q : ℕ} (B : BoundedVectorFamily r Q) : ℕ :=
  Finset.univ.sup fun i ↦ Int.natAbs (chosenIntegerDependence B i)

/-- A uniform bound for an integer dependence among any `s+1` vectors in `ℤ^s`, for `s ≤ r`,
whose entries have absolute value at most `Q`.  Finiteness of the parameter space gives the
uniformity; no unproved determinant estimate is used. -/
noncomputable def integerDependenceBound (r Q : ℕ) : ℕ :=
  Finset.univ.sup fun B : BoundedVectorFamily r Q ↦ familyDependenceBound B

theorem exists_uniform_integer_dependence
    {r Q s : ℕ} (hs : s ≤ r) (b : Fin (s + 1) → Fin s → ℤ)
    (hb : ∀ i j, Int.natAbs (b i j) ≤ Q) :
    ∃ coeff : Fin (s + 1) → ℤ,
      (∃ i, coeff i ≠ 0) ∧
        (∀ j, ∑ i, coeff i * b i j = 0) ∧
          ∀ i, Int.natAbs (coeff i) ≤ integerDependenceBound r Q := by
  classical
  let B : BoundedVectorFamily r Q :=
    { size := ⟨s, Nat.lt_succ_iff.mpr hs⟩
      vec := fun i j ↦ ⟨b i j, mem_boundedIntFinset_iff.mpr (hb i j)⟩ }
  let coeff : Fin (s + 1) → ℤ := chosenIntegerDependence B
  have hspec := chosenIntegerDependence_spec B
  refine ⟨coeff, hspec.1, ?_, ?_⟩
  · intro j
    exact hspec.2 j
  · intro i
    apply le_trans (Finset.le_sup (s := Finset.univ) (f := fun k ↦
      Int.natAbs (chosenIntegerDependence B k)) (Finset.mem_univ i))
    exact Finset.le_sup (s := Finset.univ) (f := familyDependenceBound)
      (Finset.mem_univ B)

end IntegerDependence

section BoundedDeletion

/-- A bounded relation using both the finite families `A` and `Y`. -/
def HasMixedRelation (Q : ℕ) (A Y : Finset G) : Prop :=
  ∃ (b c : G → ℤ),
    (∀ a ∈ A, Int.natAbs (b a) ≤ Q) ∧
    (∀ y ∈ Y, Int.natAbs (c y) ≤ Q) ∧
    (∃ a ∈ A, b a ≠ 0) ∧
    (∃ y ∈ Y, c y ≠ 0) ∧
      (∑ a ∈ A, b a • a) + ∑ y ∈ Y, c y • y = 0

/-- There is no mixed relation with coefficients bounded by `Q` between `A` and `Y`. -/
def MixedRelationFree (Q : ℕ) (A Y : Finset G) : Prop :=
  ¬ HasMixedRelation Q A Y

theorem mixedRelationFree_empty (Q : ℕ) (A : Finset G) :
    MixedRelationFree Q A ∅ := by
  rintro ⟨b, c, hb, hc, hb0, hc0, hsum⟩
  simp at hc0

/-- A maximal relation-free subset of `X`.  Maximality is by cardinality and therefore implies
that adjoining any omitted point creates a mixed relation. -/
theorem exists_maximal_mixedRelationFree [DecidableEq G] (Q : ℕ) (A X : Finset G) :
    ∃ Y : Finset G, Y ⊆ X ∧ MixedRelationFree Q A Y ∧
      ∀ x ∈ X, x ∉ Y → HasMixedRelation Q A (insert x Y) := by
  classical
  let candidates : Finset (Finset G) :=
    X.powerset.filter fun Y ↦ MixedRelationFree Q A Y
  have hempty : ∅ ∈ candidates := by
    simp [candidates, mixedRelationFree_empty]
  have hne : candidates.Nonempty := ⟨∅, hempty⟩
  obtain ⟨Y, hYmem, hYmax⟩ := candidates.exists_mem_eq_sup hne Finset.card
  have hYX : Y ⊆ X := by
    exact Finset.mem_powerset.mp (Finset.mem_filter.mp hYmem).1
  have hYfree : MixedRelationFree Q A Y := (Finset.mem_filter.mp hYmem).2
  refine ⟨Y, hYX, hYfree, ?_⟩
  intro x hxX hxY
  by_contra hfree
  have hinsertX : insert x Y ⊆ X := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hzY
    · exact hxX
    · exact hYX hzY
  have hinsertMem : insert x Y ∈ candidates := by
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_powerset.mpr hinsertX, hfree⟩
  have hle : (insert x Y).card ≤ candidates.sup Finset.card :=
    Finset.le_sup (s := candidates) (f := Finset.card) hinsertMem
  rw [hYmax, Finset.card_insert_of_notMem hxY] at hle
  omega

theorem mixedRelation_insert_witness [DecidableEq G]
    {Q : ℕ} {A Y : Finset G} {x : G}
    (hY : MixedRelationFree Q A Y) (hxY : x ∉ Y)
    (hrel : HasMixedRelation Q A (insert x Y)) :
    ∃ (b c : G → ℤ),
      (∀ a ∈ A, Int.natAbs (b a) ≤ Q) ∧
      (∀ z ∈ insert x Y, Int.natAbs (c z) ≤ Q) ∧
      (∃ a ∈ A, b a ≠ 0) ∧ c x ≠ 0 ∧
        (∑ a ∈ A, b a • a) + ∑ z ∈ insert x Y, c z • z = 0 := by
  rcases hrel with ⟨b, c, hbQ, hcQ, hb0, hc0, hsum⟩
  have hcx : c x ≠ 0 := by
    intro hcx0
    apply hY
    refine ⟨b, c, hbQ, ?_, hb0, ?_, ?_⟩
    · intro y hy
      exact hcQ y (Finset.mem_insert_of_mem hy)
    · rcases hc0 with ⟨z, hz, hcz⟩
      rcases Finset.mem_insert.mp hz with rfl | hzY
      · exact (hcz hcx0).elim
      · exact ⟨z, hzY, hcz⟩
    · simpa [Finset.sum_insert, hxY, hcx0] using hsum
  exact ⟨b, c, hbQ, hcQ, hb0, hcx, hsum⟩

/-- The independence threshold from the current paper.  Here `integerDependenceBound r Q` is
the finite maximum denoted by `B(r,Q)`, so this is exactly `M(r,Q) = (r+1) B(r,Q) Q`. -/
noncomputable def deletionIndependenceBound (r Q : ℕ) : ℕ :=
  (r + 1) * (integerDependenceBound r Q * Q)

/-- **Bounded deletion** (Lemma `lem:bounded-deletion` in the paper).

From an adequately bounded-independent finite set `X`, delete at most `|A|` points so that no
bounded relation uses both `A` and the retained set.  The threshold and the conclusion—including
the sharp deletion count `|X \ Y| ≤ |A|`—are the ones in the paper. -/
@[nolint unusedArguments]
theorem bounded_deletion [IsAddTorsionFree G] [DecidableEq G]
    (r Q : ℕ) (A X : Finset G) (hAr : A.card ≤ r)
    (hX : BoundedIndependent (deletionIndependenceBound r Q) X) :
    ∃ Y : Finset G, Y ⊆ X ∧ (X \ Y).card ≤ A.card ∧ MixedRelationFree Q A Y := by
  classical
  obtain ⟨Y, hYX, hYfree, hYmax⟩ := exists_maximal_mixedRelationFree Q A X
  refine ⟨Y, hYX, ?_, hYfree⟩
  by_contra hcard
  have hlarge : A.card + 1 ≤ (X \ Y).card := by omega
  obtain ⟨D, hDsub, hDcard⟩ :=
    Finset.exists_subset_card_eq hlarge
  let s := A.card
  let eA : Fin s ≃ A := A.equivFin.symm
  let eD : Fin (s + 1) ≃ D :=
    (finCongr hDcard.symm).trans D.equivFin.symm
  let point : Fin (s + 1) → G := fun i ↦ (eD i : G)
  have hpointD (i : Fin (s + 1)) : point i ∈ D := (eD i).property
  have hpointX (i : Fin (s + 1)) : point i ∈ X :=
    (Finset.mem_sdiff.mp (hDsub (hpointD i))).1
  have hpointY (i : Fin (s + 1)) : point i ∉ Y :=
    (Finset.mem_sdiff.mp (hDsub (hpointD i))).2
  have hwitness (i : Fin (s + 1)) :=
    mixedRelation_insert_witness hYfree (hpointY i)
      (hYmax (point i) (hpointX i) (hpointY i))
  choose b c hbQ hcQ hb0 hcx hsum using hwitness
  obtain ⟨coeff, hcoeff0, hcoeffDep, hcoeffBound⟩ :=
    exists_uniform_integer_dependence hAr
      (fun i j ↦ b i (eA j))
      (fun i j ↦ hbQ i (eA j) (eA j).property)
  let cN : Fin (s + 1) → G → ℤ := fun i z ↦
    if z ∈ insert (point i) Y then c i z else 0
  have hcNBound (i : Fin (s + 1)) (z : G) : Int.natAbs (cN i z) ≤ Q := by
    by_cases hz : z ∈ insert (point i) Y
    · rw [show cN i z = c i z by simp only [cN, ite_eq_left hz]]
      exact hcQ i z hz
    · rw [show cN i z = 0 by simp only [cN, ite_eq_right hz]]
      simp
  have hcNPoint (i : Fin (s + 1)) : cN i (point i) ≠ 0 := by
    simpa [cN] using hcx i
  have hsumN (i : Fin (s + 1)) :
      (∑ a ∈ A, b i a • a) +
        ∑ z ∈ insert (point i) Y, cN i z • z = 0 := by
    rw [← hsum i]
    congr 1
    apply Finset.sum_congr rfl
    intro z hz
    rw [show cN i z = c i z by simp only [cN, ite_eq_left hz]]
  let k : G → ℤ := fun z ↦ ∑ i, coeff i * cN i z
  have hkBound : ∀ z ∈ X,
      Int.natAbs (k z) ≤ deletionIndependenceBound r Q := by
    intro z hzX
    calc
      Int.natAbs (k z) ≤ ∑ i ∈ (Finset.univ : Finset (Fin (s + 1))),
          Int.natAbs (coeff i * cN i z) := by
            simpa [k] using Int.natAbs_sum_le
              (Finset.univ : Finset (Fin (s + 1)))
              (fun i ↦ coeff i * cN i z)
      _ = ∑ i : Fin (s + 1), Int.natAbs (coeff i) * Int.natAbs (cN i z) := by
            simp [Int.natAbs_mul]
      _ ≤ ∑ _i : Fin (s + 1), integerDependenceBound r Q * Q := by
            exact Finset.sum_le_sum fun i _ ↦
              Nat.mul_le_mul (hcoeffBound i) (hcNBound i z)
      _ = (s + 1) * (integerDependenceBound r Q * Q) := by simp
      _ ≤ (r + 1) * (integerDependenceBound r Q * Q) := by
            exact Nat.mul_le_mul_right _ (Nat.add_le_add_right hAr 1)
      _ = deletionIndependenceBound r Q := rfl
  have hApart :
      ∑ i, coeff i • (∑ a ∈ A, b i a • a) = 0 := by
    calc
      ∑ i, coeff i • (∑ a ∈ A, b i a • a) =
          ∑ a ∈ A, (∑ i, coeff i * b i a) • a := by
            simp_rw [Finset.smul_sum, smul_smul]
            rw [Finset.sum_comm]
            apply Finset.sum_congr rfl
            intro a ha
            exact (Finset.sum_smul (s := Finset.univ)
              (f := fun i ↦ coeff i * b i a) (x := a)).symm
      _ = 0 := by
        apply Finset.sum_eq_zero
        intro a ha
        have hdep := hcoeffDep (eA.symm ⟨a, ha⟩)
        have hea : (eA (eA.symm ⟨a, ha⟩) : G) = a := by simp
        simp only [hea] at hdep
        rw [hdep, zero_zsmul]
  have htotal :
      ∑ i, coeff i •
        ((∑ a ∈ A, b i a • a) +
          ∑ z ∈ insert (point i) Y, cN i z • z) = 0 := by
    apply Finset.sum_eq_zero
    intro i _
    rw [hsumN i, smul_zero]
  have hXpart :
      ∑ i, coeff i •
        (∑ z ∈ insert (point i) Y, cN i z • z) = 0 := by
    have hsplit := htotal
    simp only [smul_add, Finset.sum_add_distrib] at hsplit
    rw [hApart, zero_add] at hsplit
    exact hsplit
  have hinsertX (i : Fin (s + 1)) : insert (point i) Y ⊆ X := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hzY
    · exact hpointX i
    · exact hYX hzY
  have hkSumEq :
      (∑ z ∈ X, k z • z) =
        ∑ i, coeff i •
          (∑ z ∈ insert (point i) Y, cN i z • z) := by
    calc
      (∑ z ∈ X, k z • z) =
          ∑ z ∈ X, ∑ i, (coeff i * cN i z) • z := by
            apply Finset.sum_congr rfl
            intro z hz
            change (∑ i, coeff i * cN i z) • z =
              ∑ i, (coeff i * cN i z) • z
            exact Finset.sum_smul (s := Finset.univ)
              (f := fun i ↦ coeff i * cN i z) (x := z)
      _ = ∑ i, ∑ z ∈ X, (coeff i * cN i z) • z := by
            rw [Finset.sum_comm]
      _ = ∑ i, ∑ z ∈ insert (point i) Y,
          (coeff i * cN i z) • z := by
            apply Finset.sum_congr rfl
            intro i hi
            symm
            apply Finset.sum_subset (hinsertX i)
            intro z hzX hznot
            have hcz : cN i z = 0 := by simp only [cN, ite_eq_right hznot]
            simp [hcz]
      _ = ∑ i, coeff i •
          (∑ z ∈ insert (point i) Y, cN i z • z) := by
            apply Finset.sum_congr rfl
            intro i hi
            simp_rw [Finset.smul_sum, smul_smul]
  have hkSum : ∑ z ∈ X, k z • z = 0 := hkSumEq.trans hXpart
  have hkZero : ∀ z ∈ X, k z = 0 := hX k hkBound hkSum
  obtain ⟨i₀, hi₀⟩ := hcoeff0
  have hcNOther (i : Fin (s + 1)) (hi : i ≠ i₀) : cN i (point i₀) = 0 := by
    have hne : point i₀ ≠ point i := by
      intro heq
      apply hi
      exact eD.injective (Subtype.ext heq.symm)
    simp [cN, hne, hpointY i₀]
  have hkPoint : k (point i₀) = coeff i₀ * cN i₀ (point i₀) := by
    dsimp [k]
    rw [Fintype.sum_eq_single i₀]
    intro i hi
    rw [hcNOther i hi]
    simp
  have hkPointNe : k (point i₀) ≠ 0 := by
    rw [hkPoint]
    exact mul_ne_zero hi₀ (hcNPoint i₀)
  exact hkPointNe (hkZero (point i₀) (hpointX i₀))

end BoundedDeletion

end Relations

end
end FiniteCombinatorics
end TopologyByExample.Wallace

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.Wallace.BoundedIndependentMap
section _Consolidated_003

/-!
# Transport of bounded independence through injective homomorphisms

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/BoundedIndependentMap.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
the unused instance argument `[DecidableEq G]` was removed from
`boundedIndependent_of_image`; no other change.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped BigOperators

namespace TopologyByExample.Wallace
namespace FiniteCombinatorics

noncomputable section

universe u v

/-- Bounded independence is reflected by an injective additive homomorphism. -/
theorem boundedIndependent_of_image
    {G : Type u} {H : Type v} [AddCommGroup G] [AddCommGroup H]
    [DecidableEq H]
    (f : G →+ H) (hf : Function.Injective f)
    {M : ℕ} {X : Finset G}
    (himage : BoundedIndependent M (X.image f)) :
    BoundedIndependent M X := by
  classical
  intro c hc hsum x hx
  let d : H → ℤ := fun y ↦ c (Function.invFun f y)
  have hinv (z : G) : Function.invFun f (f z) = z :=
    Function.leftInverse_invFun hf z
  have hd (y : H) (hy : y ∈ X.image f) : Int.natAbs (d y) ≤ M := by
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hy
    simpa [d, hinv] using hc z hz
  have hsumImage : ∑ y ∈ X.image f, d y • y = 0 := by
    rw [Finset.sum_image]
    · calc
        ∑ z ∈ X, d (f z) • f z = f (∑ z ∈ X, c z • z) := by
          rw [map_sum]
          apply Finset.sum_congr rfl
          intro z hz
          simp only [map_zsmul, d, hinv]
        _ = 0 := by rw [hsum, map_zero]
    · exact hf.injOn
  have hzero := himage d hd hsumImage (f x) (Finset.mem_image_of_mem f hx)
  simpa [d, hinv] using hzero

end

end FiniteCombinatorics
end TopologyByExample.Wallace

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.Wallace.FusionLimit
section _Consolidated_004

/-!
# Pointwise limits of character fusions

The fusion construction produces a sequence of circle-valued homomorphisms.  Every group
element is eventually protected, so its values form a Cauchy sequence.  This file isolates the
complete metric argument: the pointwise limit is again a homomorphism, and a geometric bound on
a tail gives an explicit bound from the first point of that tail to the limit.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FusionLimit.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
one proof repaired for a `simp` normal-form change; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped ENNReal

universe u

namespace TopologyByExample.Wallace

noncomputable section

variable {G : Type u} [AddGroup G]

/-- A geometric estimate after deleting a finite initial segment implies that the original
sequence is Cauchy. -/
theorem cauchySeq_of_tail_edist_le_geometric_two
    {X : Type*} [PseudoEMetricSpace X] {u : ℕ → X}
    (N : ℕ) (C : ℝ≥0∞) (hC : C ≠ ∞)
    (hstep : ∀ n, edist (u (N + n)) (u (N + n + 1)) ≤ C / 2 ^ n) :
    CauchySeq u := by
  rw [← cauchySeq_shift N]
  apply cauchySeq_of_edist_le_geometric_two C hC
  intro n
  simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hstep n

/-- Explicit distance from the beginning of a geometrically controlled tail to its limit. -/
theorem edist_le_of_tail_geometric_two_of_tendsto
    {X : Type*} [PseudoEMetricSpace X] {u : ℕ → X} {a : X}
    (N : ℕ) (C : ℝ≥0∞)
    (hstep : ∀ n, edist (u (N + n)) (u (N + n + 1)) ≤ C / 2 ^ n)
    (hu : Tendsto u atTop (nhds a)) :
    edist (u N) a ≤ 2 * C := by
  let v : ℕ → X := fun n ↦ u (N + n)
  have hvstep : ∀ n, edist (v n) (v (n + 1)) ≤ C / 2 ^ n := by
    intro n
    simpa [v, Nat.add_assoc] using hstep n
  have hvlim : Tendsto v atTop (nhds a) := by
    exact hu.comp ((tendsto_add_atTop_nat N).congr fun n ↦ Nat.add_comm n N)
  simpa [v] using
    edist_le_of_edist_le_geometric_two_of_tendsto₀ C hvstep hvlim

/-- The pointwise limit of a pointwise-Cauchy sequence of additive characters. -/
def pointwiseLimitCharacter
    (f : ℕ → G →+ UnitAddCircle)
    (hf : ∀ x, CauchySeq (fun n ↦ f n x)) : G →+ UnitAddCircle where
  toFun x := limUnder atTop (fun n ↦ f n x)
  map_zero' := by
    apply tendsto_nhds_unique (hf 0).tendsto_limUnder
    simp
  map_add' x y := by
    apply tendsto_nhds_unique (hf (x + y)).tendsto_limUnder
    have hx := (hf x).tendsto_limUnder
    have hy := (hf y).tendsto_limUnder
    simpa only [map_add] using hx.add hy

/-- The defining sequence converges pointwise to `pointwiseLimitCharacter`. -/
theorem tendsto_pointwiseLimitCharacter
    (f : ℕ → G →+ UnitAddCircle)
    (hf : ∀ x, CauchySeq (fun n ↦ f n x)) (x : G) :
    Tendsto (fun n ↦ f n x) atTop (nhds (pointwiseLimitCharacter f hf x)) :=
  (hf x).tendsto_limUnder

end

end TopologyByExample.Wallace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.Wallace.MathlibFoundations
section _Consolidated_005

/-!
# ZFC foundations used by the Wallace construction

This file records the parts of the set-theoretic and topological construction that can be
checked directly against mathlib.  In particular, it proves the ultrafilter extension step and
the basic facts about the initial topology generated by a family of circle-valued characters.

No declaration in this file is an axiom and no proof is omitted.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/MathlibFoundations.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; proofs repaired
for Mathlib API changes (`isTopologicalAddGroup_induced`, `supTransfiniteIterate_monotone`, `letI`
replaced by `let` in proofs); the statement of `transfiniteIterate_mono` now names
`supTransfiniteIterate`, Mathlib's new name for `transfiniteIterate`; upstream's `import Mathlib`
replaced by specific Mathlib imports; no other statement changed. For this repository's linters, the
`@[simp]` attribute was removed from `finsuppAddHomOfBasis_single_one` (`simp` now proves it) and
`transfiniteIterate_mono` marked `@[nolint unusedArguments]` (its `[OrderBot J]` and `[SuccOrder J]`
arguments are no longer used after Mathlib's change but are kept).

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology
open scoped Cardinal

universe u v w

namespace TopologyByExample.Wallace

noncomputable section

/-! ## Families with the finite-intersection property -/

/-- A family of sets has the finite-intersection property when every finite subfamily has
nonempty intersection.  The empty finite subfamily is included, so this also records that the
underlying type is nonempty whenever the property holds. -/
def HasFiniteIntersectionProperty {α : Type u} (𝒜 : Set (Set α)) : Prop :=
  ∀ T : Finset (Set α), (↑T : Set (Set α)) ⊆ 𝒜 →
    (⋂₀ (↑T : Set (Set α))).Nonempty

/-- The ultrafilter lemma in the exact finite-intersection form needed in the construction. -/
theorem exists_ultrafilter_extending_fip {α : Type u} {𝒜 : Set (Set α)}
    (h𝒜 : HasFiniteIntersectionProperty 𝒜) :
    ∃ p : Ultrafilter α, 𝒜 ⊆ (p : Filter α).sets :=
  Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty 𝒜 h𝒜

/-- If a finite-intersection family contains every cofinite set, its ultrafilter extension is
free (expressed by lying below the cofinite filter in the filter order). -/
theorem exists_free_ultrafilter_extending_fip {α : Type u} {𝒜 : Set (Set α)}
    (h𝒜 : HasFiniteIntersectionProperty 𝒜)
    (hcofinite : (cofinite : Filter α).sets ⊆ 𝒜) :
    ∃ p : Ultrafilter α,
      𝒜 ⊆ (p : Filter α).sets ∧ (p : Filter α) ≤ cofinite := by
  obtain ⟨p, hp⟩ := exists_ultrafilter_extending_fip h𝒜
  refine ⟨p, hp, ?_⟩
  intro s hs
  exact hp (hcofinite hs)

/-- Any proper filter extending the cofinite filter admits a free ultrafilter refinement. -/
theorem exists_free_ultrafilter_le_filter {α : Type u} (l : Filter α) [l.NeBot]
    (hl : l ≤ cofinite) :
    ∃ p : Ultrafilter α,
      (p : Filter α) ≤ l ∧ (p : Filter α) ≤ cofinite := by
  refine ⟨Ultrafilter.of l, Ultrafilter.of_le l, ?_⟩
  exact (Ultrafilter.of_le l).trans hl

/-- A filter below the cofinite filter contains no finite set. -/
theorem finite_not_mem_of_le_cofinite {α : Type u} {l : Filter α}
    [l.NeBot] (hl : l ≤ cofinite) {s : Set α} (hs : s.Finite) : s ∉ l := by
  intro hsl
  exact compl_notMem hsl (hl hs.compl_mem_cofinite)

/-! ## Characters of a free Abelian group -/

/-- The homomorphism out of a free Abelian group determined by its values on the standard
basis. -/
def finsuppAddHomOfBasis {ι : Type u} {A : Type v} [AddCommGroup A]
    (z : ι → A) : (ι →₀ ℤ) →+ A :=
  Finsupp.liftAddHom fun i => (zmultiplesHom A) (z i)

@[simp]
theorem finsuppAddHomOfBasis_single {ι : Type u} {A : Type v} [AddCommGroup A]
    (z : ι → A) (i : ι) (n : ℤ) :
    finsuppAddHomOfBasis z (Finsupp.single i n) = n • z i := by
  simp [finsuppAddHomOfBasis]

theorem finsuppAddHomOfBasis_single_one {ι : Type u} {A : Type v} [AddCommGroup A]
    (z : ι → A) (i : ι) :
    finsuppAddHomOfBasis z (Finsupp.single i 1) = z i := by
  simp

/-! ## The initial topology generated by circle-valued characters -/

/-- The diagonal homomorphism associated to a family of characters. -/
def characterDiagonal {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) : G →+ (I → UnitAddCircle) where
  toFun x i := χ i x
  map_zero' := by ext i; simp
  map_add' x y := by ext i; simp

@[simp]
theorem characterDiagonal_apply {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) (x : G) (i : I) :
    characterDiagonal χ x i = χ i x :=
  rfl

/-- Point-separation stated at zero, the natural form for additive characters. -/
def CharactersSeparatePoints {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) : Prop :=
  ∀ x : G, (∀ i, χ i x = 0) → x = 0

theorem characterDiagonal_injective {G : Type u} {I : Type v} [AddGroup G]
    {χ : I → G →+ UnitAddCircle} (hχ : CharactersSeparatePoints χ) :
    Function.Injective (characterDiagonal χ) := by
  intro x y hxy
  apply sub_eq_zero.mp
  apply hχ (x - y)
  intro i
  have hi : χ i x = χ i y := by
    simpa only [characterDiagonal_apply] using congrFun hxy i
  rw [map_sub, hi, sub_self]

/-- The initial topology generated by all members of `χ`.  Equivalently, this is the topology
induced by the diagonal map into the corresponding power of the circle. -/
@[reducible]
def characterTopology {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) : TopologicalSpace G :=
  TopologicalSpace.induced (characterDiagonal χ) inferInstance

/-- The uniformity induced by the same diagonal map. -/
@[reducible]
def characterUniformSpace {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) : UniformSpace G :=
  UniformSpace.comap (characterDiagonal χ) inferInstance

theorem characterUniformSpace_toTopology {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    (characterUniformSpace χ).toTopologicalSpace = characterTopology χ :=
  rfl

/-- The diagonal description really is the infimum of the topologies induced by the individual
characters. -/
theorem characterTopology_eq_iInf {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    characterTopology χ =
      ⨅ i, TopologicalSpace.induced (χ i : G → UnitAddCircle) inferInstance := by
  change TopologicalSpace.induced (fun x i => χ i x) Pi.topologicalSpace = _
  exact induced_to_pi fun x i => χ i x

/-- Universal property of the initial character topology. -/
theorem le_characterTopology_iff {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) (t : TopologicalSpace G) :
    t ≤ characterTopology χ ↔
      ∀ i, @Continuous G UnitAddCircle t inferInstance (χ i) := by
  change t ≤ TopologicalSpace.induced (characterDiagonal χ) inferInstance ↔ _
  rw [← continuous_iff_le_induced]
  exact continuous_pi_iff

/-- Every generating character is continuous for the initial topology. -/
theorem continuous_character {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) (i : I) :
    @Continuous G UnitAddCircle (characterTopology χ) inferInstance (χ i) := by
  exact (le_characterTopology_iff χ (characterTopology χ)).1 le_rfl i

/-- The initial character topology is a topological group topology. -/
theorem characterTopology_isTopologicalAddGroup
    {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    @IsTopologicalAddGroup G (characterTopology χ) _ := by
  exact isTopologicalAddGroup_induced (characterDiagonal χ)

/-- A point-separating family of characters makes its initial topology Hausdorff. -/
theorem characterTopology_t2Space
    {G : Type u} {I : Type v} [AddGroup G]
    {χ : I → G →+ UnitAddCircle} (hχ : CharactersSeparatePoints χ) :
    @T2Space G (characterTopology χ) := by
  let _ : TopologicalSpace G := characterTopology χ
  exact (characterDiagonal_injective hχ).isEmbedding_induced.t2Space

/-- The diagonal map is uniformly inducing for the pulled-back uniformity. -/
theorem characterDiagonal_isUniformInducing
    {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    @IsUniformInducing G (I → UnitAddCircle)
      (characterUniformSpace χ) inferInstance (characterDiagonal χ) :=
  by
    let _ : UniformSpace G := characterUniformSpace χ
    exact ⟨rfl⟩

/-- The pulled-back character uniformity is totally bounded: it is induced from a compact
power of the circle.  This is the precise uniform-space content of precompactness here. -/
theorem characterUniformSpace_totallyBounded
    {G : Type u} {I : Type v} [AddGroup G]
    (χ : I → G →+ UnitAddCircle) :
    @TotallyBounded G (characterUniformSpace χ) Set.univ := by
  let _ : UniformSpace G := characterUniformSpace χ
  have htarget : TotallyBounded (Set.univ : Set (I → UnitAddCircle)) :=
    isCompact_univ.totallyBounded
  simpa using totallyBounded_preimage (characterDiagonal_isUniformInducing χ) htarget

/-! ## Cardinal bookkeeping for the continuum-indexed free group -/

/-- The free Abelian group on `ℝ` has cardinality continuum. -/
theorem mk_continuumFreeAbelianGroup : #(ℝ →₀ ℤ) = 𝔠 := by
  rw [Cardinal.mk_finsupp_of_infinite, Cardinal.mk_real, Cardinal.mk_int]
  exact max_eq_left Cardinal.aleph0_le_continuum

/-- The collection of all sequences in the continuum-indexed free group still has cardinality
continuum. -/
theorem mk_continuumFreeAbelianGroup_sequences : #(ℕ → (ℝ →₀ ℤ)) = 𝔠 := by
  rw [Cardinal.mk_arrow, mk_continuumFreeAbelianGroup, Cardinal.mk_nat]
  simpa only [Cardinal.lift_id] using Cardinal.continuum_power_aleph0

/-- König's theorem gives the strict uncountable cofinality of the continuum.  This is the
precise fact used to bound a countable union of supports below the initial ordinal of `𝔠`. -/
theorem aleph0_lt_cof_continuum : ℵ₀ < (𝔠 : Cardinal).ord.cof := by
  rw [← Cardinal.two_power_aleph0]
  exact Cardinal.lt_cof_ord_power le_rfl (by simp)

/-- A countable supremum of cardinals strictly below the continuum remains below the
continuum. -/
theorem iSup_nat_lt_continuum {f : ℕ → Cardinal.{0}}
    (hf : ∀ n, f n < 𝔠) : ⨆ n, f n < 𝔠 := by
  apply Cardinal.iSup_lt_of_lt_cof_ord
  · simpa only [Cardinal.mk_nat] using aleph0_lt_cof_continuum
  · exact hf

/-- Ordinal form of the same boundedness fact: countably many ordinals below the initial
ordinal of the continuum have supremum below it. -/
theorem iSup_nat_ordinal_lt_continuum {f : ℕ → Ordinal.{0}}
    (hf : ∀ n, f n < (𝔠 : Cardinal).ord) :
    ⨆ n, f n < (𝔠 : Cardinal).ord := by
  apply Ordinal.iSup_lt_of_lt_cof
  · simpa only [Cardinal.mk_nat] using aleph0_lt_cof_continuum
  · exact hf

/-- An explicit injective sequence in the free group, supported on one basis vector. -/
def basisRaySequence (r : ℝ) (n : ℕ) : ℝ →₀ ℤ :=
  Finsupp.single r (n : ℤ)

theorem basisRaySequence_injective (r : ℝ) :
    Function.Injective (basisRaySequence r) := by
  intro m n hmn
  have := congrArg (fun z : ℝ →₀ ℤ => z r) hmn
  simpa [basisRaySequence] using this

/-- Distinct basis vectors give distinct injective sequences. -/
theorem basisRaySequence_family_injective :
    Function.Injective (fun r : ℝ =>
      (⟨basisRaySequence r, basisRaySequence_injective r⟩ :
        {s : ℕ → (ℝ →₀ ℤ) // Function.Injective s})) := by
  intro r s hrs
  have hfun : basisRaySequence r = basisRaySequence s :=
    congrArg Subtype.val hrs
  have hzero := congrArg (fun q : ℕ → (ℝ →₀ ℤ) => q 1 r) hfun
  by_contra hrs'
  simp [basisRaySequence, hrs'] at hzero

/-- Hence every subtype of sequences, in particular the injective sequences used by the paper,
has cardinality at most continuum. -/
theorem mk_injective_continuumFreeAbelianGroup_sequences_le :
    #({s : ℕ → (ℝ →₀ ℤ) // Function.Injective s}) ≤ 𝔠 := by
  exact (Cardinal.mk_subtype_le _).trans_eq mk_continuumFreeAbelianGroup_sequences

/-- The injective sequences in the continuum-indexed free group have cardinality exactly
continuum. -/
theorem mk_injective_continuumFreeAbelianGroup_sequences :
    #({s : ℕ → (ℝ →₀ ℤ) // Function.Injective s}) = 𝔠 := by
  apply le_antisymm mk_injective_continuumFreeAbelianGroup_sequences_le
  rw [← Cardinal.mk_real]
  exact Cardinal.mk_le_of_injective basisRaySequence_family_injective

/-- A genuine enumeration (equivalence), not merely a cardinal upper bound, of the injective
sequences by a continuum-sized index type. -/
def injectiveSequenceEnumeration :
    ℝ ≃ {s : ℕ → (ℝ →₀ ℤ) // Function.Injective s} :=
  Classical.choice <| Cardinal.eq.mp <|
    Cardinal.mk_real.trans mk_injective_continuumFreeAbelianGroup_sequences.symm

/-! ## A continuum-sized almost-disjoint family -/

/-- A concrete node on the binary tree: a level and the values below that level. -/
abbrev BinaryTreeNode := Σ n : ℕ, Fin n → Bool

/-- The length-`n` initial segment of a binary stream. -/
def binaryPrefix (x : ℕ → Bool) (n : ℕ) : BinaryTreeNode :=
  ⟨n, fun i => x i⟩

/-- The branch through the binary tree associated to a stream. -/
def binaryBranch (x : ℕ → Bool) : Set BinaryTreeNode :=
  Set.range (binaryPrefix x)

theorem binaryPrefix_injective (x : ℕ → Bool) :
    Function.Injective (binaryPrefix x) := by
  intro m n h
  exact congrArg Sigma.fst h

/-- Every branch is infinite. -/
theorem binaryBranch_infinite (x : ℕ → Bool) : (binaryBranch x).Infinite := by
  exact Set.infinite_range_of_injective (binaryPrefix_injective x)

/-- If two branches share a node at level `n`, then their streams agree below `n`. -/
theorem eq_on_Iio_of_binaryPrefix_eq {x y : ℕ → Bool} {m n : ℕ}
    (h : binaryPrefix x m = binaryPrefix y n) :
    m = n ∧ ∀ k < m, x k = y k := by
  have hmn : m = n := congrArg Sigma.fst h
  subst n
  refine ⟨rfl, ?_⟩
  have hfun : (fun i : Fin m => x i) = fun i : Fin m => y i :=
    eq_of_heq (Sigma.mk.inj_iff.mp h).2
  intro k hk
  exact congrFun hfun ⟨k, hk⟩

/-- Distinct binary streams define branches with finite intersection. -/
theorem binaryBranch_inter_finite {x y : ℕ → Bool} (hxy : x ≠ y) :
    (binaryBranch x ∩ binaryBranch y).Finite := by
  obtain ⟨k, hk⟩ : ∃ k, x k ≠ y k := by
    simpa only [Function.ne_iff] using hxy
  refine (Set.finite_Iic k).image (binaryPrefix x) |>.subset ?_
  intro z hz
  rcases hz.1 with ⟨m, rfl⟩
  rcases hz.2 with ⟨n, hmn⟩
  have hmn' := (eq_on_Iio_of_binaryPrefix_eq hmn).1
  subst n
  refine ⟨m, ?_, rfl⟩
  by_contra hmk
  have hkm : k < m := Nat.lt_of_not_ge hmk
  exact hk ((eq_on_Iio_of_binaryPrefix_eq hmn).2 k hkm).symm

/-- The branch assignment is injective. -/
theorem binaryBranch_injective : Function.Injective binaryBranch := by
  intro x y hxy
  by_contra hne
  have hfinite := binaryBranch_inter_finite hne
  rw [hxy, inter_self] at hfinite
  exact (binaryBranch_infinite y) hfinite

/-- The concrete almost-disjoint family of binary-tree branches has cardinality continuum. -/
theorem mk_binaryBranch_family : #(Set.range binaryBranch) = 𝔠 := by
  rw [Cardinal.mk_range_eq binaryBranch binaryBranch_injective, Cardinal.mk_arrow,
    Cardinal.mk_bool, Cardinal.mk_nat]
  simp only [Cardinal.lift_id, Cardinal.two_power_aleph0]

/-- A packaged continuum-sized almost-disjoint family: every member is infinite, distinct
members have finite intersection, and the family itself has cardinality continuum. -/
theorem binaryBranch_family_spec :
    (∀ A ∈ Set.range binaryBranch, A.Infinite) ∧
    ((Set.range binaryBranch).Pairwise fun A B => (A ∩ B).Finite) ∧
    #(Set.range binaryBranch) = 𝔠 := by
  refine ⟨?_, ?_, mk_binaryBranch_family⟩
  · rintro A ⟨x, rfl⟩
    exact binaryBranch_infinite x
  · rintro A ⟨x, rfl⟩ B ⟨y, rfl⟩ hAB
    apply binaryBranch_inter_finite
    intro hxy
    exact hAB (congrArg binaryBranch hxy)

/-- The binary-tree node type used above is countable. -/
theorem binaryTreeNode_countable : Countable BinaryTreeNode :=
  inferInstance

/-- The binary-tree node type is infinite. -/
theorem binaryTreeNode_infinite : Infinite BinaryTreeNode :=
  Infinite.of_injective (binaryPrefix fun _ => false)
    (binaryPrefix_injective fun _ => false)

/-- A fixed identification of the countably infinite binary tree with `ℕ`. -/
def binaryTreeNodeEquivNat : BinaryTreeNode ≃ ℕ := by
  letI : Infinite BinaryTreeNode := binaryTreeNode_infinite
  letI : Denumerable BinaryTreeNode :=
    Denumerable.ofEncodableOfInfinite BinaryTreeNode
  exact Denumerable.eqv BinaryTreeNode

/-- The same branch family, transported to an almost-disjoint family literally on `ℕ`. -/
def binaryBranchOnNat (x : ℕ → Bool) : Set ℕ :=
  binaryTreeNodeEquivNat '' binaryBranch x

theorem binaryBranchOnNat_infinite (x : ℕ → Bool) :
    (binaryBranchOnNat x).Infinite := by
  exact (binaryBranch_infinite x).image binaryTreeNodeEquivNat.injective.injOn

theorem binaryBranchOnNat_inter_finite {x y : ℕ → Bool} (hxy : x ≠ y) :
    (binaryBranchOnNat x ∩ binaryBranchOnNat y).Finite := by
  change (binaryTreeNodeEquivNat '' binaryBranch x ∩
    binaryTreeNodeEquivNat '' binaryBranch y).Finite
  rw [← Set.image_inter binaryTreeNodeEquivNat.injective]
  exact (binaryBranch_inter_finite hxy).image binaryTreeNodeEquivNat

theorem binaryBranchOnNat_injective : Function.Injective binaryBranchOnNat :=
  binaryTreeNodeEquivNat.injective.image_injective.comp binaryBranch_injective

/-- Standard ZFC form: there is an explicit almost-disjoint family on `ℕ` of cardinality
continuum. -/
theorem binaryBranchOnNat_family_spec :
    (∀ A ∈ Set.range binaryBranchOnNat, A.Infinite) ∧
    ((Set.range binaryBranchOnNat).Pairwise fun A B => (A ∩ B).Finite) ∧
    #(Set.range binaryBranchOnNat) = 𝔠 := by
  refine ⟨?_, ?_, ?_⟩
  · rintro A ⟨x, rfl⟩
    exact binaryBranchOnNat_infinite x
  · rintro A ⟨x, rfl⟩ B ⟨y, rfl⟩ hAB
    apply binaryBranchOnNat_inter_finite
    intro hxy
    exact hAB (congrArg binaryBranchOnNat hxy)
  · rw [Cardinal.mk_range_eq binaryBranchOnNat binaryBranchOnNat_injective,
      Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
    simp only [Cardinal.lift_id, Cardinal.two_power_aleph0]

/-! ## A reusable transfinite-iteration fact -/

/-- Inflationary transfinite iteration is monotone in the ordinal-like index.  This records the
mathlib recursion principle used for monotone bookkeeping constructions. -/
@[nolint unusedArguments]
theorem transfiniteIterate_mono
    {L : Type u} [CompleteLattice L]
    {J : Type v} [LinearOrder J] [OrderBot J] [SuccOrder J] [WellFoundedLT J]
    (φ : L → L) (x : L) (hφ : ∀ y, y ≤ φ y) :
    Monotone (fun j : J => supTransfiniteIterate φ j x) :=
  supTransfiniteIterate_monotone (φ := φ) (i₀ := x) hφ

end

end TopologyByExample.Wallace

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.Wallace.NoOmegaBounded
section _Consolidated_006

/-!
# No `ω`-bounded group topology on a group mapping onto `ℤ`

`not_isOmegaBounded_of_addMonoidHom` says that if an additive group `A` has a homomorphism onto
`ℤ` (not assumed continuous), then no Hausdorff group topology on `A` is `ω`-bounded, that is,
has compact closures of all countable sets. In particular no Hausdorff group topology on a free
abelian group `I →₀ ℤ` of nonzero rank is `ω`-bounded (`finsupp_int_not_isOmegaBounded`).

The proof is an elementary argument written by the agents; no source was read for it, it may
well be known, and it is not claimed as new. Take `g` with `φ g = 1`, let `K` be the closure of
the multiples of `g`, which is compact, and put `S N = ∑_{n ≤ N} n!`. The points `S M • g` with
`M > N` lie in the compact, hence closed, set `S N • g + (N + 1)! • K`, so a cluster point `h` of
the sequence lies in each of these sets. Then `φ h ≡ S N` modulo `(N + 1)!` for every `N`, which
fails once `N ≥ 2` and `N! > |φ h|` since `N! ≤ S N ≤ 2 * N!`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0667

open Filter Topology Finset

/-- The factorial sums `∑_{n ≤ N} n!`. -/
def factSum (N : ℕ) : ℕ := ∑ n ∈ range (N + 1), n.factorial

/-- `N! ≤ ∑_{n ≤ N} n!`. -/
lemma factorial_le_factSum (N : ℕ) : N.factorial ≤ factSum N := by
  unfold factSum
  exact single_le_sum (f := fun n => n.factorial) (fun _ _ => Nat.zero_le _)
    (mem_range.2 (Nat.lt_succ_self N))

/-- `∑_{n ≤ N} n! ≤ 2 * N!`. -/
lemma factSum_le_two_mul (N : ℕ) : factSum N ≤ 2 * N.factorial := by
  induction N with
  | zero => simp [factSum]
  | succ N ih =>
    have h : factSum (N + 1) = factSum N + (N + 1).factorial := by
      simp [factSum, sum_range_succ _ (N + 1)]
    rcases N with _ | N
    · simp [factSum, sum_range_succ]
    · rw [h, Nat.factorial_succ (N + 1)]
      have : 2 * (N + 1).factorial ≤ (N + 1 + 1) * (N + 1).factorial :=
        Nat.mul_le_mul_right _ (by omega)
      nlinarith

/-- For `N < M`, `(N + 1)!` divides `∑_{n ≤ M} n! - ∑_{n ≤ N} n!`. -/
lemma factorial_dvd_factSum_sub {N M : ℕ} (h : N < M) :
    (N + 1).factorial ∣ factSum M - factSum N := by
  have hs : factSum M = factSum N + ∑ n ∈ Ico (N + 1) (M + 1), n.factorial := by
    unfold factSum
    rw [sum_range_add_sum_Ico _ (by omega)]
  rw [hs, Nat.add_sub_cancel_left]
  refine dvd_sum fun n hn => Nat.factorial_dvd_factorial ?_
  exact (mem_Ico.1 hn).1

/-- No integer is congruent to `∑_{n ≤ N} n!` modulo `(N + 1)!` for every `N`. -/
lemma not_forall_factSum_modEq (a : ℤ) :
    ¬ ∀ N : ℕ, ∃ c : ℤ, a = factSum N + ((N + 1).factorial : ℤ) * c := by
  intro hall
  set N := a.natAbs + 2 with hN
  obtain ⟨c, hc⟩ := hall N
  have h1 : (N.factorial : ℤ) ≤ factSum N := by exact_mod_cast factorial_le_factSum N
  have h2 : (factSum N : ℤ) ≤ 2 * N.factorial := by exact_mod_cast factSum_le_two_mul N
  have h3 : (N : ℤ) ≤ N.factorial := by exact_mod_cast Nat.self_le_factorial N
  have h4 : ((N + 1).factorial : ℤ) = (N + 1) * N.factorial := by
    push_cast [Nat.factorial_succ]; ring
  have habs : -(a.natAbs : ℤ) ≤ a ∧ a ≤ a.natAbs := by
    omega
  have hNa : (N : ℤ) = a.natAbs + 2 := by rw [hN]; push_cast; ring
  rw [h4] at hc
  have hF : (0 : ℤ) < N.factorial := by exact_mod_cast Nat.factorial_pos N
  rcases le_or_gt 0 c with hc0 | hc0
  · nlinarith
  · have : c ≤ -1 := by omega
    nlinarith

variable {A : Type*} [AddGroup A] [TopologicalSpace A]

/-- **No `ω`-bounded group topology on a group mapping onto `ℤ`.** If an additive group `A` has a
homomorphism `φ : A →+ ℤ` and an element `g` with `φ g = 1`, then no Hausdorff group topology on
`A` has compact closures of all countable sets. The homomorphism need not be continuous. -/
theorem not_isOmegaBounded_of_addMonoidHom [IsTopologicalAddGroup A] [T2Space A]
    (φ : A →+ ℤ) (g : A) (hg : φ g = 1) :
    ¬ ∀ C : Set A, C.Countable → IsCompact (closure C) := by
  intro hω
  set K := closure (Set.range fun q : ℤ => q • g) with hK
  have hKc : IsCompact K := hω _ (Set.countable_range _)
  have hmem : ∀ q : ℤ, q • g ∈ K := fun q => subset_closure ⟨q, rfl⟩
  set s : ℕ → A := fun M => (factSum M : ℤ) • g with hs
  obtain ⟨h, -, hh⟩ :=
    hKc.exists_mapClusterPt (f := atTop) (u := s) (tendsto_principal.2 (Eventually.of_forall
      fun M => hmem _))
  apply not_forall_factSum_modEq (φ h)
  intro N
  let T : A → A := fun k => s N + ((N + 1).factorial : ℤ) • k
  have hT : Continuous T := continuous_const.add (continuous_zsmul _)
  have hAc : IsClosed (T '' K) := (hKc.image hT).isClosed
  have hev : ∀ᶠ M in atTop, s M ∈ T '' K := by
    filter_upwards [eventually_gt_atTop N] with M hM
    obtain ⟨q, hq⟩ := factorial_dvd_factSum_sub hM
    refine ⟨(q : ℤ) • g, hmem _, ?_⟩
    have hle : factSum N ≤ factSum M :=
      sum_le_sum_of_subset (range_subset_range.2 (by omega))
    have hz : (factSum M : ℤ) = factSum N + ((N + 1).factorial : ℤ) * q := by
      have : factSum M = factSum N + (N + 1).factorial * q := by rw [← hq]; omega
      exact_mod_cast this
    simp only [T, hs, hz, add_zsmul, mul_zsmul]
  have hcl : h ∈ T '' K := by
    rw [← hAc.closure_eq]
    exact mem_closure_iff_clusterPt.2
      (ClusterPt.mono (hh : ClusterPt h (map s atTop)) (tendsto_principal.2 hev))
  obtain ⟨k, -, hk⟩ := hcl
  refine ⟨φ k, ?_⟩
  rw [← hk]
  simp [T, hs, hg]

/-- No Hausdorff group topology on a free abelian group `I →₀ ℤ` with `I` nonempty is
`ω`-bounded. -/
theorem finsupp_int_not_isOmegaBounded {I : Type*} (i : I) (t : TopologicalSpace (I →₀ ℤ))
    [@IsTopologicalAddGroup (I →₀ ℤ) t _] [@T2Space (I →₀ ℤ) t] :
    ¬ ∀ C : Set (I →₀ ℤ), C.Countable → IsCompact (closure C) :=
  not_isOmegaBounded_of_addMonoidHom (Finsupp.applyAddHom i) (Finsupp.single i 1) (by simp)


end TopologyByExample.OpenProblems.Solutions.TbeOp0667

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.Wallace.Result
section _Consolidated_007

/-!
# The Wallace semigroup deduction

This file formalizes Section 9, the final deduction of the Wallace-semigroup corollary in the
current paper under `paper/`.

The paper constructs a Hausdorff group topology on the free Abelian group and proves a
free-ultrafilter subsequence limit property.  Here that output is named
`HasWallaceLimitProperty`.  We prove from it that the nonnegative cone is Hausdorff, countably
compact, cancellative on both sides, a topological semigroup, and not a group.

Every declaration in this file is proved from its explicitly stated hypotheses.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/Result.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
the deprecated `Mathlib.Data.Real.Basic` import replaced by `Mathlib.Basic.Real.Basic`,
`letI` replaced by `let` in a proof, and in the two continuum-indexed theorems the topology
assumption on `ContinuumFreeAbelianGroup` made an implicit argument `{t : ...}` instead of an
instance argument (to satisfy the `concreteInstances` linter; the statements mean the same).

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

universe u

namespace TopologyByExample.Wallace

/-- The precise additive form of a Hausdorff Wallace semigroup.

The final conjunct says that the additive monoid has a noninvertible element, hence is not a
group.  An additive monoid is used rather than a bare semigroup because the counterexample in the
paper is the nonnegative cone and contains zero. -/
def IsWallaceSemigroup (S : Type u) [TopologicalSpace S] [AddMonoid S] : Prop :=
  ContinuousAdd S ∧ IsCancelAdd S ∧ T2Space S ∧ CountablyCompactSpace S ∧
    ∃ x : S, ¬ IsAddUnit x

/-- The existential statement of the Wallace counterexample, bundled with its topology and
additive monoid structure. -/
def WallaceCounterexampleExists : Prop :=
  ∃ (S : Type) (topology : TopologicalSpace S) (monoid : AddMonoid S),
    @IsWallaceSemigroup S topology monoid

/-- A convenient unbundled form of the accumulation-point criterion used for countable
compactness. -/
def HasInfiniteSetAccumulationProperty
    (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ B : Set X, B.Infinite → ∃ x : X, AccPt x (Filter.principal B)

/-- In a T1 space, the accumulation-point property implies countable compactness.

This invokes mathlib's standard equivalence
`isCountablyCompact_iff_infinite_subset_has_accPt`; it is not a custom compactness notion. -/
theorem countablyCompact_of_infiniteSet_accumulation
    {X : Type u} [TopologicalSpace X] [T1Space X]
    (hacc : HasInfiniteSetAccumulationProperty X) :
    CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff]
  refine isCountablyCompact_iff_infinite_subset_has_accPt.2 ?_
  intro B _hB hBinf
  obtain ⟨x, hx⟩ := hacc B hBinf
  exact ⟨x, Set.mem_univ x, hx⟩

/-- An injective sequence converging along a free ultrafilter has its limit as an accumulation
point of its range. -/
theorem accPt_range_of_free_ultrafilter_limit
    {X : Type u} [TopologicalSpace X]
    {h : ℕ → X} {p : Ultrafilter ℕ} {x : X}
    (hinj : Function.Injective h)
    (hfree : (p : Filter ℕ) ≤ cofinite)
    (htendsto : Tendsto h p (𝓝 x)) :
    AccPt x (Filter.principal (Set.range h)) := by
  have hcluster : MapClusterPt x cofinite h := htendsto.mapClusterPt.mono hfree
  refine accPt_iff_clusterPt.2 <| ClusterPt.mono hcluster <| le_inf ?_ ?_
  · exact tendsto_principal.mpr
      ((Set.finite_singleton x).preimage hinj.injOn).compl_mem_cofinite
  · exact tendsto_principal.mpr <| Eventually.of_forall fun n => ⟨n, rfl⟩

/-- The exact part of the paper's construction used by the Wallace corollary.

Every injective sequence contained in `P` has a genuine subsequence (`StrictMono φ`) converging
to a point of `P` along a free ultrafilter. -/
def HasWallaceLimitProperty
    {F : Type u} [TopologicalSpace F] [AddZeroClass F]
    (P : AddSubmonoid F) : Prop :=
  ∀ s : ℕ → F, Function.Injective s → (∀ n, s n ∈ P) →
    ∃ (φ : ℕ → ℕ) (x : F) (p : Ultrafilter ℕ),
      StrictMono φ ∧ x ∈ P ∧ (p : Filter ℕ) ≤ cofinite ∧
        Tendsto (s ∘ φ) p (𝓝 x)

/-- A limit in the ambient space is also a limit in a subspace when the sequence and its limit
lie in that subspace. -/
theorem tendsto_subtype_of_tendsto
    {X : Type u} [TopologicalSpace X] {P : Set X} {p : Filter ℕ}
    {u : ℕ → X} {x : X}
    (hu : ∀ n, u n ∈ P) (hx : x ∈ P)
    (htendsto : Tendsto u p (𝓝 x)) :
    Tendsto (fun n => (⟨u n, hu n⟩ : P)) p (𝓝 (⟨x, hx⟩ : P)) := by
  rw [Topology.IsInducing.subtypeVal.tendsto_nhds_iff]
  exact htendsto

/-- The paper's free-ultrafilter limit property gives the accumulation-point property on the
subspace `P`. -/
theorem infiniteSet_accumulation_of_wallaceLimitProperty
    {F : Type u} [TopologicalSpace F] [AddZeroClass F]
    (P : AddSubmonoid F)
    (hlimits : HasWallaceLimitProperty (F := F) P) :
    HasInfiniteSetAccumulationProperty P := by
  intro B hBinf
  let e : ℕ ↪ B := hBinf.natEmbedding
  let eP : ℕ → P := fun n => (e n : P)
  let s : ℕ → F := fun n => eP n
  have ePinj : Function.Injective eP :=
    Subtype.val_injective.comp e.injective
  have sinj : Function.Injective s :=
    Subtype.val_injective.comp ePinj
  have hsmem : ∀ n, s n ∈ P := fun n => (eP n).property
  obtain ⟨φ, x, p, hφ, hx, hfree, htendsto⟩ := hlimits s sinj hsmem
  let u : ℕ → P := fun n => ⟨s (φ n), hsmem (φ n)⟩
  have uinj : Function.Injective u :=
    ePinj.comp hφ.injective
  have utendsto : Tendsto u p (𝓝 (⟨x, hx⟩ : P)) := by
    exact tendsto_subtype_of_tendsto (fun n => hsmem (φ n)) hx htendsto
  have hacc : AccPt (⟨x, hx⟩ : P) (Filter.principal (Set.range u)) :=
    accPt_range_of_free_ultrafilter_limit uinj hfree utendsto
  refine ⟨⟨x, hx⟩, hacc.mono <| Filter.principal_mono.2 ?_⟩
  intro y hy
  obtain ⟨n, rfl⟩ := hy
  change eP (φ n) ∈ B
  exact (e (φ n)).property

/-- The algebraic witness `a ∈ P`, `-a ∉ P` is not an additive unit of the cone. -/
theorem not_isAddUnit_of_neg_not_mem
    {F : Type u} [AddCommGroup F] (P : AddSubmonoid F)
    {a : F} (ha : a ∈ P) (hneg : -a ∉ P) :
    ¬ IsAddUnit (⟨a, ha⟩ : P) := by
  intro hunit
  obtain ⟨b, hab⟩ := hunit.exists_neg
  have habF : a + (b : F) = 0 := congrArg Subtype.val hab
  apply hneg
  rw [← eq_neg_of_add_eq_zero_right habF]
  exact b.property

/-- A countably compact additive submonoid `P` of a Hausdorff Abelian group with continuous
addition is a Wallace semigroup whenever `a ∈ P` and `-a ∉ P` for some `a`. -/
theorem addSubmonoid_isWallace
    {F : Type u} [TopologicalSpace F] [AddCommGroup F]
    [ContinuousAdd F] [T2Space F]
    (P : AddSubmonoid F)
    (hcompact : CountablyCompactSpace P)
    {a : F} (ha : a ∈ P) (hneg : -a ∉ P) :
    IsWallaceSemigroup P := by
  let : CountablyCompactSpace P := hcompact
  refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  exact ⟨⟨a, ha⟩, not_isAddUnit_of_neg_not_mem P ha hneg⟩

/-- The Wallace conclusion from the exact accumulation-point hypothesis. -/
theorem addSubmonoid_isWallace_of_accumulation
    {F : Type u} [TopologicalSpace F] [AddCommGroup F]
    [ContinuousAdd F] [T2Space F]
    (P : AddSubmonoid F)
    (hacc : HasInfiniteSetAccumulationProperty P)
    {a : F} (ha : a ∈ P) (hneg : -a ∉ P) :
    IsWallaceSemigroup P :=
  addSubmonoid_isWallace P
    (countablyCompact_of_infiniteSet_accumulation hacc) ha hneg

/-- The Wallace conclusion from the free-ultrafilter limit property proved in the paper. -/
theorem addSubmonoid_isWallace_of_limitProperty
    {F : Type u} [TopologicalSpace F] [AddCommGroup F]
    [ContinuousAdd F] [T2Space F]
    (P : AddSubmonoid F)
    (hlimits : HasWallaceLimitProperty (F := F) P)
    {a : F} (ha : a ∈ P) (hneg : -a ∉ P) :
    IsWallaceSemigroup P :=
  addSubmonoid_isWallace_of_accumulation P
    (infiniteSet_accumulation_of_wallaceLimitProperty P hlimits) ha hneg

/-- The coordinatewise nonnegative cone in the free Abelian group `ι →₀ ℤ`. -/
def positiveCone (ι : Type u) : AddSubmonoid (ι →₀ ℤ) where
  carrier := {x | ∀ i, 0 ≤ x i}
  zero_mem' i := by simp
  add_mem' hx hy i := add_nonneg (hx i) (hy i)

theorem single_one_mem_positiveCone (ι : Type u) (i : ι) :
    Finsupp.single i (1 : ℤ) ∈ positiveCone ι := by
  classical
  intro j
  by_cases hij : i = j
  · subst j
    simp
  · rw [Finsupp.single_eq_of_ne (Ne.symm hij)]

theorem neg_single_one_not_mem_positiveCone (ι : Type u) (i : ι) :
    -Finsupp.single i (1 : ℤ) ∉ positiveCone ι := by
  intro h
  have hi := h i
  simp at hi

/-- The formalized Wallace deduction for a free Abelian group: if the topology has the exact
free-ultrafilter limit property constructed by the paper, its nonnegative cone is a Wallace
semigroup. -/
theorem positiveCone_isWallace_of_limitProperty
    (ι : Type u) [TopologicalSpace (ι →₀ ℤ)]
    [IsTopologicalAddGroup (ι →₀ ℤ)] [T2Space (ι →₀ ℤ)]
    (i : ι)
    (hlimits : HasWallaceLimitProperty (F := ι →₀ ℤ) (positiveCone ι)) :
    IsWallaceSemigroup (positiveCone ι) :=
  addSubmonoid_isWallace_of_limitProperty (positiveCone ι) hlimits
    (single_one_mem_positiveCone ι i) (neg_single_one_not_mem_positiveCone ι i)

/-- A concrete index type of cardinality continuum for the free Abelian group in the paper. -/
abbrev ContinuumFreeAbelianGroup := ℝ →₀ ℤ

/-- The nonnegative cone in the free Abelian group indexed by the continuum. -/
abbrev continuumPositiveCone : AddSubmonoid ContinuumFreeAbelianGroup :=
  positiveCone ℝ

/-- The corollary in its concrete continuum-indexed form.

The hypothesis is precisely the construction-specific property supplied by the main theorem of
the paper; the entire deduction after that point is proved here. -/
theorem continuumPositiveCone_isWallace_of_limitProperty
    {t : TopologicalSpace ContinuumFreeAbelianGroup}
    [IsTopologicalAddGroup ContinuumFreeAbelianGroup]
    [T2Space ContinuumFreeAbelianGroup]
    (hlimits : HasWallaceLimitProperty
      (F := ContinuumFreeAbelianGroup) continuumPositiveCone) :
    IsWallaceSemigroup continuumPositiveCone :=
  positiveCone_isWallace_of_limitProperty ℝ (0 : ℝ) hlimits

/-- Existential form of the Wallace conclusion from a Hausdorff topological group structure and
the construction-specific limit property supplied by the paper. -/
theorem wallaceCounterexampleExists_of_limitProperty
    {t : TopologicalSpace ContinuumFreeAbelianGroup}
    [IsTopologicalAddGroup ContinuumFreeAbelianGroup]
    [T2Space ContinuumFreeAbelianGroup]
    (hlimits : HasWallaceLimitProperty
      (F := ContinuumFreeAbelianGroup) continuumPositiveCone) :
    WallaceCounterexampleExists := by
  refine ⟨continuumPositiveCone, inferInstance, inferInstance, ?_⟩
  exact continuumPositiveCone_isWallace_of_limitProperty hlimits

end TopologyByExample.Wallace

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.Wallace.SeparationInterface
section _Consolidated_008

/-!
# Minimal construction interface for the Wallace counterexample

The construction supplies characters compatible with all prescribed ultrafilter limits and
separating the points of the free group.  For the Wallace corollary it is enough that, for every
nonzero element `x`, one compatible character does not annihilate `x`.  This file isolates
precisely that output.

No topology on the free Abelian group and no compactness conclusion is stored in
`SeparationPackage`; both are derived below from its algebraic and filter-theoretic fields.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/SeparationInterface.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; proofs repaired
for Mathlib API changes (`isTopologicalAddGroup_induced`, `simp` normal forms, `letI` replaced by
`let`) and the projection `.1` written `.val` (also in the structure field `character_limit`, which
is the same term); no statement changed. For this repository's linters, docstrings were added to the
fields of `SeparationPackage`.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

universe u

namespace TopologyByExample.Wallace

noncomputable section

/-- An injective sequence bundled with the proof of injectivity. -/
def InjectiveSequence' (G : Type u) :=
  {s : ℕ → G // Function.Injective s}

/--
The minimal post-fusion data needed for Wallace's problem.

The difficult construction must supply the coding, the prepared subsequences and free
ultrafilters, and a compatible separating character for every nonzero element.  The structure
does not assume any topology or compactness property of the free Abelian group.
-/
structure SeparationPackage (I : Type u) where
  /-- The type of codes. -/
  Code : Type u
  /-- The codes enumerate the injective sequences in `I →₀ ℤ`. -/
  codeEquiv : Code ≃ InjectiveSequence' (I →₀ ℤ)
  /-- The coordinate attached to each code. -/
  codeIndex : Code → I
  /-- The subsequence selected for each code. -/
  subsequence : Code → ℕ → ℕ
  subsequence_strictMono : ∀ c, StrictMono (subsequence c)
  /-- The ultrafilter attached to each code. -/
  ultrafilter : Code → Ultrafilter ℕ
  ultrafilter_free : ∀ c, (ultrafilter c : Filter ℕ) ≤ cofinite
  /-- The character attached to each nonzero element. -/
  character : {x : I →₀ ℤ // x ≠ 0} → (I →₀ ℤ) →+ UnitAddCircle
  character_self_ne_zero : ∀ x, character x x ≠ 0
  character_limit :
    ∀ (c : Code) (x : {x : I →₀ ℤ // x ≠ 0}),
      Tendsto
        (fun n ↦ character x ((codeEquiv c).val (subsequence c n)))
        (ultrafilter c)
        (nhds (character x (Finsupp.single (codeIndex c) (1 : ℤ))))

namespace SeparationPackage

variable {I : Type u}

/-- Simultaneous evaluation by all compatible separating characters. -/
def evaluation (C : SeparationPackage I) :
    (I →₀ ℤ) →+ ({x : I →₀ ℤ // x ≠ 0} → UnitAddCircle) where
  toFun y x := C.character x y
  map_zero' := by
    funext x
    exact map_zero (C.character x)
  map_add' x y := by
    funext z
    exact map_add (C.character z) x y

/-- The initial topology induced by the compatible separating characters. -/
@[reducible] def initialTopology (C : SeparationPackage I) :
    TopologicalSpace (I →₀ ℤ) :=
  TopologicalSpace.induced C.evaluation inferInstance

theorem evaluation_injective (C : SeparationPackage I) :
    Function.Injective C.evaluation := by
  intro x y hxy
  by_contra hne
  have hsub : x - y ≠ 0 := sub_ne_zero.mpr hne
  let z : {z : I →₀ ℤ // z ≠ 0} := ⟨x - y, hsub⟩
  have hz := C.character_self_ne_zero z
  apply hz
  rw [map_sub]
  have hcoord : C.character z x = C.character z y := congrFun hxy z
  rw [hcoord, sub_self]

theorem initial_isTopologicalAddGroup (C : SeparationPackage I) :
    @IsTopologicalAddGroup (I →₀ ℤ) C.initialTopology _ := by
  exact isTopologicalAddGroup_induced C.evaluation

theorem initial_t2Space (C : SeparationPackage I) :
    @T2Space (I →₀ ℤ) C.initialTopology := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  exact C.evaluation_injective.isEmbedding_induced.t2Space

/-- The prepared subsequence converges to its prescribed basis point in the initial topology. -/
theorem prepared_tendsto_basis (C : SeparationPackage I) (c : C.Code) :
    Tendsto
      (fun n ↦ (C.codeEquiv c).val (C.subsequence c n))
      (C.ultrafilter c)
      (@nhds (I →₀ ℤ) C.initialTopology
        (Finsupp.single (C.codeIndex c) (1 : ℤ))) := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  have hinducing : IsInducing C.evaluation := ⟨rfl⟩
  refine hinducing.tendsto_nhds_iff.mpr ?_
  refine tendsto_pi_nhds.2 fun x ↦ ?_
  simpa [evaluation, Function.comp_def] using C.character_limit c x

/-- The package supplies the exact free-ultrafilter limit property used by the cone argument. -/
theorem positiveCone_hasWallaceLimitProperty (C : SeparationPackage I) :
    @HasWallaceLimitProperty (I →₀ ℤ) C.initialTopology _ (positiveCone I) := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  intro s hs _hscone
  let encoded : InjectiveSequence' (I →₀ ℤ) := ⟨s, hs⟩
  let c : C.Code := C.codeEquiv.symm encoded
  have hcoded : (C.codeEquiv c).val = s := by
    exact congrArg Subtype.val (C.codeEquiv.apply_symm_apply encoded)
  refine ⟨C.subsequence c, Finsupp.single (C.codeIndex c) 1, C.ultrafilter c,
    C.subsequence_strictMono c, single_one_mem_positiveCone I (C.codeIndex c),
    C.ultrafilter_free c, ?_⟩
  rw [← hcoded]
  exact C.prepared_tendsto_basis c

/-- A minimal construction package yields a Hausdorff group topology with the Wallace limit
property on the nonnegative cone. -/
theorem exists_initialTopology_with_wallaceLimitProperty (C : SeparationPackage I) :
    ∃ topology : TopologicalSpace (I →₀ ℤ),
      @IsTopologicalAddGroup (I →₀ ℤ) topology _ ∧
      @T2Space (I →₀ ℤ) topology ∧
      @HasWallaceLimitProperty (I →₀ ℤ) topology _ (positiveCone I) := by
  exact ⟨C.initialTopology, C.initial_isTopologicalAddGroup, C.initial_t2Space,
    C.positiveCone_hasWallaceLimitProperty⟩

/-- Once the genuinely constructed package is available on a nonempty index type, the Wallace
counterexample follows with no further hypotheses. -/
theorem wallaceCounterexampleExists {I : Type} (C : SeparationPackage I) [Nonempty I] :
    WallaceCounterexampleExists := by
  let topology : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  let : TopologicalSpace (I →₀ ℤ) := topology
  let : IsTopologicalAddGroup (I →₀ ℤ) := C.initial_isTopologicalAddGroup
  let : T2Space (I →₀ ℤ) := C.initial_t2Space
  let i : I := Classical.choice inferInstance
  refine ⟨positiveCone I, inferInstance, inferInstance, ?_⟩
  exact positiveCone_isWallace_of_limitProperty I i C.positiveCone_hasWallaceLimitProperty

end SeparationPackage

end

end TopologyByExample.Wallace

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.Wallace.NontrivialSequences
section _Consolidated_009

/-!
# Excluding nontrivial convergent sequences

The separating package constructed for the Wallace semigroup has a stronger consequence than
point separation.  Every injective sequence has a genuine subsequence which converges, along a
free ultrafilter, to a nonzero basis vector.  In a Hausdorff topological group this rules out
convergence of the original injective sequence: after translation by its alleged limit, the
same subsequence would converge to zero along the free ultrafilter.

This observation avoids any separate oscillating-marker construction.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/NontrivialSequences.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
proofs repaired for Mathlib API changes (`Set.Finite.sdiff`, `simp`
normal forms, `letI` replaced by `let`) and the projection `.1` written `.val`; no statement
changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

universe u

namespace TopologyByExample.Wallace

noncomputable section

/-- Every injective sequence has a strictly reindexed subsequence with a nonzero limit along a
free ultrafilter. -/
def HasNonzeroLimitProperty
    (G : Type u) [TopologicalSpace G] [Zero G] : Prop :=
  ∀ s : ℕ → G, Function.Injective s →
    ∃ (φ : ℕ → ℕ) (x : G) (p : Ultrafilter ℕ),
      StrictMono φ ∧ x ≠ 0 ∧ (p : Filter ℕ) ≤ cofinite ∧
        Tendsto (s ∘ φ) p (nhds x)

/-- A separation package has the nonzero ultrafilter-limit property: its prescribed limit is
the fresh basis vector attached to the code of the sequence. -/
theorem SeparationPackage.hasNonzeroLimitProperty
    {I : Type u} (C : SeparationPackage I) :
    @HasNonzeroLimitProperty (I →₀ ℤ) C.initialTopology _ := by
  intro s hs
  let encoded : InjectiveSequence' (I →₀ ℤ) := ⟨s, hs⟩
  let c : C.Code := C.codeEquiv.symm encoded
  have hcoded : (C.codeEquiv c).val = s := by
    exact congrArg Subtype.val (C.codeEquiv.apply_symm_apply encoded)
  refine ⟨C.subsequence c, Finsupp.single (C.codeIndex c) 1, C.ultrafilter c,
    C.subsequence_strictMono c, ?_, C.ultrafilter_free c, ?_⟩
  · exact Finsupp.single_ne_zero.mpr one_ne_zero
  · rw [← hcoded]
    exact C.prepared_tendsto_basis c

/-- In a Hausdorff topological group, the nonzero ultrafilter-limit property prevents every
injective sequence from converging. -/
theorem no_injective_sequence_converges_of_nonzeroLimitProperty
    {G : Type u} [TopologicalSpace G] [AddGroup G]
    [IsTopologicalAddGroup G] [T2Space G]
    (hlimits : HasNonzeroLimitProperty G) :
    ∀ s : ℕ → G, Function.Injective s →
      ¬ ∃ x : G, Tendsto s atTop (nhds x) := by
  intro s hs
  rintro ⟨x, hsx⟩
  let t : ℕ → G := fun n ↦ s n - x
  have htinj : Function.Injective t := by
    intro m n hmn
    have h := congrArg (fun z : G ↦ z + x) hmn
    apply hs
    simpa [t] using h
  obtain ⟨φ, y, p, hφ, hy, hfree, hpy⟩ := hlimits t htinj
  have ht0 : Tendsto t atTop (nhds 0) := by
    simpa [t] using hsx.sub
      (tendsto_const_nhds : Tendsto (fun _ : ℕ ↦ x) atTop (nhds x))
  have hsub0 : Tendsto (t ∘ φ) atTop (nhds 0) :=
    ht0.comp hφ.tendsto_atTop
  have hfree' : (p : Filter ℕ) ≤ atTop := by
    simpa only [Nat.cofinite_eq_atTop] using hfree
  have hp0 : Tendsto (t ∘ φ) p (nhds 0) := hsub0.mono_left hfree'
  exact hy (tendsto_nhds_unique hpy hp0)

/-- The nonzero limits supplied by a separation package rule out convergence of every injective
sequence in its initial topology. -/
theorem SeparationPackage.no_injective_sequence_converges
    {I : Type u} (C : SeparationPackage I) :
    ∀ s : ℕ → (I →₀ ℤ), Function.Injective s →
      ¬ ∃ x : I →₀ ℤ,
        Tendsto s atTop (@nhds (I →₀ ℤ) C.initialTopology x) := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  let : IsTopologicalAddGroup (I →₀ ℤ) := C.initial_isTopologicalAddGroup
  let : T2Space (I →₀ ℤ) := C.initial_t2Space
  exact no_injective_sequence_converges_of_nonzeroLimitProperty
    C.hasNonzeroLimitProperty

/-- Any sequence with infinite range has a strictly reindexed injective subsequence. -/
theorem exists_injective_subsequence_of_infinite_range
    {X : Type u} {s : ℕ → X} (hinf : (Set.range s).Infinite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Function.Injective (s ∘ φ) := by
  let e : ℕ ↪ Set.range s := hinf.natEmbedding
  let pick : ℕ → ℕ := fun n ↦ Classical.choose (e n).property
  have hpick : ∀ n, s (pick n) = e n := fun n ↦ Classical.choose_spec (e n).property
  have hpickinj : Function.Injective pick := by
    intro m n hmn
    apply e.injective
    apply Subtype.val_injective
    rw [← hpick m, ← hpick n, hmn]
  have hrange : (Set.range pick).Infinite := Set.infinite_range_of_injective hpickinj
  let φ : ℕ → ℕ := Nat.nth (fun k ↦ k ∈ Set.range pick)
  have hφ : StrictMono φ := Nat.nth_strictMono hrange
  refine ⟨φ, hφ, ?_⟩
  intro m n hmn
  have hm : φ m ∈ Set.range pick := Nat.nth_mem_of_infinite hrange m
  have hn : φ n ∈ Set.range pick := Nat.nth_mem_of_infinite hrange n
  obtain ⟨i, hi⟩ := hm
  obtain ⟨j, hj⟩ := hn
  have heij : e i = e j := by
    apply Subtype.val_injective
    rw [← hpick i, ← hpick j, hi, hj]
    exact hmn
  have hij : i = j := e.injective heij
  apply hφ.injective
  rw [← hi, ← hj, hij]

/-- In a T1 space where no injective sequence converges, every convergent sequence is eventually
equal to its limit. -/
theorem eventually_eq_limit_of_no_injective_sequence_converges
    {X : Type u} [TopologicalSpace X] [T1Space X]
    (hno : ∀ s : ℕ → X, Function.Injective s →
      ¬ ∃ x : X, Tendsto s atTop (nhds x))
    {s : ℕ → X} {x : X} (hs : Tendsto s atTop (nhds x)) :
    ∀ᶠ n in atTop, s n = x := by
  by_cases hfinite : (Set.range s).Finite
  · let A : Set X := Set.range s \ {x}
    have hA : A.Finite := hfinite.sdiff
    have hAc : IsClosed A := hA.isClosed
    have hxA : x ∈ Aᶜ := by simp [A]
    have hnhds : Aᶜ ∈ nhds x := hAc.isOpen_compl.mem_nhds hxA
    filter_upwards [hs.eventually hnhds] with n hn
    have hrange : s n ∈ Set.range s := Set.mem_range_self n
    by_contra hne
    exact hn ⟨hrange, by simpa using hne⟩
  · have hinf : (Set.range s).Infinite := hfinite
    obtain ⟨φ, hφ, hinj⟩ := exists_injective_subsequence_of_infinite_range hinf
    exact ((hno (s ∘ φ) hinj) ⟨x, hs.comp hφ.tendsto_atTop⟩).elim

/-- Consequently every convergent sequence in the initial topology of a separation package is
eventually constant at its limit. -/
theorem SeparationPackage.every_convergent_sequence_eventually_constant
    {I : Type u} (C : SeparationPackage I)
    {s : ℕ → (I →₀ ℤ)} {x : I →₀ ℤ}
    (hs : Tendsto s atTop (@nhds (I →₀ ℤ) C.initialTopology x)) :
    ∀ᶠ n in atTop, s n = x := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  let : IsTopologicalAddGroup (I →₀ ℤ) := C.initial_isTopologicalAddGroup
  let : T2Space (I →₀ ℤ) := C.initial_t2Space
  exact eventually_eq_limit_of_no_injective_sequence_converges
    C.no_injective_sequence_converges hs

end

end TopologyByExample.Wallace

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.Wallace.FullTopology
section _Consolidated_010

/-!
# Full topological consequences of the character construction

This file isolates the exact output needed to obtain the group theorem, rather than only its
nonnegative-cone consequence.  A `FullCharacterPackage` codes every injective sequence, assigns
it a genuine subsequence and a free ultrafilter, and supplies a point-separating family of
circle-valued characters for which that subsequence has a prescribed nonzero limit.

The initial topology of such a package is Hausdorff, is a group topology, is countably compact,
and has no non-eventually-constant convergent sequences.  Its canonical induced uniformity is
totally bounded, which is the uniform formulation of precompactness used here.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FullTopology.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; proofs repaired
for Mathlib API changes (`isTopologicalAddGroup_induced`, `simp` normal forms, `letI` replaced by
`let`) and the projection `.1` written `.val` (also in the structure field `character_limit`, which
is the same term); no statement changed. For this repository's linters, docstrings were added to the
fields of `FullCharacterPackage` and to `SeparationPackage.initialUniformSpace`.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

universe u v

namespace TopologyByExample.Wallace

noncomputable section

/-! ## Countable compactness from the nonzero-limit property -/

/-- The nonzero ultrafilter-limit property gives an accumulation point for every infinite set. -/
theorem infiniteSet_accumulation_of_nonzero_ultrafilter_limits
    {X : Type u} [TopologicalSpace X] [Zero X]
    (hlimits : HasNonzeroLimitProperty X) :
    HasInfiniteSetAccumulationProperty X := by
  intro B hBinf
  let e : ℕ ↪ B := hBinf.natEmbedding
  let s : ℕ → X := fun n ↦ e n
  have sinj : Function.Injective s := Subtype.val_injective.comp e.injective
  obtain ⟨φ, x, p, hφ, _hx, hfree, htendsto⟩ := hlimits s sinj
  have uinj : Function.Injective (s ∘ φ) := sinj.comp hφ.injective
  have hacc : AccPt x (Filter.principal (Set.range (s ∘ φ))) :=
    accPt_range_of_free_ultrafilter_limit uinj hfree htendsto
  refine ⟨x, hacc.mono <| Filter.principal_mono.2 ?_⟩
  intro y hy
  obtain ⟨n, rfl⟩ := hy
  exact (e (φ n)).property

/-- In a `T₁` space, the package's ultrafilter limits imply countable compactness. -/
theorem countablyCompact_of_nonzero_ultrafilter_limits
    {X : Type u} [TopologicalSpace X] [Zero X] [T1Space X]
    (hlimits : HasNonzeroLimitProperty X) :
    CountablyCompactSpace X :=
  countablyCompact_of_infiniteSet_accumulation
    (infiniteSet_accumulation_of_nonzero_ultrafilter_limits hlimits)

/-! ## A group-independent character package -/

/-- The exact character data from which all conclusions of the group theorem follow.  This
interface applies without change to free Abelian groups and rational vector groups. -/
structure FullCharacterPackage (G : Type u) [AddCommGroup G] where
  /-- The type of codes. -/
  Code : Type v
  /-- The codes enumerate the injective sequences in `G`. -/
  codeEquiv : Code ≃ InjectiveSequence' G
  /-- The subsequence selected for each code. -/
  subsequence : Code → ℕ → ℕ
  subsequence_strictMono : ∀ c, StrictMono (subsequence c)
  /-- The ultrafilter attached to each code. -/
  ultrafilter : Code → Ultrafilter ℕ
  ultrafilter_free : ∀ c, (ultrafilter c : Filter ℕ) ≤ cofinite
  /-- The ultrafilter limit attached to each code. -/
  limitPoint : Code → G
  limitPoint_ne_zero : ∀ c, limitPoint c ≠ 0
  /-- The index type of the character family. -/
  CharacterIndex : Type v
  /-- The character family. -/
  character : CharacterIndex → G →+ UnitAddCircle
  character_detects : ∀ x : G, x ≠ 0 → ∃ j, character j x ≠ 0
  character_limit :
    ∀ (c : Code) (j : CharacterIndex),
      Tendsto
        (fun n ↦ character j ((codeEquiv c).val (subsequence c n)))
        (ultrafilter c)
        (𝓝 (character j (limitPoint c)))

namespace FullCharacterPackage

variable {G : Type u} [AddCommGroup G]

/-- Simultaneous evaluation by all characters in the package. -/
def evaluation (C : FullCharacterPackage G) :
    G →+ (C.CharacterIndex → UnitAddCircle) where
  toFun x j := C.character j x
  map_zero' := by ext j; simp
  map_add' x y := by ext j; simp

/-- The initial topology generated by the package's characters. -/
@[reducible] def initialTopology (C : FullCharacterPackage G) : TopologicalSpace G :=
  TopologicalSpace.induced C.evaluation inferInstance

/-- The uniformity pulled back from the compact power of the circle. -/
@[reducible] def initialUniformSpace (C : FullCharacterPackage G) : UniformSpace G :=
  UniformSpace.comap C.evaluation inferInstance

theorem initialUniformSpace_toTopology (C : FullCharacterPackage G) :
    C.initialUniformSpace.toTopologicalSpace = C.initialTopology := rfl

/-- The pulled-back uniformity is the canonical uniform group structure induced by the diagonal
homomorphism. -/
theorem initial_isUniformAddGroup (C : FullCharacterPackage G) :
    @IsUniformAddGroup G C.initialUniformSpace _ :=
  IsUniformAddGroup.comap C.evaluation

theorem evaluation_injective (C : FullCharacterPackage G) :
    Function.Injective C.evaluation := by
  intro x y hxy
  apply sub_eq_zero.mp
  by_contra hsub
  obtain ⟨j, hj⟩ := C.character_detects (x - y) hsub
  apply hj
  rw [map_sub]
  have hcoord : C.character j x = C.character j y := congrFun hxy j
  rw [hcoord, sub_self]

theorem initial_isTopologicalAddGroup (C : FullCharacterPackage G) :
    @IsTopologicalAddGroup G C.initialTopology _ :=
  isTopologicalAddGroup_induced C.evaluation

theorem initial_t2Space (C : FullCharacterPackage G) :
    @T2Space G C.initialTopology := by
  let : TopologicalSpace G := C.initialTopology
  exact C.evaluation_injective.isEmbedding_induced.t2Space

/-- The selected subsequence converges to its prescribed point in the initial topology. -/
theorem prepared_tendsto_limitPoint (C : FullCharacterPackage G) (c : C.Code) :
    Tendsto
      (fun n ↦ (C.codeEquiv c).val (C.subsequence c n))
      (C.ultrafilter c)
      (@nhds G C.initialTopology (C.limitPoint c)) := by
  let : TopologicalSpace G := C.initialTopology
  have hinducing : IsInducing C.evaluation := ⟨rfl⟩
  refine hinducing.tendsto_nhds_iff.mpr ?_
  refine tendsto_pi_nhds.2 fun j ↦ ?_
  simpa [evaluation, Function.comp_def] using C.character_limit c j

theorem hasNonzeroLimitProperty (C : FullCharacterPackage G) :
    @HasNonzeroLimitProperty G C.initialTopology _ := by
  intro s hs
  let encoded : InjectiveSequence' G := ⟨s, hs⟩
  let c : C.Code := C.codeEquiv.symm encoded
  have hcoded : (C.codeEquiv c).val = s :=
    congrArg Subtype.val (C.codeEquiv.apply_symm_apply encoded)
  refine ⟨C.subsequence c, C.limitPoint c, C.ultrafilter c,
    C.subsequence_strictMono c, C.limitPoint_ne_zero c,
    C.ultrafilter_free c, ?_⟩
  rw [← hcoded]
  exact C.prepared_tendsto_limitPoint c

theorem initial_countablyCompactSpace (C : FullCharacterPackage G) :
    @CountablyCompactSpace G C.initialTopology := by
  let : TopologicalSpace G := C.initialTopology
  let : T2Space G := C.initial_t2Space
  exact countablyCompact_of_nonzero_ultrafilter_limits
    C.hasNonzeroLimitProperty

theorem initial_noInjectiveConvergentSequences (C : FullCharacterPackage G) :
    ∀ s : ℕ → G, Function.Injective s →
      ¬ ∃ x : G, Tendsto s atTop (@nhds G C.initialTopology x) := by
  let : TopologicalSpace G := C.initialTopology
  let : IsTopologicalAddGroup G := C.initial_isTopologicalAddGroup
  let : T2Space G := C.initial_t2Space
  exact no_injective_sequence_converges_of_nonzeroLimitProperty
    C.hasNonzeroLimitProperty

theorem initial_onlyEventuallyConstantConvergentSequences
    (C : FullCharacterPackage G) :
    ∀ (s : ℕ → G) (x : G),
      Tendsto s atTop (@nhds G C.initialTopology x) →
        ∀ᶠ n in atTop, s n = x := by
  let : TopologicalSpace G := C.initialTopology
  let : T2Space G := C.initial_t2Space
  intro s x hs
  exact eventually_eq_limit_of_no_injective_sequence_converges
    C.initial_noInjectiveConvergentSequences hs

/-- The induced uniformity is totally bounded because the target is a compact power of the
circle. -/
theorem initial_totallyBounded (C : FullCharacterPackage G) :
    @TotallyBounded G C.initialUniformSpace Set.univ := by
  let : UniformSpace G := C.initialUniformSpace
  have hinducing : IsUniformInducing C.evaluation := ⟨rfl⟩
  have htarget : TotallyBounded
      (Set.univ : Set (C.CharacterIndex → UnitAddCircle)) :=
    isCompact_univ.totallyBounded
  simpa using totallyBounded_preimage hinducing htarget

end FullCharacterPackage

/-! ## The package already constructed for the free Abelian group -/

namespace SeparationPackage

variable {I : Type u}

/-- Regard the existing free-Abelian separation package as a full character package. -/
def toFullCharacterPackage (C : SeparationPackage I) :
    FullCharacterPackage (I →₀ ℤ) where
  Code := C.Code
  codeEquiv := C.codeEquiv
  subsequence := C.subsequence
  subsequence_strictMono := C.subsequence_strictMono
  ultrafilter := C.ultrafilter
  ultrafilter_free := C.ultrafilter_free
  limitPoint c := Finsupp.single (C.codeIndex c) 1
  limitPoint_ne_zero _ := Finsupp.single_ne_zero.mpr one_ne_zero
  CharacterIndex := {x : I →₀ ℤ // x ≠ 0}
  character := C.character
  character_detects x hx := ⟨⟨x, hx⟩, C.character_self_ne_zero ⟨x, hx⟩⟩
  character_limit := C.character_limit

theorem full_initialTopology_eq (C : SeparationPackage I) :
    C.toFullCharacterPackage.initialTopology = C.initialTopology := rfl

theorem initial_countablyCompactSpace (C : SeparationPackage I) :
    @CountablyCompactSpace (I →₀ ℤ) C.initialTopology := by
  rw [← C.full_initialTopology_eq]
  exact C.toFullCharacterPackage.initial_countablyCompactSpace

theorem initial_noInjectiveConvergentSequences (C : SeparationPackage I) :
    ∀ s : ℕ → (I →₀ ℤ), Function.Injective s →
      ¬ ∃ x : I →₀ ℤ,
        Tendsto s atTop (@nhds (I →₀ ℤ) C.initialTopology x) := by
  rw [← C.full_initialTopology_eq]
  exact C.toFullCharacterPackage.initial_noInjectiveConvergentSequences

theorem initial_onlyEventuallyConstantConvergentSequences
    (C : SeparationPackage I) :
    ∀ (s : ℕ → (I →₀ ℤ)) (x : I →₀ ℤ),
      Tendsto s atTop (@nhds (I →₀ ℤ) C.initialTopology x) →
        ∀ᶠ n in atTop, s n = x := by
  rw [← C.full_initialTopology_eq]
  exact C.toFullCharacterPackage.initial_onlyEventuallyConstantConvergentSequences

/-- The uniform structure induced by the characters of the package. -/
@[reducible] def initialUniformSpace (C : SeparationPackage I) :
    UniformSpace (I →₀ ℤ) :=
  C.toFullCharacterPackage.initialUniformSpace

theorem initialUniformSpace_toTopology (C : SeparationPackage I) :
    C.initialUniformSpace.toTopologicalSpace = C.initialTopology := by
  exact C.toFullCharacterPackage.initialUniformSpace_toTopology

theorem initial_isUniformAddGroup (C : SeparationPackage I) :
    @IsUniformAddGroup (I →₀ ℤ) C.initialUniformSpace _ :=
  C.toFullCharacterPackage.initial_isUniformAddGroup

theorem initial_totallyBounded (C : SeparationPackage I) :
    @TotallyBounded (I →₀ ℤ) C.initialUniformSpace Set.univ :=
  C.toFullCharacterPackage.initial_totallyBounded

end SeparationPackage

/-! ## Publication-level theorem interfaces -/

/-- The exact topological conclusion shared by the free-Abelian and rational-vector-group
results.  Total boundedness is stated for a compatible uniformity inducing the displayed
topology. -/
def HasMainGroupTopology (G : Type u) [AddCommGroup G] : Prop :=
  ∃ (topology : TopologicalSpace G) (uniformity : UniformSpace G),
    uniformity.toTopologicalSpace = topology ∧
    @IsUniformAddGroup G uniformity _ ∧
    @IsTopologicalAddGroup G topology _ ∧
    @T2Space G topology ∧
    @CountablyCompactSpace G topology ∧
    @TotallyBounded G uniformity Set.univ ∧
    (∀ (s : ℕ → G) (x : G),
      Tendsto s atTop (@nhds G topology x) → ∀ᶠ n in atTop, s n = x)

/-- A full character package proves the complete group-topology conclusion. -/
theorem FullCharacterPackage.hasMainGroupTopology
    {G : Type u} [AddCommGroup G] (C : FullCharacterPackage G) :
    HasMainGroupTopology G := by
  refine ⟨C.initialTopology, C.initialUniformSpace,
    C.initialUniformSpace_toTopology, C.initial_isUniformAddGroup,
    C.initial_isTopologicalAddGroup,
    C.initial_t2Space, C.initial_countablyCompactSpace,
    C.initial_totallyBounded,
    C.initial_onlyEventuallyConstantConvergentSequences⟩

/-- Exact statement of the free-Abelian group theorem for an arbitrary index type. -/
abbrev FreeAbelianGroupConclusion (I : Type u) : Prop :=
  HasMainGroupTopology (I →₀ ℤ)

/-- Exact statement of the rational-vector-group proposition for an arbitrary index type. -/
abbrev RationalVectorGroupConclusion (I : Type u) : Prop :=
  HasMainGroupTopology (I →₀ ℚ)

theorem SeparationPackage.freeAbelianGroupConclusion
    {I : Type u} (C : SeparationPackage I) :
    FreeAbelianGroupConclusion I :=
  C.toFullCharacterPackage.hasMainGroupTopology

/-- Once the construction is instantiated on the rational direct sum, the rational proposition
follows through exactly the same topology argument. -/
theorem FullCharacterPackage.rationalVectorGroupConclusion
    {I : Type u} (C : FullCharacterPackage (I →₀ ℚ)) :
    RationalVectorGroupConclusion I :=
  C.hasMainGroupTopology

end

end TopologyByExample.Wallace

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.Wallace.TriangularPreprocess
section _Consolidated_011

/-!
# Triangular coding and block preprocessing

This file supplies the unconditional set-theoretic bookkeeping that precedes the character
construction.  The index set is the canonical well-order of cardinality continuum.  All
injective sequences in the corresponding free Abelian group are coded, and their codes are
assigned distinct indices strictly above every coordinate in the sequence.  The second half of
the file constructs a genuine subsequence whose prescribed finite blocks are bounded-independent.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/TriangularPreprocess.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; proofs repaired
for Mathlib API changes (renamed lemmas, `simp` normal forms, non-exposed `Nat.find`) and numeric
projections replaced by named ones; `exists_lt_next_blockStart` made public (with a docstring)
because the exposed definition `blockOf` uses it; no statement changed. For this repository's
linters, docstrings were added to `triangularSequence`, the fields of `BlockSelectionState`,
`initialBlockSelectionState`, `excludedAt` and `blockSelectionStep`, and the `@[simp]` attribute
removed from `mk_continuumIndex` (`simp` now proves it).

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.Wallace
namespace TriangularPreprocess

noncomputable section

/-! ## The continuum initial ordinal and its free group -/

/-- The canonical well-ordered index type of cardinality continuum. -/
abbrev ContinuumIndex := (Cardinal.ord (𝔠 : Cardinal.{0})).ToType

/-- The free Abelian group on the canonical continuum index. -/
abbrev ContinuumFreeGroup := ContinuumIndex →₀ ℤ

/-- The type of all injective sequences in the free group. -/
abbrev InjectiveSequences :=
  {s : ℕ → ContinuumFreeGroup // Function.Injective s}

theorem mk_continuumIndex : #ContinuumIndex = 𝔠 := by
  exact Cardinal.mk_ord_toType 𝔠

theorem continuumIndex_infinite : Infinite ContinuumIndex := by
  exact Cardinal.aleph0_le_mk_iff.mp <| by
    simpa only [mk_continuumIndex] using Cardinal.aleph0_le_continuum

theorem mk_continuumFreeGroup : #ContinuumFreeGroup = 𝔠 := by
  have : Infinite ContinuumIndex := continuumIndex_infinite
  change #(ContinuumIndex →₀ ℤ) = 𝔠
  rw [Cardinal.mk_finsupp_of_infinite, mk_continuumIndex, Cardinal.mk_int]
  exact max_eq_left Cardinal.aleph0_le_continuum

theorem mk_continuumFreeGroup_sequences : #(ℕ → ContinuumFreeGroup) = 𝔠 := by
  change #(ℕ → (ContinuumIndex →₀ ℤ)) = 𝔠
  rw [Cardinal.mk_arrow, mk_continuumFreeGroup, Cardinal.mk_nat]
  simpa only [Cardinal.lift_id] using Cardinal.continuum_power_aleph0

/-- An injective ray along one basis vector. -/
def basisRay (i : ContinuumIndex) (n : ℕ) : ContinuumFreeGroup :=
  Finsupp.single i (n : ℤ)

theorem basisRay_injective (i : ContinuumIndex) : Function.Injective (basisRay i) := by
  intro m n h
  have hi := congrArg (fun z : ContinuumFreeGroup => z i) h
  simpa [basisRay] using hi

theorem basisRay_family_injective :
    Function.Injective (fun i : ContinuumIndex =>
      (⟨basisRay i, basisRay_injective i⟩ : InjectiveSequences)) := by
  intro i j hij
  have hfun : basisRay i = basisRay j := congrArg Subtype.val hij
  have hi := congrArg (fun s : ℕ → ContinuumFreeGroup => s 1 i) hfun
  by_contra hne
  simp [basisRay, hne] at hi

theorem mk_injectiveSequences : #InjectiveSequences = 𝔠 := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans_eq mk_continuumFreeGroup_sequences
  · rw [← mk_continuumIndex]
    exact Cardinal.mk_le_of_injective basisRay_family_injective

/-- A fixed equivalence between the canonical continuum index and all injective sequences. -/
def sequenceCodeEquiv : ContinuumIndex ≃ InjectiveSequences :=
  Classical.choice <| Cardinal.eq.mp <| mk_continuumIndex.trans mk_injectiveSequences.symm

/-- The sequence represented by a code. -/
def codedSequence (a : ContinuumIndex) : ℕ → ContinuumFreeGroup :=
  (sequenceCodeEquiv a).val

theorem codedSequence_injective (a : ContinuumIndex) :
    Function.Injective (codedSequence a) :=
  (sequenceCodeEquiv a).property

theorem codedSequence_code_injective : Function.Injective codedSequence := by
  intro a b hab
  apply sequenceCodeEquiv.injective
  exact Subtype.ext hab

/-! ## Countable supports have strict upper bounds -/

/-- All coordinates that occur in a sequence. -/
def sequenceSupport (s : ℕ → ContinuumFreeGroup) : Set ContinuumIndex :=
  {i | ∃ n, i ∈ (s n).support}

theorem sequenceSupport_countable (s : ℕ → ContinuumFreeGroup) :
    (sequenceSupport s).Countable := by
  rw [show sequenceSupport s = ⋃ n, ((s n).support : Set ContinuumIndex) by
    ext i
    simp [sequenceSupport]]
  exact Set.countable_iUnion fun n => (s n).support.finite_toSet.countable

/-- Every countable set of continuum indices is strictly bounded. -/
theorem exists_strict_upperBound_of_countable
    {S : Set ContinuumIndex} (hS : S.Countable) :
    ∃ i : ContinuumIndex, ∀ j ∈ S, j < i := by
  have hcard : #S < Order.cof ContinuumIndex := by
    calc
      #S ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hS
      _ < (𝔠 : Cardinal).ord.cof := Wallace.aleph0_lt_cof_continuum
      _ = Order.cof ContinuumIndex := (Ordinal.cof_toType _).symm
  have hncof : ¬ IsCofinal S := by
    intro hcof
    exact hcard.2 (Order.cof_le hcof)
  exact not_isCofinal_iff.mp hncof

/-- A chosen strict upper bound for the support of each coded sequence. -/
def supportBound (a : ContinuumIndex) : ContinuumIndex :=
  Classical.choose <| exists_strict_upperBound_of_countable
    (sequenceSupport_countable (codedSequence a))

theorem support_lt_supportBound (a : ContinuumIndex) {n : ℕ} {i : ContinuumIndex}
    (hi : i ∈ (codedSequence a n).support) : i < supportBound a := by
  exact (Classical.choose_spec <| exists_strict_upperBound_of_countable
    (sequenceSupport_countable (codedSequence a))) i ⟨n, hi⟩

/-! ## Fresh indices above all supports -/

theorem exists_fresh_above
    (bound : ContinuumIndex → ContinuumIndex) (a : ContinuumIndex)
    (previous : ∀ b, b < a → ContinuumIndex) :
    ∃ i, bound a < i ∧ ∀ b (h : b < a), previous b h ≠ i := by
  let prior : Set ContinuumIndex :=
    Set.range fun b : Set.Iio a => previous b b.property
  let excluded : Set ContinuumIndex := Set.Iic (bound a) ∪ prior
  have hIic : #(Set.Iic (bound a)) < #ContinuumIndex := by
    apply Cardinal.mk_Iic_lt
    · simp
    · simpa only [mk_continuumIndex] using Cardinal.aleph0_le_continuum
  have hprior : #prior < #ContinuumIndex := by
    change #(Set.range fun b : Set.Iio a => previous b b.property) < #ContinuumIndex
    exact Cardinal.mk_range_le.trans_lt (Cardinal.mk_Iio_lt a (by simp))
  have hexcluded : #excluded < #ContinuumIndex := by
    apply (Cardinal.mk_union_le _ _).trans_lt
    exact Cardinal.add_lt_of_lt
      (by simpa only [mk_continuumIndex] using Cardinal.aleph0_le_continuum)
      hIic hprior
  have hne : excluded ≠ Set.univ := by
    intro heq
    have : #excluded = #ContinuumIndex := by rw [heq, Cardinal.mk_univ]
    exact hexcluded.ne this
  obtain ⟨i, hi⟩ := (Set.ne_univ_iff_exists_notMem excluded).mp hne
  refine ⟨i, ?_, ?_⟩
  · exact lt_of_not_ge fun h => hi (Set.mem_union_left prior h)
  · intro b hb hbi
    apply hi
    apply Set.mem_union_right (Set.Iic (bound a))
    exact ⟨⟨b, hb⟩, hbi⟩

/-- Transfinite fresh-index assignment.  At stage `a`, it avoids all values assigned below `a`
and lies strictly above `bound a`. -/
def freshIndex (bound : ContinuumIndex → ContinuumIndex) :
    ContinuumIndex → ContinuumIndex :=
  WellFoundedLT.fix fun a previous =>
    Classical.choose (exists_fresh_above bound a previous)

theorem freshIndex_spec (bound : ContinuumIndex → ContinuumIndex) (a : ContinuumIndex) :
    bound a < freshIndex bound a ∧
      ∀ b (_h : b < a), freshIndex bound b ≠ freshIndex bound a := by
  rw [freshIndex, WellFoundedLT.fix_eq]
  exact Classical.choose_spec (exists_fresh_above bound a fun b _ => freshIndex bound b)

theorem freshIndex_injective (bound : ContinuumIndex → ContinuumIndex) :
    Function.Injective (freshIndex bound) := by
  apply Function.Injective.of_lt_imp_ne
  intro a b hab
  exact (freshIndex_spec bound b).2 a hab

/-- The injective index assigned to every sequence code. -/
def codeIndex : ContinuumIndex ↪ ContinuumIndex :=
  ⟨freshIndex supportBound, freshIndex_injective supportBound⟩

theorem codedSequence_supportedBelow (a : ContinuumIndex) :
    FiniteCombinatorics.SupportedBelow (codedSequence a) (codeIndex a) := by
  intro n i hi
  exact (support_lt_supportBound a hi).trans (freshIndex_spec supportBound a).1

/-- The paper's set `Λ` of fresh indices. -/
abbrev TriangularIndices : Set ContinuumIndex := Set.range codeIndex

/-- The code type and `Λ` are equivalent by the fresh-index embedding. -/
def codeIndexEquiv : ContinuumIndex ≃ TriangularIndices :=
  Equiv.ofInjective codeIndex codeIndex.injective

/-- The paper-style enumeration, now indexed literally by `Λ`. -/
def triangularSequenceEquiv : TriangularIndices ≃ InjectiveSequences :=
  codeIndexEquiv.symm.trans sequenceCodeEquiv

/-- The injective sequence with triangular index `α`. -/
def triangularSequence (α : TriangularIndices) : ℕ → ContinuumFreeGroup :=
  (triangularSequenceEquiv α).val

@[simp]
theorem mk_triangularIndices : #TriangularIndices = 𝔠 := by
  exact (Cardinal.mk_range_eq codeIndex codeIndex.injective).trans mk_continuumIndex

theorem triangularSequence_injective (α : TriangularIndices) :
    Function.Injective (triangularSequence α) :=
  (triangularSequenceEquiv α).property

/-- Exact triangular support condition with the fresh index itself as upper bound. -/
theorem triangularSequence_supportedBelow (α : TriangularIndices) :
    FiniteCombinatorics.SupportedBelow (triangularSequence α) α := by
  let a := codeIndexEquiv.symm α
  have hα : (codeIndex a : ContinuumIndex) = α := by
    exact Subtype.ext_iff.mp (codeIndexEquiv.apply_symm_apply α)
  have h := codedSequence_supportedBelow a
  rw [hα] at h
  exact h

/-! ## Blockwise bounded-independence selection -/

open FiniteCombinatorics

/-- Bounded independence is inherited by finite subsets. -/
theorem boundedIndependent_mono
    {G : Type*} [AddCommGroup G] {M : ℕ} {X Y : Finset G}
    (hY : BoundedIndependent M Y) (hXY : X ⊆ Y) :
    BoundedIndependent M X := by
  classical
  intro c hc hsum
  let c' : G → ℤ := fun z => if z ∈ X then c z else 0
  have hc' : ∀ y ∈ Y, Int.natAbs (c' y) ≤ M := by
    intro y hy
    by_cases hyX : y ∈ X
    · simpa [c', hyX] using hc y hyX
    · simp [c', hyX]
  have hsum' : (∑ y ∈ Y, c' y • y) = 0 := by
    rw [← hsum]
    calc
      ∑ y ∈ Y, c' y • y = ∑ x ∈ X, c' x • x := by
        symm
        apply Finset.sum_subset hXY
        intro y hyY hyX
        simp [c', hyX]
      _ = ∑ x ∈ X, c x • x := by
        apply Finset.sum_congr rfl
        intro x hx
        simp [c', hx]
  have hz := hY c' hc' hsum'
  intro x hx
  simpa [c', hx] using hz x (hXY hx)

/-- An injective sequence has arbitrarily late terms outside any fixed finite set. -/
theorem exists_index_gt_avoiding_finset
    {G : Type*} {u : ℕ → G} (hu : Function.Injective u)
    (B : Finset G) (k : ℕ) :
    ∃ m, k < m ∧ u m ∉ B := by
  let bad : Set ℕ := u ⁻¹' (B : Set G)
  have hbad : bad.Finite := B.finite_toSet.preimage hu.injOn
  obtain ⟨m, hmk, hm⟩ := (Set.Ioi_infinite k).exists_notMem_finite hbad
  exact ⟨m, hmk, hm⟩

/-- State of the recursive block selector.  `values l` contains the values already selected in
block `l`; `last` is the last source index used. -/
structure BlockSelectionState (G : Type*) where
  /-- The last source index used. -/
  last : ℕ
  /-- The values already selected in each block. -/
  values : ℕ → Finset G

/-- The initial state of the block selector: no values selected. -/
def initialBlockSelectionState (G : Type*) : BlockSelectionState G where
  last := 0
  values := fun _ => ∅

/-- The values excluded at step `n`: those already selected in its block and every solution of a
bounded forbidden equation over them. -/
noncomputable def excludedAt
    {G : Type*} [AddCommGroup G] (M block : ℕ → ℕ) (n : ℕ)
    (st : BlockSelectionState G) : Finset G := by
  classical
  exact st.values (block n) ∪
    forbiddenFinset (M (block n)) (st.values (block n))

/-- The next source index: strictly later than the previous one and outside both the values
already used in this block and every bounded forbidden equation over them. -/
def nextBlockIndex
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n : ℕ) (st : BlockSelectionState G) : ℕ :=
  Classical.choose <|
    exists_index_gt_avoiding_finset hu (excludedAt M block n st) st.last

theorem nextBlockIndex_spec
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n : ℕ) (st : BlockSelectionState G) :
    st.last < nextBlockIndex u hu M block n st ∧
      u (nextBlockIndex u hu M block n st) ∉ excludedAt M block n st :=
  Classical.choose_spec <|
    exists_index_gt_avoiding_finset hu (excludedAt M block n st) st.last

theorem nextBlockIndex_not_mem_values
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n : ℕ) (st : BlockSelectionState G) :
    u (nextBlockIndex u hu M block n st) ∉ st.values (block n) := by
  classical
  exact fun h => (nextBlockIndex_spec u hu M block n st).2
    (Finset.mem_union_left _ h)

theorem nextBlockIndex_not_forbidden
    {G : Type*} [AddCommGroup G] [IsAddTorsionFree G]
    (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n : ℕ) (st : BlockSelectionState G) :
    ¬ Forbidden (M (block n)) (st.values (block n))
      (u (nextBlockIndex u hu M block n st)) := by
  classical
  intro h
  exact (nextBlockIndex_spec u hu M block n st).2
    (Finset.mem_union_right _ <| forbidden_mem_forbiddenFinset h)

/-- One step of the block selector. -/
noncomputable def blockSelectionStep
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n : ℕ) (st : BlockSelectionState G) :
    BlockSelectionState G := by
  classical
  let k := nextBlockIndex u hu M block n st
  exact
    { last := k
      values := Function.update st.values (block n)
        (insert (u k) (st.values (block n))) }

/-- States after the first `n` positions of the new sequence have been selected. -/
def blockSelectionStates
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) : ℕ → BlockSelectionState G
  | 0 => initialBlockSelectionState G
  | n + 1 => blockSelectionStep u hu M block n (blockSelectionStates u hu M block n)

/-- The actual source-index subsequence selected by the state recursion. -/
def blockSubsequenceIndex
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n : ℕ) : ℕ :=
  (blockSelectionStates u hu M block (n + 1)).last

theorem blockSelectionStates_last_lt_succ
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n : ℕ) :
    (blockSelectionStates u hu M block n).last <
      (blockSelectionStates u hu M block (n + 1)).last := by
  rw [blockSelectionStates]
  exact nextBlockIndex_spec u hu M block n (blockSelectionStates u hu M block n) |>.1

theorem blockSubsequenceIndex_strictMono
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) :
    StrictMono (blockSubsequenceIndex u hu M block) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact blockSelectionStates_last_lt_succ u hu M block (n + 1)

theorem blockSelectionStates_boundedIndependent
    {G : Type*} [AddCommGroup G] [IsAddTorsionFree G]
    (u : ℕ → G) (hu : Function.Injective u) (M block : ℕ → ℕ)
    (n l : ℕ) :
    BoundedIndependent (M l) ((blockSelectionStates u hu M block n).values l) := by
  classical
  induction n with
  | zero =>
      intro c hc hsum x hx
      simp [blockSelectionStates, initialBlockSelectionState] at hx
  | succ n ih =>
      rw [blockSelectionStates]
      by_cases hl : l = block n
      · subst l
        simp only [blockSelectionStep, Function.update_self]
        exact boundedIndependent_insert_of_not_forbidden ih
          (nextBlockIndex_not_mem_values u hu M block n
            (blockSelectionStates u hu M block n))
          (nextBlockIndex_not_forbidden u hu M block n
            (blockSelectionStates u hu M block n))
      · simpa [blockSelectionStep, hl] using ih

theorem blockSelectionStates_values_mono_succ
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n l : ℕ) :
    (blockSelectionStates u hu M block n).values l ⊆
      (blockSelectionStates u hu M block (n + 1)).values l := by
  classical
  rw [blockSelectionStates]
  by_cases hl : l = block n
  · subst l
    simp [blockSelectionStep]
  · simp [blockSelectionStep, hl]

theorem blockSelectionStates_values_monotone
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (l : ℕ) :
    Monotone fun n => (blockSelectionStates u hu M block n).values l :=
  monotone_nat_of_le_succ fun n =>
    blockSelectionStates_values_mono_succ u hu M block n l

theorem selected_value_mem_state
    {G : Type*} [AddCommGroup G] (u : ℕ → G) (hu : Function.Injective u)
    (M block : ℕ → ℕ) (n : ℕ) :
    u (blockSubsequenceIndex u hu M block n) ∈
      (blockSelectionStates u hu M block (n + 1)).values (block n) := by
  classical
  simp [blockSubsequenceIndex, blockSelectionStates, blockSelectionStep]

/-- A cutoff beyond every position in a finite set. -/
def finsetCutoff (B : Finset ℕ) : ℕ :=
  B.sup fun n => n + 1

theorem add_one_le_finsetCutoff {B : Finset ℕ} {n : ℕ} (hn : n ∈ B) :
    n + 1 ≤ finsetCutoff B := by
  exact Finset.le_sup (s := B) (f := fun k => k + 1) hn

/-- Generic block preprocessing.  `block n` specifies which finite block contains output
position `n`.  Each block may have any prescribed positive finite size; only finiteness is
needed by the selection argument. -/
theorem exists_blockwise_boundedIndependent_subsequence
    {G : Type*} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (u : ℕ → G) (hu : Function.Injective u)
    (block M : ℕ → ℕ)
    (hfinite : ∀ l, {n | block n = l}.Finite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ l, BoundedIndependent (M l)
        ((hfinite l).toFinset.image fun n => u (φ n)) := by
  classical
  let φ := blockSubsequenceIndex u hu M block
  refine ⟨φ, blockSubsequenceIndex_strictMono u hu M block, ?_⟩
  intro l
  let B : Finset ℕ := (hfinite l).toFinset
  let K : ℕ := finsetCutoff B
  apply boundedIndependent_mono
    (blockSelectionStates_boundedIndependent u hu M block K l)
  intro x hx
  rcases Finset.mem_image.mp hx with ⟨n, hnB, rfl⟩
  have hnblock : block n = l := by
    exact (Set.Finite.mem_toFinset (hfinite l)).mp hnB
  have hmem := selected_value_mem_state u hu M block n
  rw [hnblock] at hmem
  exact blockSelectionStates_values_monotone u hu M block l
    (add_one_le_finsetCutoff hnB) hmem

/-! ## The consecutive block partition used in the paper -/

/-- The first position of block `l`, namely `∑ j < l, N j`.  This is the paper's `S_l`. -/
def blockStart (N : ℕ → ℕ) (l : ℕ) : ℕ :=
  ∑ j ∈ Finset.range l, N j

@[simp]
theorem blockStart_zero (N : ℕ → ℕ) : blockStart N 0 = 0 := by
  simp [blockStart]

theorem blockStart_succ (N : ℕ → ℕ) (l : ℕ) :
    blockStart N (l + 1) = blockStart N l + N l := by
  simp [blockStart, Finset.sum_range_succ]

theorem blockStart_strictMono (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) :
    StrictMono (blockStart N) := by
  apply strictMono_nat_of_lt_succ
  intro l
  rw [blockStart_succ]
  exact Nat.lt_add_of_pos_right (hN l)

theorem index_le_blockStart (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) :
    ∀ l, l ≤ blockStart N l := by
  intro l
  induction l with
  | zero => simp
  | succ l ih =>
      rw [blockStart_succ]
      have hpos := hN l
      omega

/-- Some block interval ends after any given natural number. -/
theorem exists_lt_next_blockStart
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (n : ℕ) :
    ∃ l, n < blockStart N (l + 1) := by
  refine ⟨n, ?_⟩
  have h := index_le_blockStart N hN (n + 1)
  omega

/-- The unique block label whose consecutive half-open interval contains `n`. -/
def blockOf (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (n : ℕ) : ℕ :=
  Nat.find (exists_lt_next_blockStart N hN n)

theorem blockOf_spec (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (n : ℕ) :
    blockStart N (blockOf N hN n) ≤ n ∧
      n < blockStart N (blockOf N hN n + 1) := by
  let hex := exists_lt_next_blockStart N hN n
  have hupper : n < blockStart N (blockOf N hN n + 1) := by
    unfold blockOf
    exact Nat.find_spec hex
  refine ⟨?_, hupper⟩
  cases hb : blockOf N hN n with
  | zero => simp
  | succ l =>
      have hminimal : ¬ n < blockStart N (l + 1) := by
        have hfind : Nat.find hex = l + 1 := by
          simpa only [blockOf] using hb
        have hlt : l < Nat.find hex := by
          rw [hfind]
          exact Nat.lt_succ_self l
        exact Nat.find_min hex hlt
      simpa only [hb] using Nat.le_of_not_gt hminimal

/-- The finite interval `I_l = [S_l, S_l + N_l)` used in the paper. -/
def blockPositions (N : ℕ → ℕ) (_hN : ∀ l, 0 < N l) (l : ℕ) : Finset ℕ :=
  Finset.Ico (blockStart N l) (blockStart N (l + 1))

theorem mem_blockPositions_iff
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {l n : ℕ} :
    n ∈ blockPositions N hN l ↔ blockOf N hN n = l := by
  constructor
  · intro hn
    have hnIco : blockStart N l ≤ n ∧ n < blockStart N (l + 1) := by
      simpa only [blockPositions, Finset.mem_Ico] using hn
    obtain ⟨hblo, hbhi⟩ := blockOf_spec N hN n
    by_contra hne
    rcases lt_or_gt_of_ne hne with hbl | hlb
    · have hstarts : blockStart N (blockOf N hN n + 1) ≤ blockStart N l :=
        (blockStart_strictMono N hN).monotone (Nat.add_one_le_iff.mpr hbl)
      omega
    · have hstarts : blockStart N (l + 1) ≤ blockStart N (blockOf N hN n) :=
        (blockStart_strictMono N hN).monotone (Nat.add_one_le_iff.mpr hlb)
      omega
  · rintro rfl
    simpa only [blockPositions, Finset.mem_Ico] using blockOf_spec N hN n

theorem blockPositions_card
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (l : ℕ) :
    (blockPositions N hN l).card = N l := by
  simp [blockPositions, blockStart_succ]

theorem blockPositions_disjoint
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {l k : ℕ} (hlk : l ≠ k) :
    Disjoint (blockPositions N hN l) (blockPositions N hN k) := by
  rw [Finset.disjoint_left]
  intro n hnl hnk
  have hl := (mem_blockPositions_iff N hN).mp hnl
  have hk := (mem_blockPositions_iff N hN).mp hnk
  exact hlk (hl.symm.trans hk)

theorem mem_blockPositions_blockOf
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (n : ℕ) :
    n ∈ blockPositions N hN (blockOf N hN n) :=
  (mem_blockPositions_iff N hN).mpr rfl

/-- The finite blocks are pairwise disjoint and cover all natural-number positions. -/
theorem iUnion_blockPositions
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) :
    ⋃ l, (blockPositions N hN l : Set ℕ) = Set.univ := by
  apply Set.eq_univ_of_forall
  intro n
  exact Set.mem_iUnion.mpr
    ⟨blockOf N hN n, mem_blockPositions_blockOf N hN n⟩

theorem blockFiber_finite
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (l : ℕ) :
    {n | blockOf N hN n = l}.Finite := by
  have heq : {n | blockOf N hN n = l} = (blockPositions N hN l : Set ℕ) := by
    ext n
    exact (mem_blockPositions_iff N hN).symm
  rw [heq]
  exact (blockPositions N hN l).finite_toSet

/-- Block preprocessing for any prescribed sequence of positive finite sizes. -/
theorem exists_boundedIndependent_subsequence_for_sizes
    {G : Type*} [AddCommGroup G] [IsAddTorsionFree G] [DecidableEq G]
    (u : ℕ → G) (hu : Function.Injective u)
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ l, (blockPositions N hN l).card = N l ∧
        BoundedIndependent (M l)
          ((blockPositions N hN l).image fun n => u (φ n)) := by
  classical
  let hfinite : ∀ l, {n | blockOf N hN n = l}.Finite :=
    blockFiber_finite N hN
  obtain ⟨φ, hφ, hind⟩ :=
    exists_blockwise_boundedIndependent_subsequence u hu (blockOf N hN) M hfinite
  refine ⟨φ, hφ, fun l => ⟨blockPositions_card N hN l, ?_⟩⟩
  have hfinset : (hfinite l).toFinset = blockPositions N hN l := by
    ext n
    simp only [Set.Finite.mem_toFinset, Set.mem_ofPred_eq, mem_blockPositions_iff]
  simpa only [hfinset] using hind l

/-! ## The paper's shifted coded sequences -/

/-- The basis vector attached to a code's fresh index. -/
def codeBasisVector (a : ContinuumIndex) : ContinuumFreeGroup :=
  Finsupp.single (codeIndex a) 1

/-- The sequence to which finite bounded-independence extraction is applied. -/
def codedDifference (a : ContinuumIndex) (n : ℕ) : ContinuumFreeGroup :=
  codedSequence a n - codeBasisVector a

theorem codedDifference_injective (a : ContinuumIndex) :
    Function.Injective (codedDifference a) := by
  intro m n hmn
  apply codedSequence_injective a
  have h := congrArg (fun z => z + codeBasisVector a) hmn
  simpa [codedDifference] using h

/-- **Full block preprocessing.**  For every triangular code and every prescribed positive block
size sequence `N` and coefficient-bound sequence `M`, a genuine subsequence is chosen so that
the shifted values in each block have exactly size `N l` and are `M l`-independent.  The original
strict support bound is preserved by passage to the subsequence. -/
theorem triangular_block_preprocess
    (a : ContinuumIndex)
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      (∀ l, (blockPositions N hN l).card = N l ∧
        BoundedIndependent (M l)
          ((blockPositions N hN l).image fun n =>
            codedSequence a (φ n) - codeBasisVector a)) ∧
      FiniteCombinatorics.SupportedBelow (codedSequence a ∘ φ) (codeIndex a) := by
  obtain ⟨φ, hφ, hblocks⟩ :=
    exists_boundedIndependent_subsequence_for_sizes
      (codedDifference a) (codedDifference_injective a) N hN M
  refine ⟨φ, hφ, ?_, ?_⟩
  · simpa only [codedDifference] using hblocks
  · intro n i hi
    exact codedSequence_supportedBelow a (φ n) i hi

end
end TriangularPreprocess
end TopologyByExample.Wallace

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.Wallace.BlockFilters
section _Consolidated_012

/-!
# Block-density filters for the Wallace construction

This file packages the density-one filter used in the paper.  The formulation is deliberately
abstract in the finite blocks: the later scheduling module only has to provide nonempty blocks
which eventually avoid every finite set and a deletion bound whose relative size tends to zero.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/BlockFilters.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; proofs repaired
for Mathlib API changes (`Set.sdiff_subset`, `letI`/`haveI` replaced by `let`/`have` in proofs); no
statement changed. For this repository's linters, a docstring was added to the field
`BlockSystem.block` and the `@[simp]` attribute removed from `ofBlockPositions_card` (`simp` now
proves it).

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology
open scoped Topology

namespace TopologyByExample.Wallace

noncomputable section

/-- Finite blocks which move to infinity. -/
structure BlockSystem where
  /-- The `l`-th block. -/
  block : ℕ → Finset ℕ
  block_nonempty : ∀ l, (block l).Nonempty
  eventually_disjoint_finite :
    ∀ K : Finset ℕ, {l | Disjoint (block l) K} ∈ (atTop : Filter ℕ)

namespace BlockSystem

/-- The concrete block system supplied by the triangular preprocessing enumeration.  Its blocks
have the prescribed cardinalities and partition `ℕ`; in particular, every finite set of positions
meets only finitely many block labels. -/
def ofBlockPositions (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) : BlockSystem where
  block := TriangularPreprocess.blockPositions N hN
  block_nonempty := by
    intro l
    apply Finset.card_pos.mp
    simpa only [TriangularPreprocess.blockPositions_card] using hN l
  eventually_disjoint_finite := by
    intro K
    rw [← Nat.cofinite_eq_atTop]
    filter_upwards [
      (K.image (TriangularPreprocess.blockOf N hN)).finite_toSet.compl_mem_cofinite
    ] with l hl
    rw [Finset.disjoint_left]
    intro n hnblock hnK
    apply hl
    simp only [Finset.mem_coe, Finset.mem_image]
    exact ⟨n, hnK, (TriangularPreprocess.mem_blockPositions_iff N hN).mp hnblock⟩

@[simp]
theorem ofBlockPositions_block (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (l : ℕ) :
    (ofBlockPositions N hN).block l = TriangularPreprocess.blockPositions N hN l :=
  rfl

theorem ofBlockPositions_card (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (l : ℕ) :
    ((ofBlockPositions N hN).block l).card = N l :=
  TriangularPreprocess.blockPositions_card N hN l

/-- Proportion of a block missing from a set. -/
noncomputable def missingRatio (B : BlockSystem) (A : Set ℕ) (l : ℕ) : ℝ := by
  classical
  exact (((B.block l).filter fun n ↦ n ∉ A).card : ℝ) / ((B.block l).card : ℝ)

theorem missingRatio_nonneg (B : BlockSystem) (A : Set ℕ) (l : ℕ) :
    0 ≤ B.missingRatio A l := by
  unfold missingRatio
  positivity

@[simp]
theorem missingRatio_univ (B : BlockSystem) (l : ℕ) :
    B.missingRatio Set.univ l = 0 := by
  classical
  simp [missingRatio]

@[simp]
theorem missingRatio_empty (B : BlockSystem) (l : ℕ) :
    B.missingRatio ∅ l = 1 := by
  classical
  unfold missingRatio
  simp only [Set.mem_empty_iff_false, not_false_eq_true, Finset.filter_true]
  exact div_self (by
    exact_mod_cast (B.block_nonempty l).card_pos.ne')

theorem missingRatio_mono (B : BlockSystem) {A C : Set ℕ} (hAC : A ⊆ C) (l : ℕ) :
    B.missingRatio C l ≤ B.missingRatio A l := by
  classical
  unfold missingRatio
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast Finset.card_le_card (by
    intro n hn
    simp only [Finset.mem_filter] at hn ⊢
    exact ⟨hn.1, fun hnA ↦ hn.2 (hAC hnA)⟩)

theorem missingRatio_inter_le (B : BlockSystem) (A C : Set ℕ) (l : ℕ) :
    B.missingRatio (A ∩ C) l ≤ B.missingRatio A l + B.missingRatio C l := by
  classical
  let (n : ℕ) : Decidable (n ∈ A ∩ C) := Classical.propDecidable _
  have hsubset :
      (B.block l).filter (fun n ↦ n ∉ A ∩ C) ⊆
        (B.block l).filter (fun n ↦ n ∉ A) ∪
          (B.block l).filter (fun n ↦ n ∉ C) := by
    intro n hn
    simp only [Finset.mem_filter, Finset.mem_union] at hn ⊢
    rcases hn with ⟨hnb, hnAC⟩
    by_cases hnA : n ∈ A
    · exact Or.inr ⟨hnb, fun hnC ↦ hnAC ⟨hnA, hnC⟩⟩
    · exact Or.inl ⟨hnb, hnA⟩
  have hcard :
      ((B.block l).filter (fun n ↦ n ∉ A ∩ C)).card ≤
        ((B.block l).filter (fun n ↦ n ∉ A)).card +
          ((B.block l).filter (fun n ↦ n ∉ C)).card := by
    exact (Finset.card_le_card hsubset).trans
      ((Finset.card_union_le _ _).trans_eq rfl)
  unfold missingRatio
  rw [← add_div]
  apply (div_le_div_iff_of_pos_right (by
    exact_mod_cast (B.block_nonempty l).card_pos)).mpr
  norm_cast

/-- Sets having block density one along the labels in `a`. -/
def IsLarge (B : BlockSystem) (a A : Set ℕ) : Prop :=
  Tendsto (B.missingRatio A) (atTop ⊓ Filter.principal a) (nhds 0)

/-- The block-density-one sets form a filter. -/
def densityFilter (B : BlockSystem) (a : Set ℕ) : Filter ℕ where
  sets := {A | B.IsLarge a A}
  univ_sets := by
    exact tendsto_congr' (Eventually.of_forall (B.missingRatio_univ)) |>.mpr tendsto_const_nhds
  sets_of_superset := by
    intro A C hA hAC
    apply squeeze_zero' (Eventually.of_forall (B.missingRatio_nonneg C))
      (Eventually.of_forall fun l ↦ B.missingRatio_mono hAC l) hA
  inter_sets := by
    intro A C hA hC
    apply squeeze_zero' (Eventually.of_forall (B.missingRatio_nonneg (A ∩ C)))
      (Eventually.of_forall fun l ↦ B.missingRatio_inter_le A C l)
    simpa using hA.add hC

@[simp]
theorem mem_densityFilter_iff (B : BlockSystem) (a A : Set ℕ) :
    A ∈ B.densityFilter a ↔ B.IsLarge a A :=
  Iff.rfl

/-- Every cofinite set has block density one.  In mathlib's reverse-inclusion order on filters,
this says that the density filter lies below the cofinite filter. -/
theorem densityFilter_le_cofinite (B : BlockSystem) (a : Set ℕ) :
    B.densityFilter a ≤ cofinite := by
  classical
  rw [le_cofinite_iff_compl_singleton_mem]
  intro n
  let (k : ℕ) : Decidable (k ∈ ({n} : Set ℕ)ᶜ) := Classical.propDecidable _
  rw [mem_densityFilter_iff]
  unfold IsLarge
  apply tendsto_congr' ?_ |>.mpr tendsto_const_nhds
  have hdisjoint := B.eventually_disjoint_finite {n}
  filter_upwards [(inf_le_left : atTop ⊓ Filter.principal a ≤ atTop) hdisjoint] with l hl
  unfold missingRatio
  have hempty : (B.block l).filter (fun k ↦ k ∉ ({n} : Set ℕ)ᶜ) = ∅ := by
    apply Finset.filter_eq_empty_iff.mpr
    intro k hkblock
    simp only [Set.mem_compl_iff, Set.mem_singleton_iff, not_not]
    intro hkn
    subst k
    exact Finset.disjoint_left.mp hl hkblock (Finset.mem_singleton_self n)
  have hcardzero :
      ((B.block l).filter (fun k ↦ k ∉ ({n} : Set ℕ)ᶜ)).card = 0 :=
    Finset.card_eq_zero.mpr hempty
  have hcastzero :
      (((B.block l).filter (fun k ↦ k ∉ ({n} : Set ℕ)ᶜ)).card : ℝ) = 0 := by
    exact_mod_cast hcardzero
  rw [hcastzero]
  exact zero_div _

/-- If the label set is infinite, the block-density filter is proper. -/
theorem densityFilter_neBot (B : BlockSystem) {a : Set ℕ} (ha : a.Infinite) :
    (B.densityFilter a).NeBot := by
  rw [Filter.neBot_iff]
  intro hbot
  have hempty : (∅ : Set ℕ) ∈ B.densityFilter a := by
    rw [hbot]
    exact Filter.mem_bot
  rw [mem_densityFilter_iff] at hempty
  unfold IsLarge at hempty
  have : NeBot (atTop ⊓ Filter.principal a) := by
    rw [← Nat.cofinite_eq_atTop]
    exact ha.cofinite_inf_principal_neBot
  have hone_tendsto :
      Tendsto (fun _ : ℕ ↦ (1 : ℝ)) (atTop ⊓ Filter.principal a) (nhds 0) := by
    convert hempty using 1
    funext l
    exact (B.missingRatio_empty l).symm
  have hone : (1 : ℝ) = 0 := tendsto_const_nhds_iff.mp hone_tendsto
  exact one_ne_zero hone

/-- The density filter along an infinite almost-disjoint label set has a free ultrafilter
extension.  Both refinement inequalities are recorded explicitly. -/
theorem exists_free_ultrafilter_le_densityFilter
    (B : BlockSystem) {a : Set ℕ} (ha : a.Infinite) :
    ∃ p : Ultrafilter ℕ,
      (p : Filter ℕ) ≤ B.densityFilter a ∧ (p : Filter ℕ) ≤ cofinite := by
  let : (B.densityFilter a).NeBot := B.densityFilter_neBot ha
  exact exists_free_ultrafilter_le_filter (B.densityFilter a)
    (B.densityFilter_le_cofinite a)

end BlockSystem

namespace AlmostDisjoint

variable {ι α : Type*}

/-- The union of the members that occur strictly before `j` in an enumeration. -/
def earlierUnion [Preorder ι] (family : ι → Set α) (j : ι) : Set α :=
  ⋃ i ∈ Set.Iio j, family i

/-- The standard recursive disjointization from the paper:
`b_j = a_j \ \bigcup_{i<j} a_i`. -/
def disjointize [Preorder ι] (family : ι → Set α) (j : ι) : Set α :=
  family j \ earlierUnion family j

theorem disjointize_subset [Preorder ι] (family : ι → Set α) (j : ι) :
    disjointize family j ⊆ family j :=
  Set.sdiff_subset

/-- Disjointization makes any linearly enumerated family pairwise disjoint; no
almost-disjointness assumption is needed for this part. -/
theorem pairwise_disjoint_disjointize [LinearOrder ι] (family : ι → Set α) :
    Pairwise fun i j ↦ Disjoint (disjointize family i) (disjointize family j) := by
  intro i j hij
  rcases lt_or_gt_of_ne hij with hij | hji
  · refine Set.disjoint_left.mpr ?_
    intro x hxi hxj
    exact hxj.2 (Set.mem_iUnion_of_mem i <| Set.mem_iUnion_of_mem hij hxi.1)
  · refine Set.disjoint_left.mpr ?_
    intro x hxi hxj
    exact hxi.2 (Set.mem_iUnion_of_mem j <| Set.mem_iUnion_of_mem hji hxj.1)

/-- If `a_j` has finite intersection with every predecessor and `j` has only finitely
many predecessors, then the disjointization removes only finitely many points. -/
theorem disjointize_loss_finite [LinearOrder ι] (family : ι → Set α)
    (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) (j : ι)
    (hpred : (Set.Iio j).Finite) :
    (family j \ disjointize family j).Finite := by
  have hfiniteUnion : (⋃ i ∈ Set.Iio j, family j ∩ family i).Finite :=
    hpred.biUnion fun i hi ↦ had (ne_of_gt hi)
  refine hfiniteUnion.subset ?_
  intro x hx
  have hxj : x ∈ family j := hx.1
  have hxEarlier : x ∈ earlierUnion family j := by
    by_contra hxnot
    exact hx.2 ⟨hxj, hxnot⟩
  rcases Set.mem_iUnion.mp hxEarlier with ⟨i, hxi⟩
  rcases Set.mem_iUnion.mp hxi with ⟨hi, hxFamily⟩
  exact Set.mem_iUnion_of_mem i <| Set.mem_iUnion_of_mem hi ⟨hxj, hxFamily⟩

/-- Equivalent modulo a finite set, phrased as eventual equality on the cofinite filter. -/
theorem disjointize_eventuallyEq [LinearOrder ι] (family : ι → Set α)
    (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) (j : ι)
    (hpred : (Set.Iio j).Finite) :
    (fun x ↦ x ∈ disjointize family j) =ᶠ[cofinite] (fun x ↦ x ∈ family j) := by
  have hloss := disjointize_loss_finite family had j hpred
  filter_upwards [hloss.compl_mem_cofinite] with x hx
  apply propext
  constructor
  · exact fun hxdis ↦ disjointize_subset family j hxdis
  · intro hxj
    by_contra hxdis
    exact hx ⟨hxj, hxdis⟩

/-- Countable-family specialization: at stage `j : ℕ`, there are finitely many predecessors. -/
theorem disjointize_eventuallyEq_nat (family : ℕ → Set α)
    (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) (j : ℕ) :
    (fun x ↦ x ∈ disjointize family j) =ᶠ[cofinite] (fun x ↦ x ∈ family j) :=
  disjointize_eventuallyEq family had j (Set.finite_Iio j)

/-- Finite-family specialization.  A finite family can be put in any linear order. -/
theorem disjointize_eventuallyEq_finite [LinearOrder ι] [Finite ι]
    (family : ι → Set α) (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) (j : ι) :
    (fun x ↦ x ∈ disjointize family j) =ᶠ[cofinite] (fun x ↦ x ∈ family j) :=
  disjointize_eventuallyEq family had j (Set.toFinite _)

/-- Bundled countable version of the paper's disjointization assertion. -/
theorem exists_disjoint_refinement_nat (family : ℕ → Set α)
    (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) :
    ∃ refined : ℕ → Set α,
      (Pairwise fun i j ↦ Disjoint (refined i) (refined j)) ∧
        ∀ j, refined j ⊆ family j ∧
          (fun x ↦ x ∈ refined j) =ᶠ[cofinite] (fun x ↦ x ∈ family j) := by
  refine ⟨disjointize family, pairwise_disjoint_disjointize family, ?_⟩
  intro j
  exact ⟨disjointize_subset family j, disjointize_eventuallyEq_nat family had j⟩

/-- Bundled finite version of the paper's disjointization assertion. -/
theorem exists_disjoint_refinement_finite [LinearOrder ι] [Finite ι]
    (family : ι → Set α) (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) :
    ∃ refined : ι → Set α,
      (Pairwise fun i j ↦ Disjoint (refined i) (refined j)) ∧
        ∀ j, refined j ⊆ family j ∧
          (fun x ↦ x ∈ refined j) =ᶠ[cofinite] (fun x ↦ x ∈ family j) := by
  refine ⟨disjointize family, pairwise_disjoint_disjointize family, ?_⟩
  intro j
  exact ⟨disjointize_subset family j, disjointize_eventuallyEq_finite family had j⟩

end AlmostDisjoint

namespace BlockSystem

/-- The points retained after deleting `E l` from every block whose label belongs to `b`.
This is exactly the set `U_α` in equation (retained) of the paper. -/
def retainedBlocks (B : BlockSystem) (b : Set ℕ) (E : ℕ → Finset ℕ) : Set ℕ :=
  ⋃ l ∈ b, ↑(B.block l \ E l)

/-- On a retained label, every point missing from the retained union lies in the
corresponding deletion set. -/
theorem missingRatio_retainedBlocks_le (B : BlockSystem) (b : Set ℕ)
    (E : ℕ → Finset ℕ) {l : ℕ} (hlb : l ∈ b) :
    B.missingRatio (B.retainedBlocks b E) l ≤
      ((E l).card : ℝ) / ((B.block l).card : ℝ) := by
  classical
  unfold missingRatio
  apply div_le_div_of_nonneg_right _ (by positivity)
  norm_cast
  apply Finset.card_le_card
  intro n hn
  simp only [Finset.mem_filter] at hn
  rcases hn with ⟨hnblock, hnmissing⟩
  by_contra hnE
  apply hnmissing
  exact Set.mem_iUnion_of_mem l <| Set.mem_iUnion_of_mem hlb <| by
    simp only [Finset.mem_coe, Finset.mem_sdiff]
    exact ⟨hnblock, hnE⟩

/-- The paper's quantitative estimate `deficit ≤ R_l / card(block_l)`. -/
theorem missingRatio_retainedBlocks_le_bound (B : BlockSystem) (b : Set ℕ)
    (E : ℕ → Finset ℕ) (R : ℕ → ℕ) {l : ℕ} (hlb : l ∈ b)
    (hcard : (E l).card ≤ R l) :
    B.missingRatio (B.retainedBlocks b E) l ≤
      (R l : ℝ) / ((B.block l).card : ℝ) := by
  refine (B.missingRatio_retainedBlocks_le b E hlb).trans ?_
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast hcard

/-- Bounded block deletions with vanishing relative bound are retained by the density
filter.  The hypothesis `a \ b` finite records `b =* a` together with `b ⊆ a`, which is
the precise direction needed for the limit along `a`. -/
theorem retainedBlocks_mem_densityFilter (B : BlockSystem) {a b : Set ℕ}
    (E : ℕ → Finset ℕ) (R : ℕ → ℕ)
    (hab : (a \ b).Finite) (_hE : ∀ l, E l ⊆ B.block l)
    (hcard : ∀ l ∈ b, (E l).card ≤ R l)
    (hratio : Tendsto (fun l ↦ (R l : ℝ) / ((B.block l).card : ℝ)) atTop (nhds 0)) :
    B.retainedBlocks b E ∈ B.densityFilter a := by
  rw [mem_densityFilter_iff]
  unfold IsLarge
  have havoidAtTop : ∀ᶠ l in atTop, l ∉ a \ b := by
    rw [← Nat.cofinite_eq_atTop]
    exact hab.compl_mem_cofinite
  have havoid : ∀ᶠ l in atTop ⊓ Filter.principal a, l ∉ a \ b :=
    (inf_le_left : atTop ⊓ Filter.principal a ≤ atTop) havoidAtTop
  have hina : ∀ᶠ l in atTop ⊓ Filter.principal a, l ∈ a :=
    (inf_le_right : atTop ⊓ Filter.principal a ≤ Filter.principal a) (by simp)
  have hinb : ∀ᶠ l in atTop ⊓ Filter.principal a, l ∈ b := by
    filter_upwards [hina, havoid] with l hla hlavoid
    exact Classical.byContradiction fun hlb ↦ hlavoid ⟨hla, hlb⟩
  apply squeeze_zero' (Eventually.of_forall fun l ↦
      B.missingRatio_nonneg (B.retainedBlocks b E) l) ?_
    (hratio.mono_left inf_le_left)
  filter_upwards [hinb] with l hlb
  exact B.missingRatio_retainedBlocks_le_bound b E R hlb (hcard l hlb)

/-- Concrete specialization to the triangular preprocessing blocks.  The denominator is now the
prescribed paper size `N l`, by `blockPositions_card`. -/
theorem retainedBlocks_mem_densityFilter_ofBlockPositions
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) {a b : Set ℕ}
    (E : ℕ → Finset ℕ) (R : ℕ → ℕ)
    (hab : (a \ b).Finite) (hE : ∀ l, E l ⊆ (ofBlockPositions N hN).block l)
    (hcard : ∀ l ∈ b, (E l).card ≤ R l)
    (hratio : Tendsto (fun l ↦ (R l : ℝ) / (N l : ℝ)) atTop (nhds 0)) :
    (ofBlockPositions N hN).retainedBlocks b E ∈
      (ofBlockPositions N hN).densityFilter a := by
  apply (ofBlockPositions N hN).retainedBlocks_mem_densityFilter E R hab hE hcard
  simpa only [ofBlockPositions_card] using hratio

/-- A free ultrafilter extension can be chosen to contain every retained set supplied by
the preceding lemma. -/
theorem exists_free_ultrafilter_with_retainedBlocks (B : BlockSystem) {a b : Set ℕ}
    (ha : a.Infinite) (E : ℕ → Finset ℕ) (R : ℕ → ℕ)
    (hab : (a \ b).Finite) (hE : ∀ l, E l ⊆ B.block l)
    (hcard : ∀ l ∈ b, (E l).card ≤ R l)
    (hratio : Tendsto (fun l ↦ (R l : ℝ) / ((B.block l).card : ℝ)) atTop (nhds 0)) :
    ∃ p : Ultrafilter ℕ,
      (p : Filter ℕ) ≤ B.densityFilter a ∧ (p : Filter ℕ) ≤ cofinite ∧
        B.retainedBlocks b E ∈ p := by
  rcases B.exists_free_ultrafilter_le_densityFilter ha with ⟨p, hpD, hpFree⟩
  refine ⟨p, hpD, hpFree, hpD ?_⟩
  exact B.retainedBlocks_mem_densityFilter E R hab hE hcard hratio

end BlockSystem

end

end TopologyByExample.Wallace

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.Wallace.CountableDisjointization
section _Consolidated_013

/-!
# Disjointizing a countable almost-disjoint family

The block fusion uses a countable subfamily of the fixed almost-disjoint family.  This module
orders any countable index type by an injection into `ℕ` and applies the standard predecessor
deletion.  Each label loses only finitely many points.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/CountableDisjointization.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` in a proof; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.Wallace

noncomputable section

open AlmostDisjoint

universe u v

/-- Every countable almost-disjoint family has a pairwise disjoint refinement modulo finite
sets.  Unlike an enumeration by a surjection, this statement also handles finite and empty
index types without duplicate indices. -/
theorem exists_disjoint_refinement_countable
    {ι : Type u} {α : Type v} [Countable ι]
    (family : ι → Set α)
    (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) :
    ∃ refined : ι → Set α,
      (Pairwise fun i j ↦ Disjoint (refined i) (refined j)) ∧
        ∀ i, refined i ⊆ family i ∧ (family i \ refined i).Finite := by
  let rank : ι → ℕ := Classical.choose (exists_injective_nat ι)
  have hrank : Function.Injective rank := Classical.choose_spec (exists_injective_nat ι)
  let : LinearOrder ι := LinearOrder.lift' rank hrank
  have hpred (i : ι) : (Set.Iio i).Finite := by
    have heq : Set.Iio i = rank ⁻¹' Set.Iio (rank i) := by
      ext j
      rfl
    rw [heq]
    exact (Set.finite_Iio (rank i)).preimage hrank.injOn
  refine ⟨disjointize family, pairwise_disjoint_disjointize family, ?_⟩
  intro i
  exact ⟨disjointize_subset family i, disjointize_loss_finite family had i (hpred i)⟩

end

end TopologyByExample.Wallace

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.Wallace.TransfiniteExtension
section _Consolidated_014

/-!
# Transfinite extension of a local circle-valued character

This file isolates the transfinite part of the Wallace construction behind a small, reusable
interface.  The only input about the prepared sequences is the triangular support condition:
every coordinate occurring in the sequence coded at `codeIndex c` is strictly smaller than
`codeIndex c`.

At a coordinate in the closed set `D` we use the prescribed local character.  At a code
coordinate outside `D` we take the compact ultrafilter limit of the values of its prepared
sequence, evaluated using coordinates already defined by well-founded recursion.  All other
coordinates receive zero.  The resulting basis assignment extends uniquely to the free Abelian
group, extends the local character, and is admissible for every code.

There are no axioms or omitted proofs in this file.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/TransfiniteExtension.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
a set `D` used as a predicate is now written `(· ∈ D)` (in `LocallyAdmissible`, in the
statements of `globalCharacter_extendDomain` and `globalCharacter_eq_local_restriction`, and in
several proofs), since a set no longer coerces to a predicate; the meaning is unchanged; one
proof repaired for the `Finsupp.embDomain` API.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace TransfiniteExtension

noncomputable section

universe u v

/-! ## Abstract triangular input -/

/-- The minimal triangular data needed by the transfinite character extension. -/
structure Data (I : Type u) [LT I] where
  /-- Codes for the prepared sequences. -/
  Code : Type v
  /-- The fresh coordinate assigned to a code. -/
  codeIndex : Code ↪ I
  /-- The sequence after the finite block preprocessing. -/
  prepared : Code → ℕ → I →₀ ℤ
  /-- Every coordinate used by a prepared term precedes its code coordinate. -/
  support_lt : ∀ c n i, i ∈ (prepared c n).support → i < codeIndex c
  /-- The ultrafilter with respect to which the coded limit is imposed. -/
  p : Code → Ultrafilter ℕ

/-- Closure of `D` under the coordinates occurring in codes whose fresh coordinate lies in
`D`.  This is precisely what is needed to transfer the already-established local limits. -/
def ClosedUnderPreparedSupports {I : Type u} [LT I] (E : Data I) (D : Set I) : Prop :=
  ∀ c, E.codeIndex c ∈ D → ∀ n i, i ∈ (E.prepared c n).support → i ∈ D

/-- The local admissibility condition, stated after restricting each prepared term to `D`. -/
def LocallyAdmissible {I : Type u} [LT I] (E : Data I) (D : Set I)
    (χD : (D →₀ ℤ) →+ UnitAddCircle) : Prop :=
  ∀ (c : E.Code) (hc : E.codeIndex c ∈ D),
    Tendsto (fun n ↦ χD (Finsupp.subtypeDomain (· ∈ D) (E.prepared c n))) (E.p c)
      (nhds (χD (Finsupp.single ⟨E.codeIndex c, hc⟩ 1)))

/-! ## Evaluation below a recursive stage -/

/-- Turn the values available below stage `i` into a total basis assignment by putting zero
above the stage. -/
def stageBasis {I : Type u} [LT I] [DecidableRel ((· < ·) : I → I → Prop)] (i : I)
    (previous : ∀ j, j < i → UnitAddCircle) : I → UnitAddCircle :=
  fun j ↦ if h : j < i then previous j h else 0

/-- Evaluation of a prepared term using only values available below the current stage. -/
def stageEvaluation {I : Type u} [LT I] [DecidableRel ((· < ·) : I → I → Prop)]
    (E : Data I) (i : I)
    (previous : ∀ j, j < i → UnitAddCircle) (c : E.Code) (n : ℕ) : UnitAddCircle :=
  finsuppAddHomOfBasis (stageBasis i previous) (E.prepared c n)

/-- The compact ultrafilter limit chosen at a code coordinate. -/
def compactStageLimit {I : Type u} [LT I] [DecidableRel ((· < ·) : I → I → Prop)]
    (E : Data I) (i : I)
    (previous : ∀ j, j < i → UnitAddCircle) (c : E.Code) : UnitAddCircle :=
  (Ultrafilter.map (stageEvaluation E i previous c) (E.p c)).lim

/-- Two basis assignments that agree on the support of a vector give the same value. -/
theorem finsuppAddHomOfBasis_eq_of_eq_on_support {I : Type u}
    {z w : I → UnitAddCircle} {x : I →₀ ℤ}
    (h : ∀ i ∈ x.support, z i = w i) :
    finsuppAddHomOfBasis z x = finsuppAddHomOfBasis w x := by
  simp only [finsuppAddHomOfBasis, Finsupp.liftAddHom_apply]
  apply Finsupp.sum_congr
  intro i hi
  rw [h i hi]

/-! ## Well-founded definition of the global basis values -/

/-- One step of the recursion.  Injectivity of `codeIndex` makes the code chosen in the second
branch unique. -/
def basisStep {I : Type u} [LinearOrder I] (E : Data I) (D : Set I)
    (χD : (D →₀ ℤ) →+ UnitAddCircle) (i : I)
    (previous : ∀ j, j < i → UnitAddCircle) : UnitAddCircle := by
  classical
  exact if hi : i ∈ D then
      χD (Finsupp.single ⟨i, hi⟩ 1)
    else if hcode : ∃ c : E.Code, E.codeIndex c = i then
      compactStageLimit E i previous (Classical.choose hcode)
    else
      0

/-- The global values on the standard basis, defined by recursion along the well-order. -/
def globalBasisValue {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle) :
    I → UnitAddCircle :=
  WellFoundedLT.fix fun i previous ↦ basisStep E D χD i previous

theorem globalBasisValue_eq {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle) (i : I) :
    globalBasisValue E D χD i =
      basisStep E D χD i (fun j _ ↦ globalBasisValue E D χD j) := by
  rw [globalBasisValue, WellFoundedLT.fix_eq]

theorem globalBasisValue_of_mem {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle)
    {i : I} (hi : i ∈ D) :
    globalBasisValue E D χD i = χD (Finsupp.single ⟨i, hi⟩ 1) := by
  rw [globalBasisValue_eq]
  simp [basisStep, hi]

theorem globalBasisValue_codeIndex_of_not_mem
    {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle)
    (c : E.Code) (hc : E.codeIndex c ∉ D) :
    globalBasisValue E D χD (E.codeIndex c) =
      compactStageLimit E (E.codeIndex c)
        (fun j _ ↦ globalBasisValue E D χD j) c := by
  rw [globalBasisValue_eq]
  simp only [basisStep, hc, dite_false]
  let hex : ∃ d : E.Code, E.codeIndex d = E.codeIndex c := ⟨c, rfl⟩
  rw [dite_eq_left hex]
  have hchosen : Classical.choose hex = c := by
    apply E.codeIndex.injective
    exact Classical.choose_spec hex
  rw [hchosen]

/-! ## The global character and its extension property -/

/-- The unique additive character determined by the recursively constructed basis values. -/
def globalCharacter {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle) :
    (I →₀ ℤ) →+ UnitAddCircle :=
  finsuppAddHomOfBasis (globalBasisValue E D χD)

@[simp]
theorem globalCharacter_single_one {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle) (i : I) :
    globalCharacter E D χD (Finsupp.single i 1) = globalBasisValue E D χD i := by
  simp [globalCharacter]

/-- On finitely supported vectors on `D`, the global character is exactly the prescribed local
character. -/
theorem globalCharacter_extendDomain {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle)
    (x : D →₀ ℤ) :
    globalCharacter E D χD (Finsupp.embDomain (.subtype (· ∈ D)) x) = χD x := by
  let inclusion : (D →₀ ℤ) →+ (I →₀ ℤ) :=
    Finsupp.embDomain.addMonoidHom (.subtype (· ∈ D))
  have hhom : (globalCharacter E D χD).comp inclusion = χD := by
    apply Finsupp.addHom_ext
    intro i n
    change globalCharacter E D χD (Finsupp.embDomain _ (Finsupp.single i n)) = _
    rw [Finsupp.embDomain_single]
    simp only [globalCharacter, finsuppAddHomOfBasis_single]
    have hbasis := globalBasisValue_of_mem E D χD
      (i := (Function.Embedding.subtype (· ∈ D)) i) i.property
    have hbasis' :
        globalBasisValue E D χD ((Function.Embedding.subtype (· ∈ D)) i) =
          χD (Finsupp.single i 1) := by
      simpa using hbasis
    calc
      n • globalBasisValue E D χD ((Function.Embedding.subtype (· ∈ D)) i) =
          n • χD (Finsupp.single i 1) := congrArg (fun z ↦ n • z) hbasis'
      _ = χD (n • Finsupp.single i 1) := (map_zsmul χD _ _).symm
      _ = χD (Finsupp.single i n) := by simp
  exact DFunLike.congr_fun hhom x

/-- Equivalent extension statement for an ambient vector whose support is contained in `D`. -/
theorem globalCharacter_eq_local_restriction {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle)
    (x : I →₀ ℤ) (hx : ∀ i ∈ x.support, i ∈ D) :
    globalCharacter E D χD x = χD (Finsupp.subtypeDomain (· ∈ D) x) := by
  have hxrange : (↑x.support : Set I) ⊆
      Set.range (Function.Embedding.subtype (· ∈ D)) := by
    intro i hi
    exact ⟨⟨i, hx i hi⟩, rfl⟩
  obtain ⟨y, rfl⟩ :=
    (Finsupp.mem_range_embDomain_iff (Function.Embedding.subtype (· ∈ D)) x).2 hxrange
  rw [globalCharacter_extendDomain E D χD y]
  congr 1
  ext i
  exact (Finsupp.embDomain_apply_self (Function.Embedding.subtype (· ∈ D)) y i).symm

/-! ## Admissibility at every code -/

theorem stageEvaluation_eq_globalCharacter
    {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle)
    (c : E.Code) (n : ℕ) :
    stageEvaluation E (E.codeIndex c)
        (fun j _ ↦ globalBasisValue E D χD j) c n =
      globalCharacter E D χD (E.prepared c n) := by
  apply finsuppAddHomOfBasis_eq_of_eq_on_support
  intro i hi
  simp [stageBasis, E.support_lt c n i hi]

/-- Compactness of the circle supplies the limit used at each external code coordinate. -/
theorem tendsto_stageEvaluation_compactLimit
    {I : Type u} [LinearOrder I] (E : Data I) (i : I)
    (previous : ∀ j, j < i → UnitAddCircle) (c : E.Code) :
    Tendsto (stageEvaluation E i previous c) (E.p c)
      (nhds (compactStageLimit E i previous c)) := by
  exact (Ultrafilter.map (stageEvaluation E i previous c) (E.p c)).le_nhds_lim

/-- The transfinite extension is admissible for every prepared code, including codes outside
the local closed set. -/
theorem globalCharacter_admissible
    {I : Type u} [LinearOrder I] [WellFoundedLT I]
    (E : Data I) (D : Set I) (χD : (D →₀ ℤ) →+ UnitAddCircle)
    (hclosed : ClosedUnderPreparedSupports E D)
    (hlocal : LocallyAdmissible E D χD) :
    ∀ c : E.Code,
      Tendsto (fun n ↦ globalCharacter E D χD (E.prepared c n)) (E.p c)
        (nhds (globalCharacter E D χD (Finsupp.single (E.codeIndex c) 1))) := by
  intro c
  by_cases hc : E.codeIndex c ∈ D
  · have heval :
        (fun n ↦ globalCharacter E D χD (E.prepared c n)) =
          (fun n ↦ χD (Finsupp.subtypeDomain (· ∈ D) (E.prepared c n))) := by
      funext n
      exact globalCharacter_eq_local_restriction E D χD (E.prepared c n)
        (hclosed c hc n)
    have hbasis :
        globalCharacter E D χD (Finsupp.single (E.codeIndex c) 1) =
          χD (Finsupp.single ⟨E.codeIndex c, hc⟩ 1) := by
      rw [globalCharacter_single_one, globalBasisValue_of_mem E D χD hc]
    rw [heval, hbasis]
    exact hlocal c hc
  · have hlim := tendsto_stageEvaluation_compactLimit E (E.codeIndex c)
        (fun j _ ↦ globalBasisValue E D χD j) c
    have heval :
        (fun n ↦ globalCharacter E D χD (E.prepared c n)) =
          stageEvaluation E (E.codeIndex c)
            (fun j _ ↦ globalBasisValue E D χD j) c := by
      funext n
      exact (stageEvaluation_eq_globalCharacter E D χD c n).symm
    rw [heval, globalCharacter_single_one,
      globalBasisValue_codeIndex_of_not_mem E D χD c hc]
    exact hlim

/-! ## Specialization of the index type to the continuum well-order -/

/-- The generic theorem applies directly to the canonical continuum index constructed in
`TriangularPreprocess`.  Concrete fusion data only has to fill the fields of `Data`. -/
abbrev ContinuumData := Data TriangularPreprocess.ContinuumIndex

end

end TransfiniteExtension
end TopologyByExample.Wallace

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.Wallace.ConcreteData
section _Consolidated_015

/-!
# Concrete triangular data and block-density ultrafilters

This module makes all global choices which are shared by the local character fusions.  For
arbitrary positive block sizes and arbitrary bounded-independence thresholds, it chooses the
prepared subsequence of every triangularly coded injective sequence.  It also transports the
standard continuum-sized almost-disjoint family to the canonical continuum index and chooses a
free block-density ultrafilter for every code.

The choices here are entirely set-theoretic.  No topology on the free group and no character is
assumed.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/ConcreteData.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
no further changes were needed; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace ConcreteData

noncomputable section

open TriangularPreprocess
open FiniteCombinatorics

/-! ## Almost-disjoint labels indexed by the triangular codes -/

/-- The canonical continuum index is in bijection with the binary streams. -/
def continuumIndexEquivBinaryStream : ContinuumIndex ≃ (ℕ → Bool) := by
  apply Classical.choice
  apply Cardinal.eq.mp
  rw [mk_continuumIndex, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
  simp only [Cardinal.lift_id, Cardinal.two_power_aleph0]

/-- The almost-disjoint set of block labels assigned to a code. -/
def label (a : ContinuumIndex) : Set ℕ :=
  binaryBranchOnNat (continuumIndexEquivBinaryStream a)

theorem label_infinite (a : ContinuumIndex) : (label a).Infinite :=
  binaryBranchOnNat_infinite _

theorem label_inter_finite {a b : ContinuumIndex} (hab : a ≠ b) :
    (label a ∩ label b).Finite := by
  apply binaryBranchOnNat_inter_finite
  exact continuumIndexEquivBinaryStream.injective.ne hab

theorem label_pairwise :
    Pairwise fun a b : ContinuumIndex ↦ (label a ∩ label b).Finite := by
  intro a b hab
  exact label_inter_finite hab

/-! ## The globally prepared sequences -/

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- The strictly increasing subsequence selector supplied by block preprocessing. -/
def selector (a : ContinuumIndex) : ℕ → ℕ :=
  Classical.choose (triangular_block_preprocess a N hN M)

theorem selector_strictMono (a : ContinuumIndex) : StrictMono (selector N hN M a) :=
  (Classical.choose_spec (triangular_block_preprocess a N hN M)).1

/-- The prepared subsequence coded by `a`. -/
def prepared (a : ContinuumIndex) (n : ℕ) : ContinuumFreeGroup :=
  codedSequence a (selector N hN M a n)

/-- The shifted finite set in block `l`. -/
def differenceBlock (a : ContinuumIndex) (l : ℕ) : Finset ContinuumFreeGroup :=
  (blockPositions N hN l).image fun n ↦ prepared N hN M a n - codeBasisVector a

theorem differenceBlock_boundedIndependent (a : ContinuumIndex) (l : ℕ) :
    BoundedIndependent (M l) (differenceBlock N hN M a l) := by
  exact (Classical.choose_spec (triangular_block_preprocess a N hN M)).2.1 l |>.2

theorem prepared_support_lt (a : ContinuumIndex) (n : ℕ) (i : ContinuumIndex)
    (hi : i ∈ (prepared N hN M a n).support) : i < codeIndex a := by
  exact (Classical.choose_spec (triangular_block_preprocess a N hN M)).2.2 n i hi

theorem prepared_injective (a : ContinuumIndex) :
    Function.Injective (prepared N hN M a) :=
  (codedSequence_injective a).comp (selector_strictMono N hN M a).injective

/-- Translating a prepared sequence by its prescribed basis point preserves injectivity. -/
theorem preparedDifference_injective (a : ContinuumIndex) :
    Function.Injective
      (fun n ↦ prepared N hN M a n - codeBasisVector a) := by
  intro m n hmn
  apply prepared_injective N hN M a
  exact sub_left_injective hmn

/-- Each shifted block has exactly the scheduled cardinality `N l`, as in
Lemma 5.3 of the paper. -/
theorem differenceBlock_card (a : ContinuumIndex) (l : ℕ) :
    (differenceBlock N hN M a l).card = N l := by
  rw [differenceBlock,
    Finset.card_image_iff.mpr (preparedDifference_injective N hN M a).injOn,
    blockPositions_card]

theorem differenceBlock_subset_range (a : ContinuumIndex) (l : ℕ) :
    ↑(differenceBlock N hN M a l) ⊆
      Set.range (fun n ↦ prepared N hN M a n - codeBasisVector a) := by
  intro x hx
  simp only [differenceBlock, Finset.mem_coe, Finset.mem_image] at hx
  obtain ⟨n, _hn, rfl⟩ := hx
  exact Set.mem_range_self n

/-! ## The fixed free ultrafilters -/

/-- The block system determined by the prescribed sizes. -/
abbrev blocks : BlockSystem := BlockSystem.ofBlockPositions N hN

/-- A free ultrafilter extending the density filter assigned to code `a`. -/
def ultrafilter (a : ContinuumIndex) : Ultrafilter ℕ :=
  Classical.choose ((blocks N hN).exists_free_ultrafilter_le_densityFilter (label_infinite a))

theorem ultrafilter_le_density (a : ContinuumIndex) :
    (ultrafilter N hN a : Filter ℕ) ≤ (blocks N hN).densityFilter (label a) :=
  (Classical.choose_spec
    ((blocks N hN).exists_free_ultrafilter_le_densityFilter (label_infinite a))).1

theorem ultrafilter_free (a : ContinuumIndex) :
    (ultrafilter N hN a : Filter ℕ) ≤ cofinite :=
  (Classical.choose_spec
    ((blocks N hN).exists_free_ultrafilter_le_densityFilter (label_infinite a))).2

/-! ## Packaging for the transfinite extension -/

/-- The concrete triangular data used by the transfinite recursion. -/
def transfiniteData : TransfiniteExtension.ContinuumData where
  Code := ContinuumIndex
  codeIndex := codeIndex
  prepared := prepared N hN M
  support_lt := prepared_support_lt N hN M
  p := ultrafilter N hN

end

end ConcreteData
end TopologyByExample.Wallace

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.Wallace.ConcreteClosure
section _Consolidated_016

/-!
# Concrete countable dependency closures

For a nonzero vector `x`, this module closes its finite support under all prepared sequences
whose fresh code coordinate has entered the closure.  The resulting coordinate set is
countable, contains the support of `x`, and has exactly the closure property required by the
transfinite character extension.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/ConcreteClosure.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `have` for propositional instances in a proof; no statement
changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.Wallace
namespace ConcreteClosure

noncomputable section

open TriangularPreprocess
open ConcreteData

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- All coordinates occurring in the prepared sequence attached to `a`. -/
def dependency (a : ContinuumIndex) : Set ContinuumIndex :=
  ⋃ n, ↑(prepared N hN M a n).support

theorem dependency_countable (a : ContinuumIndex) :
    (dependency N hN M a).Countable := by
  apply Set.countable_iUnion
  intro n
  exact (prepared N hN M a n).support.finite_toSet.countable

/-- The least closure obtained in finitely many dependency steps from the support of `x`. -/
def closure (x : ContinuumFreeGroup) : Set ContinuumIndex :=
  dependencyClosure codeIndex (dependency N hN M) ↑x.support

theorem support_subset_closure (x : ContinuumFreeGroup) :
    ↑x.support ⊆ closure N hN M x :=
  subset_dependencyClosure codeIndex (dependency N hN M) ↑x.support

theorem closure_countable (x : ContinuumFreeGroup) :
    (closure N hN M x).Countable := by
  apply countable_dependencyClosure codeIndex (dependency N hN M)
  · exact dependency_countable N hN M
  · exact x.support.finite_toSet.countable

/-- The closure contains every coordinate of each relevant prepared sequence. -/
theorem prepared_support_mem_closure (x : ContinuumFreeGroup)
    (a : ContinuumIndex) (ha : codeIndex a ∈ closure N hN M x)
    (n : ℕ) (i : ContinuumIndex) (hi : i ∈ (prepared N hN M a n).support) :
    i ∈ closure N hN M x := by
  apply dependency_subset_closure_of_index_mem
      codeIndex (dependency N hN M) ↑x.support ha
  exact Set.mem_iUnion_of_mem n hi

theorem closure_closedUnderPreparedSupports (x : ContinuumFreeGroup) :
    TransfiniteExtension.ClosedUnderPreparedSupports
      (transfiniteData N hN M) (closure N hN M x) := by
  intro a ha n i hi
  exact prepared_support_mem_closure N hN M x a ha n i hi

/-- A nonzero vector gives a nonempty coordinate closure. -/
theorem closure_nonempty {x : ContinuumFreeGroup} (hx : x ≠ 0) :
    (closure N hN M x).Nonempty := by
  obtain ⟨i, hi⟩ := Finsupp.support_nonempty_iff.mpr hx
  exact ⟨i, support_subset_closure N hN M x hi⟩

/-- A fixed surjective enumeration of a nonempty concrete closure. -/
def enumeration {x : ContinuumFreeGroup} (hx : x ≠ 0) :
    ℕ → closure N hN M x := by
  letI : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  letI : Nonempty (closure N hN M x) := (closure_nonempty N hN M hx).to_subtype
  exact Classical.choose (exists_surjective_nat (closure N hN M x))

theorem enumeration_surjective {x : ContinuumFreeGroup} (hx : x ≠ 0) :
    Function.Surjective (enumeration N hN M hx) := by
  have : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  have : Nonempty (closure N hN M x) := (closure_nonempty N hN M hx).to_subtype
  exact Classical.choose_spec (exists_surjective_nat (closure N hN M x))

end

end ConcreteClosure
end TopologyByExample.Wallace

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.Wallace.GlobalAssembly
section _Consolidated_017

/-!
# From the local fusions to the Wallace counterexample

This module performs the final global assembly.  Its only input is the output of the countable
fusion: for each nonzero vector, a character on its concrete countable dependency closure which
detects that vector and satisfies the prescribed ultrafilter limits for all codes internal to the
closure.  The transfinite recursion extends each such character to the whole free group and
makes it admissible at every code.  The resulting characters form a separating family, so the
minimal construction interface yields the Wallace semigroup.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/GlobalAssembly.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
since a `Set` is no longer coerced to a predicate, `Finsupp.subtypeDomain` is
applied to `(· ∈ closure N hN M x.val)` in `HasLocalSeparatingCharacters` and
`localCharacter_self_ne_zero`; numeric subtype projections replaced by `.val`, and `letI`
replaced by `have` in a proof.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace GlobalAssembly

noncomputable section

open TriangularPreprocess
open ConcreteData
open ConcreteClosure
open TransfiniteExtension

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- The exact local output required from the countable fusion. -/
def HasLocalSeparatingCharacters : Prop :=
  ∀ x : {x : ContinuumFreeGroup // x ≠ 0},
    ∃ χD : (closure N hN M x.val →₀ ℤ) →+ UnitAddCircle,
      χD (Finsupp.subtypeDomain (· ∈ closure N hN M x.val) x.val) ≠ 0 ∧
        LocallyAdmissible (transfiniteData N hN M) (closure N hN M x.val) χD

variable (H : HasLocalSeparatingCharacters N hN M)

/-- The chosen local character for a nonzero vector. -/
def localCharacter (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    (closure N hN M x.val →₀ ℤ) →+ UnitAddCircle :=
  Classical.choose (H x)

theorem localCharacter_self_ne_zero (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    localCharacter N hN M H x
      (Finsupp.subtypeDomain (· ∈ closure N hN M x.val) x.val) ≠ 0 :=
  (Classical.choose_spec (H x)).1

theorem localCharacter_admissible (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    LocallyAdmissible (transfiniteData N hN M) (closure N hN M x.val)
      (localCharacter N hN M H x) :=
  (Classical.choose_spec (H x)).2

/-- Extend the chosen local character by the well-founded triangular recursion. -/
def globalCharacter (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    ContinuumFreeGroup →+ UnitAddCircle :=
  TransfiniteExtension.globalCharacter (transfiniteData N hN M)
    (closure N hN M x.val) (localCharacter N hN M H x)

theorem globalCharacter_self_ne_zero (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    globalCharacter N hN M H x x.val ≠ 0 := by
  rw [globalCharacter,
    TransfiniteExtension.globalCharacter_eq_local_restriction]
  · exact localCharacter_self_ne_zero N hN M H x
  · exact support_subset_closure N hN M x.val

theorem globalCharacter_admissible (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : ContinuumIndex) :
    Tendsto
      (fun n ↦ globalCharacter N hN M H x (prepared N hN M a n))
      (ultrafilter N hN a)
      (nhds (globalCharacter N hN M H x (codeBasisVector a))) := by
  exact TransfiniteExtension.globalCharacter_admissible
    (transfiniteData N hN M) (closure N hN M x.val)
    (localCharacter N hN M H x)
    (closure_closedUnderPreparedSupports N hN M x.val)
    (localCharacter_admissible N hN M H x) a

/-- The completely concrete separating package obtained from the local fusion theorem. -/
def separationPackage : SeparationPackage ContinuumIndex where
  Code := ContinuumIndex
  codeEquiv := sequenceCodeEquiv
  codeIndex := codeIndex
  subsequence := selector N hN M
  subsequence_strictMono := selector_strictMono N hN M
  ultrafilter := ultrafilter N hN
  ultrafilter_free := ultrafilter_free N hN
  character := globalCharacter N hN M H
  character_self_ne_zero := globalCharacter_self_ne_zero N hN M H
  character_limit := by
    intro a x
    exact globalCharacter_admissible N hN M H x a

/-- Once the local fusion has been proved for the concrete schedule, the existential Wallace
counterexample follows without any additional topological or set-theoretic assumption. -/
theorem wallaceCounterexampleExists_of_local
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (H : HasLocalSeparatingCharacters N hN M) : WallaceCounterexampleExists := by
  have : Infinite ContinuumIndex := continuumIndex_infinite
  exact (separationPackage N hN M H).wallaceCounterexampleExists

end

end GlobalAssembly
end TopologyByExample.Wallace

end

end _Consolidated_017

-- Source: TopologyByExample.Spaces.Wallace.LocalEnumeration
section _Consolidated_018

/-!
# Enumeration of a countable local free group

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/LocalEnumeration.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `have` for propositional instances in proofs; an import of
`Mathlib.Data.Finsupp.Encodable` added (upstream had it through `import Mathlib`); no statement
changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace
namespace ConcreteClosure

noncomputable section

open TriangularPreprocess

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- The free Abelian group on a countable coordinate closure is countable. -/
theorem localFreeGroup_countable (x : ContinuumFreeGroup) :
    Countable (closure N hN M x →₀ ℤ) := by
  have : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  infer_instance

/-- A fixed surjective enumeration of every local free group. -/
def groupEnumeration (x : ContinuumFreeGroup) :
    ℕ → (closure N hN M x →₀ ℤ) := by
  letI : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  exact Classical.choose (exists_surjective_nat (closure N hN M x →₀ ℤ))

theorem groupEnumeration_surjective (x : ContinuumFreeGroup) :
    Function.Surjective (groupEnumeration N hN M x) := by
  have : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  exact Classical.choose_spec (exists_surjective_nat (closure N hN M x →₀ ℤ))

end

end ConcreteClosure
end TopologyByExample.Wallace

end

end _Consolidated_018
