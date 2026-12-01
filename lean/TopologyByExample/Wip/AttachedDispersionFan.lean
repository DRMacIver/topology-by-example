/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Wip.PointAttachment
public import TopologyByExample.Spaces.KnasterKuratowskiFan

/-!
# An open point attached to the Knaster–Kuratowski apex

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
namespace TopologyByExample

/-- The Knaster–Kuratowski fan with an open point specializing to its apex. -/
abbrev AttachedDispersionFan := PointAttachment KnasterKuratowski.apexPt

namespace AttachedDispersionFan

/-- The old apex remains a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint AttachedDispersionFan := by
  let : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  exact PointAttachment.hasDispersionPoint _
    KnasterKuratowski.isTotallyDisconnected_compl_apexPt

/-- The attached point and old apex prevent T₁ separation. -/
theorem not_t1Space : ¬ T1Space AttachedDispersionFan :=
  PointAttachment.not_t1Space _

/-- The fan's nonconstant real functions extend through the retraction. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace AttachedDispersionFan := by
  intro h
  let : StronglyConnectedSpace KnasterKuratowskiFan :=
    PointAttachment.stronglyConnectedSpace_base KnasterKuratowski.apexPt
  let : Subsingleton KnasterKuratowskiFan :=
    subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The continuous retraction prevents path connectedness. -/
theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace AttachedDispersionFan := by
  intro h
  let : PathPreconnectedSpace KnasterKuratowskiFan :=
    PointAttachment.pathPreconnectedSpace_base KnasterKuratowski.apexPt
  let : TotallyPathDisconnectedSpace KnasterKuratowskiFan :=
    KnasterKuratowskiFan.totallyPathDisconnectedSpace
  let : Subsingleton KnasterKuratowskiFan := TotallyPathDisconnectedSpace.subsingleton
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

end AttachedDispersionFan
end TopologyByExample
