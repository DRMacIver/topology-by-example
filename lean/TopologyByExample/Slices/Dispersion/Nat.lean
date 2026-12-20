/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Summand
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.TinyBundle041

/-!
# Infinite discrete summand

The degree-zero homology sees the extra countably many path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Pilot

open LocalHomotopy PolishSpaces Refinements

/-- Only finite generation of the homology is lost on this summand. -/
theorem natSummand : Summand ℕ False True True True := by
  have := nat_embeddableInRealLine
  have h : TotallyPathDisconnectedSpace ℕ := by
    constructor
    rintro a b ⟨p⟩
    exact (isPreconnected_range p.continuous).subsingleton
      ⟨0, p.source⟩ ⟨1, p.target⟩
  refine ⟨inferInstance, Alpha.firstCountable, inferInstance,
    embeddableInRealLine_countableDimensional, CountablePiWeight.of_second,
    iff_false_intro (fun _ ↦ Infinite.not_finite
      (TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology (X := ℕ))),
    iff_true_intro embeddableInRealLine_hasCountableDispersionSet, semi_of_weak ?_,
    strong_of_paracompact, ?_,
    iff_true_intro TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace,
    iff_true_intro TotallyPathDisconnectedSpace.trivialFirstHomologySpace,
    ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩⟩
  · intro n
    exact ⟨{n}, (isOpen_discrete _).mem_nhds rfl, inferInstance⟩
  · exact subparacompact_of_closed_cover (fun n ↦ (Subtype.val : ({n} : Set ℕ) → ℕ))
      (fun _ ↦ isClosed_singleton.isClosedEmbedding_subtypeVal)
      (fun n ↦ ⟨n, ⟨n, rfl⟩, rfl⟩) (fun _ ↦ subparacompact_compact)

end TopologyByExample.Pilot
