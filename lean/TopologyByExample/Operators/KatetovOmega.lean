/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.OmegaResolvable

/-!
# Countable resolvability of Katětov extensions

Restrict or extend the disjoint dense sets along the dense open inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

/-- The Katětov extension preserves and reflects ω-resolvability. -/
theorem omegaResolvable_iff : OmegaResolvableSpace (KatetovExtension X) ↔ OmegaResolvableSpace X :=
  ⟨OmegaResolvableSpace.of_isOpenMap embedding.isOpenMap,
    OmegaResolvableSpace.map embedding.continuous embedding.injective dense⟩

end TopologyByExample.KatetovExtension
