/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DowVanMillEDDowker.Main
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Fusion
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.SparseTwin056
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Spaces.RudinPart02

/-!
# Canonical spaces integrated from flagship literature and frontier open problems

This module exposes canonical space types and verified property declarations from solved open
problems in `TopologyByExample.OpenProblems.Solutions`:

1. `DowVanMillExtremallyDisconnectedDowker` (`TBE-OP-0265`): Dow–van Mill's extremally
   disconnected normal Hausdorff Dowker space built from Rudin's Dowker space.
2. `FitzpatrickZhouCdhNonPolishMetric` (`TBE-OP-1778`): Hernández-Gutiérrez–Hrušák–van Mill's
   ZFC countable dense homogeneous separable metrizable space that is not completely metrizable.
3. `T1CoreCompactNonLocallyCompact` (`TBE-OP-4888`, `TBE-OP-4882`, `TBE-OP-4884`): countably many
   copies of each point of the Hofmann–Lawson space, giving a `T₁` core-compact space that is not
   locally compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.OpenProblemLiteratureSpaces

/-! ### 1. Dow–van Mill extremally disconnected Dowker space (TBE-OP-0265) -/

/-- Dow–van Mill's extremally disconnected normal Hausdorff Dowker space. -/
abbrev DowVanMillExtremallyDisconnectedDowker : Type :=
  TbeOp0265.EDSpace TopologyByExample.RudinDowker.Space

/-- `DowVanMillExtremallyDisconnectedDowker` is not countably paracompact. -/
theorem dowVanMillEDDowker_not_countablyParacompact :
    ¬ CountablyParacompactSpace DowVanMillExtremallyDisconnectedDowker :=
  TbeOp0265.not_countablyParacompactSpace TopologyByExample.RudinDowker.Space
    RudinDowker.not_countablyParacompactSpace

/-! ### 2. Fitzpatrick–Zhou ZFC CDH non-Polish metric space (TBE-OP-1778) -/

/-- Hernández-Gutiérrez–Hrušák–van Mill's ZFC countable dense homogeneous separable metrizable
space that is not completely metrizable. -/
abbrev FitzpatrickZhouCdhNonPolishMetric : Type := TbeOp1778.Carrier

/-- `FitzpatrickZhouCdhNonPolishMetric` is countable dense homogeneous. -/
theorem fitzpatrickZhou_cdh : CountableDenseHomogeneousSpace FitzpatrickZhouCdhNonPolishMetric := by
  constructor
  intro D E hcD hD hcE hE
  exact TbeOp1778.match_dense hD hcD hE hcE

/-- `FitzpatrickZhouCdhNonPolishMetric` is not completely metrizable. -/
theorem fitzpatrickZhou_not_completelyMetrizable :
    ¬ IsCompletelyMetrizableSpace FitzpatrickZhouCdhNonPolishMetric := by
  intro hc
  have := TbeOp1778.uncountable_carrier
  obtain ⟨D, hd, hD⟩ := exists_countable_dense TbeOp1778.Carrier
  obtain ⟨H, hH, _, _, hdense⟩ := TbeOp1778.exists_saturated hd
  obtain ⟨x, hx, _, hnot⟩ := (hD.inter_of_Gδ (TbeOp1778.isGdelta_countable hd)
    (TbeOp1778.isGdelta_countable (hH.mono sdiff_subset)) hdense).nonempty
  exact hnot hx

/-! ### 3. T₁ core-compact non-locally-compact space (TBE-OP-4888, TBE-OP-4882, TBE-OP-4884) -/

/-- Countably many copies of each point of the Hofmann–Lawson space, yielding a `T₁` core-compact
space that is not locally compact. -/
abbrev T1CoreCompactNonLocallyCompact : Type :=
  TbeOp4888.Copies HofmannLawsonSpace

/-- `T1CoreCompactNonLocallyCompact` is not locally compact. -/
theorem t1CoreCompact_not_locallyCompact :
    ¬ LocallyCompactSpace T1CoreCompactNonLocallyCompact :=
  TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson

end TopologyByExample.OpenProblemLiteratureSpaces
