/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaThreeQSets
public import TopologyByExample.Theorems.AlphaThreeTraces
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.PsiDevelopment
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.WeaklySigmaDiscreteRank
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The obstruction to the second α-property at finite rank

A Q-set of size at least the bounding number supplies an unbounded family
on binary branches. The one-point compactification of the resulting Ψ-space
is completely normal, has empty third derivative and fails the second
α-property. Conversely, if every Q-set is small, each relevant discrete
subspace is small and the first α-property follows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics PsiPartitions PsiSpace

/-- The third derivative of a one-point compactified Ψ-space is empty. -/
private theorem third_derivative_empty {I : Type} (A : Data I) :
    cbDerivedSetIter 3 (univ : Set (OnePoint A.Space)) = ∅ := by
  let D := cbDerivedSetIter 2 (univ : Set (OnePoint A.Space))
  have hn (n : ℕ) : OnePoint.some (A.pt n) ∉ cbDerivedSet univ := by
    intro h
    have ho := OnePoint.isOpenEmbedding_coe.isOpenMap _
      (isOpen_singleton_nat (𝒜 := range A.trace) n)
    rw [image_singleton] at ho
    obtain ⟨_, he, hx⟩ := mem_closure_iff.mp h.2 _ ho rfl
    exact hx.2 he
  have hd : D ⊆ {OnePoint.infty} := by
    intro p hp
    induction p using OnePoint.rec with
    | infty => exact rfl
    | coe x =>
      cases x with
      | nat n => exact (hn n hp.1).elim
      | point a =>
        have ho := OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_basic a ∅)
        obtain ⟨_, ⟨z, hz, rfl⟩, he⟩ := mem_closure_iff.mp hp.2 _ ho
          (mem_image_of_mem _ (mem_basic _ _))
        cases z with
        | nat n => exact (hn n he.1).elim
        | point b =>
          obtain rfl := inr_mem_basic_iff.mp hz
          exact (he.2 rfl).elim
  refine eq_empty_iff_forall_notMem.mpr fun p hp ↦ ?_
  have he : D \ {p} = ∅ := sdiff_eq_empty.mpr (by
    rw [show p = OnePoint.infty from hd hp.1]
    exact hd)
  have hx : p ∈ closure (D \ {p}) := hp.2
  rw [he, closure_empty] at hx
  exact hx

/-- An unbounded family indexed by the given set, repeating values if needed. -/
private theorem unbounded_indexed {T : Set Bits} (ht : boundingNumber ≤ #T) :
    ∃ f : T → ℕ → ℕ, IsUnbounded (range f) := by
  obtain ⟨F, hf, he⟩ := exists_unbounded_cardinal_eq
  obtain ⟨i⟩ : Nonempty (F ↪ T) := he.le.trans ht
  let f := extend i Subtype.val (fun _ ↦ (0 : ℕ → ℕ))
  refine ⟨f, fun h ↦ hf (h.mono ?_)⟩
  intro g hg
  exact ⟨i ⟨g, hg⟩, i.injective.extend_apply _ _ _⟩

/-- A sufficiently large Q-set gives a completely normal compact Hausdorff
counterexample to the second α-property with empty third derivative. -/
theorem exists_three_not_two_of_qSet {T : Set Bits} (hq : QSet T) (ht : boundingNumber ≤ #T) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧
      cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ Space .three X ∧ ¬ Space .two X := by
  obtain ⟨f, hf⟩ := unbounded_indexed ht
  let A := Prefixes.family f
  have : T2Space A.Space := A.t2Space
  have : NormalSpace A.Space := Prefixes.normal_of_qSet f hq
  have : Develop.Developable A.Space := A.developable
  have : GDeltaSpace A.Space := Develop.gDelta
  have : PerfectlyNormalSpace A.Space := GDeltaSpace.perfectlyNormal
  have : CompletelyNormalSpace (OnePoint A.Space) := completelyNormalSpace_onePoint
  have : FiniteCantorBendixsonRankSpace (OnePoint A.Space) := ⟨3, third_derivative_empty A⟩
  have : WeaklySigmaDiscreteSpace (OnePoint A.Space) := WeaklySigmaDiscreteSpace.of_finiteRank
  have : SigmaDiscreteSpace (OnePoint A.Space) := WeaklySigmaDiscreteSpace.sigmaDiscrete
  have : CoreCompactSpace (OnePoint A.Space) := coreCompactSpace_of_locallyCompactSpace
  exact ⟨OnePoint A.Space, inferInstance, inferInstance, inferInstance, inferInstance,
    third_derivative_empty A, three_of_coreCompact_discrete, Prefixes.not_two f hf⟩

/-- Exactly the Q-set bound is needed for all completely normal compact
Hausdorff spaces of finite rank to have the second α-property. -/
theorem small_q_sets_iff_two_at_finite_rank :
    (∀ T : Set Bits, QSet T → #T < boundingNumber) ↔
      ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
        [CompletelyNormalSpace X] [FiniteCantorBendixsonRankSpace X], Space .two X := by
  constructor
  · intro hq X _ _ _ _ _
    have : WeaklySigmaDiscreteSpace X := WeaklySigmaDiscreteSpace.of_finiteRank
    have : SigmaDiscreteSpace X := WeaklySigmaDiscreteSpace.sigmaDiscrete
    have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
    refine one_two (one_of_coreCompact_small fun C hc hv D hd ↦ ?_)
    obtain ⟨c, hi, hT⟩ := codes_of_discrete_limits hc (seqClosure_of_countable_relative hc hv) hd
    rw [Cardinal.lift_uzero, ← mk_range_eq c hi]
    exact hq _ hT
  intro h T hT
  by_contra! ht
  obtain ⟨X, t, _, _, _, he, _, hn⟩ := exists_three_not_two_of_qSet hT ht
  have : FiniteCantorBendixsonRankSpace X := ⟨3, he⟩
  exact hn (h X)

end TopologyByExample.Alpha
