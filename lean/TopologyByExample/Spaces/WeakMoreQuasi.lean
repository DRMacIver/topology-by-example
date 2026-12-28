/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductComponents
public import TopologyByExample.Theorems.SeparationMore

/-!
# Clopen tests and components of mixed weak powers

The binary activity tests already separate all different components.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] [TopologicalSpace G] [PreconnectedSpace G] {L : Set I}

theorem connected_quasicomponents : ConnectedQuasicomponents (Mixed G L) := by
  constructor
  intro x y hy
  obtain ⟨i, hi⟩ := not_forall.mp (mt (component_iff x y).mpr hy)
  let f (z : Mixed G L) := active (z.val i)
  have hf : Continuous f := active_continuous.comp (continuous_coord i)
  exact ⟨f ⁻¹' {f x}, (isClopen_discrete _).preimage hf, rfl, hi⟩

end TopologyByExample.WeakProduct.Switch
