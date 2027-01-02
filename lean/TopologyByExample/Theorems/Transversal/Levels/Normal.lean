/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Levels.Sharp
public import TopologyByExample.Theorems.AlphaRigidity.Criterion
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.PsiDevelopment
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.WeaklySigmaDiscreteRank

/-!
# The Q-set criterion for the full transversal dichotomy

When the labels come from a Q-set, the two tagged traces admit
simultaneous partitioners. This gives completely normal compact examples
whenever there is a Q-set of size at least 𝔟. In the other direction
the corresponding positive result for α₁ suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.TransversalLevels

open CardinalCharacteristics PsiPartitions

variable {I : Type} {T : Set Bits}

/-- Combine a partitioner on each of the two tagged copies. -/
theorem normal_tagged {A : Fin 2 → Data I} (h : ∀ b, NormalSpace (A b).Space) :
    NormalSpace (tagged A).Space := by
  apply (tagged A).normalSpace_iff.mpr
  intro D
  choose Z hZ using fun b ↦ (A b).normalSpace_iff.mp (h b) D
  refine ⟨⋃ b, tag b '' Z b, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · refine (finite_iUnion fun b ↦ ((hZ b).1 i hi).image (tag b)).subset fun p hp ↦ ?_
    obtain ⟨b, n, hn, rfl⟩ := mem_iUnion.mp hp.1
    exact mem_iUnion.mpr ⟨b, n, ⟨hn, fun h' ↦ hp.2 (tag_mem.mpr h')⟩, rfl⟩
  refine (finite_iUnion fun b ↦ ((hZ b).2 i hi).image (tag b)).subset fun p hp ↦ ?_
  obtain ⟨b, n, hn, rfl⟩ := mem_iUnion.mp hp.1
  exact mem_iUnion.mpr ⟨b, n, ⟨hn, tag_mem.mp hp.2⟩, rfl⟩

/-- Q-set labels suffice for complete normality, regardless of the heights. -/
theorem compact_normal_of_qSet (e : I ↪ T) (f : I → ℕ → ℕ) (hq : QSet T) :
    CompletelyNormalSpace (paths e f).compactum := by
  let A := paths e f
  have : T2Space A.Space := A.t2Space
  have : NormalSpace A.Space := normal_tagged
    (A := fun b ↦ PrefixIntervals.family e f (lower_le b)) fun b ↦
      PrefixIntervals.normal_of_qSet e f (lower_le b) hq
  have : Develop.Developable A.Space := A.developable
  have : GDeltaSpace A.Space := Develop.gDelta
  have : PerfectlyNormalSpace A.Space := GDeltaSpace.perfectlyNormal
  exact completelyNormalSpace_onePoint

variable {S : Set (ℕ → ℕ)} (hs : #S ≤ boundingNumber) (hm : ∀ f ∈ S, StrictMono f)
    (hu : ∀ g : ℕ → ℕ, ∃ f ∈ S, ¬ (∀ᶠ n in atTop, f n ≤ g n))
    (hd : ∀ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) →
      ∃ m : ℕ → ℕ, (∀ n, m n ∈ M n) ∧ ∀ f ∈ S, ∀ᶠ n in atTop, m n ≠ f n)

include hs hm hu hd

/-- A large Q-set gives a completely normal witness attaining the bounds. -/
theorem exists_completelyNormal_of_qSet (hq : QSet T) (ht : boundingNumber ≤ #T) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompletelyNormalSpace X ∧
      CompactWitness boundingNumber X := by
  obtain ⟨e⟩ : Nonempty (S ↪ T) := hs.trans ht
  rw [← family_size hs hu]
  exact ⟨_, _, compact_normal_of_qSet e Subtype.val hq, compact_of_labels hm hu hd e⟩

/-- The same Q-set threshold that decides universal α₁ decides the full
transversal dichotomy on completely normal Hausdorff compacta of finite rank. -/
theorem small_q_sets_iff_full_at_finite_rank :
    (∀ T : Set Bits, QSet T → #T < boundingNumber) ↔
      ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
        [CompletelyNormalSpace X] [FiniteCantorBendixsonRankSpace X],
        FullTransversalDichotomy X := by
  refine ⟨fun h X _ _ _ _ _ ↦ full_of_half
    (one_half (small_q_sets_iff_one_at_finite_rank.mp h X)), ?_⟩
  intro h T hT
  by_contra! ht
  obtain ⟨X, t, hm', hX⟩ := exists_completelyNormal_of_qSet hs hm hu hd hT ht
  obtain ⟨hc, h2, -, -, -, -, he, -, -, -, -, -, hn, -⟩ := hX
  have : FiniteCantorBendixsonRankSpace X := ⟨3, he⟩
  exact hn (h X)

/-- The threshold also decides the larger σ-discrete core-compact class. -/
theorem small_q_sets_iff_full_coreCompact :
    (∀ T : Set Bits, QSet T → #T < boundingNumber) ↔
      ∀ (X : Type) [TopologicalSpace X] [CoreCompactSpace X] [T2Space X]
        [CompletelyNormalSpace X] [SigmaDiscreteSpace X], FullTransversalDichotomy X := by
  refine ⟨fun h _ _ _ _ _ _ ↦ full_of_half (one_half (one_of_small_qSets_coreCompact h)), ?_⟩
  intro h
  apply (small_q_sets_iff_full_at_finite_rank hs hm hu hd).mpr
  intro X _ _ _ _ _
  have : WeaklySigmaDiscreteSpace X := WeaklySigmaDiscreteSpace.of_finiteRank
  have : SigmaDiscreteSpace X := WeaklySigmaDiscreteSpace.sigmaDiscrete
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  exact h X

end TopologyByExample.Alpha.TransversalLevels
