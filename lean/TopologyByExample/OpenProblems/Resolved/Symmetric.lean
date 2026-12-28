/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.SparseTwin013

/-!
# Two formulations of the symmetrizable L-space question

Among symmetrizable spaces, Lindelöfness already implies hereditary
Lindelöfness via countable extent. The two separability assertions
therefore have the same counterexamples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.Symmetric

/-- TBE-OP-0751 is equivalent to TBE-OP-0416. -/
public theorem lindelof :
    RecentProgress2.ArhangelskiiConsistentNoSymmetrizableLSpace ↔
    GeneralAndOrdered.ArhangelskiiLindelofSymmetrizableSeparable := by
  constructor
  · rintro h X _ hr ht hl ⟨d, hp, he, hs, ho⟩
    have : Develop.Symmetrizable X :=
      Develop.symmetrizable_distance.mpr ⟨d, ⟨hp, hs, he⟩, ho⟩
    have : HereditarilyLindelofSpace X :=
      Develop.hereditary_of_symm_extent countableExtent_of_lindelofSpace
    exact h X hr ht ⟨d, hp, hs, he, ho⟩ fun Y ↦ inferInstance
  · rintro h X _ hr ht ⟨d, hp, hs, he, ho⟩ hl
    have : LindelofSpace X :=
      isLindelof_univ_iff.mp (isLindelof_iff_lindelofSpace.mpr (hl Set.univ))
    exact h X hr ht this ⟨d, hp, he, hs, ho⟩

end TopologyByExample.OpenProblems.Resolved.Symmetric
