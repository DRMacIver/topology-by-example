/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Transfer.TestTransfer
public import TopologyByExample.Forcing.Capture.Steps.Transfer.FanTransfer
public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionStep
import TopologyByExample.Forcing.Boolean.LiftOrder

/-!
# Fan systems and filter requirements in paired extensions

The fan order only uses the filters at finite sequences. Record the
definable assignment on those sequences in a table before moving to
the larger model. All trees are old, so the order and the relation of
having a prescribed stem are unchanged. The limits and discrepancy
lists at each node still work for the enlarged ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureFrame CaptureTraces

variable {M N V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  [TransitiveModel V] [TransitiveModel W] {X S U T s : ZFSet.{u}}

/-- A node filter retains all requirements in paired extensions. -/
theorem Capture.Trace.NodeFilter.lift (u : Capture.Trace.NodeFilter M V S (tests V X S) U)
    (h : FixedCounts M N) (k : FixedCounts V W) (b : Base V X S) (hs : Sections V X) :
    Capture.Trace.NodeFilter N W S (tests W X S) U := by
  rw [k.tests_eq b hs]
  exact ⟨k.sub u.mem, u.ultra.lift k, u.limits, u.lists.lift h k.sub⟩

namespace CaptureFan.System

variable {F : System V} {J : System W}

/-- An internal graph of the assignment on all finite words. -/
theorem assignment (F : System V) :
    ∃ f ∈ V, IsFunction f ∧ ∀ t ∈ finSeqs ZFSet.omega, apply f t = F.fan t := by
  have hf := finSeqs_mem_of_mem (omega_mem (M := V))
  have hd : Definable2 V (fun t A ↦ A = F.fan t) := by zfdef [F.defn, F.mem]
  obtain ⟨f, hm, hg, he⟩ := exists_selector_of_definable hf
    (powersetIn_mem (powersetIn_mem omega_mem)) hd fun t ht ↦
      ⟨_, (mem_powersetIn (powersetIn_mem omega_mem)).mpr
        ⟨F.mem t (trans hf ht), (F.ultra t ht).sub⟩, rfl⟩
  exact ⟨f, hm, isFunction_of_isFunc hg, he⟩

/-- A system in the larger model using the same filter at every node. -/
theorem exists_lift (F : System V) (k : FixedCounts V W) :
    ∃ J : System W, ∀ t ∈ finSeqs ZFSet.omega, J.fan t = F.fan t := by
  obtain ⟨f, hm, -, he⟩ := F.assignment
  have hm' := k.sub hm
  refine ⟨⟨apply f, fun _ h ↦ apply_mem hm' h, ?_, ?_⟩, he⟩
  · zfdef [CaptureIteration.apply_def (V := W), CaptureIteration.apply_internal (V := W)]
  intro t ht
  rw [he t ht]
  exact (F.ultra _ ht).lift k

/-- Equality on finite sequences suffices to compare stems. -/
theorem stem_iff (he : ∀ t ∈ finSeqs ZFSet.omega, J.fan t = F.fan t)
    (ht : T ⊆ finSeqs ZFSet.omega) : J.Stem T s ↔ F.Stem T s := by
  unfold Stem
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun t ↦
    imp_congr_right fun h ↦ ?_
  rw [he t (ht h)]

/-- An arbitrary tree on finite sequences in the larger model is old. -/
theorem tree_iff (k : FixedCounts V W) : IsLaverTree W T ↔ IsLaverTree V T := by
  have hf := finSeqs_mem_of_mem (omega_mem (M := V))
  exact ⟨fun h ↦ ⟨k.old _ hf _ h.1 h.2.1
    (isCountableIn_of_subset h.1 (k.sub hf) h.2.1 isCountableIn_finSeqs_omega), h.2⟩,
    fun h ↦ ⟨k.sub h.1, h.2⟩⟩

/-- Computing the fan order in the larger model gives the literal lift. -/
theorem poset_eq (k : FixedCounts V W) (he : ∀ t ∈ finSeqs ZFSet.omega, J.fan t = F.fan t) :
    J.poset = F.poset.lift k.sub := by
  have ht : J.trees = F.trees := by
    ext T
    rw [mem_trees, mem_trees, tree_iff k]
    exact and_congr_right fun h ↦ exists_congr fun _ ↦ stem_iff he h.2.1
  exact ForcingPoset.ofInclusion_eq_lift k.sub ht

end CaptureFan.System

end TopologyByExample.Forcing
