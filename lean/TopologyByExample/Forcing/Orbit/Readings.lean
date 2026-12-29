/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Family
import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# Reading the same name from each translate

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

/-- Simultaneous readings of the scheduled name on translates of a filter. -/
@[expose] def readings (V : Set ZFSet.{u}) [TransitiveModel V] (X A F H : ZFSet.{u}) :
    ZFSet.{u} := family V fun g ↦ fsEvalRel V F (translate X A g H)

private def Entry (V : Set ZFSet.{u}) [TransitiveModel V] (g y X A F H : ZFSet.{u}) : Prop :=
  y = fsEvalRel V F (translate X A g H)

private theorem uniform_entry : Uniform.{u} fun V _ ρ ↦
    Entry V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Entry
  uform_auto [term_eval, term_translate]

theorem readings_mem (hx : X ∈ V) (ha : A ∈ V) (hf : F ∈ V) (hh : H ∈ V) :
    readings V X A F H ∈ V := by
  refine family_mem ?_
  change Definable2 V (fun g y ↦ Entry V g y X A F H)
  zfapp uniform_entry.{u}
  exacts [.var 0, .var 1, .const hx, .const ha, .const hf, .const hh]

theorem reading (hx : X ∈ V) (ha : A ∈ V) (hf : F ∈ V) (hh : H ∈ V) (hg : g ∈ Γ) :
    apply (readings V X A F H) g = fsEvalRel V F (translate X A g H) :=
  at_family hg (eval_mem hf (translate_mem hx ha (mem_of_mem_finSubsetsIn aleph1In_mem hg) hh))
    ZFSet.sep_subset

theorem term_readings : Term.{u} fun V _ ρ ↦ readings V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine Term.of_mem (fun _ _ _ h ↦ readings_mem (h 0) (h 1) (h 2) (h 3)) ?_
  simp only [readings, family, ZFSet.mem_pairSep]
  uform_auto [term_eval, term_translate]

end TopologyByExample.Forcing.Orbit
