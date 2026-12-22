/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Danger

/-!
# Definability of the approximation requirement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace Site

variable (a : Site.{u}) {x : ZFSet.{u}} (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)

include hxm hxn

theorem danger_def : DefinablePred a.M.carrier (fun ρ ↦
    a.Danger x (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have ht := a.M.model.trans
  have hn := nonempty (M := a.M.carrier)
  have hw : ZFSet.omega.{u} ∈ a.M.carrier := omega_mem
  have hd : DefinablePred a.M.carrier (fun ρ ↦
      ForcesFault a.P (ρ 4) (ρ 5) (ρ 6) (ρ 2) (ρ 1) (ρ 0) (restrict (ρ 7) a.α)) := by
    have hr := (Delta0Pred.isRestrict ht hn 9 0 1).spec a.hm
    have hf := (forcesFault_def a.M a.P).reindex
      (fun | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 0)
    refine (DefinablePred.ex (hr.toDefinable.and hf)).of_iff fun ρ hρ ↦ ?_
    exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, restrict_mem (hρ 7) a.hm, rfl, h⟩⟩
  have hp := (possible_def a.M a.R hxm hxn).reindex (fun | 0 => 1 | 1 => 0 | _ => 8)
  have hh := a.hits_def.reindex (fun | 0 => 3 | 1 => 2 | _ => 7)
  exact DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hw
    (DefinablePred.bex_const ht (powersetIn_mem hw)
      ((Delta0Pred.subset ht hn 0 1).toDefinable.and (hh.and (hp.and hd)))))

theorem safe_def {s U V l : ZFSet.{u}} (hs : s ∈ a.M.carrier)
    (hu : U ∈ a.M.carrier) (hv : V ∈ a.M.carrier) (hl : l ∈ a.M.carrier) :
    Definable2 a.M.carrier (a.Safe x s U V l) := by
  have hd := ((((a.danger_def hxm hxn).spec hs).spec hu).spec hv).spec hl
  exact DefinablePred.ball_const a.M.model.trans a.Q.P_mem
    ((a.Q.delta0_le 0 1).toDefinable.imp ((hd.reindex fun | 0 => 0 | _ => 2).not))

theorem quiet_def : DefinablePred a.M.carrier (fun ρ ↦
    a.Quiet x (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have ht := a.M.model.trans
  have hn := nonempty (M := a.M.carrier)
  have hr := (Delta0Pred.isRestrict ht hn 2 0 1).spec a.dm
  have hd : DefinablePred a.M.carrier (fun ρ ↦
      a.Danger x (ρ 2) (ρ 3) (ρ 4) (ρ 5) (restrict (ρ 0) a.δ) (ρ 0)) := by
    have hf := (a.danger_def hxm hxn).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 0 | _ => 1)
    refine (DefinablePred.ex (hr.toDefinable.and hf)).of_iff fun ρ hρ ↦ ?_
    exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, restrict_mem (hρ 0) a.dm, rfl, h⟩⟩
  exact DefinablePred.ball_const ht a.R.P_mem ((a.R.delta0_le 0 5).toDefinable.imp
    (DefinablePred.bex_const ht a.R.P_mem ((a.R.delta0_le 0 1).toDefinable.and hd.not)))

theorem success_def : Definable2 a.M.carrier (a.Success x) := by
  have ht := a.M.model.trans
  have hq := (a.quiet_def hxm hxn).reindex
    (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | _ => 4)
  exact DefinablePred.bex_const ht a.pool_mem (DefinablePred.bex_const ht a.pool_mem
    (DefinablePred.bex_const ht omega_mem
      ((DefinablePred.eq_const (empty_mem a.M.carrier) 0).not.and hq)))

end Site

end MillerApprox

end TopologyByExample.Forcing
