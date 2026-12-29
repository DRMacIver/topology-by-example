/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.RankedSplitting.Internal

/-!
# Preservation under extensions with no new sequences of length `ω₁`

The old set of codes contains all the data which can occur in a test for the coloring
property. Every sequence of such data already belonged to the smaller model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SplittingCompacta

/-- Extensions with no new sequences of length `ω₁` preserve ranked splitting. -/
theorem NoNewAleph1Sequences.rankedSplittingIn {M N : Set ZFSet.{u}}
    [TransitiveModel M] [TransitiveModel N] (h : NoNewAleph1Sequences M N)
    (hM : RankedSplittingIn M) : RankedSplittingIn N := by
  obtain ⟨r, hr, R, hR, D, hD, hs, hcov, hb⟩ := hM
  refine ⟨r, h.subset hr, R, h.subset hR, D, h.subset hD, h.hasSupportsIn hR ?_, ?_, ?_⟩
  · rwa [h.aleph1In_eq]
  · intro C _ E _ hCE
    obtain ⟨hC, hE⟩ := of_pair_mem (trans hR hCE)
    exact hcov _ hC _ hE hCE
  rw [h.aleph1In_eq]
  intro i hi j hj a ha m hm v hv A hA B hB hX hL hh
  obtain ⟨K, hK, c, hc, hkc⟩ := hb _ hi _ hj _ ha _ hm _ hv
    _ (h.mem D hD A hA hX.1) _ (h.mem D hD B hB hL.1) hX hL hh
  exact ⟨K, h.subset hK, c, h.subset hc, hkc⟩

end TopologyByExample.Forcing
