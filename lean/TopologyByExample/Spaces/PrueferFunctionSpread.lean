/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionDiscrete
public import TopologyByExample.Spaces.PrueferFunctionCountability
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Spread of the pointwise function space

All centres contribute to spread. Compact families of centres also
contribute to extent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal

variable (A : Set ℝ)

theorem spread_iff : CountableSpread (Space A) ↔ A.Countable := by
  constructor
  · intro h
    have hc := h.out _ (peak_discrete (A := A) Subset.rfl)
    exact le_aleph0_iff_set_countable.mp
      ((mk_image_eq_of_injOn _ _ (peak_injOn (A := A) Subset.rfl)).symm.trans_le hc.le_aleph0)
  intro h
  have := (network_iff A).mpr h
  have := CountableNetwork.hereditarilySeparable (X := Space A)
  exact countableSpread_of_hereditarilySeparable

/-- The set of centres contains a compact subset of cardinality continuum. -/
def Large (A : Set ℝ) : Prop := ∃ K ⊆ A, IsCompact K ∧ #K = 𝔠

theorem large_full : Large univ := ⟨unitInterval, subset_univ _, isCompact_Icc, mk_unitInterval⟩

theorem large_size (h : Large A) : #A = 𝔠 := by
  obtain ⟨K, hs, -, he⟩ := h
  exact le_antisymm ((mk_set_le A).trans_eq mk_real) (he.symm.trans_le (mk_le_mk_of_subset hs))

theorem large_discrete (h : Large A) :
    ∃ D : Set (Space A), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨K, hs, hc, he⟩ := h
  obtain ⟨D, hd, ht, hm⟩ := peak_family hs hc
  exact ⟨D, hd, ht, (hm.trans he).ge⟩

end TopologyByExample.PrueferFunction
