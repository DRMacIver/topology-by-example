/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsBasic
public import TopologyByExample.Spaces.PLots

/-!
# A large family of tagged rows on the second uncountable ordinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

/-- There are more than ℵ₂ rows on ω₂, pairwise with bounded intersections,
admitting countable representatives for test assignments. -/
def Principle : Prop :=
  ∃ D : Type, #PLotsSpace.OmegaTwo < #D ∧ Nonempty (Data PLotsSpace.OmegaTwo D)

end TopologyByExample.TaggedRows
