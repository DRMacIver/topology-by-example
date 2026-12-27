/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Rows
public import TopologyByExample.Forcing.SplittingTrees.ModelFusion

/-!
# Preservation by forcing with splitting trees

Suppose that countably many sets which are dense in a countable elementary submodel, but which need
not belong to it, are predense below some condition. Then the poset is row preserving, so it keeps
the ground model reals nonmeagre and escaping pairs escaping, and it preserves Souslin trees. Both
apply to forcing with splitting trees.

* `rowPreserving_of_meeting`: such posets are row preserving.
* `rowPreserving_split`, `preservesSouslin_split` and the versions for the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration
open Forcing.PPointLimit Forcing.PartitionForcing Forcing.PartitionForcing.Different
open Forcing.PartitionPromise Forcing.RowHitting

section Rows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- **Posets meeting countably many dense sets are row preserving.** -/
theorem rowPreserving_of_meeting (hQ : Meeting V Q) : RowPreserving V Q :=
  MeetsTraces.rowPreserving hQ.meetsTraces

end Rows

section Split

variable {M : CTM.{u}}

/-- Forcing with splitting trees is row preserving. -/
theorem rowPreserving_split {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) :
    RowPreserving V (split hV) :=
  rowPreserving_of_meeting (split_finitelyMeeting hV).meeting

/-- Forcing with splitting trees preserves Souslin trees. -/
theorem preservesSouslin_split {W : CTM.{u}} (h : M.carrier ⊆ W.carrier) :
    PreservesSouslin W (split h) :=
  fun _ hH _ hT hTS ↦ (split_finitelyMeeting h).souslin W hT hTS hH

/-- The iterand is row preserving. -/
theorem supplies_split_rowPreserving :
    Supplies (splitSpec M) fun N Q ↦ RowPreserving N.carrier Q :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ rowPreserving_split h

/-- The iterand preserves Souslin trees. -/
theorem supplies_split_preservesSouslin : Supplies (splitSpec M) PreservesSouslin :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ preservesSouslin_split h

end Split

end TopologyByExample.SplittingTrees
