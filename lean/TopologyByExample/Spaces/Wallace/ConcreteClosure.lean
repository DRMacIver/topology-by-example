/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import Mathlib.Data.Set.Countable
public import TopologyByExample.Spaces.Wallace.BlockFilters
public import TopologyByExample.Spaces.Wallace.TriangularPreprocess

/-!
# `TopologyByExample.Spaces.Wallace.ConcreteClosure`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.Wallace.TransfiniteExtension
section _Consolidated_001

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
end _Consolidated_001

-- Source: TopologyByExample.Spaces.Wallace.CountableClosure
section _Consolidated_002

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
end _Consolidated_002

-- Source: TopologyByExample.Spaces.Wallace.ConcreteData
section _Consolidated_003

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
end _Consolidated_003

-- Source: TopologyByExample.Spaces.Wallace.ConcreteClosure
section _Consolidated_004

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
end _Consolidated_004
