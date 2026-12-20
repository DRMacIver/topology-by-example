/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.TailValues
public import TopologyByExample.Forcing.TreeIteration.Laver
public import TopologyByExample.Forcing.TreeIteration.Extract

/-!
# Localizing a name relative to an earlier stage of the iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TailLocalization

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable (N : CTM.{u}) {δ : ZFSet.{u}}
  (hδ : δ ∈ insert (aleph2In N.carrier) (aleph2In N.carrier))
  (σ τ : ZFSet.{u})

/-- No extension can give a natural number as the value of the earlier name. -/
def Silent (n s : ZFSet.{u}) : Prop :=
  let Q := csIterPoset N (laverIterSpec N) hδ
  ¬ ∃ r ∈ Q.P, Q.Le r s ∧ ∃ m ∈ ZFSet.omega, Value Q σ n m r

/-- The earlier condition decides a bound, and the later condition restricts
the possible values within that bound to a small set in the ground model. -/
def ListAt (n b s u A : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega, Value (csIterPoset N (laverIterSpec N) hδ) σ n m s ∧
    A ⊆ insert m m ∧ HasInjectionIn N.carrier A b ∧ Small (laverIterPoset N) τ n m A u

/-- A successful condition for a single coordinate and prescribed width. -/
def Success (n b u : ZFSet.{u}) : Prop :=
  Silent N hδ σ n (restrict u δ) ∨ ∃ A ∈ N.carrier,
    ListAt N hδ σ τ n b (restrict u δ) u A

variable {σ τ}

theorem silent_def (hs : σ ∈ N.carrier) : Definable2 N.carrier (Silent N hδ σ) := by
  let Q := csIterPoset N (laverIterSpec N) hδ
  have h := N.model.trans
  have hw : ZFSet.omega.{u} ∈ N.carrier := TransitiveModel.omega_mem
  exact (DefinablePred.bex_const h Q.P_mem ((Q.delta0_le 0 2).toDefinable.and
    (DefinablePred.bex_const h hw
      ((value_def Q hs).reindex fun | 0 => 2 | 1 => 0 | _ => 1)))).not

theorem listAt_def (hs : σ ∈ N.carrier) (ht : τ ∈ N.carrier) : DefinablePred N.carrier
    (fun ρ ↦ ListAt N hδ σ τ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have h := N.model.trans
  have he := TransitiveModel.nonempty (M := N.carrier)
  have hw : ZFSet.omega.{u} ∈ N.carrier := TransitiveModel.omega_mem
  have hsub : DefinablePred N.carrier (fun ρ ↦ ρ 5 ⊆ insert (ρ 0) (ρ 0)) := by
    refine (DefinablePred.ball h 5 ((Delta0Pred.eq he 0 1).toDefinable.or
      (Delta0Pred.mem he 0 1).toDefinable)).of_iff fun ρ _ ↦ ?_
    exact ⟨fun hh _ ha ↦ ZFSet.mem_insert_iff.mpr (hh _ ha),
      fun hh _ ha ↦ ZFSet.mem_insert_iff.mp (hh ha)⟩
  exact DefinablePred.bex_const h hw
    (((value_def (csIterPoset N (laverIterSpec N) hδ) hs).reindex
      fun | 0 => 1 | 1 => 0 | _ => 3).and (hsub.and
        ((DefinablePred.ex (Delta0Pred.isInjection h he 6 3 0).toDefinable).and
          ((small_def (laverIterPoset N) ht).reindex
            fun | 0 => 1 | 1 => 0 | 2 => 5 | _ => 4))))

theorem success_def (hs : σ ∈ N.carrier) (ht : τ ∈ N.carrier) :
    Definable3 N.carrier (Success N hδ σ τ) := by
  have hδM := csIter_mem_M (laverIterSpec N) hδ
  have h := (DefinablePred.ex
    ((Delta0Pred.isRestrict N.model.trans TransitiveModel.nonempty 4 1 0).toDefinable.and
      (((silent_def N hδ hs).reindex fun | 0 => 2 | _ => 0).or
        (DefinablePred.ex ((listAt_def N hδ hs ht).reindex
          fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 5 | _ => 0))))).spec hδM
  refine h.of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine ⟨?_, fun h ↦ ⟨_, restrict_mem (hρ 2) hδM, rfl, h⟩⟩
  rintro ⟨_, _, rfl, h⟩
  exact h

variable {N hδ} {n b u v : ZFSet.{u}}

theorem Success.mono (h : Success N hδ σ τ n b u) (hle : (laverIterPoset N).Le v u) :
    Success N hδ σ τ n b v := by
  have hr := csIter_le_restrict (laverIterSpec N) hδ (ZFSet.mem_insert _ _) hle
  rcases h with h | ⟨A, ha, m, hm, hv, hs, hi, hl⟩
  · left
    rintro ⟨s, hs, hsq, hsm⟩
    exact h ⟨s, hs, hsq.trans hr, hsm⟩
  exact Or.inr ⟨A, ha, m, hm, hv.mono hr, hs, hi, hl.mono hle⟩

end TopologyByExample.Forcing.TailLocalization
