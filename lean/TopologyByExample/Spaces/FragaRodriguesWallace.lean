/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Spaces.Wallace.FullTopologyMain
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.FragaRodriguesWallace`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.Wallace.Main
section _Consolidated_001

/-!
# The concrete Wallace counterexample

This file closes the construction.  All numerical parameters, subsequences, filters,
ultrafilters, finite character approximations, countable fusions, transfinite extensions, and
the final topology have been constructed in the imported modules.  The theorem below has no
mathematical hypothesis.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/Main.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` (data) or `have` (propositional instances) in proofs; no
statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

open TriangularPreprocess

/-- A closed, witness-level form of the main construction.

There is a Hausdorff group topology on the canonical free Abelian group of rank continuum for
which the nonnegative cone, with its induced topology, is countably compact and is a Wallace
semigroup.  The explicit `CountablyCompactSpace` conjunct records the principal topological
conclusion separately, although it is also contained in `IsWallaceSemigroup`. -/
theorem continuumFreeGroup_positiveCone_isWallace :
    ∃ topology : TopologicalSpace ContinuumFreeGroup,
      @IsTopologicalAddGroup ContinuumFreeGroup topology _ ∧
      @T2Space ContinuumFreeGroup topology ∧
      @CountablyCompactSpace (positiveCone ContinuumIndex)
        (TopologicalSpace.induced
          (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) topology) ∧
      @IsWallaceSemigroup (positiveCone ContinuumIndex)
        (TopologicalSpace.induced
          (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) topology) _ := by
  let C : SeparationPackage ContinuumIndex := continuumFullSeparationPackage
  let topology : TopologicalSpace ContinuumFreeGroup := C.initialTopology
  let : TopologicalSpace ContinuumFreeGroup := topology
  have : IsTopologicalAddGroup ContinuumFreeGroup := C.initial_isTopologicalAddGroup
  have : T2Space ContinuumFreeGroup := C.initial_t2Space
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let i : ContinuumIndex := Classical.choice inferInstance
  have hwallace : IsWallaceSemigroup (positiveCone ContinuumIndex) :=
    positiveCone_isWallace_of_limitProperty ContinuumIndex i
      C.positiveCone_hasWallaceLimitProperty
  refine ⟨topology, C.initial_isTopologicalAddGroup, C.initial_t2Space, ?_, hwallace⟩
  exact hwallace.2.2.2.1

/-- There exists a Hausdorff countably compact cancellative topological additive monoid which is
not a group.  The stronger public theorem in `TychonoffWallace.lean` also exposes commutativity
and Tychonoffness in its proposition. -/
theorem wallaceCounterexampleExists : WallaceCounterexampleExists :=
  by
    have : Infinite ContinuumIndex := continuumIndex_infinite
    exact continuumFullSeparationPackage.wallaceCounterexampleExists

end TopologyByExample.Wallace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.Wallace.TychonoffWallace
section _Consolidated_002

/-!
# The commutative Tychonoff Wallace semigroup

