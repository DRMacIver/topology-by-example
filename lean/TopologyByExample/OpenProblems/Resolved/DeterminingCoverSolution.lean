/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.DeterminingCoverGroups

/-!
# Metrizing a topological group by a point-countable determining cover

The A-space condition applied at a point forces finitely many members
through the point to cover a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open Opit2Ch01To17

/-- TBE-OP-2675. Hausdorff A-space groups with a point-countable
determining cover by first-countable subspaces are metrizable. -/
theorem determiningCover2675 : LiuTanakaGroupASpacePointCountableFirstCountableCover := by
  rintro G _ _ hG hT ha ⟨F, ⟨hc, hd⟩, hf, hs⟩
  let c : DeterminingCover.Cover G := ⟨F, hc, hd, hs⟩
  exact (c.iff_metrizable hf).mp ha

end TopologyByExample.OpenProblems.Solutions
