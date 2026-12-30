/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorPairs

/-!
# The space of pairs is meagre in itself

The complements of the dense open sets of increasingly close pairs cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CantorPairs

/-- The pairs differing within a given finite prefix form a nowhere dense cover
as the length varies. -/
theorem meagre : IsMeagre (univ : Set Pairs) := by
  have h := isMeagre_iUnion fun n ↦
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_close n, dense_close n⟩).2.isMeagre
  rwa [← compl_iInter, iInter_close, compl_empty] at h

end TopologyByExample.CantorPairs
