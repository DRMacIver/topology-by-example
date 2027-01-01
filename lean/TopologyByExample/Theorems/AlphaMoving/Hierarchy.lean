/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.One
public import TopologyByExample.Theorems.AlphaMoving.Two
public import TopologyByExample.Theorems.AlphaMoving.HalfTest
public import TopologyByExample.Theorems.AlphaMoving.Comparison
public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProfile

/-!
# A second α-hierarchy obtained by allowing the limits to move

Each ordinary requirement has a version for iterated limits.
The five new conditions are ordered by implication and strengthen
the corresponding ordinary conditions. They are equivalent to
testing the respective properties at collapsed sequences. The two
lowest levels already control all proper images with first-countable
fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

universe u

/-- The five requirements with moving limits. -/
def Motion.Level (X : Type*) [TopologicalSpace X] : Kind → Prop
  | .one => Space .one X ∧ ∀ x : X, MovingTails x
  | .half => Space .half X ∧
      ∀ (x : X) (z : ℕ → X), Tendsto z atTop (𝓝 x) → Motion.HalfAlong x z
  | .two => ∀ (x : X) (z : ℕ → X), Tendsto z atTop (𝓝 x) → DoubleDiagonal x z
  | .three => Space .three X ∧ ∀ x : X, MovingRows x
  | .four => PairedLimits X

variable {X : Type u} [TopologicalSpace X] [T2Space X] {k : Kind}

/-- Sequence collapses quantify over all five moving tests. -/
theorem Motion.sequence_iff : SequenceQuotients k X ↔ Motion.Level X k := by
  cases k
  · exact one_motion
  · exact half_motion
  · exact two_motion
  · exact (three_motion X).out 2 1
  exact pairedLimits_iff_sequence_quotient.symm

/-- The constant sequence recovers the corresponding ordinary property. -/
theorem SequenceQuotients.space (h : SequenceQuotients k X) : Space k X := by
  constructor
  intro x
  have ht := h x (fun _ ↦ x) tendsto_const_nhds
  rw [range_const, insert_eq_of_mem (mem_singleton x)] at ht
  exact Motion.of_collapse continuous_id isProperMap_id.isClosedMap surjective_id
    isClosed_singleton rfl ht

/-- At the last two levels arbitrary first-countable compact fibres
give exactly the same test as convergent sequences. -/
theorem Motion.proper_iff (hk : k = .three ∨ k = .four) :
    ProperImages k X ↔ Motion.Level X k := by
  rcases hk with rfl | rfl
  · exact (three_motion X).out 3 1
  exact (four_motion X).out 3 1

/-- The three ordered profiles for a Hausdorff space. -/
theorem Motion.hierarchy (X : Type u) [TopologicalSpace X] [T2Space X] :
    FinalSegment (fun k ↦ ProperImages k X) ∧ FinalSegment (Level X) ∧
      FinalSegment (fun k ↦ Space k X) ∧
      (∀ k, ProperImages k X → Level X k) ∧ (∀ k, Level X k → Space k X) := by
  refine ⟨fun _ _ he h _ _ _ hf ↦ (h _ _ hf).weaken he,
    ?_, space_finalSegment X, fun _ h ↦ sequence_iff.mp h.sequence,
    fun _ h ↦ (sequence_iff.mpr h).space⟩
  exact fun _ _ he h ↦ sequence_iff.mp fun x z hz ↦
    ((sequence_iff.mpr h) x z hz).weaken he

end TopologyByExample.Alpha
