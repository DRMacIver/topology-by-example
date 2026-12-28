/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionStudy
public import TopologyByExample.Theorems.LeftExtraAnalytic
public import TopologyByExample.Theorems.LeftExtraSorgenfrey
public import TopologyByExample.Spaces.LeftExtraDimension
public import TopologyByExample.Spaces.LeftExtraFan
public import TopologyByExample.Spaces.LeftExtraInfinite
public import TopologyByExample.Spaces.LeftExtraInversion
public import TopologyByExample.Spaces.LeftExtraOpen
public import TopologyByExample.Spaces.LeftExtraPytkeev
public import TopologyByExample.Spaces.LeftExtraSemiregular
public import TopologyByExample.Spaces.LeftExtraSelection
public import TopologyByExample.Spaces.LeftExtraSequences
public import TopologyByExample.Spaces.LeftExtraSquare
public import TopologyByExample.Spaces.LeftExtraDisjoint
public import TopologyByExample.Spaces.LeftExtraUnit
public import TopologyByExample.Spaces.LeftExtraSigma
public import TopologyByExample.Spaces.LeftExtraMonotone

/-!
# Further covering, dimension and convergence properties of left deletion lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

theorem d (I : Rule) : VanDouwenDSpace (Line I) :=
  VanDouwenDSpace.sorgenfrey_image from_lower (fun x ↦ ⟨SorgenfreyLine.toReal.symm x.val, rfl⟩)

end TopologyByExample.LeftDeletion.Line
