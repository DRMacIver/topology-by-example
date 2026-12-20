/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitTransition

/-!
# Definability with a variable prefix stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {N F n q' F' w : ZFSet.{u}}

/-- An N-generic condition at a variable stage k. -/
def AtStage (S : CSIterSpec M κ) (N k q : ZFSet.{u}) :=
  ∃ hk : k ∈ insert κ κ, IsNGenericIn M.carrier (P S hk) N q

theorem def_at_stage (S : CSIterSpec M κ) (hN : N ∈ M.carrier) :
    Definable2 M.carrier (AtStage S N) := by
  have ht := M.model.trans
  have he := TransitiveModel.nonempty (M := M.carrier)
  have hgraph := csIterGraph_mem S
  have hgen := ((pureDelta0_isNGeneric.toDefinablePred (M := M.carrier)).reindex
    (fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 5)).spec hN
  have hd := DefinablePred.bex_const ht (ran_mem hgraph)
    ((Delta0Pred.pair_mem_const ht he hgraph 1 0).toDefinable.and
      (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.isPair ht he 1 0 2).toDefinable.and hgen))))
  refine hd.of_iff fun ρ _ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨z, _, hz, A, _, L, _, rfl, h⟩
    obtain ⟨hk, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp hz
    refine ⟨hk, h.1, fun D hd hs hden v hv ↦ ?_⟩
    obtain ⟨a, ha, ha', hh⟩ := h.2 D hd ⟨hs, hden⟩ v hv.mem_left hv
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, ha'⟩, hh⟩
  rintro ⟨hk, h⟩
  let T := P S hk
  have hp : ZFSet.pair (ρ 0) (ZFSet.pair T.P T.le) ∈ csIterGraph M S :=
    (pair_mem_wfRecGraph_csIter S).mpr ⟨hk, rfl, rfl⟩
  refine ⟨_, mem_ran.mpr ⟨_, hp⟩, hp, _, T.P_mem, _, T.le_mem, rfl, h.1, ?_⟩
  rintro D hd ⟨hs, hden⟩ v _ hv
  obtain ⟨a, ha, hh⟩ := h.2 D hd hs hden v hv
  exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hh⟩

/-- A transition along an internal sequence w of cofinal stages. -/
def Advance (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (D B N p w n q F q' F' : ZFSet.{u}) :=
  ∃ m ∈ ZFSet.omega, m = insert n n ∧ ∃ k ∈ β, ZFSet.pair n k ∈ w ∧
    ∃ l ∈ β, ZFSet.pair m l ∈ w ∧
      q = restrict q' k ∧ AtStage S N l q' ∧ Valid (P S hβ) D B N p l m q' F' ∧
        Progress (P S hβ) k l q F q' F'

theorem def_advance (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ)
    (hd : D ∈ M.carrier) (hb : B ∈ M.carrier) (hn : N ∈ M.carrier)
    (hp : p ∈ M.carrier) (hw : w ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ ↦ Advance S hβ D B N p w (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have ht := M.model.trans
  have he := TransitiveModel.nonempty (M := M.carrier)
  have h := csIter_mem_M S hβ
  have hgen := (def_at_stage S hn).reindex (fun | 0 => 0 | _ => 6)
  have hv := (def_valid (P S hβ) hd hb hn hp).reindex
    (fun | 0 => 0 | 1 => 2 | 2 => 6 | _ => 7)
  have hpr := (def_progress (P S hβ)).reindex
    (fun | 0 => 1 | 1 => 0 | 2 => 4 | 3 => 5 | 4 => 6 | _ => 7)
  have hr := (Delta0Pred.isRestrict ht he 6 1 4).toDefinable.and (hgen.and (hv.and hpr))
  exact DefinablePred.bex_const ht TransitiveModel.omega_mem
    ((Delta0Pred.isSucc ht he 1 0).toDefinable.and
      (DefinablePred.bex_const ht h ((Delta0Pred.pair_mem_const ht he hw 2 0).toDefinable.and
        (DefinablePred.bex_const ht h
          ((Delta0Pred.pair_mem_const ht he hw 2 0).toDefinable.and hr)))))

end TopologyByExample.Forcing.PPointLimit
