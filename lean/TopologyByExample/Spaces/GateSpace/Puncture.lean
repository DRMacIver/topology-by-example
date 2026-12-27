/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointCompact
public import TopologyByExample.Theorems.UnstablePointRadial
public import TopologyByExample.Spaces.GateSpace.Small

/-!
# Contractibility of the gate space and its puncture

Each gate space is contractible and its puncture is weakly contractible.
Actual contractibility of the puncture is equivalent to instantaneous
avoidance of the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GateSpace

open Gate UnstablePoint

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] (π : C(B, Parameters))

/-- The gate space has a continuous radial scaling at its apex. -/
def radial : Radial (apex π) where
  radius := radius
  continuous_radius := continuous_radius π
  centre := radius_apex π
  pos x := (radius_pos_iff x).mpr
  basis _ := nhds_apex π
  scale := scale
  continuous_scale := continuous_scale π
  radius_scale := radius_scale
  scale_one := scale_one

/-- Radial scaling contracts the gate space to its apex. -/
theorem contractible : ContractibleSpace (X π) := (radial π).contractible

/-- The punctured gate space is contractible exactly when the apex
can be avoided instantaneously. -/
theorem instantPush_iff : InstantPush (apex π) ↔
    ContractibleSpace ↥({apex π}ᶜ : Set (X π)) := (radial π).instantPush_iff

/-- Removing the apex preserves weak contractibility. -/
theorem weak : LocalHomotopy.WeakContractible ↥({apex π}ᶜ : Set (X π)) := by
  let := metrizableSpaceMetric (X π)
  have := contractible π
  exact (smallPushes π).weak

end TopologyByExample.GateSpace
