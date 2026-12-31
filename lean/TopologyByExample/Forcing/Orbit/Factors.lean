/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Request
public import TopologyByExample.Forcing.OrbitSelection.Uniform
import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# The product over all finite changes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel TreePoset CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X R D π N z j e C A α g h F H S k L : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

/-- At a single factor choose the first suitable reading of a ground name
at the orbit filter. -/
@[expose] def factor (V : Set ZFSet.{u}) [TransitiveModel V]
    (X A C F D z j k L H : ZFSet.{u}) : ZFSet.{u} :=
  OrbitSelection.select V L k (request V X A C F D z j k H)
    (hull X (finSubsetsIn V (aleph1In V)) A C H)

theorem term_factor : Term.{u} fun V _ ρ ↦
    factor V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) := by
  unfold factor
  uform_auto [OrbitSelection.term_select, term_request, term_hull]

/-- Factor number `d` uses the filter translated by `d`. -/
@[expose] def factors (V : Set ZFSet.{u}) [TransitiveModel V]
    (X A C F D z j k L H : ZFSet.{u}) : ZFSet.{u} :=
  family V fun d ↦ factor V X A C F D z j k L (translate X A d H)

private def Entry (V : Set ZFSet.{u}) [TransitiveModel V]
    (d y X A C F D z j k L H : ZFSet.{u}) : Prop :=
  y = factor V X A C F D z j k L (translate X A d H)

private theorem uniform_entry : Uniform.{u} fun V _ ρ ↦
    Entry V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) := by
  unfold Entry
  uform_auto [term_factor, term_translate]

theorem factors_mem (hx : X ∈ V) (ha : A ∈ V) (hc : C ∈ V) (hf : F ∈ V) (hd : D ∈ V)
    (hz : z ∈ V) (hj : j ∈ V) (hk : k ∈ V) (hl : L ∈ V) (hh : H ∈ V) :
    factors V X A C F D z j k L H ∈ V := by
  refine family_mem ?_
  change Definable2 V (fun d y ↦ Entry V d y X A C F D z j k L H)
  zfapp uniform_entry.{u}
  exacts [.var 0, .var 1, .const hx, .const ha, .const hc, .const hf, .const hd, .const hz,
    .const hj, .const hk, .const hl, .const hh]

theorem term_factors : Term.{u} fun V _ ρ ↦
    factors V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) := by
  refine Term.of_mem (fun _ _ _ h ↦ factors_mem (h 0) (h 1) (h 2) (h 3) (h 4) (h 5)
    (h 6) (h 7) (h 8) (h 9)) ?_
  simp only [factors, family, ZFSet.mem_pairSep]
  uform_auto [term_factor, term_translate]

theorem at_factors (hg : g ∈ Γ) :
    apply (factors V X A C F D z j k L H) g = factor V X A C F D z j k L (translate X A g H) := by
  refine at_family hg ?_ ?_
  · exact OrbitSelection.select_mem _ _ _ _ _
  exact (OrbitSelection.pre _ _ _ _ _).sub

theorem factors_pre (g) (hg : g ∈ Γ) :
    Hechler.IsPre W (apply (factors V X A C F D z j k L H) g) := by
  rw [at_factors hg]
  exact OrbitSelection.pre _ _ _ _ _

theorem factors_ccc (he : OrbitProduct.Codes V e) :
    StageRule.IsCountablePreorder V
      (OrbitProduct.order W Γ e (factors V X A C F D z j k L H)) := by
  refine he.ccc factors_pre fun d hd ↦ ?_
  rw [at_factors hd]
  exact OrbitSelection.good _ _ _ _ _

end TopologyByExample.Forcing.Orbit
