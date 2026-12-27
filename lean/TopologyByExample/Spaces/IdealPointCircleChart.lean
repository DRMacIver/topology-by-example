/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointProjection
public import TopologyByExample.Spaces.IdealPointRound
public import TopologyByExample.Spaces.LargeCirclePower

/-!
# Supported moves of circle-valued functions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace Ranked

/-- Split off the finitely many torus coordinates tested by a basic
open set and move the remaining coordinates along paths. -/
theorem round_slh : StronglyLocallyHomogeneousSpace (Cp Round) := by
  have := round_path
  let M : SparseCube.Model (family.subgroup Round) family.Domain Round :=
    family.functionModel Round
  have : PathConnectedSpace (family.subgroup Round) := M.path_connected
  refine Chart.slh (X := family.subgroup Round) M (fun x z ↦ funext fun d ↦ ?_)
    (fun _ ↦ LargeCirclePower.slh)
  cases d with
  | none => rfl
  | some i =>
    change (x.val (family.point i) + z.val (family.point i)) -
      (x.val family.star + z.val family.star) =
        (x.val (family.point i) - x.val family.star) +
        (z.val (family.point i) - z.val family.star)
    abel

end Ranked

end TopologyByExample.IdealPoint
