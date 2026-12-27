/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.Extra
public import TopologyByExample.Forcing.Capture.Signs.Choices.Run
public import TopologyByExample.Forcing.Capture.Interface.FanProfile

/-!
# Coding with a different filter at each node

At each speed, prediction by every node filter suffices for capture.
At each subset of the column indices, impose the letter requests at
every node. The branch gives a run over all the ordinals we need
because the first uncountable ordinal is the same throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureFormula CaptureIteration.Plan UniverseProfile

variable {V W N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] [TransitiveModel N]
  {S X A L Z : ZFSet.{u}} {R : FanTask.{u}} {B : Auxiliary.{u}}

/-- Require the joint stage formula of the filter at each node. -/
def NodeStage (B : Auxiliary.{u}) (Z : ZFSet.{u}) : FanTask.{u} :=
  fun i Y N F ↦ ∀ t ∈ finSeqs ZFSet.omega, Stage B N.carrier (F.fan t) Z i Y

/-- The first uncountable ordinal is unchanged in each intermediate model. -/
theorem Runs.aleph1_between {R : Task.{u}} (h : Runs V W R) (hn : V ⊆ N) (hw : N ⊆ W) :
    aleph1In N = aleph1In V := by
  refine (eq_cardSuccIn_of_char omega_mem isOrdinal_aleph1In ?_ ?_).symm
  · rintro ⟨j, hj, hi⟩
    refine not_isCountableIn_aleph1In (M := W) ?_
    rw [h.aleph1]
    exact ⟨j, hw hj, hi⟩
  intro α hα
  obtain ⟨j, hj, hi⟩ := isCountableIn_of_mem_aleph1In hα
  exact ⟨j, hn hj, hi⟩

namespace FanRuns

/-- Constant or varying systems predicting the prescribed speeds have the
same consequence for Borel's conjecture. -/
theorem not_borel_nodes (D : Data V S X A) (h : FanRuns V W (NodeStage B (D.token Z))) :
    ¬ BorelIn W :=
  h.not_borel_of_predicting D fun _ _ hf _ hn _ _ ht _ h ↦ (tasks D hn (ht _ h)).1 hf

/-- Every subset of the column indices receives a branch reading its prescribed signs. -/
theorem qset_columns (D : Data V S X A) (P : CreatureQSet.Params V)
    (hL : CaptureSmall.Letters V L)
    (h : FanRuns V W (NodeStage CaptureSmall.auxiliary
      (D.token (CaptureSmall.token V L P.x)))) : ExistsQSetIn W := by
  have hf : CreatureQSet.IsFamily W CreatureQSet.Num.P P.x := by
    refine ⟨h.sub P.family.mem, ?_, ?_, ?_⟩ <;> rw [h.aleph1]
    exacts [P.family.sub, P.family.val, P.family.diff]
  apply CaptureSmall.qset (hL.lift h.sub) hf
  intro Y hy hY
  rw [h.aleph1] at hY
  obtain ⟨i, M, hm, hy', _, ⟨F, rfl, ht⟩, G, hg, hs⟩ := h.visit Y hy fun _ h ↦ indices_subset (hY h)
  have ho := h.aleph1_between hm ((subset_genericExtension _ hg.one_mem).trans hs)
  obtain ⟨hb, hb'⟩ := mem_omegaFunsIn.mp (CaptureFan.System.branch_mem hg)
  refine ⟨_, mem_omegaFunsIn.mpr ⟨hs hb, hb'⟩, ?_⟩
  rw [h.aleph1, ← ho]
  refine CaptureSmall.run hg (hL.lift hm) (hm P.family.mem) hy' fun _ h ↦ ?_
  exact (CaptureSmall.extra_iff hm ho hL P.family.mem).mp
    ((tasks D hm (ht _ h)).2 (not_speed isOrdinal_aleph1In hY))

/-- With a small splitting family the column tasks yield the corresponding profile. -/
theorem holds_columns (D : Data V S X A) (P : CreatureQSet.Params V)
    (hL : CaptureSmall.Letters V L)
    (h : FanRuns V W (NodeStage CaptureSmall.auxiliary
      (D.token (CaptureSmall.token V L P.x)))) (hs : SplittingNumberEqAleph1In W)
    (hcov : MeagreCoveringEqAleph1In W) (hT : ¬ ExistsBinarySouslinTreeIn W) :
    (withQSet true true true false true false false true).Holds W :=
  h.holds true (iff_of_true rfl hs) hcov (h.qset_columns D P hL) (h.not_borel_nodes D) hT

end FanRuns

end TopologyByExample.Forcing.CaptureWide
