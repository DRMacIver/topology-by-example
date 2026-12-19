/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
public import TopologyByExample.Operators.AlphaTransfers
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.SumExtendedTransfers
public import TopologyByExample.Operators.SumRetractProperties
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.LeafBundle002
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle028

/-!
# Finite sums for the 32-property projection

Reversing the signs of the two disjunctive properties gives a family of
28 properties whose simultaneous truth sets are closed under intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

/-- The properties in the specified order, with indices starting at zero. -/
@[expose] def property (X : Type) [TopologicalSpace X] : Fin 32 → Prop :=
  ![CollectionwiseNormalSpace X, FiniteDimensionalSpace X, LocalHomotopy.WeakLocalSimple X,
    LocallyInjectivelyPathConnectedSpace X, ClosedRetracts X, MetaLindelofSpace X,
    VanDouwenDSpace X, RadialSpace X, AbelianFundamentalGroupSpace X, ShrinkingSpace X,
    NowhereLocallyCompactSpace X, Alpha.Space .three X, EulerCharacteristicZeroSpace X,
    AdmitsHSpaceStructure X, Cardinal.mk X < 2 ^ Cardinal.continuum,
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s,
    WeightAtMostContinuum X, StronglyLocallyHomogeneousSpace X, BaireSpace X,
    LocalHomotopy.SemiContractible X, CountablePiCharacter X, TrivialFirstHomologySpace X,
    CozeroComplementedSpace X, FinitelyManyOrbitsSpace X, TorsionFreeHomologySpace X,
    WeaklyLindelofSpace X, CompletelyNormalSpace X, HomeomorphismFixedPointProperty X,
    CompactlyCoherentSpace X, FinitelyGeneratedHomologySpace X, CountableDimensionalSpace X,
    CompactOpenHomeoGroup X]

open SumExtendedTransfers PolishSpaces CompactHausdorff CWComplexes in
/-- Twenty-six coordinates are conjunctions on a sum, two are disjunctions,
and the other four coordinates are excluded. -/
theorem sum_property (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (i : Fin 32)
    (h : i ∉ ({12, 23, 27, 31} : Finset (Fin 32))) :
    property (X ⊕ Y) i ↔ if i ∈ ({13, 15} : Finset (Fin 32)) then
      property X i ∨ property Y i else property X i ∧ property Y i := by
  fin_cases i
  · exact collectionwiseNormalSpace_sum_iff
  · exact sum_finiteDimensional_iff
  · exact weakLocalSimple_sum_iff
  · exact locallyInjectivelyPathConnectedSpace_sum_iff
  · exact closedRetracts_sum_iff
  · exact metaLindelofSpace_sum_iff
  · exact vanDouwen_sum_iff
  · exact radialSpace_sum_iff
  · exact sum_abelianFundamentalGroup_iff
  · exact shrinkingSpace_sum_iff
  · exact sum_nowhereLocallyCompact_iff
  · exact Alpha.sum_iff
  · exact (h (by decide)).elim
  · exact sum_admitsHSpaceStructure_iff
  · exact cardinalityLessThanTwoPowContinuum_sum_iff
  · exact GapTransfers.closedDiscreteContinuum_sum_iff
  · exact weightAtMostContinuum_sum_iff
  · exact HomeoGroups.sum_slh_iff
  · exact baireSpace_sum_iff
  · exact LocalHomotopy.semiContractible_sum_iff
  · exact CountablePiCharacter.sum
  · exact sum_trivialFirstHomology_iff
  · exact CozeroComplementedSpace.sum_iff
  · exact (h (by decide)).elim
  · exact sum_torsionFreeHomology_iff
  · exact weaklyLindelofSpace_sum_iff
  · exact completelyNormalSpace_sum_iff
  · exact (h (by decide)).elim
  · exact compactlyCoherentSpace_sum_iff
  · exact sum_finitelyGeneratedHomology_iff
  · exact sum_countableDimensional_iff
  · exact (h (by decide)).elim

/-- The 28 indices with a conjunctive or disjunctive sum formula. -/
abbrev SumIndex := {i : Fin 32 // i ∉ ({12, 23, 27, 31} : Finset (Fin 32))}

/-- Reverse the signs of admitting an H-space structure and having a closed
discrete subset of size continuum so that all sum formulas are conjunctions. -/
@[expose] def normalised (X : Type) [TopologicalSpace X] (i : SumIndex) : Prop :=
  if i.val ∈ ({13, 15} : Finset (Fin 32)) then ¬ property X i else property X i

/-- Truth sets of normalised properties are closed under binary intersection. -/
theorem sum_normalised (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (i : SumIndex) : normalised (X ⊕ Y) i ↔ normalised X i ∧ normalised Y i := by
  unfold normalised
  rw [sum_property X Y i i.property]
  split <;> simp [*]

/-- A space satisfies every positive demand and fails every negative demand,
using the normalised signs. Unspecified indices have no requirements. -/
@[expose] def Realisable (positive negative : Finset SumIndex) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), (∀ i ∈ positive, normalised X i) ∧
    ∀ i ∈ negative, ¬ normalised X i

variable {p s t : Finset SumIndex}

/-- The same positive demands can be combined with the union of two sets of
negative demands by taking the sum of their respective witnesses. -/
theorem Realisable.union (hs : Realisable p s) (ht : Realisable p t) :
    Realisable p (s ∪ t) := by
  obtain ⟨X, tx, px, nx⟩ := hs
  obtain ⟨Y, ty, py, ny⟩ := ht
  refine ⟨X ⊕ Y, inferInstance, fun i hi ↦ (sum_normalised X Y i).mpr ⟨px i hi, py i hi⟩, ?_⟩
  intro i hi h
  obtain ⟨hx, hy⟩ := (sum_normalised X Y i).mp h
  rcases Finset.mem_union.mp hi with h | h
  · exact nx i h hx
  · exact ny i h hy

/-- It suffices to meet the positive requirements once and to meet them again
in conjunction with each single negative requirement. -/
theorem realisable_iff :
    Realisable p s ↔ Realisable p ∅ ∧ ∀ i ∈ s, Realisable p {i} := by
  constructor
  · rintro ⟨X, tx, hp, hs⟩
    refine ⟨⟨X, tx, hp, by simp⟩, fun i hi ↦ ⟨X, tx, hp, ?_⟩⟩
    simpa using hs i hi
  · rintro ⟨h, hsingle⟩
    induction s using Finset.induction_on with
    | empty => exact h
    | @insert i s _ ih =>
      rw [Finset.forall_mem_insert] at hsingle
      simpa using hsingle.1.union (ih hsingle.2)

/-- A minimal forbidden pattern is Horn in the normalised coordinates. In
fact it suffices that removing any one negative demand gives a witness. -/
theorem negative_card_le_one (forbidden : ¬ Realisable p s)
    (minimal : ∀ i ∈ s, Realisable p (s.erase i)) : s.card ≤ 1 := by
  refine Finset.card_le_one.mpr ?_
  intro i hi j hj
  by_contra hij
  have hu : s.erase i ∪ s.erase j = s := by
    ext k
    by_cases h : k = i
    · subst k
      simp [hi, hij]
    · simp [h]
  exact forbidden (hu ▸ (minimal i hi).union (minimal j hj))

end TopologyByExample.IndependentProjection
