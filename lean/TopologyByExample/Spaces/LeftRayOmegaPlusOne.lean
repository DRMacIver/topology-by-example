/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightOrderTopologies

/-!
# The left-ray topology on the successor of omega

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample.LeftRayOmegaPlusOne

/-- The left-ray topology on omega plus one is infinite. -/
theorem not_finite : ¬ Finite (WithUpper (WithTop ℕ)ᵒᵈ) :=
  not_finite_iff_infinite.mpr (.of_injective _ (WithUpper.toUpper.injective.comp
    (OrderDual.toDual.injective.comp WithTop.coe_injective)))

end TopologyByExample.LeftRayOmegaPlusOne
