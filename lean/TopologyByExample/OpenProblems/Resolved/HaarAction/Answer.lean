/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HaarAction.Coordinates
public import TopologyByExample.OpenProblems.Resolved.HaarAction.Separate
import Mathlib.Tactic

/-!
# Locally pseudocompact groups are V-groups

Combine separation by Haar averaging in the locally compact completion
with the evaluation compactification for the resulting functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology MeasureTheory
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.HaarAction

open Opit2Ch38To55

/-- TBE-OP-1962. Every Tychonoff space with a continuous action of a locally
pseudocompact Hausdorff group admits an equivariant compactification. -/
theorem op1962 : AntonyanSanchisLocallyPseudocompactIsVGroup := by
  rintro G _ _ hG ht ⟨U, ho, hu, hc⟩ X _ act hx ha
  obtain ⟨H, _, _, j, hg, h2, hl, he, hj⟩ :=
    hull G (closure U) (mem_of_superset (ho.mem_nhds hu) subset_closure)
  exact compactify ha fun _ _ h ↦ separate he hj ha h

end TopologyByExample.OpenProblems.Resolved.HaarAction
