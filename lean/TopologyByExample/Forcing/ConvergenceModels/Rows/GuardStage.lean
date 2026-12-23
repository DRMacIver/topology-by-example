/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.Iteration
public import TopologyByExample.Forcing.PPoint.LimitGeneric
public import TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Uniform hitting requirements along an iteration

The same table from a prefix reads a fixed name at every later stage.
The density requirement on that table is definable with a variable stage.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit TransitiveModel
open LaverHitting (Joint)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J N E X q : ZFSet.{u}}

private theorem raw_guard :
    ∃ R, PureDelta0 R ∧ ∀ (Q : ForcingPoset V) (J N E X q : ZFSet.{u}),
      R (envOfList [Q.P, Q.le, N, X, q, ZFSet.omega, E, J]) ↔ Guard J Q N E X q := by
  have hu := PureDelta0.ball.{u} 1 (PureDelta0.ball 9
    (PureDelta0.bex 8 (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 3 6).and
      ((PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and (pureDelta0_triple 0 3 2 12))).and
        (PureDelta0.pair_mem 0 1 4))))))
  have hj := PureDelta0.bex.{u} 3 (PureDelta0.bex 4 (PureDelta0.bex 10
    ((PureDelta0.pair_mem 3 2 7).and ((PureDelta0.pair_mem 3 1 7).and
      ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.pair_mem 1 0 9))))))
  exact ⟨_, PureDelta0.ball 2 (hu.imp (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 6 3).imp
    (PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and hj))))), fun _ _ _ _ _ _ ↦ Iff.rfl⟩

theorem definable_guard (Q : ForcingPoset V) (hj : J ∈ V) (hn : N ∈ V) (he : E ∈ V) (hx : X ∈ V) :
    Definable1 V (Guard J Q N E X) := by
  obtain ⟨R, hr, hiff⟩ := raw_guard (V := V)
  let f : ℕ → ℕ := fun
    | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | 5 => 5 | 6 => 6 | 7 => 7 | _ => 8
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  refine ((hr.reindex f).toDefinable1 [Q.P, Q.le, N, X, ZFSet.omega, E, J] ?_).of_iff fun ρ _ ↦ ?_
  · simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    all_goals first | assumption | exact Q.P_mem | exact Q.le_mem
  rw [← hiff]
  apply iff_of_eq
  apply congrArg R
  funext j
  rcases j with _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- Guard at a variable stage. -/
def GuardAt (J : ZFSet.{u}) (S : CSIterSpec M κ) (N E X k q : ZFSet.{u}) : Prop :=
  ∃ hk : k ∈ insert κ κ, Guard J (P S hk) N E X q

theorem def_guard_at (S : CSIterSpec M κ) (hj : J ∈ M.carrier) (hn : N ∈ M.carrier)
    (hE : E ∈ M.carrier)
    (hx : X ∈ M.carrier) : Definable2 M.carrier (GuardAt J S N E X) := by
  have ht := M.model.trans
  have hne := nonempty (M := M.carrier)
  have hgraph := csIterGraph_mem S
  obtain ⟨R, hr, he⟩ := raw_guard (V := M.carrier)
  let f : ℕ → ℕ := fun
    | 0 => 7 | 1 => 6 | 2 => 5 | 3 => 4 | 4 => 10 | 5 => 3 | 6 => 2 | 7 => 1 | _ => 0
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hh := ((((((hr.toDefinablePred (M := M.carrier)).reindex f).spec (empty_mem M.carrier)
    |>.spec hj).spec hE).spec hw).spec hx).spec hn
  have hd := DefinablePred.bex_const ht (ran_mem hgraph)
    ((Delta0Pred.pair_mem_const ht hne hgraph 1 0).toDefinable.and
      (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.isPair ht hne 1 0 2).toDefinable.and hh))))
  refine hd.of_iff fun ρ _ ↦ ?_
  have hf (A L z) :
      envCons ∅ (envCons J (envCons E (envCons ZFSet.omega (envCons X (envCons N
        (envCons L (envCons A (envCons z ρ)))))))) ∘ f =
        envOfList [A, L, N, X, ρ 1, ZFSet.omega, E, J] := by
    funext j
    rcases j with _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
  simp only [envCons_zero, envCons_succ, hf]
  constructor
  · rintro ⟨z, _, hz, A, _, L, _, rfl, hh⟩
    obtain ⟨hk, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp hz
    exact ⟨hk, (he _ _ _ _ _ _).mp hh⟩
  rintro ⟨hk, h⟩
  let Q := P S hk
  have hp : ZFSet.pair (ρ 0) (ZFSet.pair Q.P Q.le) ∈ csIterGraph M S :=
    (pair_mem_wfRecGraph_csIter S).mpr ⟨hk, rfl, rfl⟩
  exact ⟨_, mem_ran.mpr ⟨_, hp⟩, hp, _, Q.P_mem, _, Q.le_mem, rfl, (he _ _ _ _ _ _).mpr h⟩

end TopologyByExample.Forcing.IndexedRows
