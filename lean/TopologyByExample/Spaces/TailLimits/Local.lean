/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TailLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Topology.Irreducible

/-!
# Compact neighbourhoods in the chain with many limits

An open set covering the first point of a tail covers the entire tail.
The tails are therefore compact. They form a neighbourhood basis on the
chain itself and adjoining a limit gives a compact basis at that limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.TailLimits

open Space

/-- Any open cover of a tail has a one-member subcover. -/
theorem compact_tail (n : ℕ) : IsCompact (tail n) := by
  refine isCompact_of_finite_subcover fun U hu hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (step_mem.mpr (le_refl n)))
  exact ⟨{i}, fun _ hx ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i,
    (hu i).1 n hi hx⟩⟩

private theorem compact_basis (x : Space) :
    ∃ B : ℕ → Set Space, (𝓝 x).HasBasis (fun _ ↦ True) B ∧ ∀ n, IsCompact (B n) := by
  cases x with
  | step m =>
    refine ⟨fun _ ↦ tail m, ?_, fun _ ↦ compact_tail m⟩
    refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      exact ⟨0, trivial, (ho.1 m hx).trans hv⟩
    · rintro ⟨_, _, h⟩
      exact mem_of_superset ((tail_open m).mem_nhds (step_mem.mpr le_rfl)) h
  | tip r =>
    refine ⟨basic r, ?_, fun n ↦ (compact_tail n).insert _⟩
    refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := ho.2 r hx
      exact ⟨n, trivial, (insert_subset hx hn).trans hv⟩
    · rintro ⟨n, _, h⟩
      exact mem_of_superset ((basic_open r n).mem_nhds (mem_insert _ _)) h

/-- Each point has a countable neighbourhood basis. -/
theorem firstCountable : FirstCountableTopology Space :=
  ⟨fun x ↦ (compact_basis x).choose_spec.1.isCountablyGenerated⟩

/-- Every neighbourhood contains a compact neighbourhood. -/
theorem locallyCompact : LocallyCompactSpace Space := by
  constructor
  intro x U hu
  obtain ⟨B, hb, hc⟩ := compact_basis x
  obtain ⟨n, hn, hs⟩ := hb.mem_iff.mp hu
  exact ⟨B n, hb.mem_of_mem hn, hs, hc n⟩

/-- In particular each point has a compact neighbourhood. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace Space := by
  have := locallyCompact
  infer_instance

/-- Two nonempty open sets meet in a tail of the chain. -/
theorem preirreducible : PreirreducibleSpace Space := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hU hV
  obtain ⟨m, hm⟩ := tail_of_nonempty hu hU
  obtain ⟨n, hn⟩ := tail_of_nonempty hv hV
  exact ⟨step (max m n), hm (step_mem.mpr (le_max_left _ _)),
    hn (step_mem.mpr (le_max_right _ _))⟩

/-- The open chain is a dense compact subspace. -/
theorem weaklyLindelof : WeaklyLindelofSpace Space := by
  have := preirreducible
  exact WeaklyLindelofSpace.of_dense ((tail_open 0).dense ⟨step 0, step_mem.mpr le_rfl⟩)
    (compact_tail 0).isLindelof

end TopologyByExample.TailLimits
