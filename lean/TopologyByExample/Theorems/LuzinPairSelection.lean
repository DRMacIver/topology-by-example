/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinPairTail
public import TopologyByExample.Theorems.LuzinBorelOmega

/-!
# Borel selections and a full sumset under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinPair

open SelectionPrinciples

/-- Under CH two sets with single selection for countable Borel ω-covers
can sum to the full group of integer sequences. -/
theorem exists_borel_pair (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ A B : Set (ℕ → ℤ),
      (∀ z, ∃ x ∈ A, ∃ y ∈ B, x + y = z) ∧
        SOne (borelOmegaCovers A) (borelOmegaCovers A) ∧
        SOne (borelOmegaCovers B) (borelOmegaCovers B) := by
  obtain ⟨x, y, hx, hy, hs⟩ := exists_pair (X := ℕ → ℤ) hCH
  exact ⟨range x, range y, hs, hx.sOne_borelOmega, hy.sOne_borelOmega⟩

end TopologyByExample.LuzinPair
