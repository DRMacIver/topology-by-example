/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Crossing
public import TopologyByExample.Spaces.GateSpace.Small
import TopologyByExample.Theorems.GateSelection

/-!
# An unstable point that cannot be avoided instantaneously

The middle level of any instantaneous push would supply a crossing
forbidden by the cubical counting obstruction. The small pushes only
have to open finitely many gates at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid UnstablePoint

/-- No deformation of the identity avoids the apex at every positive time. -/
theorem not_instantPush : ¬InstantPush (apex projection) := by
  intro h
  obtain ⟨c⟩ := forcedCrossing h
  exact no_crossing c.z c.p c.cont c.start c.finish c.localCont c.cover c.finite c.initial c.pair

/-- In a metrizable space arbitrary small pushes can exist without
an instantaneous push at the same point. -/
theorem counterexample :
    letI := metrizableSpaceMetric Model
    SmallPushes (apex projection) ∧ ¬InstantPush (apex projection) := by
  let := metrizableSpaceMetric Model
  exact ⟨smallPushes projection, not_instantPush⟩

end TopologyByExample.Gate
