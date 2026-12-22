/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SumRigidSeparation
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# A connected summand containing a closed point

Connectedness and a single closed point bar the entire summand
from moving into a space without closed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A connected summand with a closed point is invariant if the other
summand has no closed point. -/
theorem sum_invariant_of_connected_closed [PreconnectedSpace X] [HasClosedPoint X]
    (hn : ¬HasClosedPoint Y) :
    ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl := by
  apply image_range_inl_eq_of_forall_not_isClopen
  intro f hf hc
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  have he : IsClosedEmbedding f := ⟨hf, hc.1⟩
  exact hn ⟨f x, by simpa using he.isClosedMap _ hx⟩

end TopologyByExample.HomeoGroups
