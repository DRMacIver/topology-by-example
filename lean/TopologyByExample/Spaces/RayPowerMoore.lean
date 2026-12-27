/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerCoding
public import TopologyByExample.Theorems.LeafBundle026

/-!
# An α-left ordering of every Moore space

The diagonal result needs only the developable and Kolmogorov parts
of the hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

variable {X : Type*} [TopologicalSpace X]

theorem developable [Develop.Developable X] [T0Space X] : HasLeftOrder X :=
  diagonal_left_order Develop.diagonal

theorem moore [h : Develop.Moore X] : HasLeftOrder X := by
  have : T2Space X := h.out.1.2
  have := h.out.2
  exact developable

end TopologyByExample.RayPowers
