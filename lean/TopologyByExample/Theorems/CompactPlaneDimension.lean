/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThinPlaneSets
public import TopologyByExample.Theorems.InteriorEmbeddings

/-!
# Recognising covering dimension at most one in the plane

A compact plane set has dimension at most one precisely when it
has empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- An intrinsic restriction on covering dimension detects an extrinsic
condition on a compact subset of the plane. -/
theorem dimAtMostOneSpace_iff_interior_eq_empty {K : Set ℂ} (hk : IsCompact K) :
    DimAtMostOneSpace K ↔ interior K = ∅ := by
  refine ⟨fun hd ↦ ?_, dimAtMostOneSpace_of_isCompact_emptyInterior hk⟩
  by_contra h
  exact not_dimAtMostOneSpace_of_nonempty_interior (ne_empty_iff_nonempty.mp h) hd

end TopologyByExample
