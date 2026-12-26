/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Task
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Outcome
import TopologyByExample.Forcing.Capture.Frame.Base.QStep

/-!
# Capturing a ground family and coding the subsets of the graphs

For an arbitrary fan, predictions at all nodes imply that the generic
branch captures the recoded family. In a constant system the common
stage formula supplies the predictions at speed requests and makes
the range of the branch a pseudointersection at graph requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.FanRuns

open TransitiveModel CaptureIteration.Plan Capture CaptureFormula

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {S X A Z : ZFSet.{u}} {L : Auxiliary.{u}} {R : FanTask.{u}}

/-- Predictions at every node for each requested speed suffice to refute
Borel's conjecture. The filters may vary with the nodes. -/
theorem not_borel_of_predicting (h : FanRuns V W R) (D : Data V S X A)
    (hp : ∀ i Y, ZFSet.IsFunc ZFSet.omega ZFSet.omega Y →
      ∀ N : CTM.{u}, V ⊆ N.carrier → Y ∈ N.carrier →
        ∀ F : CaptureFan.System N.carrier, R i Y N F →
          ∀ t ∈ finSeqs ZFSet.omega, Trace.Predicting (F.fan t) D.e Y (ran D.R)) :
    ¬ BorelIn W := by
  apply (D.recode.mono h.sub h.aleph1).candidate.not_borelIn_of_captures
  intro Y hY
  obtain ⟨hy, hf⟩ := mem_omegaFunsIn.mp hY
  obtain ⟨i, N, hn, hy', _, ⟨F, rfl, hr⟩, G, hg, hs⟩ :=
    h.visit Y hy fun _ h ↦ speeds_subset (hf.1 h)
  obtain ⟨hb, hb'⟩ := mem_omegaFunsIn.mp (CaptureFan.System.branch_mem hg)
  exact ⟨_, h.sub D.num, D.inj, _, mem_omegaFunsIn.mpr ⟨hs hb, hb'⟩,
    Trace.capture hg (hp i Y hf N hn hy' F hr)⟩

/-- The speed part of the joint formula gives predictions at all nodes. -/
theorem not_borel (D : Data V S X A) (h : FanRuns V W (ConstantStage L (D.token Z))) :
    ¬ BorelIn W := by
  refine h.not_borel_of_predicting D ?_
  rintro i Y hf N hn - F ⟨_, _, _, rfl, ht⟩ t -
  exact (tasks D hn ht).1 hf

/-- Coding every subset of the indices gives an uncountable Q-set. -/
theorem qset (D : Data V S X A) (P : CreatureQSet.Params V)
    (h : FanRuns V W (ConstantStage graph (D.token (D.graphs P)))) : ExistsQSetIn W := by
  apply Coding.qset h.sub h.aleph1 P
  intro Y hy hY
  obtain ⟨N, hn, -, U, hu, hh, ⟨i, ht⟩, G, hg, hs⟩ :=
    h.constant hy fun _ h ↦ indices_subset (hY h)
  have hcode := (tasks D hn ht).2 (not_speed isOrdinal_aleph1In hY)
  have he := (encode_iff hn (hn D.mem) D.pair P).mp hcode
  exact ⟨_, he, _, ran_mem (hs (mem_omegaFunsIn.mp (CaptureFan.branch_mem hg)).1),
    CaptureFan.System.infinite_range (F := CaptureFan.const hu hh) hg,
    fun _ h ↦ CaptureFan.almostSubset hg h⟩

end TopologyByExample.Forcing.CaptureWide.FanRuns
