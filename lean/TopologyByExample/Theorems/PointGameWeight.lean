/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Weight of a W-space

The possible moves of a winning strategy form a neighbourhood base at
the designated point. Counting finite histories bounds the weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace Filter Topology

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X] [h : WSpace X]

/-- A W-space has weight at most the maximum of its cardinality and ℵ₀. -/
theorem weight_le_card : Cardinals.weight X ≤ Cardinals.card X := by
  choose U hu hw using h.out
  let H := Σ n, Fin n → X
  let B (i : X × H) := interior (U i.1 i.2.1 i.2.2)
  have hb : IsTopologicalBasis (range B) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨_, rfl⟩
      exact isOpen_interior
    intro x V hx hv
    have : ∃ n t, U x n t ⊆ V := by
      by_contra! hn
      obtain ⟨s, hs⟩ := play (fun n t ↦ U x n t \ V)
        (fun n t ↦ not_subset.mp (hn n t))
      obtain ⟨n, hn⟩ := ((hw x s fun n ↦ (hs n).1).eventually
        (eventually_mem_set.mpr (hv.mem_nhds hx))).exists
      exact (hs n).2 hn
    obtain ⟨n, t, ht⟩ := this
    exact ⟨_, mem_range_self (f := B) (x, ⟨n, t⟩), mem_interior_iff_mem_nhds.mpr (hu x n t),
      interior_subset.trans ht⟩
  have hh : #H ≤ Cardinals.card X := by
    calc
      #H = sum fun n : ℕ ↦ #X ^ n := by simp [H]
      _ ≤ Cardinals.card X := sum_pow_le_max_aleph0 _
  refine (Cardinals.weight_le_iff (Cardinals.aleph0_le_card X)).mpr ⟨_, hb, ?_⟩
  calc
    #(range B) ≤ #(X × H) := mk_range_le
    _ = #X * #H := by simp
    _ ≤ Cardinals.card X * Cardinals.card X := mul_le_mul' (Cardinals.mk_le_card X) hh
    _ = Cardinals.card X := mul_eq_self (Cardinals.aleph0_le_card X)

/-- A W-space of cardinality at most the continuum has weight at most the continuum. -/
theorem weightAtMostContinuum (hc : #X ≤ 𝔠) : WeightAtMostContinuum X :=
  Cardinals.weight_le_continuum_iff.mp (weight_le_card.trans
    (Cardinals.card_le_continuum_iff.mpr hc))

end TopologyByExample.WSpace

end
