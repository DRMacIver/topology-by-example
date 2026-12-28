/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Jobs
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Capture.Frame.Base.QStep

/-!
# Prediction of the ground family and coding all subsets of the graphs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
variable {j f A B T X Y F Z d e y a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

open Capture CaptureFormula

variable {G N V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel V]
  {S U : ZFSet.{u}} {L : Auxiliary.{u}}

/-- Read the two tasks from the parameter without hypotheses about the trace algebra. -/
theorem tasks (D : Data N S X A) (h : N ⊆ V) (ht : Stage L V U (D.token Z) j Y) :
    (ZFSet.IsFunc ZFSet.omega ZFSet.omega Y → Trace.Predicting U D.e Y (ran D.R)) ∧
      (¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega Y → L.test V U Z Y) := by
  obtain ⟨a, -, b, -, c, -, he, -, hp, hh⟩ := ht
  simp only [Data.token, ZFSet.pair_inj] at he
  obtain ⟨rfl, rfl, rfl⟩ := he
  exact ⟨fun hy ↦ (speed_iff (h D.mem) D.pair (h D.num)
    (h D.recode.candidate.mem)).mp (hp hy), hh⟩

/-- The generic prediction stages witness the failure of Borel's conjecture. -/
theorem Built.not_borel (D : Data N S X A) (B : C.Built (jobs L) (D.token Z) d f C.κ)
    (hNM : N ⊆ M.carrier) (h₁ : aleph1In M.carrier = aleph1In N)
    (hκ : C.κ = aleph2In M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hG : IsGeneric B.iter.poset G) (K : C.Calendar T d) (hsp : natPairs ⊆ T) :
    ¬ BorelIn (M.extend _ hG).carrier := by
  have hm : N ⊆ (M.extend _ hG).carrier := hNM.trans (subset_genericExtension _ hG.one_mem)
  have he := (ccc_aleph1In_eq _ _ (B.iter.ccc hc) hG).trans h₁
  apply (D.recode.mono hm he).candidate.not_borelIn_of_captures
  intro y hy
  obtain ⟨hy, hf⟩ := mem_omegaFunsIn.mp hy
  obtain ⟨j, hj, U, hU, hu, ht, H, hH, hs⟩ :=
    B.scheduled hκ hc hG K hy (fun _ h ↦ hsp (hf.1 h))
  have hp := (tasks D (hNM.trans (B.iter.ground_before hG hj)) ht).1 hf
  obtain ⟨hb, hb'⟩ := mem_omegaFunsIn.mp (CaptureFan.branch_mem hH)
  exact ⟨_, hm D.num, D.inj, _, mem_omegaFunsIn.mpr ⟨hs hb, hb'⟩,
    Trace.capture (D := CaptureFan.const hU hu) hH (fun _ _ ↦ hp)⟩

/-- If every subset of the indices was scheduled, the graphs form a Q-set. -/
theorem Built.qset (D : Data N S X A) (P : CreatureQSet.Params N)
    (B : C.Built (jobs graph) (D.token (D.graphs P)) d f C.κ)
    (hNM : N ⊆ M.carrier) (h₁ : aleph1In M.carrier = aleph1In N)
    (hκ : C.κ = aleph2In M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hG : IsGeneric B.iter.poset G) (K : C.Calendar T d) (hω : aleph1In M.carrier ⊆ T) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  have hm : N ⊆ (M.extend _ hG).carrier := hNM.trans (subset_genericExtension _ hG.one_mem)
  have he := (ccc_aleph1In_eq _ _ (B.iter.ccc hc) hG).trans h₁
  apply Coding.qset hm he P
  intro Y hY hsub
  obtain ⟨j, hj, U, hU, hu, ht, H, hH, hs⟩ :=
    B.scheduled hκ hc hG K hY (fun _ h ↦ hω (h₁.symm ▸ hsub h))
  have hi := hNM.trans (B.iter.ground_before hG hj)
  have hh := (tasks D hi ht).2 (not_speed isOrdinal_aleph1In hsub)
  have he := (encode_iff hi (hi D.mem) D.pair P).mp hh
  exact ⟨_, he, _, ran_mem (hs (mem_omegaFunsIn.mp (CaptureFan.branch_mem hH)).1),
    CaptureFan.System.infinite_range (F := CaptureFan.const hU hu) hH,
    fun _ h ↦ CaptureFan.almostSubset hH h⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
