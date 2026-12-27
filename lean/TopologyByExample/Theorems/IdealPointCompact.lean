/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlmostDiscreteStructure
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Convergence inside compact sets with one nonisolated point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace AlmostDiscreteSpace

variable {X : Type*} [TopologicalSpace X] {p : X} {K : Set X}

theorem finite_away (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X))
    (hk : IsCompact K) {U : Set X} (hu : IsOpen U) (hp : p ∈ U) :
    (K \ U).Finite := by
  obtain ⟨s, hs⟩ := (hk.diff hu).elim_nhds_subcover' (fun x _ ↦ {x})
    fun x hx ↦ (hi x fun e ↦ hx.2 (e.symm ▸ hp)).mem_nhds rfl
  exact (s.finite_toSet.biUnion fun _ _ ↦ finite_singleton _).subset hs

/-- In a compact subset of an almost discrete space all injective
sequences converge to the exceptional point. -/
theorem tendsto_of_injective (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X))
    (hk : IsCompact K) {u : ℕ → X} (hu : Injective u) (hs : ∀ i, u i ∈ K) :
    Tendsto u atTop (𝓝 p) := by
  rw [← Nat.cofinite_eq_atTop]
  apply tendsto_def.mpr
  intro U hU
  obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hU
  exact mem_of_superset
    (((finite_away hi hk ho hp).preimage hu.injOn).eventually_cofinite_notMem)
    (fun n hn ↦ hv (by_contra fun h ↦ hn ⟨hs n, h⟩))

end AlmostDiscreteSpace

end TopologyByExample
