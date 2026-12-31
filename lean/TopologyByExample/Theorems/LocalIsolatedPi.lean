/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalPiBaseCriteria
public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Cardinals.DenseIsolatedPoints

/-!
# Local π-bases of isolated points

The isolated singletons refine every nonempty open set and occur in any
network. A local chain condition bounds their number on open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DenseIsolatedPoints

variable {X : Type*} [TopologicalSpace X]

/-- The nonempty interiors of network members form a π-base. -/
theorem sigmaLocallyFinitePiBase_of_network [SigmaLocallyFiniteNetwork X]
    (h : DenseIsolatedPoints X) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨N, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let V (n : ℕ) (A : N n) := interior (A : Set X)
  have hl (n) : LocallyFinite (V n) := (hf n).subset fun _ ↦ interior_subset
  refine SigmaLocallyFinitePiBase.of_indexed (fun _ _ ↦ isOpen_interior) hl ?_
  intro U hu hne
  obtain ⟨x, hx, hi⟩ := DenseIsolatedPoints.iff.mp h U hu hne
  obtain ⟨A, ha, hxa, hs⟩ := hn x {x} hi (mem_singleton x)
  obtain rfl : A = {x} := hs.antisymm (singleton_subset_iff.mpr hxa)
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  exact ⟨n, ⟨{x}, hn⟩, ⟨x, mem_interior_iff_mem_nhds.mpr (hi.mem_nhds (mem_singleton x))⟩,
    interior_subset.trans (singleton_subset_iff.mpr hx)⟩

variable [LocallyCCCSpace X]

/-- The isolated singletons form a countable π-base on suitable neighbourhoods. -/
theorem exists_open_of_locallyCCC (h : DenseIsolatedPoints X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ CountablePiWeight U := by
  obtain ⟨U, ho, hx, hc⟩ := LocallyCCCSpace.exists_open x
  exact ⟨U, ho, hx, Cardinals.countablePiWeight_of_denseIsolated
    (of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal h) hc⟩

/-- The local chain condition and dense isolated points imply local separability. -/
theorem locallySeparable (h : DenseIsolatedPoints X) : LocallySeparableSpace X :=
  LocallySeparableSpace.of_open_countablePiWeight h.exists_open_of_locallyCCC

/-- The local chain condition and dense isolated points imply countable π-character. -/
theorem countablePiCharacter_of_locallyCCC (h : DenseIsolatedPoints X) :
    CountablePiCharacter X :=
  CountablePiCharacter.of_open_countablePiWeight h.exists_open_of_locallyCCC

end TopologyByExample.DenseIsolatedPoints
