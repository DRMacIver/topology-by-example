/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity

/-!
# Two formulations of the ccc radial non-Fréchet compactum question

The cellularity of a space is at most `ℵ₀` exactly when every family of pairwise disjoint
nonempty open sets is countable. Hence the frontier question TBE-OP-4820 (stated with the
explicit countable chain condition) and TBE-OP-1776 (stated with `topCellularity X ≤ ℵ₀`) ask
for exactly the same compact Hausdorff radial non-Fréchet–Urysohn spaces.

This file was written by Claude Fable (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open TopologicalSpace Topology Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RadialCompactumCellularity

open FrontierMined

/-- Countable cellularity is the countable chain condition. -/
private theorem topCellularity_le_aleph0_iff {X : Type} [TopologicalSpace X] :
    topCellularity X ≤ ℵ₀ ↔
      ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable := by
  constructor
  · intro h S hS hd
    rw [← Cardinal.le_aleph0_iff_set_countable]
    have hb : BddAbove {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
        (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
      refine ⟨#(Set X), ?_⟩
      rintro κ ⟨𝒰, -, -, rfl⟩
      exact Cardinal.mk_set_le 𝒰
    exact (le_csSup hb ⟨S, hS, hd, rfl⟩).trans h
  · intro h
    refine csSup_le' ?_
    rintro κ ⟨𝒰, hU, hd, rfl⟩
    exact Cardinal.le_aleph0_iff_set_countable.mpr (h 𝒰 hU hd)

/-- TBE-OP-4820 ↔ TBE-OP-1776. -/
public theorem op4820_iff_op1776 :
    ChFrontier31CccAndNotFuAndRadial ↔ CompactaAndHomogeneity.EgtCompactRadialCccNonFrechetZfc := by
  constructor
  · rintro ⟨X, _, hc, ht, hccc, hnot, hr⟩
    exact ⟨X, _, hc, ht, hr, topCellularity_le_aleph0_iff.mpr hccc, hnot⟩
  · rintro ⟨X, _, hc, ht, hr, hccc, hnot⟩
    exact ⟨X, _, hc, ht, topCellularity_le_aleph0_iff.mp hccc, hnot, hr⟩

end TopologyByExample.OpenProblems.Resolved.RadialCompactumCellularity
