/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.ThinDeletionPlane

/-!
# The countable dense homogeneous tightness witness

Refining the plane by countable nowhere dense sets answers
TBE-OP-9557 affirmatively in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.ThinDeletions

open Cardinal

theorem op9557 : FrontierMined.Curated100Frontier9557 :=
  ⟨ThinDeletion.Space (ℝ × ℝ) ℵ₀, inferInstance, ThinDeletion.plane⟩

end TopologyByExample.OpenProblems.Resolved.ThinDeletions
