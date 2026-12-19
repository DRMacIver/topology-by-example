/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Test
public import TopologyByExample.Forcing.Examples.LaverModel
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# Names of the carrier and order of a Miller iterand

Use the same pool of nice names for subsets of the full tree as in
the Laver iteration. The test for a name to denote a condition is the
order test on two copies of that name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {P le : ZFSet.{u}}

/-- A name for the Miller trees in the next extension. -/
def millerStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ MillerForcesLe M P le p τ τ) (laverNiceB M P le) P

/-- A name for inclusion restricted to the Miller trees in the next extension. -/
def millerStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  let B := laverNiceB M P le
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ B, ∃ τ ∈ B,
    z = opairName ∅ σ τ ∧ MillerForcesLe M P le p σ τ) (opairNameAmbient M B) P

theorem millerStageQP_mem (hP : P ∈ M) (hl : le ∈ M) : millerStageQP M P le ∈ M := by
  refine pairSep_mem ?_ (laverNiceB_mem hP hl) hP
  exact ((DefinablePred.millerForcesLe 0 1 3 2 2).spec hP).spec hl

theorem millerStageQle_mem (hP : P ∈ M) (hl : le ∈ M) : millerStageQle M P le ∈ M := by
  have hb := laverNiceB_mem hP hl
  refine pairSep_mem ?_ (opairNameAmbient_mem hb) hP
  exact DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((DefinablePred.millerForcesLe 0 1 5 3 2).spec hP).spec hl)))

theorem mem_millerStageQle (hP : P ∈ M) (hl : le ∈ M) {z : ZFSet.{u}} :
    z ∈ millerStageQle M P le ↔ ∃ σ ∈ laverNiceB M P le, ∃ τ ∈ laverNiceB M P le,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ MillerForcesLe M P le p σ τ := by
  rw [millerStageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, opairName_mem_ambient (laverNiceB_mem hP hl) hσ hτ, p, hp, rfl, σ, hσ, τ, hτ,
      rfl, h⟩

/-- A uniformly definable membership predicate defines its set-valued function. -/
theorem DefinablePred.eq_value_of_mem {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ {a b}, a ∈ M → b ∈ M → F a b ∈ M)
    (hd : DefinablePred M (fun ρ ↦ ρ 0 ∈ F (ρ 1) (ρ 2))) :
    DefinablePred M (fun ρ ↦ ρ 2 = F (ρ 0) (ρ 1)) := by
  refine (all ((mem nonempty 0 3).iff hd)).of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ M, x ∈ ρ 2 ↔ x ∈ F (ρ 0) (ρ 1)) ↔ _
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 2) hx)).mp hx,
      fun hx ↦ (h x (trans (hm (hρ 0) (hρ 1)) hx)).mpr hx⟩
  · intro he x _
    rw [he]

theorem definable_millerStageQP (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ ↦ ρ 2 = millerStageQP M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem millerStageQP_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (DefinablePred.millerForcesLe 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, millerStageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩
theorem DefinablePred.pairOpairName (z σ τ p : ℕ) :
    DefinablePred M (fun ρ ↦ ρ z = ZFSet.pair (opairName ∅ (ρ σ) (ρ τ)) (ρ p)) := by
  have he := empty_mem M
  have hop := (definable3_opairName he).reindex (fun | 0 => σ + 1 | 1 => τ + 1 | _ => 0)
  refine (DefinablePred.ex (hop.and
    (PureDelta0.isPair 0 (p + 1) (z + 1)).toDefinablePred)).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, opairName_mem he (hρ σ) (hρ τ), rfl, h⟩⟩

theorem definable_millerStageQle (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ ↦ ρ 2 = millerStageQle M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem millerStageQle_mem
  have hb := (definable_laverNiceB M).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (DefinablePred.millerForcesLe 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_millerStageQle (hρ 1) (hρ 2)]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverNiceB_mem (hρ 1) (hρ 2), rfl, h⟩⟩


end TopologyByExample.Forcing
