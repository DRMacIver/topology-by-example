/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularFan
public import TopologyByExample.Theorems.AlphaWRegularCovers
public import TopologyByExample.Theorems.AlphaTypeOneNodec
import all TopologyByExample.Theorems.AlphaTypeOneTests
import TopologyByExample.Theorems.CompactClosuresAndCuts

/-!
# Compact closure tests for fan tightness over W-spaces

The fan criterion only uses countable compact sets. In a collectionwise
Hausdorff space with closed specialisations these automatically have compact
closure. Countable paracompactness gives countably compact closures, so
there we apply compactness tests for closed countably compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X] [WSpace X]
  [FanTightness .fin (OnePoint X)]

/-- Countability of the compact sets in the fan test permits the
closed point criterion. -/
theorem relative_fan_cwh [CollectionwiseHausdorffSpace X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    LocallyRelativelyCompactSpace X :=
  relative_of_fan fun _ hc hk ↦ CollectionwiseHausdorffSpace.compact_closure_countable pts hk hc

variable [CountablyParacompactSpace X]

/-- Countable paracompactness supplies countably compact closures. -/
theorem relative_fan_cp (hc : ∀ {F : Set X}, IsClosed F → IsCountablyCompact F → IsCompact F) :
    LocallyRelativelyCompactSpace X :=
  relative_of_fan fun _ _ hk ↦ hc isClosed_closure
    (CountablyParacompactSpace.countablyCompact_closure hk)

/-- Use point-countable refinements. -/
theorem relative_fan_meta [MetaLindelofSpace X] : LocallyRelativelyCompactSpace X :=
  relative_fan_cp compact_of_meta

/-- Use refinements attaining finite order. -/
theorem relative_fan_submeta [SubmetacompactSpace X] : LocallyRelativelyCompactSpace X :=
  relative_fan_cp compact_of_submeta

/-- Closed discrete kernels on countably compact subspaces are finite. -/
theorem relative_fan_dSpace (hd : VanDouwenDSpace X) : LocallyRelativelyCompactSpace X :=
  relative_fan_cp hd.compact_of_countablyCompact

/-- Countably compact Δ-spaces are compact. -/
theorem relative_fan_delta (hd : DeltaSetSpace X) : LocallyRelativelyCompactSpace X :=
  relative_fan_cp fun _ ↦ Alpha.compact_delta hd

/-- Use Chaber's theorem on the closed countably compact subspace. -/
theorem relative_fan_diagonal (hd : IsGδ (diagonal X)) : LocallyRelativelyCompactSpace X :=
  relative_fan_cp fun _ ↦ Alpha.compact_diagonal hd

/-- Countably compact nodec spaces are compact. -/
theorem relative_fan_nodec (hd : NodecSpace X) : LocallyRelativelyCompactSpace X := by
  apply relative_fan_cp
  intro F _ hf
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr (hd.of_isEmbedding IsEmbedding.subtypeVal).compact

end TopologyByExample.WSpace
