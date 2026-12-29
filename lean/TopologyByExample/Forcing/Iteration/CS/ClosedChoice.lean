/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CS.ClosedEntry
import TopologyByExample.Forcing.FormulaMeta.Apply
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Choosing lower bounds simultaneously

The iteration graph gives the relevant prefix forcing at each coordinate.
This makes the predicate on admissible names for lower bounds definable
in the ground model without any assumptions on the choice of top names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration.Closed

open TransitiveModel NoNewReals

variable {M : CTM.{u}} {κ C ξ τ : ZFSet.{u}} (S : CSIterSpec M κ)

/-- A name lowering the active entries of a family of conditions at a coordinate. -/
def Low (C ξ τ : ZFSet.{u}) : Prop :=
  ∃ P ∈ M.carrier, ∃ L ∈ M.carrier, ∃ B ∈ M.carrier, ∃ U ∈ M.carrier, ∃ V ∈ M.carrier,
    ZFSet.pair ξ (ZFSet.pair P L) ∈ csIterGraph M S ∧
    B = S.stageB ξ P L ∧ U = S.stageQP ξ P L ∧ V = S.stageQle ξ P L ∧ τ ∈ B ∧
    UniformForcesMem M.carrier P L ∅ τ U ∧ ∀ p ∈ C, ξ ∈ dom p →
      ∃ z ∈ M.carrier, z = opairName ∅ τ (apply p ξ) ∧
        UniformForcesMem M.carrier P L (restrict p ξ) z V

theorem definable_low (hC : C ∈ M.carrier) : Definable2 M.carrier (Low S C) := by
  have hg := csIterGraph_mem S
  have ho := definable3_opairName (empty_mem M.carrier)
  have hB : DefinablePred M.carrier fun ρ ↦ ρ 2 = S.stageB (ρ 5) (ρ 4) (ρ 3) :=
    S.stageB_def.reindex (fun | 0 => 5 | 1 => 4 | 2 => 3 | _ => 2)
  have hU : DefinablePred M.carrier fun ρ ↦ ρ 1 = S.stageQP (ρ 5) (ρ 4) (ρ 3) :=
    S.stageQP_def.reindex (fun | 0 => 5 | 1 => 4 | 2 => 3 | _ => 1)
  have hV : DefinablePred M.carrier fun ρ ↦ ρ 0 = S.stageQle (ρ 5) (ρ 4) (ρ 3) :=
    S.stageQle_def.reindex (fun | 0 => 5 | 1 => 4 | 2 => 3 | _ => 0)
  unfold Low
  zfdef [ho, hB, hU, hV]
  all_goals zfapp (definable5_uniformForcesMem (M := M.carrier))
  all_goals zfdef

/-- Interpret the selection predicate at a coordinate of the iteration. -/
theorem low_iff (hC : C ∈ M.carrier) (hξ : ξ ∈ κ) :
    let R := before S hξ
    let Q := csIterStageQ M S hξ
    Low S C ξ τ ↔ τ ∈ Q.B ∧ ForcesMem R ∅ τ Q.qP ∧ ∀ p ∈ C, ξ ∈ dom p →
      ForcesMem R (restrict p ξ) (opairName ∅ τ (apply p ξ)) Q.qLe := by
  let R := before S hξ
  let Q := csIterStageQ M S hξ
  have hx := trans S.κ_mem hξ
  have hm (ht : τ ∈ Q.B) :=
    uniformForcesMem_iff_forcesMem R R.one_mem (trans Q.B_mem ht) Q.Q_P_mem
  have hz (ht : τ ∈ Q.B) {p} (hp : p ∈ C) :=
    opairName_mem R.one_mem (trans Q.B_mem ht) (apply_mem (trans hC hp) hx)
  have hu (ht : τ ∈ Q.B) {p} (hp : p ∈ C) :=
    uniformForcesMem_iff_forcesMem R (restrict_mem (trans hC hp) hx) (hz ht hp) Q.Q_le_mem
  dsimp only
  constructor
  · rintro ⟨P, -, L, -, B, -, U, -, V, -, hpair, rfl, rfl, rfl, ht, he, hall⟩
    obtain ⟨-, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp hpair
    rw [← csIterStageQ_B S hξ] at ht
    rw [← csIterStageQ_QP S hξ] at he
    rw [← csIterStageQ_Qle S hξ] at hall
    refine ⟨ht, (hm ht).mp he, fun p hp hd ↦ ?_⟩
    obtain ⟨_, -, rfl, hu'⟩ := hall p hp hd
    exact (hu ht hp).mp hu'
  · rintro ⟨ht, he, hall⟩
    exact ⟨R.P, R.P_mem, R.le, R.le_mem, Q.B, Q.B_mem, Q.qP, Q.Q_P_mem, Q.qLe, Q.Q_le_mem,
      (pair_mem_wfRecGraph_csIter S).mpr ⟨ZFSet.mem_insert_of_mem _ hξ, rfl, rfl⟩,
      csIterStageQ_B S hξ, csIterStageQ_QP S hξ, csIterStageQ_Qle S hξ, ht,
      (hm ht).mpr he, fun p hp hd ↦ ⟨_, hz ht hp, rfl, (hu ht hp).mpr (hall p hp hd)⟩⟩

end TopologyByExample.Forcing.ProperIteration.Closed
