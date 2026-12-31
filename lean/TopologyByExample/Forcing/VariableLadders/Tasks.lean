/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Advance

/-!
# Countably many tasks for a run

The first two components of a task are always a test from the model
and a lower bound on the position. The last component specifies
additional work for the particular stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B K θ T n y Y z b p : ZFSet.{u}}
variable (h : Run M D B)

/-- The tasks with third component in Y. -/
def tasks (K Y : ZFSet.{u}) :=
  ZFSet.prod (ZFSet.prod (h.tests ∩ K) ZFSet.omega) Y

theorem task (ht : T ∈ h.tests) (hk : T ∈ K) (hn : n ∈ ZFSet.omega) (hy : y ∈ Y) :
    mark T n y ∈ h.tasks K Y :=
  ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨ht, hk⟩, hn⟩, hy⟩

theorem task_cases (hz : z ∈ h.tasks K Y) :
    ∃ T ∈ h.tests, T ∈ K ∧ ∃ n ∈ ZFSet.omega, ∃ y ∈ Y, z = mark T n y := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨T, ht, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ⟨_, (ZFSet.mem_inter.mp ht).1, (ZFSet.mem_inter.mp ht).2, _, hn, _, hy, rfl⟩

theorem tasks_mem (hK : Model M.carrier θ K) (hy : Y ∈ M.carrier) :
    h.tasks K Y ∈ M.carrier :=
  prod_mem (prod_mem (inter_mem h.tests_mem hK.elem.1) omega_mem) hy

theorem tasks_count (hK : Model M.carrier θ K) (hy : Y ∈ M.carrier)
    (hc : IsCountableIn M.carrier Y) : IsCountableIn M.carrier (h.tasks K Y) := by
  have ht := inter_mem h.tests_mem hK.elem.1
  have hs := isCountableIn_of_subset ht hK.elem.1 (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2)
    hK.elem.2.1
  exact isCountableIn_prod (prod_mem ht omega_mem) hy
    (isCountableIn_prod ht omega_mem hs isCountableIn_omega) hc

theorem empty_test : ∅ ∈ h.tests :=
  (mem_powersetIn (prod_mem requestsIn_mem h.order.P_mem)).mpr
    ⟨empty_mem _, fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim⟩

/-- The internal table of all good conditions at all levels for a fixed model. -/
def goodSet (K : ZFSet.{u}) :=
  ZFSet.pairSep (fun b p ↦ p ⊆ entries M.carrier b ∧ h.Good K b p)
    (stages M.carrier) h.order.P

theorem goodSet_mem (hK : Model M.carrier θ K) : h.goodSet K ∈ M.carrier := by
  apply pairSep_mem _ stages_mem h.order.P_mem
  have he := trans aleph1In_mem hK.height_mem
  have hs := beginnings_mem he
  have hp := h.order.P_mem
  have ht := h.tests_mem
  have hk := hK.elem.1
  have hl := h.valid.ladder_mem
  have hf := h.valid.cuts
  unfold Good ImageOf Refuses Grants Edges.tip Edges.cut entries
  zfdef [Edges.def_fn]

theorem mem_goodSet : ZFSet.pair b p ∈ h.goodSet K ↔
    b ∈ stages M.carrier ∧ D.Legal M.carrier B b p ∧ h.Good K b p := by
  rw [goodSet, pair_mem_pairSep]
  exact and_congr_right fun hb ↦ by rw [h.at_stage hb, and_assoc]

end Run

end TopologyByExample.Forcing.VariableLadders
