/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Read
public import TopologyByExample.Forcing.PPoint.LimitGeneric
public import TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Uniform hitting requirements along an iteration

The same table from a prefix reads a fixed name at every later stage.
The density requirement on that table is definable with a variable stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open PPointLimit TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N X q : ZFSet.{u}}

private theorem raw_guard :
    ∃ R, PureDelta0 R ∧ ∀ (Q : ForcingPoset V) (N X q : ZFSet.{u}),
      R (envOfList [Q.P, Q.le, N, X, q, ZFSet.omega]) ↔ Guard Q N X q := by
  have hu := PureDelta0.ball.{u} 1 (PureDelta0.ball 7
    (PureDelta0.bex 8 ((PureDelta0.mem 1 0).and
      (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 3 6).and (PureDelta0.pair_mem 0 1 4))))))
  have hj := PureDelta0.bex.{u} 3 (PureDelta0.bex 4 (PureDelta0.bex 10
    ((PureDelta0.pair_mem 3 2 7).and ((PureDelta0.pair_mem 3 1 7).and
      ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.pair_mem 1 0 9))))))
  exact ⟨_, PureDelta0.ball 2 (hu.imp (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 6 3).imp
    (PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and hj))))), fun _ _ _ _ ↦ Iff.rfl⟩

theorem definable_guard (Q : ForcingPoset V) (hn : N ∈ V) (hx : X ∈ V) :
    Definable1 V (Guard Q N X) := by
  obtain ⟨R, hr, he⟩ := raw_guard (V := V)
  let f : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | 5 => 5 | _ => 6
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  refine ((hr.reindex f).toDefinable1 [Q.P, Q.le, N, X, ZFSet.omega] ?_).of_iff fun ρ _ ↦ ?_
  · simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl)
    all_goals first | assumption | exact Q.P_mem | exact Q.le_mem
  rw [← he]
  apply iff_of_eq
  apply congrArg R
  funext j
  rcases j with _ | _ | _ | _ | _ | _ | _ <;> rfl

variable {M : CTM.{u}} {κ k l β θ τ D : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- Guard at a variable stage. -/
def GuardAt (S : CSIterSpec M κ) (N X k q : ZFSet.{u}) : Prop :=
  ∃ hk : k ∈ insert κ κ, Guard (P S hk) N X q

theorem def_guard_at (S : CSIterSpec M κ) (hn : N ∈ M.carrier) (hx : X ∈ M.carrier) :
    Definable2 M.carrier (GuardAt S N X) := by
  have ht := M.model.trans
  have hne := nonempty (M := M.carrier)
  have hgraph := csIterGraph_mem S
  obtain ⟨R, hr, he⟩ := raw_guard (V := M.carrier)
  let f : ℕ → ℕ := fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 8 | 5 => 1 | _ => 0
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hh := ((((hr.toDefinablePred (M := M.carrier)).reindex f).spec (empty_mem M.carrier)
    |>.spec hw).spec hx).spec hn
  have hd := DefinablePred.bex_const ht (ran_mem hgraph)
    ((Delta0Pred.pair_mem_const ht hne hgraph 1 0).toDefinable.and
      (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.isPair ht hne 1 0 2).toDefinable.and hh))))
  refine hd.of_iff fun ρ _ ↦ ?_
  have hf (A L z) :
      envCons ∅ (envCons ZFSet.omega (envCons X (envCons N
        (envCons L (envCons A (envCons z ρ)))))) ∘ f =
        envOfList [A, L, N, X, ρ 1, ZFSet.omega] := by
    funext j
    rcases j with _ | _ | _ | _ | _ | _ | _ <;> rfl
  simp only [envCons_zero, envCons_succ, hf]
  constructor
  · rintro ⟨z, _, hz, A, _, L, _, rfl, hh⟩
    obtain ⟨hk, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp hz
    exact ⟨hk, (he _ _ _ _).mp hh⟩
  rintro ⟨hk, h⟩
  let Q := P S hk
  have hp : ZFSet.pair (ρ 0) (ZFSet.pair Q.P Q.le) ∈ csIterGraph M S :=
    (pair_mem_wfRecGraph_csIter S).mpr ⟨hk, rfl, rfl⟩
  exact ⟨_, mem_ran.mpr ⟨_, hp⟩, hp, _, Q.P_mem, _, Q.le_mem, rfl, (he _ _ _ _).mpr h⟩

theorem reads_later (hkl : k ⊆ l) (ht : τ ∈ M.carrier) (hn : IsName (P S hk).P τ) :
    Reads (P S hl) (positive (P S hk) τ) τ := by
  intro G hg i hi
  let K := {p | p ∈ (P S hk).P ∧ p ∈ G}
  have hg' := csIter_generic_restrict S hk hl hkl hg
  have he : {p | p ∈ G ∧ p ∈ (P S hk).P} = K := by ext; exact and_comm
  rw [val_eq_of_inter_eq he hn, truth_positive hg' ht hn hi]
  exact exists_congr fun b ↦ ⟨fun h ↦ ⟨h.1.2, h.2⟩, fun h ↦
    ⟨⟨(pair_positive.mp h.2).1, h.1⟩, h.2⟩⟩

theorem name_later (hkl : k ⊆ l) {τ : ZFSet.{u}} (hn : IsName (P S hk).P τ) :
    IsName (P S hl).P τ := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, p, rfl, hp, hs⟩ := isName_iff.mp hn z hz
  exact ⟨σ, p, rfl, (lift_le hl hkl ((P S hk).le_refl _ hp)).mem_left, name_later hkl hs⟩
termination_by τ.rank
decreasing_by exact rank_lt_of_mem_dom (mem_dom.mpr ⟨_, hz⟩)

end TopologyByExample.Forcing.LaverHitting
