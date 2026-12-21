/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval.LowerStrips

/-!
# Neighbourhoods in the shared interval over the descending chain

Each original point has a least neighbourhood, and each strip is an open
copy of the closed unit interval. The least neighbourhoods already form a
countable compact cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace WithLowerSet

namespace TopologyByExample.SharedInterval.Lower

open Space

private theorem initial_self (x : WithLowerSet ℕ) : old x ∈ initial x :=
  show x ≤ x from le_rfl

private theorem compact_initial (x : WithLowerSet ℕ) : IsCompact (initial x) := by
  refine isCompact_of_finite_subcover fun U hu hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (initial_self x))
  exact ⟨{i}, fun _ hz ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i,
    initial_min x (hu i) hi hz⟩⟩

/-- A principal neighbourhood filter at each original point and countable
bases in the strips give first countability. -/
theorem first : FirstCountableTopology Lower := by
  constructor
  rintro (x | ⟨i, t⟩)
  · have he : 𝓝 (old x : Lower) = 𝓟 (initial x) := by
      refine le_antisymm (le_principal_iff.mpr ((initial_open x).mem_nhds (initial_self x))) ?_
      intro U hu
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      exact (initial_min x ho hx).trans hv
    rw [he]
    exact isCountablyGenerated_principal _
  · rw [← (stripEmbedding i).map_nhds_eq t]
    infer_instance

/-- Each point has a compact neighbourhood, either an initial segment
or its own strip. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace Lower := by
  constructor
  rintro (x | ⟨i, t⟩)
  · exact ⟨_, compact_initial x, (initial_open x).mem_nhds (initial_self x)⟩
  · exact ⟨_, isCompact_range (stripEmbedding i).continuous,
      (stripEmbedding i).isOpen_range.mem_nhds (mem_range_self t)⟩

/-- The initial segments cover the original points and all their strips. -/
theorem sigmaCompact : SigmaCompactSpace Lower := by
  refine ⟨fun n ↦ initial (toLowerSet n), fun _ ↦ compact_initial _, eq_univ_of_forall ?_⟩
  rintro (x | ⟨(_ | d), t⟩)
  · exact mem_iUnion.mpr ⟨ofLowerSet x, initial_self x⟩
  · exact mem_iUnion.mpr ⟨0, trivial⟩
  · exact mem_iUnion.mpr ⟨ofLowerSet d.val, show d.val ≤ d.val from le_rfl⟩

end TopologyByExample.SharedInterval.Lower
