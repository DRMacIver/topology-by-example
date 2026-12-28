/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.PartitionPromise.Rows

/-!
# Miller forcing preserves Souslin trees

Suppose that below each condition of a countable elementary submodel `N` there is one below which
countably many given sets are predense, if each of these sets is dense in `N`. Then the poset
preserves Souslin trees: list the nodes at the level `N ∩ ω₁`, and take, for each of them, the
conditions which put it into a named dense upward closed set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different RowHitting
open ProperPreservation

/-- A poset which meets countably many traces preserves Souslin trees. -/
theorem preservesSouslin_of_meetsTraces {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : MeetsTraces N.carrier Q) : PreservesSouslin N Q :=
  fun _ hH _ hT hTS ↦ h.meeting.souslin N hT hTS hH

/-- Miller forcing preserves Souslin trees. -/
theorem preservesSouslin_miller (N : CTM.{u}) : PreservesSouslin N (millerPoset N.carrier) :=
  preservesSouslin_of_meetsTraces meetsTraces_miller

end TopologyByExample.Forcing.CreatureModel
