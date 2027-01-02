/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Intervals
public import TopologyByExample.Theorems.AlphaRigidity.Tower
public import TopologyByExample.Theorems.AlphaThreeCriterion
public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.FrechetAlpha
import TopologyByExample.Theorems.AlphaTypeThreeTight
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.PsiDevelopment
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.WeaklySigmaDiscreteRank
import all TopologyByExample.Theorems.AlphaThreeCriterion

/-!
# A transition between the two middle α-gaps

Keep the same unbounded tower and the same Q-set of branch labels. Changing
the lower endpoints of the intervals gives the second gap exactly when the
floor tends to infinity, and the third gap for any bounded floor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.PrefixIntervals

open CardinalCharacteristics Ellentuck PsiPartitions

variable {I : Type} {T : Set Bits} (e : I ↪ T) {f : I → ℕ → ℕ} {r : ℕ → ℕ}

/-- All points that a tower value k could contribute to a trace.
The prefix length is at most k because the enumeration is increasing. -/
def possible (r : ℕ → ℕ) (k : ℕ) : Set ℕ :=
  ⋃ n ∈ Iic k, ⋃ s ∈ codes n, Nat.pair s '' Icc (r k) k

/-- Each tower value contributes only finitely many possible points. -/
theorem finite_possible (k : ℕ) : (possible r k).Finite :=
  (finite_Iic k).biUnion fun n _ ↦ (finite_codes n).biUnion fun _ _ ↦ (finite_Icc _ _).image _

/-- If the lower endpoints tend to infinity then each point also lies
over only finitely many possible tower values. -/
theorem point_finite (ht : Tendsto r atTop atTop) (p : ℕ) :
    {k | p ∈ possible r k}.Finite := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ht.eventually (eventually_gt_atTop (Nat.unpair p).2))
  refine (finite_Iio m).subset fun k hk ↦ mem_Iio.mpr <| lt_of_not_ge fun hm' ↦ ?_
  obtain ⟨n, _, hs⟩ := mem_iUnion₂.mp hk
  obtain ⟨s, _, j, hj, rfl⟩ := mem_iUnion₂.mp hs
  have he := hm k hm'
  rw [Nat.unpair_pair] at he
  exact he.not_ge hj.1

/-- Each interval trace is supported on the range of its enumeration. -/
theorem trace_subset (hf : ∀ i, StrictMono (f i)) (i : I) :
    trace e f r i ⊆ ⋃ k ∈ range (f i), possible r k := by
  intro p hp
  obtain ⟨n, k, hk, rfl⟩ := mem_iUnion.mp hp
  exact mem_iUnion₂.mpr ⟨_, mem_range_self n, mem_iUnion₂.mpr ⟨n, (hf i).id_le n,
    mem_iUnion₂.mpr ⟨_, mem_range_self (e i).val, k, hk, rfl⟩⟩⟩

variable (hr : ∀ k, r k ≤ k)

/-- The positive direction needs no normality assumption on the labels. -/
theorem two_of_tendsto [LinearOrder I] (hf : ∀ i, StrictMono (f i))
    (hu : IsUnbounded (range f)) (hd : ∀ i j, i < j → range (f j) ⊆* range (f i))
    (hc : ∀ i : I, #(Iio i) < boundingNumber) (ht : Tendsto r atTop atTop) :
    Space .two (OnePoint (family e f hr).Space) :=
  Orthogonal.two_of_tower hf hu hd hc finite_possible (point_finite ht)
    (trace_subset e hf) (family e f hr).almostDisjoint

/-- With a nondecreasing floor, boundedness decides α₂. Neither kind of
floor allows α₁.₅. -/
theorem transition [LinearOrder I] (hf : ∀ i, StrictMono (f i))
    (hu : IsUnbounded (range f)) (hd : ∀ i j, i < j → range (f j) ⊆* range (f i))
    (hc : ∀ i : I, #(Iio i) < boundingNumber) (hm : Monotone r) :
    ¬Space .half (OnePoint (family e f hr).Space) ∧
      (Space .two (OnePoint (family e f hr).Space) ↔ ¬BddAbove (range r)) := by
  refine ⟨not_half e f hr hf hu, fun h hb ↦ not_two e f hr hu hb h, fun hn ↦
    two_of_tendsto e hr hf hu hd hc ?_⟩
  refine tendsto_atTop.mpr fun m ↦ ?_
  obtain ⟨k, hk⟩ : ∃ k, m < r k := by
    by_contra! h
    exact hn ⟨m, by rintro _ ⟨k, rfl⟩; exact h k⟩
  exact (eventually_ge_atTop k).mono fun n h ↦ hk.le.trans (hm h)

/-- Q-set labels give complete normality, and the finite-rank theorem
then gives α₃ independently of the functions and the choice of intervals. -/
theorem profile_of_qSet (hq : QSet T) :
    let X := OnePoint (family e f hr).Space
    CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧ SeparableSpace X ∧
      cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ StronglyFrechetUrysohn X ∧ Space .three X := by
  let A := family e f hr
  have : T2Space A.Space := A.t2Space
  have : SeparableSpace A.Space := A.separableSpace
  have : NormalSpace A.Space := normal_of_qSet e f hr hq
  have : Develop.Developable A.Space := A.developable
  have : GDeltaSpace A.Space := Develop.gDelta
  have : PerfectlyNormalSpace A.Space := GDeltaSpace.perfectlyNormal
  have : CompletelyNormalSpace (OnePoint A.Space) := completelyNormalSpace_onePoint
  have : FiniteCantorBendixsonRankSpace (OnePoint A.Space) := ⟨3, third_derivative_empty A⟩
  have : WeaklySigmaDiscreteSpace (OnePoint A.Space) := WeaklySigmaDiscreteSpace.of_finiteRank
  have : SigmaDiscreteSpace (OnePoint A.Space) := WeaklySigmaDiscreteSpace.sigmaDiscrete
  have : CoreCompactSpace (OnePoint A.Space) := coreCompactSpace_of_locallyCompactSpace
  have : CountablyTightSpace (OnePoint A.Space) := tight_of_discrete
  have : FrechetUrysohnSpace (OnePoint A.Space) := frechet_of_coreCompact_discrete
  have : Space .three (OnePoint A.Space) := three_of_coreCompact_discrete
  have : Space .four (OnePoint A.Space) := three_four inferInstance
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, third_derivative_empty A,
    StronglyFrechetUrysohn.of_alphaFour, inferInstance⟩

end TopologyByExample.Alpha.PrefixIntervals
