/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Iteration.Preserve
public import TopologyByExample.Forcing.Tracked.Iteration.Last
import TopologyByExample.Forcing.Tracked.Points
import TopologyByExample.Forcing.Tracked.Prepared

/-!
# The two free sequence principles with the tracked compactification

First prove closure along the fibres throughout the iteration. It then
holds in every model where a list has to be prepared, so the paired
stages supply both free sequence principles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel ProperIteration NoNewReals FarRelationRows
open CompactPoints.Cells (exists_pairBook)

variable {M : CTM.{u}} {T : Space.{u}}

/-- Keep the compactification and closure along the fibres while forcing
both free sequence principles under CH. -/
theorem exists_last (h : GCHIn M.carrier) (hT : T.Good M.carrier)
    (hc : T.Close M.carrier) (hl : T.Persists M.carrier) :
    ∃ N : CTM.{u}, CHIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ T.Good N.carrier ∧ T.Close N.carrier := by
  obtain ⟨b, hb, hbook⟩ := exists_pairBook h
  have ht := hT.toInternal
  have hp := (Schedule.pic ht hb).proper
  have hclose := close_iteration hT hc hl hp (Schedule.noNew ht hb) (Schedule.supplies ht hb)
    (close_of_points T)
  have hready : Schedule.Prepares ht hb := by
    intro β hβ G hG A hch H hH hn
    have hno := Schedule.noNew ht hb (ZFSet.mem_insert_of_mem _ hβ)
    have hl' := hl.mono (W := (M.extend _ hG).carrier) (subset_genericExtension _ hG.one_mem)
      (aleph1_stage hp _ hG) (hno _ hG)
    exact prepared_joint A hch (hl.stage hp hno hG) (hclose _ _ _ hG) hl' hH hn
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (Schedule.iteration ht hb) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hch, hf, hs⟩ := Schedule.last ht hb (gchIn_implies_chIn h) hbook hready hG
  exact ⟨M.extend _ hG, hch, hf, hs, hl.stage hp (Schedule.noNew ht hb _) hG,
    hclose _ _ _ hG⟩

end TopologyByExample.Forcing.Tracked
