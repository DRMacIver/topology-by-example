/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
public import TopologyByExample.Theorems.SubOstaszewski.Tree

/-!
# Consequences of a Souslin tree for two catalogue statements

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.SubOstaszewski

open FrontierMined

/-- TBE-OP-4997 holds if there is a Souslin tree. -/
theorem op4997_of_binarySouslinTree (h : SuslinLine.ExistsBinarySouslinTree) :
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  op4997_of_exists (existsSubOstaszewskiSpace_of_binarySouslinTree h)

/-- TBE-OP-4864 holds if there is a Souslin tree and the continuum hypothesis holds. -/
theorem op4864_of_binarySouslinTree (h : SuslinLine.ExistsBinarySouslinTree)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    OtherPropsFrontier10T6AndNotCompactAndCountCompact :=
  op4864_of_exists (existsCountablyCompactSubOstaszewskiSpace_of_binarySouslinTree h hCH)

end TopologyByExample.OpenProblems.SubOstaszewski
