/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessModels.LineTasks

/-!
# Coding forcings for towers of intermediate models

The coding forcing for a tower `B`, an almost disjoint family `A` and a set `Y` of indices makes
the rows of `A` with index in `Y` separable from the other rows. We consider the countable support
iteration in which each stage forces with the coding forcing for a tower, a family and a set which
are given by the bookkeeping function and the preceding generic filter. So the tower and the family
need not belong to the ground model. The iterands satisfy the isomorphism condition, have the
slalom property and preserve Souslin trees. This is the case of the empty relation in
`LineTasks.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionForcing hiding stagePoset

/-- The coding forcings for all towers, as posets given by a formula. -/
abbrev towerData {M : Set ZFSet.{u}} [TransitiveModel M] {e : ZFSet.{u}} (he : e ∈ M) :
    Iterand.Described M :=
  lineData he (empty_mem M)

variable (M : CTM.{u}) {e b : ZFSet.{u}} (he : e ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The iteration of length `ω₂` of the coding forcings for the towers given by `b`. -/
abbrev towerSpec : CSIterSpec M (aleph2In M.carrier) := lineSpec M he (empty_mem M.carrier) hb

/-- The iterands satisfy the isomorphism condition. -/
theorem supplies_tower_isPicIn :
    Supplies (towerSpec M he hb) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_line_isPicIn M he _ hb

/-- The iterands have the slalom property. -/
theorem supplies_tower_slalom : Supplies (towerSpec M he hb) fun N Q ↦
    ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier :=
  supplies_line_slalom M he _ hb

/-- The iterands give bounding extensions. -/
theorem supplies_tower_givesBounding : Supplies (towerSpec M he hb) GivesBounding :=
  supplies_line_givesBounding M he _ hb

/-- The iterands preserve Souslin trees. -/
theorem supplies_tower_preservesSouslin : Supplies (towerSpec M he hb) PreservesSouslin :=
  supplies_line_preservesSouslin M he _ hb

/-- The coding forcings for towers can be used at the stages without a task. -/
theorem isBackdrop_tower : IsBackdrop (towerSpec M he hb) :=
  isBackdrop_line M he _ hb

end TopologyByExample.Forcing.TowerCoding
