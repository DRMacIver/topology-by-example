/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Progress

/-!
# The state space and transition relation at a limit

The table of good conditions handles the only assertion involving
all tests. Each transition itself involves just one test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}}
variable {B a b c q r p u K H θ η β T n z : ZFSet.{u}}
variable (h : Run M D B)

/-- Triples encoding permitted states. -/
def states (K H b : ZFSet.{u}) := ZFSet.pairSep
  (fun y r ↦ r ∈ K ∧ r ⊆ entries M.carrier b ∧
    ∃ a ∈ b, ∃ q ∈ H, y = ZFSet.pair a q ∧ a ∈ K ∧ part M.carrier r a ⊆ q)
  (h.goodSet K) h.order.P

theorem states_mem (hK : Model M.carrier θ K) (hH : Model M.carrier η H)
    (hb : b ∈ M.carrier) : h.states K H b ∈ M.carrier := by
  have hk := hK.elem.1
  have hh := hH.elem.1
  exact pairSep_mem (by unfold entries part; zfdef) (h.goodSet_mem hK) h.order.P_mem

theorem state_cases (hb : b ∈ stages M.carrier) (hz : z ∈ h.states K H b) :
    ∃ a q r, z = mark a q r ∧ h.State K H b a q r := by
  obtain ⟨_, hy, r, hr, rfl, hrK, hrb, a, ha, q, hq, rfl, hak, hs⟩ := ZFSet.mem_pairSep.mp hz
  obtain ⟨-, hq', hg⟩ := h.mem_goodSet.mp hy
  exact ⟨_, _, _, rfl, ha, hak, hq, hq', hg, hrK, (h.at_stage hb).mpr ⟨hr, hrb⟩, hs⟩

theorem State.mem {h : Run M D B} (hs : h.State K H b a q r) (hb : b ∈ stages M.carrier) :
    mark a q r ∈ h.states K H b :=
  pair_mem_pairSep.mpr ⟨h.mem_goodSet.mpr ⟨earlier_stage hb hs.earlier, hs.legal, hs.good⟩,
    ((h.at_stage hb).mp hs.full).1, hs.inner, hs.full.sub, a, hs.earlier, q, hs.outer,
    rfl, hs.index, hs.sub⟩

/-- A transition, with both triples and the task unpacked. -/
def Moves (K H b d y z : ZFSet.{u}) : Prop :=
  ∃ T ∈ h.tests, ∃ n ∈ ZFSet.omega, ∃ x ∈ b, ∃ β ∈ Model.height M.carrier H,
    d = mark T n (ZFSet.pair x β) ∧
    ∃ a ∈ b, ∃ q ∈ H, ∃ r ∈ K, ∃ c ∈ b, ∃ p ∈ H, ∃ u ∈ K,
      y = mark a q r ∧ z = mark c p u ∧ h.Progress K b T n x β a q r c p u

theorem moves_def (hK : Model M.carrier θ K) (hH : Model M.carrier η H)
    (hb : b ∈ M.carrier) : Definable3 M.carrier (h.Moves K H b) := by
  have he := trans aleph1In_mem hK.height_mem
  have hd := trans aleph1In_mem hH.height_mem
  have hs := beginnings_mem he
  have hp := h.order.P_mem
  have ht := h.tests_mem
  have hk := hK.elem.1
  have hh := hH.elem.1
  have hl := h.valid.ladder_mem
  have hf := h.valid.cuts
  unfold Moves Progress strips Filled Settled ImageOf Refuses Grants Edges.tip Edges.cut entries
  zfdef [Edges.def_fn]

end Run

end TopologyByExample.Forcing.VariableLadders
