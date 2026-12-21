/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.HasClosedPoint
import Mathlib.Tactic.TypeStar

/-!
# Closed points in a private extension

Every leaf specialises to its parent, while the original space embeds
as a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PrivateExtension

/-- A private extension has a closed point exactly when the original space has one. -/
theorem hasClosedPoint_iff {X : Type*} [TopologicalSpace X] :
    HasClosedPoint (PrivateExtension X) ↔ HasClosedPoint X := by
  constructor
  · rintro ⟨(x | ⟨x, i⟩), hx⟩
    · refine ⟨x, embedding.isClosed_iff_image_isClosed.mpr ?_⟩
      rwa [image_singleton]
    exact (hx.isOpen_compl.2 x (by simp) i rfl).elim
  rintro ⟨x, hx⟩
  exact ⟨base x, by simpa only [image_singleton] using embedding.isClosedMap _ hx⟩

end TopologyByExample.PrivateExtension
