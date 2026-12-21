/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# A base traversed by a proper curve

A single parameter records a half-line mapped properly onto the base
of the construction with two wings. Both wings use this map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.DoubleRay

/-- Base spaces with a proper traversal by a half-line. -/
structure Walk where
  /-- The closed base. -/
  carrier : Type
  /-- Its topology. -/
  [topology : TopologicalSpace carrier]
  /-- Two distinct points allow proper neighbourhoods. -/
  nontrivial : Nontrivial carrier
  /-- The base is Hausdorff. -/
  hausdorff : T2Space carrier
  /-- The base has a countable base for its topology. -/
  second : SecondCountableTopology carrier
  /-- Compact neighbourhoods exist. -/
  compact : LocallyCompactSpace carrier
  /-- Connected neighbourhoods form a basis. -/
  connected : LocallyConnectedSpace carrier
  /-- Covering dimension is finite. -/
  dim : FiniteDimensionalSpace carrier
  /-- Neighbourhood inclusions can be contracted. -/
  semi : LocalHomotopy.SemiContractible carrier
  /-- Each point has a simply connected neighbourhood. -/
  simple : LocalHomotopy.WeakLocalSimple carrier
  /-- The wing projection. -/
  link : Link (Ici (0 : ℝ)) carrier

attribute [instance] Walk.topology Walk.nontrivial Walk.hausdorff Walk.second
  Walk.compact Walk.connected Walk.dim

/-- The two open half-lines with their poles and the closed base. -/
abbrev Walk.space (A : Walk) := Space A.link

end TopologyByExample.DoubleRay
