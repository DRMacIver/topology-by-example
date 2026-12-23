/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Described
import TopologyByExample.Forcing.CreatureQSet.Generic
import TopologyByExample.Forcing.CreatureQSet.Localize
import TopologyByExample.Forcing.CreatureQSet.Souslin

/-!
# The properties of the posets of trees

The posets of trees with big sets of labels satisfy the isomorphism condition, preserve Souslin
trees, have the localization property, make the reals of the first model meagre and add sets which
split the graphs of the given functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open CreatureQSet

/-- **The posets of trees have all properties used in the iterations.** -/
theorem treeFacts {M : CTM.{u}} (D : Params M.carrier) : TreeFacts D where
  isPicIn _ hN _ _ hT hY := Params.poset_isPicIn hN hT hY
  souslin N hN _ _ hT hY := Params.poset_souslin N hN hT hY
  localizes _ hN _ _ hT hY := Params.poset_localizes hN hT hY
  meagre N hN _ _ hT hY := Params.poset_meagre N hN hT hY
  splits N hN _ _ hT hY := Params.poset_splits N hN hT hY

end TopologyByExample.Forcing.CreatureTower
