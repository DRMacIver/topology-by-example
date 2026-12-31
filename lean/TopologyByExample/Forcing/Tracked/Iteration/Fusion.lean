/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Iteration.Schedule
public import TopologyByExample.Forcing.CompactChains.Closed.Masters
public import TopologyByExample.Forcing.CompactChains.Closed.Common

/-!
# Fusion for the paired point iteration

The top conditions have the same name at all stages. Use one auxiliary
model for countably closed stages and two for point stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Schedule

open TransitiveModel ProperIteration NoNewReals
open CompactPoints.Cells (common)

variable {M : CTM.{u}} {T : Space.{u}} {b : ZFSet.{u}}
  (hT : T.Internal M.carrier) (hb : b ∈ M.carrier) (P : PreparationRule M)

/-- The iteration adds no countable subsets of any ground set. -/
theorem noNew {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    NoNew (csIterPoset M (iteration hT hb P) hα) := by
  let S := iteration hT hb P
  let o : ZFSet.{u} := ZFSet.prod (aleph2In M.carrier) {∅}
  have ht : TopName S o := by
    refine .constant (empty_mem _) fun i hi ↦ ?_
    rw [csIterStageQ_Qone]
    by_cases h : i ∈ pointStages (aleph2In M.carrier) <;>
      simp only [S, iteration, mix, h, ite_true, ite_false] <;> rfl
  have hp := (pic hT hb P).proper
  have hs (i) (hi : i ∈ aleph2In M.carrier) :
      (∀ G (hG : IsGeneric (before S hi) G), ChainMasters ((csIterStageQ M S hi).eval hG)) ∧
        ∀ θ K, ExtendsAt S o θ K hi := by
    have h₁ (G) (hG : IsGeneric (before S hi) G) := aleph1_stage hp _ hG
    by_cases h : i ∈ pointStages (aleph2In M.carrier)
    · have hq (G) (hG : IsGeneric (before S hi) G) :=
        (mix_of_mem (pointStages_mem aleph2In_mem) (supplies_choice hT hb) hi h hG).eligible
      exact ⟨fun G hG ↦ (hq G hG).chainMasters,
        fun _ _ ↦ .inr ⟨(ZFSet.mem_sep.mp (ZFSet.mem_sdiff.mp h).1).2,
          extendsFiltersWith ht hi hp (common h₁ hq)⟩⟩
    · have hc (G) (hG : IsGeneric (before S hi) G) :=
        (mix_of_notMem (pointStages_mem aleph2In_mem) P.supplies hi h hG).1
      exact ⟨fun G hG ↦ Closed.chainMasters (hc G hG),
        fun _ _ ↦ .inl (ExtendsFiltersWith.single
          (extendsFiltersWith ht hi hp (Closed.common h₁ hc Eq)))⟩
  have hS : ChainIter S o :=
    ⟨ht, hp, fun i hi G hG ↦ ChainMasters.withParams ((hs i hi).1 G hG)⟩
  exact (hS.fusion_of_steps fun i hi ↦ (hs i hi).2).noNew hα

end TopologyByExample.Forcing.Tracked.Schedule
