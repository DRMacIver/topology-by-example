/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Hereditary
public import TopologyByExample.Theorems.LocalToGlobal
public import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Tactic.TypeStar

/-!
# Second countability above a second-countable base

A finite-to-one local homeomorphism from a space in which
all closed sets are Gδ lifts second countability from its
codomain. No separation conditions are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace FiniteOpen

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : ∀ y, (f ⁻¹' {y}).Finite)

include hf

theorem second_countable [GDeltaSpace X] [SecondCountableTopology Y]
    (he : IsLocalHomeomorph f) : SecondCountableTopology X := by
  have := hereditary he.isOpenMap hf
  have : LocallySecondCountableSpace X := by
    constructor
    intro x
    obtain ⟨U, hu, hm⟩ := isLocalHomeomorph_iff_isOpenEmbedding_restrict.mp he x
    exact ⟨U, hu, hm.isEmbedding.secondCountableTopology⟩
  exact LocallySecondCountableSpace.secondCountable

end FiniteOpen

end TopologyByExample.BoundaryGerms
