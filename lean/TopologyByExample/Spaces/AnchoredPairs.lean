/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnchorCover
public import TopologyByExample.Theorems.AnchorHigher
public import TopologyByExample.Theorems.AnchorSimple
public import TopologyByExample.Theorems.AnchorTorsion
public import TopologyByExample.Theorems.PairAffine
public import TopologyByExample.Theorems.PairChart
public import TopologyByExample.Spaces.HilbertCubePairs
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Unordered pairs with added points indexed by countable sets

Sorting each pair by a continuous affine function gives a contractible
open chart containing any prescribed countable collection. The extension
has simply connected neighbourhoods and covering dimension at most one.
The original fundamental group embeds, while the higher groups vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.AnchoredPairs

/-- A fixed pair common to all neighbourhoods of the added points. -/
def anchor := Classical.choice HilbertPairs.nonempty

/-- The extension of the unordered pairs by their countable subsets. -/
abbrev Space := Anchor.Space anchor

attribute [local instance] HilbertPairs.hausdorff HilbertPairs.locallyCompact
  HilbertPairs.secondCountable HilbertPairs.aspherical

theorem nonempty : Nonempty Space := ⟨Anchor.old anchor anchor⟩

theorem dimension : DimAtMostOneSpace Space := Anchor.dimension_le_one anchor

theorem countablyMetacompact : CountablyMetacompactSpace Space :=
  Anchor.countablyMetacompact anchor

theorem weakLocalSimple : LocalHomotopy.WeakLocalSimple Space := by
  apply Anchor.weakLocalSimple
  intro D hc hn
  obtain ⟨f, ha, hs⟩ := HilbertPairs.exists_affine D hc
  exact HilbertPairs.chart_of_affine D hn f ha hs

theorem aspherical : AsphericalSpace Space := Anchor.aspherical anchor

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ HilbertPairs.not_torsionFreeFundamentalGroup (Anchor.torsionFree anchor)

end TopologyByExample.AnchoredPairs
