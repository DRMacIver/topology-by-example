/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteBeta
public import TopologyByExample.Spaces.WideDiscreteInstances
public import TopologyByExample.Spaces.RayPowerEndpoints

/-!
# Binary subspaces and convergent rows in non-Hausdorff powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal RayPowers

variable {A I : Type} [LinearOrder A] [Nontrivial A]

omit [Nontrivial A] in
private theorem ray_t0 : T0Space (WithUpperSet A) := by
  have : T0Space (RayPowers.Space Unit A) := RayPowers.t0
  exact (Homeomorph.funUnique Unit (WithUpperSet A)).symm.isEmbedding.t0Space

theorem ray_beta (hi : #I = 𝔠) : ContainsBetaNat (RayPowers.Space I A) := by
  have : T0Space (WithUpperSet A) := ray_t0
  have := RayPowers.nontrivial (A := A)
  exact beta hi.ge

theorem ray_not_four (hi : #I = 𝔠) : ¬Alpha.Space .four (RayPowers.Space I A) := by
  have : T0Space (WithUpperSet A) := ray_t0
  have := RayPowers.nontrivial (A := A)
  exact wide_not_four hi.ge

end TopologyByExample.WideDiscrete
