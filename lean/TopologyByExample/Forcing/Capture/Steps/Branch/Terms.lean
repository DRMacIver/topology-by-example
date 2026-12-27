/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
public import TopologyByExample.Forcing.Capture.Steps.Branch.Decode
public import TopologyByExample.Forcing.FormulaMeta.Combinators
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Uniform terms used to describe tree slots

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel
open FormulaMeta (term_prod term_singleton)

namespace Formula

open CaptureFormula
open TreePoset (Uniform)

variable {s t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- The identity graph on the alphabet of numbers. -/
theorem identity : Term.{u} fun _ _ _ ↦ idFunc ZFSet.omega := by
  apply Term.const (fun _ _ ↦ idFunc_mem omega_mem)
  refine by_members (f := fun _ _ _ ↦ idFunc ZFSet.omega)
    (fun _ _ _ _ ↦ idFunc_mem omega_mem) ?_
  have hd : Uniform.{u} fun _ _ ρ ↦ ∃ a ∈ ZFSet.omega, ρ 0 = ZFSet.pair a a := by uform
  exact hd.of_iff fun _ _ _ _ ↦ ⟨fun ⟨a, ha, h⟩ ↦ h.symm ▸ pair_mem_idFunc.mpr ⟨ha, rfl⟩,
    fun h ↦ (ZFSet.mem_sep.mp h).2⟩

/-- The default system on the given height. -/
theorem default_system (ht : Term t) : Term fun V _ ρ ↦ flat (t V ρ) :=
  term_prod (term_prod ht ht) (term_singleton identity)

/-- The fixed square of number pairs. -/
theorem number_pairs : Term.{u} fun _ _ _ ↦ natPairs := term_prod .omega .omega

end Formula

end TopologyByExample.Forcing.CaptureBranch
