/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Internal
public import TopologyByExample.Forcing.CompactPoints.Stages
import TopologyByExample.Forcing.CompactPoints.Model
import TopologyByExample.Forcing.CompactPoints.FreeStage

/-!
# Sequentially compact families in the iteration with five reserved kinds of stages

In the last model of the iteration `points B A` over a model of GCH each sequentially compact family
of points contains the points of all ultrafilters, unless the relation of being far has a free
sequence of length `ω₁`. The iterands of `A` are arbitrary posets with the isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {A : CSIterSpec M (aleph2In M.carrier)}

/-- **The principle on sequentially compact families** holds in the last model of the
iteration. -/
theorem seqCompactPointsFullIn_points (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (full (points B A)) G) :
    SeqCompactPointsFullIn (finalModel hG).carrier :=
  seqCompactPointsFullIn_of_freesGuesses (allPic_points hA) hGCH (small_points hA hGCH) hG
    fun _ hα hl _ _ hC hp hS ↦ hasFreeSequenceOver_points hA hGCH hG hα hl hC hp hS

end TopologyByExample.Forcing.CompactPoints