The original Wallace interface records Hausdorffness, countable compactness, cancellation and a
noninvertible element.  The paper's printed corollary also says that the witness is commutative
and Tychonoff.  This module makes both properties part of the public proposition.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/TychonoffWallace.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` (data) or `have` (propositional instances) in proofs;
no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess

namespace FullCharacterPackage

variable {G : Type*} [AddCommGroup G]

/-- The initial topology is Tychonoff (`T₃.₅` in mathlib), since evaluation embeds the group into
a product of circles. -/
theorem initial_t35Space (C : FullCharacterPackage G) :
    @T35Space G C.initialTopology := by
  let : TopologicalSpace G := C.initialTopology
  exact C.evaluation_injective.isEmbedding_induced.t35Space

end FullCharacterPackage

namespace SeparationPackage

variable {I : Type*}

theorem initial_t35Space (C : SeparationPackage I) :
    @T35Space (I →₀ ℤ) C.initialTopology :=
  C.toFullCharacterPackage.initial_t35Space

end SeparationPackage

/-- The exact existential content of the paper's Wallace corollary.  The algebraic structure is
explicitly commutative and the separation property is explicitly Tychonoff. -/
def CommutativeTychonoffWallaceCounterexampleExists : Prop :=
  ∃ (S : Type) (topology : TopologicalSpace S) (monoid : AddCommMonoid S),
    @T35Space S topology ∧
      @IsWallaceSemigroup S topology monoid.toAddMonoid

/-- The concrete nonnegative cone, with all properties in the printed corollary visible. -/
theorem continuumPositiveCone_isCommutativeTychonoffWallace :
    ∃ topology : TopologicalSpace (positiveCone ContinuumIndex),
      @T35Space (positiveCone ContinuumIndex) topology ∧
        @IsWallaceSemigroup (positiveCone ContinuumIndex) topology _ := by
  let C : SeparationPackage ContinuumIndex := continuumFullSeparationPackage
  let ambientTopology : TopologicalSpace ContinuumFreeGroup := C.initialTopology
  let : TopologicalSpace ContinuumFreeGroup := ambientTopology
  have : IsTopologicalAddGroup ContinuumFreeGroup := C.initial_isTopologicalAddGroup
  have : T2Space ContinuumFreeGroup := C.initial_t2Space
  have : T35Space ContinuumFreeGroup := C.initial_t35Space
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let coneTopology : TopologicalSpace (positiveCone ContinuumIndex) :=
    TopologicalSpace.induced
      (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) ambientTopology
  let : TopologicalSpace (positiveCone ContinuumIndex) := coneTopology
  let i : ContinuumIndex := Classical.choice inferInstance
  have hwallace : IsWallaceSemigroup (positiveCone ContinuumIndex) :=
    positiveCone_isWallace_of_limitProperty ContinuumIndex i
      C.positiveCone_hasWallaceLimitProperty
  exact ⟨coneTopology, inferInstance, hwallace⟩

/-- **Formal counterpart of the paper's Wallace corollary.**  There exists a commutative
Tychonoff countably compact topological semigroup with two-sided cancellation which is not a
group.  `Wallace.Audit` records the standard classical Lean foundations used by the proof. -/
theorem commutativeTychonoffWallaceCounterexampleExists :
    CommutativeTychonoffWallaceCounterexampleExists := by
  obtain ⟨topology, hT35, hwallace⟩ :=
    continuumPositiveCone_isCommutativeTychonoffWallace
  exact ⟨positiveCone ContinuumIndex, topology, inferInstance, hT35, hwallace⟩

end

end TopologyByExample.Wallace

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.FragaRodriguesWallace
section _Consolidated_003

/-!
# The Fraga–Rodrigues countably compact group and Wallace semigroup

This module exposes two canonical space carriers from the ZFC construction of J. T. Fraga and
V. de O. Rodrigues (arXiv:2608.17317, ported in `TopologyByExample.OpenProblems.Solutions.Wallace`):

1. `FragaRodriguesGroup`: the free Abelian group of rank `𝔠` equipped with the Fraga–Rodrigues
   Hausdorff countably compact group topology without nontrivial convergent sequences (and not
   `ω`-bounded).
2. `FragaRodriguesWallaceSemigroup`: its nonnegative cone with the subspace topology, a commutative
   Tychonoff countably compact cancellative topological semigroup that is not a group (a ZFC
   Wallace semigroup) with no nontrivial convergent sequences.

## References

* J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and countably compact torsion-free
  Abelian groups in ZFC*, arXiv:2608.17317 (2026), preprint.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Filter Topology TopologicalSpace
open TopologyByExample.Wallace TopologyByExample.Wallace.TriangularPreprocess

namespace TopologyByExample.Spaces.FragaRodriguesWallace

/-! ### 1. The Fraga–Rodrigues countably compact free Abelian group -/

/-- The Fraga–Rodrigues countably compact free Abelian group of rank `𝔠` in ZFC. -/
def FragaRodriguesGroup : Type := ContinuumFreeGroup

instance : TopologicalSpace FragaRodriguesGroup :=
  continuumFullSeparationPackage.initialTopology

instance : Nonempty FragaRodriguesGroup := ⟨(0 : ContinuumFreeGroup)⟩

instance : Nontrivial FragaRodriguesGroup := by
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let i : ContinuumIndex := Classical.choice inferInstance
  refine ⟨(0 : ContinuumFreeGroup), Finsupp.single i (1 : ℤ), ?_⟩
  intro h
  have h1 := congrArg (fun f : ContinuumFreeGroup ↦ f i) h
  simp at h1

/-- `FragaRodriguesGroup` is Hausdorff. -/
theorem group_t2Space : T2Space FragaRodriguesGroup :=
  continuumFullSeparationPackage.initial_t2Space

/-- `FragaRodriguesGroup` admits a compatible topological group structure. -/
theorem group_admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure FragaRodriguesGroup := by
  have hadd : @IsTopologicalAddGroup ContinuumFreeGroup
      continuumFullSeparationPackage.initialTopology _ :=
    continuumFullSeparationPackage.initial_isTopologicalAddGroup
  let grp : Group FragaRodriguesGroup :=
    (inferInstance : Group (Multiplicative ContinuumFreeGroup))
  refine ⟨⟨grp, ?_⟩⟩
  exact @IsTopologicalGroup.mk FragaRodriguesGroup _ grp
    ⟨hadd.continuous_add⟩ ⟨hadd.continuous_neg⟩

/-- `FragaRodriguesGroup` is countably compact. -/
theorem group_countablyCompactSpace : CountablyCompactSpace FragaRodriguesGroup :=
  continuumFullSeparationPackage.initial_countablyCompactSpace

/-- `FragaRodriguesGroup` has no nontrivial convergent sequence. -/
theorem group_not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence FragaRodriguesGroup := by
  rintro ⟨⟨f, x, hinj, htend⟩⟩
  have hev : ∀ᶠ n in atTop, f n = x :=
    continuumFullSeparationPackage.initial_onlyEventuallyConstantConvergentSequences f x htend
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have heq : f N = f (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hinj heq)

/-- `FragaRodriguesGroup` is not `ω`-bounded. -/
theorem group_not_omegaBounded :
    ¬ ∀ s : Set FragaRodriguesGroup, s.Countable → IsCompact (closure s) := by
  intro hω
  have : Infinite ContinuumIndex := continuumIndex_infinite
  exact @TopologyByExample.OpenProblems.Solutions.TbeOp0667.finsupp_int_not_isOmegaBounded
    ContinuumIndex (Classical.choice inferInstance)
    continuumFullSeparationPackage.initialTopology
    continuumFullSeparationPackage.initial_isTopologicalAddGroup
    continuumFullSeparationPackage.initial_t2Space
    hω

/-- `FragaRodriguesGroup` has cardinality `𝔠`. -/
theorem group_card_eq_continuum : #FragaRodriguesGroup = Cardinal.continuum :=
  mk_continuumFreeGroup

/-! ### 2. The Fraga–Rodrigues Wallace semigroup -/

/-- The Fraga–Rodrigues commutative Tychonoff Wallace semigroup (the nonnegative cone of
`FragaRodriguesGroup` with the subspace topology). -/
def FragaRodriguesWallaceSemigroup : Type := positiveCone ContinuumIndex

instance : TopologicalSpace FragaRodriguesWallaceSemigroup :=
  TopologicalSpace.induced
    (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup))
    continuumFullSeparationPackage.initialTopology

/-- Inclusion of `FragaRodriguesWallaceSemigroup` into `FragaRodriguesGroup`. -/
def wallaceToGroup (z : FragaRodriguesWallaceSemigroup) : FragaRodriguesGroup :=
  Subtype.val z

instance : Nonempty FragaRodriguesWallaceSemigroup := ⟨(0 : positiveCone ContinuumIndex)⟩

instance : Nontrivial FragaRodriguesWallaceSemigroup := by
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let i : ContinuumIndex := Classical.choice inferInstance
  let e : positiveCone ContinuumIndex := ⟨Finsupp.single i (1 : ℤ), by
    intro j
    by_cases h : j = i
    · subst h; simp
    · simp [Ne.symm h]⟩
  refine ⟨(0 : positiveCone ContinuumIndex), e, ?_⟩
  intro h
  have h1 : ((0 : positiveCone ContinuumIndex) : ContinuumFreeGroup) i =
      (e : ContinuumFreeGroup) i :=
    congrArg (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup) i) h
  change (0 : ℤ) = (Finsupp.single i (1 : ℤ)) i at h1
  simp at h1

/-- `FragaRodriguesWallaceSemigroup` is Tychonoff (`T₃.₅`). -/
theorem wallace_t35Space : T35Space FragaRodriguesWallaceSemigroup := by
  have : T35Space FragaRodriguesGroup := continuumFullSeparationPackage.initial_t35Space
  exact (Subtype.val_injective (p := fun x : ContinuumFreeGroup ↦ x ∈ positiveCone ContinuumIndex)
    |>.isEmbedding_induced (f := wallaceToGroup)).t35Space

/-- `FragaRodriguesWallaceSemigroup` is completely regular. -/
theorem wallace_completelyRegularSpace : CompletelyRegularSpace FragaRodriguesWallaceSemigroup :=
  letI := wallace_t35Space; inferInstance

/-- `FragaRodriguesWallaceSemigroup` is Hausdorff. -/
theorem wallace_t2Space : T2Space FragaRodriguesWallaceSemigroup :=
  letI := wallace_t35Space; inferInstance

/-- `FragaRodriguesWallaceSemigroup` is a commutative Wallace semigroup (countably compact,
Hausdorff, cancellative, non-group topological monoid). -/
theorem wallace_isWallaceSemigroup :
    @IsWallaceSemigroup (positiveCone ContinuumIndex)
      (inferInstance : TopologicalSpace FragaRodriguesWallaceSemigroup) _ := by
  let C : SeparationPackage ContinuumIndex := continuumFullSeparationPackage
  let : TopologicalSpace ContinuumFreeGroup := C.initialTopology
  have : IsTopologicalAddGroup ContinuumFreeGroup := C.initial_isTopologicalAddGroup
  have : T2Space ContinuumFreeGroup := C.initial_t2Space
  have : Infinite ContinuumIndex := continuumIndex_infinite
  exact positiveCone_isWallace_of_limitProperty ContinuumIndex (Classical.choice inferInstance)
    C.positiveCone_hasWallaceLimitProperty

/-- `FragaRodriguesWallaceSemigroup` is countably compact. -/
theorem wallace_countablyCompactSpace : CountablyCompactSpace FragaRodriguesWallaceSemigroup :=
  wallace_isWallaceSemigroup.2.2.2.1

/-- `FragaRodriguesWallaceSemigroup` has no nontrivial convergent sequence. -/
theorem wallace_not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence FragaRodriguesWallaceSemigroup := by
  rintro ⟨⟨f, x, hinj, htend⟩⟩
  have hcont : Continuous wallaceToGroup := continuous_induced_dom
  have hinj' : Function.Injective (fun n ↦ wallaceToGroup (f n)) :=
    Subtype.val_injective.comp hinj
  exact group_not_hasNontrivialConvergentSequence
    ⟨⟨_, _, hinj', (hcont.tendsto x).comp htend⟩⟩

/-- `FragaRodriguesWallaceSemigroup` has cardinality `𝔠`. -/
theorem wallace_card_eq_continuum : #FragaRodriguesWallaceSemigroup = Cardinal.continuum := by
  apply le_antisymm
  · rw [← group_card_eq_continuum]
    exact Cardinal.mk_le_of_injective Subtype.val_injective
  · have hI : #ContinuumIndex = Cardinal.continuum := by simp [ContinuumIndex]
    rw [← hI]
    refine Cardinal.mk_le_of_injective
      (f := fun i : ContinuumIndex ↦ (⟨Finsupp.single i (1 : ℤ), fun j ↦ by
        by_cases h : j = i
        · subst h; simp
        · simp [Ne.symm h]⟩ : positiveCone ContinuumIndex)) ?_
    intro i j hij
    by_contra hne
    have h : (Finsupp.single i (1 : ℤ)) i = (Finsupp.single j (1 : ℤ)) i :=
      congrArg (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup) i) hij
    rw [Finsupp.single_eq_same, Finsupp.single_eq_of_ne hne] at h
    exact one_ne_zero h

end TopologyByExample.Spaces.FragaRodriguesWallace

end
end
end _Consolidated_003
