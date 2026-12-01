/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Spaces.RealsCocountablePoint

/-!
# Real-line injections obstruct biconnectedness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology
open scoped unitInterval

namespace TopologyByExample

/-- A space admitting a continuous injection of the real line is not biconnected. -/
theorem not_biconnected_of_continuous_injective_real {X : Type*} [TopologicalSpace X]
    (f : ℝ → X) (hf : Continuous f) (hi : Function.Injective f) : ¬ BiconnectedSpace X := by
  intro _
  let g (t : unitInterval) : X := f t.val
  let p : Path (g 0) (g 1) := ⟨⟨g, hf.comp continuous_subtypeVal⟩, rfl, rfl⟩
  exact BiconnectedSpace.not_injective_path p (hi.comp Subtype.val_injective)

/-- The embedded ordinary real line obstructs biconnectedness of the cocountable-point extension. -/
theorem RealsCocountablePoint.not_biconnected : ¬ BiconnectedSpace RealsCocountablePoint :=
  not_biconnected_of_continuous_injective_real ofReal continuous_ofReal ofReal_injective

end TopologyByExample
