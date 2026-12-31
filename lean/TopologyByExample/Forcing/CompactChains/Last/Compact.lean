/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Last.Stages
public import TopologyByExample.Forcing.CompactPoints.JointPoints
import TopologyByExample.Forcing.CompactPoints.OneStep

/-!
# The principle on sequentially compact families

An omitted point at an earlier stage stays omitted because there are
no new reals. Hence at the stage when its relation is listed it still
gives a suitable family of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration StageReflect

/-- The last model of the iteration satisfies the principle on sequentially compact families. -/
theorem Paired.compact {M : CTM.{u}} {b : ZFSet.{u}} {hb : b ∈ M.carrier}
    {S : CSIterSpec M (aleph2In M.carrier)} (P : Paired hb S)
    (hCH : CHIn M.carrier) (hbook : PairBookOn M.carrier b P.site) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full S) G) :
    SeqCompactPointsFullIn (finalModel hG).carrier := by
  refine seqCompactPointsFullIn_of_sites hG (P.stages hCH) fun α hα _ R F z hsub h ↦ ?_
  refine P.free_of_initial hCH hbook hG hα h.rel_mem hsub fun N hN hr hc hn ↦ ?_
  obtain ⟨k, Z, S, hZ, hu, ha⟩ := (h.lift hN hr).exists_pointList hc
  exact ⟨k, Z, S, hZ, hu, ha, hn⟩

/-- The original paired iteration satisfies the principle on sequentially compact families. -/
theorem compact {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hCH : CHIn M.carrier) (hbook : PairBook M.carrier b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (iteration hb)) G) :
    SeqCompactPointsFullIn (finalModel hG).carrier :=
  (unguarded hb).compact hCH hbook hG

end TopologyByExample.Forcing.CompactPoints.Cells
