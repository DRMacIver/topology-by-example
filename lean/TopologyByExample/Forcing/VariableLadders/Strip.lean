/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Tasks
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Meeting every task on the new strip

The states are conditions of the countable model whose earlier
parts already lie in the fixed condition. A single run supplies a
countable directed family meeting all tasks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a b q r p K θ w : ZFSet.{u}}
variable (h : Run M D B)

/-- A run on a single strip. -/
structure Strip (K a b q r U : ZFSet.{u}) (f : ℕ → ZFSet.{u}) : Prop where
  /-- The range is internal. -/
  mem : U ∈ M.carrier
  /-- U is precisely the range. -/
  ran : ∀ p, p ∈ U ↔ ∃ n, p = f n
  /-- Every state belongs to the model. -/
  inside : ∀ n, f n ∈ K
  /-- Its assignments are legal. -/
  legal : ∀ n, D.Legal M.carrier B b (f n)
  /-- The earlier assignments are included in q. -/
  sub : ∀ n, part M.carrier (f n) a ⊆ q
  /-- The initial condition. -/
  first : f 0 = r
  /-- Successive conditions are stronger. -/
  steps : ∀ n, f n ⊆ f (n+1)
  /-- All added assignments are safe. -/
  safe : ∀ n, D.Safe B a (Model.height M.carrier K) q (f n) (f (n+1))
  /-- Every task is performed. -/
  meets : ∀ T ∈ h.tests, T ∈ K → ∀ n ∈ ZFSet.omega, ∀ β ∈ Model.height M.carrier K,
    ∃ p ∈ U, Filled p a β ∧ h.Settled K b q p T n

/-- The transition for a given task. -/
def Across (K a b q z p u : ZFSet.{u}) : Prop :=
  ∃ T ∈ h.tests, ∃ n ∈ ZFSet.omega, ∃ β ∈ Model.height M.carrier K,
    z = mark T n β ∧ h.Advances K a b q T n β p u

variable {h}

theorem across_def (h : Run M D B) (hK : Model M.carrier θ K)
    (ha : a ∈ K) (hb : b ∈ K) (hq : q ∈ M.carrier) :
    Definable3 M.carrier (h.Across K a b q) := by
  have he := trans aleph1In_mem hK.height_mem
  have hs := beginnings_mem he
  have ha' := hK.trans ha
  have hb' := hK.trans hb
  have hp := h.order.P_mem
  have ht := h.tests_mem
  have hk := hK.elem.1
  have hl := h.valid.ladder_mem
  have hf := h.valid.cuts
  have hB := h.book.mem
  unfold Across Advances Edges.Safe Same Yes No Filled Settled ImageOf Refuses Grants
    Edges.tip Edges.cut entries
  zfdef [Edges.def_fn]

theorem Prepared.strip (hc : h.Prepared θ K)
    (ha : a ∈ K) (hb : b ∈ stages M.carrier) (hbK : b ∈ K) (hab : b = insert a a)
    (hq : D.Legal M.carrier B a q) (hg : h.Good K a q) (hw : w ∈ ZFSet.omega)
    (hs : Says B a q (Model.height M.carrier K) w)
    (hr : D.Legal M.carrier B b r) (hrK : r ∈ K) (hrq : part M.carrier r a ⊆ q) :
    ∃ U f, h.Strip K a b q r U f := by
  have hK := hc.model
  let A := ZFSet.sep (fun p ↦ p ⊆ entries M.carrier b ∧ part M.carrier p a ⊆ q) (h.order.P ∩ K)
  have hA : A ∈ M.carrier := by
    have hq' := hq.mem
    have ha' := hK.trans ha
    have hb' := hK.trans hbK
    exact sep_mem_of_definable (by unfold entries part; zfdef) (inter_mem h.order.P_mem hK.elem.1)
  have hr' : r ∈ A := ZFSet.mem_sep.mpr
    ⟨ZFSet.mem_inter.mpr ⟨((h.at_stage hb).mp hr).1, hrK⟩, hr.sub, hrq⟩
  have he := trans aleph1In_mem hK.height_mem
  have h0 := height_positive hK ha
  have hz := h.task h.empty_test (ZFSet.mem_inter.mp h0).1 ZFSet.omega_zero h0
  obtain ⟨F, hF, _, f, v, hU, hA', h0', hstep, htask⟩ :=
    TreePoset.exists_run hA hr' (h.tasks_mem hK he)
      (h.tasks_count hK he (isCountableIn_of_mem_aleph1In hK.height_mem)) hz
      (h.across_def hK ha hbK hq.mem) fun z hz p hp ↦ by
        obtain ⟨T, ht, hk, n, hn, β, hβ, rfl⟩ := h.task_cases hz
        obtain ⟨hp', hpb, hpq⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨hpP, hpK⟩ := ZFSet.mem_inter.mp hp'
        obtain ⟨u, hu, huK, hub, huq, hx⟩ := hc.advance ha hb hbK hab hq.sub hg hw hs
          hpP hpK hpb hpq ht hk hn hβ
        exact ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hu, huK⟩, hub, huq⟩,
          T, ht, n, hn, β, hβ, rfl, hx⟩
  refine ⟨_, f, ran_mem hF, hU, fun n ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp (hA' n)).1).2,
    fun n ↦ (h.at_stage hb).mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_sep.mp (hA' n)).1).1,
      (ZFSet.mem_sep.mp (hA' n)).2.1⟩, fun n ↦ (ZFSet.mem_sep.mp (hA' n)).2.2, h0', ?_, ?_, ?_⟩
  · intro n
    obtain ⟨_, _, _, _, _, _, _, ht⟩ := hstep n
    exact ht.1
  · intro n
    obtain ⟨_, _, _, _, _, _, _, ht⟩ := hstep n
    exact ht.2.1
  intro T ht hk n hn β hβ
  obtain ⟨i, -, hi⟩ := htask _ (h.task ht hk hn hβ) 0
  obtain ⟨_, _, _, _, _, _, heq, hh⟩ := hstep i
  obtain ⟨rfl, rfl, rfl⟩ := tri_inj.mp (hi.symm.trans heq)
  exact ⟨_, (hU _).mpr ⟨i+1, rfl⟩, hh.2.2⟩

end Run

end TopologyByExample.Forcing.VariableLadders
