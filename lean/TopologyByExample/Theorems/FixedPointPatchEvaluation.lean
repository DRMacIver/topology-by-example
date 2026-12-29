/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcEvaluation

/-!
# Endpoint evaluation with the exact set of contacts prescribed

The target space records that outside the fixed parameter set the
arc lies in the patch. Completeness will be needed for the space
of supported isotopies alone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.MeetsAt

variable {X : Type} [MetricSpace X] {U O : Set X} {S : Set I} {p b : I → X}

theorem move_in_patch (hb : MeetsAt U Oᶜ S p b) {F : Isotopy X}
    (hf : F ∈ Isotopy.supportedIn (U ∩ O)) :
    MeetsAt U Oᶜ S p (F.map 1 ∘ b) := by
  apply hb.move
  rwa [compl_compl]

variable {c : C(I, X)}

/-- Endpoint evaluation into the space of maps that stay inside
the patch at every parameter outside S. -/
@[expose] def patchEvaluation (hc : MeetsAt U Oᶜ S p c)
    (F : Isotopy.supportedIn (U ∩ O)) : {g : C(I, X) // MeetsAt U Oᶜ S p g} :=
  ⟨Isotopy.endOn _ c F, hc.move_in_patch F.property⟩

theorem continuous_patchEvaluation [CompactSpace X] (hc : MeetsAt U Oᶜ S p c) :
    Continuous hc.patchEvaluation :=
  (Isotopy.continuous_endOn _ c).subtype_mk _

end TopologyByExample.FixedPointIndex.MeetsAt
