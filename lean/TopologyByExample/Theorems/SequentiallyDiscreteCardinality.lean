/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.CompactClosedTree
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Sequentially discrete spaces with at most continuum many points

An infinite compact space without nontrivial convergent sequences has at least `2 ^ ℵ₁` points.
If `2 ^ ℵ₁ > 𝔠`, then the compact subsets of a sequentially discrete space with at most `𝔠`
points are finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

/-- If `2 ^ ℵ₁ ≠ 𝔠`, a sequentially discrete space with at most `𝔠` points is anticompact. -/
theorem anticompactSpace_of_sequentiallyDiscrete_card_le {X : Type*} [TopologicalSpace X]
    [SequentiallyDiscreteSpace X] (hc : #X ≤ continuum)
    (h : (2 : Cardinal.{0}) ^ aleph.{0} 1 ≠ continuum) : AnticompactSpace X := by
  have hlt : continuum.{0} < 2 ^ aleph.{0} 1 := by
    refine lt_of_le_of_ne ?_ h.symm
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero aleph0_lt_aleph_one.le
  have hlt' := lift_lt.mpr hlt
  rw [lift_continuum, lift_power, lift_aleph, lift_ofNat, Ordinal.lift_one] at hlt'
  exact ⟨fun _ ↦ ClosedTree.finite_of_isCompact (hc.trans_lt hlt')
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

end TopologyByExample
