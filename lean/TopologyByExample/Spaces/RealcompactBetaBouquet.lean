/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ListWedge
import TopologyByExample.Theorems.BouquetClassical
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.ParacompactRealcompactness
import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.UltrafilterCardinalities

/-!
# The realcompact Knaster–Kuratowski bouquet over βℕ

Its compact base gives paracompactness. The bouquet has cardinality two to the
continuum and hence is realcompact. The copy of βℕ obstructs complete normality,
radiality and countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.ListWedge.BetaBouquet

/-- There are two to the continuum many petals, each of size continuum. -/
theorem cardinal : #BetaBouquet = 2 ^ 𝔠 := by
  rw [KnasterDowkerBouquet.card, UltrafilterCardinalities.stoneCech,
    max_eq_left (cantor _).le]

/-- Paracompactness and the cardinal bound give realcompactness. -/
theorem realcompactSpace : RealcompactSpace BetaBouquet := by
  have := paracompactSpace
  exact realcompactSpace_of_paracompact_of_belowMeasurable
    (BelowMeasurable.two_continuum cardinal.le)

/-- The copy of βℕ precludes complete normality. -/
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace BetaBouquet :=
  CompactHausdorff.containsBetaNat_not_completelyNormal

/-- Perfect normality would imply complete normality. -/
theorem not_perfectlyNormalSpace : ¬ PerfectlyNormalSpace BetaBouquet :=
  fun _ ↦ not_completelyNormalSpace inferInstance

/-- A hereditarily paracompact Hausdorff space would be completely normal. -/
theorem not_hereditarilyParacompactSpace : ¬ HereditarilyParacompactSpace BetaBouquet :=
  fun _ ↦ not_completelyNormalSpace CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

/-- No radial space contains a copy of βℕ. -/
theorem not_radialSpace : ¬ RadialSpace BetaBouquet := containsBetaNat_not_radialSpace

/-- The copy of βℕ has uncountable tightness. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace BetaBouquet :=
  CompactHausdorff.containsBetaNat_not_countablyTight

/-- The compact nonmetrizable base cannot have a coarser metric topology. -/
theorem not_submetrizableSpace : ¬ SubmetrizableSpace BetaBouquet :=
  SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat

end TopologyByExample.ListWedge.BetaBouquet
