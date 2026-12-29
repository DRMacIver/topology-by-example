/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Iteration.Preserve
public import TopologyByExample.Forcing.Tracked.Iteration.Last
import TopologyByExample.Forcing.NoNewReals.GCH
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

/-- Keep GCH, the compactification and closure along the fibres while
forcing both free sequence principles. -/
theorem exists_last_gch (h : GCHIn M.carrier) (hT : T.Good M.carrier)
    (hc : T.Close M.carrier) (hl : T.Persists M.carrier) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ T.Good N.carrier ∧ T.Close N.carrier := by
  obtain ⟨b, hb, hbook⟩ := exists_pairBook h
  have ht := hT.toInternal
  let P := Schedule.unrestricted hb
  have hp := (Schedule.pic ht hb P).proper
  have hclose := close_iteration hT hc (fun _ _ hs ho hn ↦ (hl _ hs ho hn).toGood) hp
    (Schedule.noNew ht hb P) (Schedule.supplies ht hb P) (close_of_points T)
  have hready : Schedule.Prepares ht hb := by
    intro β hβ G hG A hch H hH hn
    have hno := Schedule.noNew ht hb P (ZFSet.mem_insert_of_mem _ hβ)
    have hl' := hl.mono (W := (M.extend _ hG).carrier) (subset_genericExtension _ hG.one_mem)
      (aleph1_stage hp _ hG) (hno _ hG)
    exact prepared_joint A hch (hl.stage hp hno hG).toGood (hclose _ _ _ hG) hl' hH hn
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (Schedule.iteration ht hb P) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hch := gchIn_implies_chIn h
  obtain ⟨-, hf, hs⟩ := Schedule.last ht hb hch hbook hready hG
  have hg := (Schedule.noNew ht hb P _).gchIn_of_small hG h
    ((Schedule.pic ht hb P).aleph2CC hch) (Schedule.small ht hb P hch _ _)
  exact ⟨M.extend _ hG, hg, hf, hs, (hl.stage hp (Schedule.noNew ht hb P _) hG).toGood,
    hclose _ _ _ hG⟩

/-- Keep the compactification and closure along the fibres while forcing
both free sequence principles under CH. -/
theorem exists_last (h : GCHIn M.carrier) (hT : T.Good M.carrier)
    (hc : T.Close M.carrier) (hl : T.Persists M.carrier) :
    ∃ N : CTM.{u}, CHIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ T.Good N.carrier ∧ T.Close N.carrier :=
  (exists_last_gch h hT hc hl).imp fun _ ⟨hg, hr⟩ ↦ ⟨gchIn_implies_chIn hg, hr⟩

end TopologyByExample.Forcing.Tracked
