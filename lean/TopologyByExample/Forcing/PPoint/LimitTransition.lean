/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitState

/-!
# Definability of the label invariants

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {D B N p : ZFSet.{u}}

theorem def_agree (Q : ForcingPoset V) : Definable1 V (Agree Q) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  exact (Delta0Pred.ball_const ht Q.P_mem (Delta0Pred.ball_const ht Q.P_mem
    ((Delta0Pred.pair_mem ht he 1 0 2).imp
      (Delta0Pred.ball_const ht Q.P_mem (Delta0Pred.ball_const ht Q.P_mem
        ((Delta0Pred.pair_mem ht he 1 0 4).imp
          ((Q.delta0_compat 3 1).imp (Delta0Pred.eq he 2 0)))))))).toDefinable

theorem def_valid (Q : ForcingPoset V)
    (hd : D ∈ V) (hb : B ∈ V) (hn : N ∈ V) (hp : p ∈ V) :
    DefinablePred V (fun ρ ↦ Valid Q D B N p (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have h₁ := Delta0Pred.ball_const ht Q.P_mem ((Delta0Pred.isRestrict ht he 0 1 0).imp
    ((Q.delta0_le 0 3).imp (Delta0Pred.bex_const ht Q.P_mem
      ((Delta0Pred.isRestrict ht he 0 2 0).and ((Q.delta0_le 0 1).and
        (Delta0Pred.bex_const ht Q.P_mem (Delta0Pred.pair_mem ht he 1 0 6)))))))
  have h₂ := (def_agree Q).reindex (fun _ ↦ 3)
  have hle := (definable_le_res Q).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)
  have hc := ((definable_covers hd).reindex (fun | 0 => 1 | 1 => 0 | _ => 4)).spec hb
  have ha := ((definable_app Q hd).reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).spec hb
  have h₃ := DefinablePred.ball_const ht Q.P_mem (DefinablePred.ball_const ht Q.P_mem
    ((Delta0Pred.pair_mem ht he 1 0 5).toDefinable.imp (hle.and
      ((DefinablePred.mem_const hn 0).and
        (((Q.delta0_le 1 0).spec hp).toDefinable.and (hc.and ha))))))
  refine (h₁.toDefinable.and (h₂.and h₃)).of_iff fun _ _ ↦ ?_
  exact ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2⟩, fun h ↦ ⟨h.dense, h.agree, h.labels⟩⟩

theorem def_seal (Q : ForcingPoset V) :
    DefinablePred V (fun ρ ↦ Seal Q (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  exact (Delta0Pred.ball_const ht Q.P_mem ((Delta0Pred.isRestrict ht he 0 1 0).imp
    ((Q.delta0_le 0 2).imp ((Q.delta0_le 0 4).imp
      (Delta0Pred.pair_mem ht he 0 5 3))))).toDefinable

theorem def_progress (Q : ForcingPoset V) : DefinablePred V
    (fun ρ ↦ Progress Q (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hseal := (def_seal Q).reindex (fun | 0 => 6 | 1 => 9 | 2 => 10 | 3 => 3 | _ => 0)
  have hrel := (Q.delta0_le 3 2).toDefinable.and
    ((Delta0Pred.isRestrict ht he 2 5 2).toDefinable.and
      ((Delta0Pred.pair_mem ht he 2 1 8).toDefinable.and
        ((Q.delta0_le 0 1).toDefinable.and hseal)))
  have hex := DefinablePred.bex_const ht Q.P_mem (DefinablePred.bex_const ht Q.P_mem
    (DefinablePred.bex_const ht Q.P_mem hrel))
  exact DefinablePred.ball_const ht Q.P_mem ((Delta0Pred.isRestrict ht he 0 1 0).toDefinable.imp
    ((Q.delta0_le 0 3).toDefinable.imp (DefinablePred.bex_const ht Q.P_mem
      ((Delta0Pred.isRestrict ht he 0 2 0).toDefinable.and
        ((Q.delta0_le 0 1).toDefinable.and hex)))))

end TopologyByExample.Forcing.PPointLimit
