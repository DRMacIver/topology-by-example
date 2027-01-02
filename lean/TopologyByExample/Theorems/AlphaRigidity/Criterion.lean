/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Transition
public import TopologyByExample.Theorems.AlphaRigidity.Scales
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.WeaklySigmaDiscreteRank

/-!
# The Q-set threshold for the second α-gap

For completely normal Hausdorff compacta of finite rank, the known Q-set
criterion for α₂ also decides universal α₁. Under 𝔱 = 𝔟 or 𝔟 < 𝔡 it is
the exact obstruction to realizing the second gap. Both middle gaps then
occur together, already among separable compacta of rank at most three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics PsiPartitions

universe u

private theorem small_of_qSet_bound {X : Type u} [TopologicalSpace X] [T2Space X]
    [SigmaDiscreteSpace X] [CompletelyNormalSpace X]
    (hq : ∀ T : Set Bits, QSet T → #T < boundingNumber)
    (C : Set X) (hc : C.Countable) (hv : WayBelowOpen C univ)
    (D : Set (closure C)) (hd : IsDiscrete D) :
    #D < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨c, hi, hT⟩ := codes_of_discrete_limits hc (seqClosure_of_countable_relative hc hv) hd
  have he := mk_range_eq_of_injective hi
  rw [Cardinal.lift_uzero] at he
  rw [← he]
  exact Cardinal.lift_lt.mpr (hq _ hT)

/-- A bound on Q-sets by the bounding number suffices throughout the
core-compact, σ-discrete class. -/
theorem one_of_small_qSets_coreCompact {X : Type*} [TopologicalSpace X] [T2Space X]
    [SigmaDiscreteSpace X] [CompletelyNormalSpace X] [CoreCompactSpace X]
    (hq : ∀ T : Set Bits, QSet T → #T < boundingNumber) : Space .one X :=
  one_of_coreCompact_small (small_of_qSet_bound hq)

/-- The same cardinal bound upgrades α₄ to α₁ for the compact-cover game. -/
theorem one_of_small_qSets_game {X : Type*} [TopologicalSpace X] [T2Space X]
    [SigmaDiscreteSpace X] [CompletelyNormalSpace X] [Space .four X]
    (hq : ∀ T : Set Bits, QSet T → #T < boundingNumber)
    (h : CoverGames.Wins .compact .fin .history X) : Space .one X :=
  one_of_game_small (small_of_qSet_bound hq) h

/-- In ZFC the criterion for universal α₂ in the finite-rank class already
characterises universal α₁ there. -/
theorem small_q_sets_iff_one_at_finite_rank :
    (∀ T : Set Bits, QSet T → #T < boundingNumber) ↔
      ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
        [CompletelyNormalSpace X] [FiniteCantorBendixsonRankSpace X], Space .one X := by
  constructor
  · intro hq X _ _ _ _ _
    have : WeaklySigmaDiscreteSpace X := WeaklySigmaDiscreteSpace.of_finiteRank
    have : SigmaDiscreteSpace X := WeaklySigmaDiscreteSpace.sigmaDiscrete
    have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
    exact one_of_small_qSets_coreCompact hq
  intro h
  exact small_q_sets_iff_two_at_finite_rank.mpr fun X _ _ _ _ _ ↦ one_two (h X)

/-- One choice of labels and one tower work simultaneously for all
nondecreasing floors, including zero and the identity. -/
theorem exists_middle_profiles_of_qSet
    (h : towerNumber = boundingNumber ∨ boundingNumber < dominatingNumber)
    {T : Set Bits} (hq : QSet T) (ht : boundingNumber ≤ #T) :
    ∃ (e : BoundingIndex ↪ T) (f : BoundingIndex → ℕ → ℕ),
      (∀ i, StrictMono (f i)) ∧ IsUnbounded (range f) ∧
      (∀ i j, i < j → range (f j) ⊆* range (f i)) ∧
      ∀ (r : ℕ → ℕ) (hr : ∀ k, r k ≤ k), Monotone r →
        let X := OnePoint (PrefixIntervals.family e f hr).Space
        CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧ SeparableSpace X ∧
        cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ StronglyFrechetUrysohn X ∧ Space .three X ∧
        ¬Space .half X ∧ (Space .two X ↔ ¬BddAbove (range r)) ∧
        (StrictlyFrechetUrysohn X ↔ ¬BddAbove (range r)) := by
  obtain ⟨e⟩ : Nonempty (BoundingIndex ↪ T) := cardinal_boundingIndex.le.trans ht
  obtain ⟨f, hf, hu, hd⟩ := ScaleSets.exists_unbounded_tower_of_eq_or_lt h
  refine ⟨e, f, hf, hu, hd, fun r hr hm ↦ ?_⟩
  obtain ⟨hc, h2, hn, hs, he, hstrong, ha⟩ := PrefixIntervals.profile_of_qSet e (f := f) hr hq
  obtain ⟨hh, hb⟩ := PrefixIntervals.transition e hr hf hu hd cardinal_initial_boundingIndex hm
  have := hstrong.frechet
  refine ⟨hc, h2, hn, hs, he, hstrong, ha, hh, hb, fun h' ↦ hb.mp h'.alphaTwo, fun h' ↦ ?_⟩
  have := hb.mpr h'
  exact StrictlyFrechetUrysohn.of_alphaTwo

/-- The identity floor produces the second gap. -/
theorem exists_two_not_half_of_qSet
    (h : towerNumber = boundingNumber ∨ boundingNumber < dominatingNumber)
    {T : Set Bits} (hq : QSet T) (ht : boundingNumber ≤ #T) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧
      SeparableSpace X ∧ cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ StrictlyFrechetUrysohn X ∧
        Space .two X ∧ ¬Space .half X := by
  obtain ⟨e, f, _, _, _, hprof⟩ := exists_middle_profiles_of_qSet h hq ht
  obtain ⟨hc, h2, hn, hs, he, _, _, ha, hb, hstrict⟩ := hprof id (fun _ ↦ le_rfl) monotone_id
  have hid : ¬BddAbove (range (id : ℕ → ℕ)) := by
    rintro ⟨m, hm⟩
    exact (Nat.lt_succ_self m).not_ge (hm (mem_range_self (m + 1)))
  exact ⟨_, _, hc, h2, hn, hs, he, hstrict.mpr hid, hb.mpr hid, ha⟩

/-- Under either cardinal hypothesis the bound on Q-sets is exactly the
condition that the second gap is empty among all completely normal Hausdorff
compacta of finite rank. -/
theorem small_q_sets_iff_two_implies_half_at_finite_rank
    (h : towerNumber = boundingNumber ∨ boundingNumber < dominatingNumber) :
    (∀ T : Set Bits, QSet T → #T < boundingNumber) ↔
      ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
        [CompletelyNormalSpace X] [FiniteCantorBendixsonRankSpace X],
        Space .two X → Space .half X := by
  constructor
  · intro hq X _ _ _ _ _ _
    exact one_half (small_q_sets_iff_one_at_finite_rank.mp hq X)
  intro hx T hT
  by_contra! ht
  obtain ⟨X, _, _, _, _, _, he, _, h2, hn⟩ := exists_two_not_half_of_qSet h hT ht
  have : FiniteCantorBendixsonRankSpace X := ⟨3, he⟩
  exact hn (hx X h2)

/-- Under either cardinal hypothesis, realisability of the second and third
gaps is equivalent in the finite-rank class. -/
theorem finite_rank_middle_gaps_iff
    (h : towerNumber = boundingNumber ∨ boundingNumber < dominatingNumber) :
    (∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧
      FiniteCantorBendixsonRankSpace X ∧ Space .two X ∧ ¬Space .half X) ↔
    (∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧
      FiniteCantorBendixsonRankSpace X ∧ Space .three X ∧ ¬Space .two X) := by
  constructor
  · rintro ⟨X, _, _, _, _, _, _, hn⟩
    have hb : ¬∀ T : Set Bits, QSet T → #T < boundingNumber :=
      fun hq ↦ hn (one_half (small_q_sets_iff_one_at_finite_rank.mp hq X))
    push Not at hb
    obtain ⟨T, ht, hc⟩ := hb
    obtain ⟨Y, t, hk, h2, hN, he, h3, hne⟩ := exists_three_not_two_of_qSet ht hc
    exact ⟨Y, t, hk, h2, hN, ⟨3, he⟩, h3, hne⟩
  rintro ⟨X, _, _, _, _, _, _, hn⟩
  have hb : ¬∀ T : Set Bits, QSet T → #T < boundingNumber :=
    fun hq ↦ hn (small_q_sets_iff_two_at_finite_rank.mp hq X)
  push Not at hb
  obtain ⟨T, ht, hc⟩ := hb
  obtain ⟨Y, t, hk, h2, hN, _, he, _, ha, hne⟩ := exists_two_not_half_of_qSet h ht hc
  exact ⟨Y, t, hk, h2, hN, ⟨3, he⟩, ha, hne⟩

end TopologyByExample.Alpha
