/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchLimits
public import TopologyByExample.Spaces.CountablyCompactChains
public import TopologyByExample.Spaces.DispersionBouquets
public import TopologyByExample.Spaces.GraphBasePoints
public import TopologyByExample.Spaces.LeafBundle024
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.ThreeLayerExamples
public import TopologyByExample.Spaces.VaughanSpace

/-!
# Bouquets with a shared dispersion point over particular spaces

This module collects the base spaces of the sheet bouquets and norm-shell bouquets of the catalogue
with the transfer theorems for these bouquets. A bouquet over a nonempty base maps onto its model,
so it has more than one point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open TwoPorts

variable (B : Type*) [Nonempty B]

namespace SheetBouquet

/-- A sheet bouquet over a nonempty base has more than one point. -/
theorem nontrivial_sharp : Nontrivial (Sharp B) :=
  (SharpBouquet.surjective_project B (footPort SheetWedge.center) (apexPort SheetWedge.center)
    false).nontrivial

/-- A sheet bouquet with the final topology over a nonempty base has more than one point. -/
theorem nontrivial_final : Nontrivial (Final B) :=
  (PortBouquet.surjective_project B (footPort SheetWedge.center)).nontrivial

end SheetBouquet

namespace ShellBouquet

/-- A complete norm-shell bouquet over a nonempty base has more than one point. -/
theorem nontrivial_baire : Nontrivial (Baire B) :=
  (SharpBouquet.surjective_project B (footPort baireApex) (apexPort baireApex) false).nontrivial

end ShellBouquet

end TopologyByExample
