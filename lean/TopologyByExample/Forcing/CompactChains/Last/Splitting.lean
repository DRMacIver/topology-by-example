/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Last.Stages
public import TopologyByExample.Forcing.CompactChains.Splitting.Initial
import TopologyByExample.Forcing.FarRelationRows.Reflect

/-!
# Splitting far relations in the final model

A list closed under taking cluster points of ultrafilters, together
with an ultrafilter outside it,
supplies all the hypotheses for the first order of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration StageReflect FarRelationRows

/-- In the last model, every splitting far relation has a free sequence. -/
theorem Paired.splitting {M : CTM.{u}} {b : ZFSet.{u}} {hb : b ∈ M.carrier}
    {S : CSIterSpec M (aleph2In M.carrier)} (P : Paired hb S)
    (hCH : CHIn M.carrier) (hbook : PairBookOn M.carrier b P.site) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full S) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier := by
  refine splittingFarHasFreeSequenceIn_of_chStages hG (P.stages hCH)
    fun α hα _ R hR hsub hF hs ↦ ?_
  refine P.free_of_initial hCH hbook hG hα hR hsub fun N hN hr hc hn ↦ ?_
  exact Splitting.exists_initial hc ⟨hN hR, hr ▸ hF⟩ (hr ▸ hs) hn

/-- The original paired iteration gives free sequences for splitting far relations. -/
theorem splitting {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hCH : CHIn M.carrier) (hbook : PairBook M.carrier b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (iteration hb)) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier :=
  (unguarded hb).splitting hCH hbook hG

end TopologyByExample.Forcing.CompactPoints.Cells
