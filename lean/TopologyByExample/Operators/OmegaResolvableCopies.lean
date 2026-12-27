/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Operators.CocountableDensity
import Mathlib.Tactic.TypeStar

/-!
# Countable resolvability in co-countable extensions

Repeat a disjoint sequence of dense sets inside the new clopen copies.
Their union is dense and restriction to any copy gives the converse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N] [Nonempty X] [Nonempty N]

namespace CocountableCopyFamily

/-- A disjoint sequence of dense sets can be repeated simultaneously
in all new copies. -/
theorem omegaResolvable_iff {Y ι : Type*} [TopologicalSpace Y]
    {b : X → Y} {f : ι → N → Y} (h : CocountableCopyFamily b f) :
    OmegaResolvableSpace Y ↔ OmegaResolvableSpace N := by
  refine ⟨OmegaResolvableSpace.of_isOpenMap (h.opened h.inhabited.some).isOpenMap, ?_⟩
  rintro ⟨D, hd, hp⟩
  exact ⟨fun n ↦ repeatSet f (D n), fun n ↦ h.repeat_dense (hd n),
    fun _ _ hij ↦ h.repeat_disjoint (hp hij)⟩

end CocountableCopyFamily

/-- Countable resolvability is tested on a clopen copy in a co-countable extension. -/
theorem CocountableExtension.omegaResolvable_iff :
    OmegaResolvableSpace (CocountableExtension X N) ↔ OmegaResolvableSpace N :=
  CocountableExtension.clopenCopies.omegaResolvable_iff

/-- Countable resolvability is tested on a clopen copy in a private co-countable extension. -/
theorem PrivateCocountableExtension.omegaResolvable_iff :
    OmegaResolvableSpace (PrivateCocountableExtension X N) ↔ OmegaResolvableSpace N :=
  PrivateCocountableExtension.clopenCopies.omegaResolvable_iff

end TopologyByExample
