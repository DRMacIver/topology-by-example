/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval.LowerStrips
public import TopologyByExample.Spaces.SharedInterval.StripLimits

/-!
# Limits over the descending chain of natural numbers

A nonempty closed set in the chain has a least natural number, and
specializations are linearly ordered. These facts give quasi-sobriety
and coherence after adjoining the shared and private intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology WithLowerSet

namespace TopologyByExample.SharedInterval.Lower

private theorem chain_quasiSober : QuasiSober (WithLowerSet ℕ) := by
  classical
  constructor
  intro F hi hc
  obtain ⟨x, hx⟩ := hi.nonempty
  have h : ∃ n : ℕ, toLowerSet n ∈ F := ⟨ofLowerSet x, hx⟩
  refine ⟨toLowerSet (Nat.find h), isGenericPoint_iff_specializes.mpr fun y ↦ ?_⟩
  exact ⟨fun hs ↦ hs.mem_closed hc (Nat.find_spec h),
    fun hy ↦ ofLowerSet_le_ofLowerSet.mp (Nat.find_min' h hy)⟩

/-- Each irreducible closed set has a generic point in a strip or in the chain. -/
theorem quasiSober : QuasiSober Lower := by
  have := chain_quasiSober
  exact quasiSober_of_base _

/-- Two limits on the chain are always comparable by specialization. -/
theorem coherent : CoherentSpace Lower := by
  apply DirectedUltrafilterLimits.coherentSpace
  apply directed_of_base
  intro f x y hx hy
  rcases le_total (ofLowerSet x) (ofLowerSet y) with h | h
  · exact ⟨x, hx, specLE_refl _, specLE_iff_specializes.mpr (ofLowerSet_le_ofLowerSet.mp h)⟩
  · exact ⟨y, hy, specLE_iff_specializes.mpr (ofLowerSet_le_ofLowerSet.mp h), specLE_refl _⟩

end TopologyByExample.SharedInterval.Lower
