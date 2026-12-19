/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactTestTightness

/-!
# Countable tightness of k₃-spaces with countable spread

A countably closed set cuts out compact subsets of compact Hausdorff
test spaces, hence closed subsets of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CompactTests

/-- Countable spread suffices for countable tightness in k₃-spaces. -/
theorem tight_of_three_countableSpread {X : Type*} [TopologicalSpace X] [KThree X]
    [CountableSpread X] : CountablyTightSpace X := by
  refine CompactRadialLayers.tight_of_closed fun A ha ↦ KThree.out A fun K hk ht ↦ ?_
  apply IsCompact.isClosed
  rw [Subtype.isCompact_iff, Set.image_preimage_eq_inter_range, Subtype.range_coe]
  exact ha.compact_inter hk

end TopologyByExample.CompactTests
