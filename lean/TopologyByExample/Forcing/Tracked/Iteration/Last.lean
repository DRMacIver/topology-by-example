/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Iteration.Fusion
public import TopologyByExample.Forcing.CompactChains.Last.Compact
public import TopologyByExample.Forcing.CompactChains.Last.Splitting
import TopologyByExample.Forcing.NoNewReals.Main

/-!
# Free sequences after the guarded iteration

The preparatory forcing need only supply one list and sequence of
levels with joint closure. The point order then selected can use any
such list. A free sequence for the relation suffices for both the
splitting and the compact point principles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Schedule

open TransitiveModel ProperIteration NoNewReals FarRelationRows StageReflect
open CompactPoints.Cells (Preparation Prepared Paired PairBook)

variable {M : CTM.{u}} {T : Space.{u}} {b : ZFSet.{u}}
  (hT : T.Internal M.carrier) (hb : b ∈ M.carrier)

/-- Each preparation supplies a list with joint closure whenever the relation
still has no free sequence after that stage. -/
@[expose] def Prepares : Prop :=
  ∀ {β} (hβ : β ∈ aleph2In M.carrier) {G}
    (hG : IsGeneric (before (iteration hT hb (unrestricted hb)) hβ) G)
    (A : Preparation ((csIterStageQ M (iteration hT hb (unrestricted hb)) hβ).eval hG)),
    CHIn (M.extend _ hG).carrier →
    ∀ {H} (hH : IsGeneric ((csIterStageQ M (iteration hT hb (unrestricted hb)) hβ).eval hG) H),
      NoFree ((M.extend _ hG).extend _ hH).carrier A.R →
        ∃ k I, Prepared ((M.extend _ hG).extend _ hH).carrier A.R k I ∧
          Joint ((M.extend _ hG).extend _ hH).carrier T A.R k I

/-- The two-step argument with the joint condition on the list and levels. -/
def paired (h : Prepares hT hb) :
    Paired hb (iteration hT hb (unrestricted hb)) where
  test V _ := Joint V T
  site := IsLimitOrdinal
  stages := (pic hT hb (unrestricted hb)).chStages
  small := small hT hb (unrestricted hb)
  noNew := noNew hT hb (unrestricted hb)
  first hβ hl := first hT hb (unrestricted hb) (ZFSet.mem_sep.mpr ⟨hβ, hl⟩)
  prepare := h
  select := by
    intro β hβ hl hs G hG hcc hm h₁ R k I he E J hR
    rw [(choice hT hb).orders.eval_of_sameStage (second hT hb (unrestricted hb) hβ hl) hs hG]
    exact chosen hT hb (trans aleph2In_mem hs) _ rfl hcc hm hG h₁ he E J hR

/-- Both principles follow in the last model, with CH. -/
theorem last (hCH : CHIn M.carrier) (hbook : PairBook M.carrier b)
    (h : Prepares hT hb) {G : Set ZFSet.{u}}
    (hG : IsGeneric (StageReflect.full (iteration hT hb (unrestricted hb))) G) :
    CHIn (finalModel hG).carrier ∧ SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
      SeqCompactPointsFullIn (finalModel hG).carrier := by
  let P := paired hT hb h
  exact ⟨(P.noNew _).chIn hG (aleph1_stage (P.stages hCH).proper _ hG) hCH,
    P.splitting hCH hbook hG, P.compact hCH hbook hG⟩

end TopologyByExample.Forcing.Tracked.Schedule
