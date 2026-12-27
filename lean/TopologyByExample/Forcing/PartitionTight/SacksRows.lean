/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Fusion
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.Sacks.ThinTrees

/-!
# Sacks forcing is row preserving

Sacks forcing is finitely decisive, so countably many sets which are dense in a countable elementary
submodel are predense below some Sacks tree. Hence Sacks forcing is row preserving.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PartitionForcing RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Sacks forcing meets countably many traces on a countable elementary submodel. -/
theorem meetsTraces_sacks : MeetsTraces V (sacksPoset V) :=
  finitelyDecisive_sacksPoset.meeting.meetsTraces

/-- Sacks forcing is row preserving. -/
theorem rowPreserving_sacks : RowPreserving V (sacksPoset V) :=
  meetsTraces_sacks.rowPreserving

end TopologyByExample.Forcing.PartitionTight
