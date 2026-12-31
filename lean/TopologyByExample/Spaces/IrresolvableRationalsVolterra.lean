/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IrresolvableRationals
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Volterra property of the irresolvable refinement of the rationals

The interior of every dense set is dense, so its intersection with
another dense set remains dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.IrresolvableRationals

/-- Even without the Gδ condition each pair of dense sets has dense intersection. -/
theorem volterra : VolterraSpace Space := fun A _ ha _ hb _ ↦
  ((dense_interior A ha).inter_of_isOpen_left hb isOpen_interior).mono
    (inter_subset_inter_left _ interior_subset)

end TopologyByExample.IrresolvableRationals

end
