/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Order
public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Nodes
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Uniform definitions for the specialisation stages

The test on all translates and the order on the finite assignments can
both be read in an intermediate model of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

open FSFrame TreePoset

private theorem uniform_mark : Uniform.{u} fun _ _ ρ ↦
    Mark (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  unfold Mark
  uform_auto [term_trim]

theorem uniform_assign : Uniform.{u} fun _ _ ρ ↦
    Assign (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  unfold Assign Safe
  uform_auto [uniform_mark, uniform_below]

private theorem uniform_active : Uniform.{u} fun V _ ρ ↦ Active V (ρ 0) (ρ 1) (ρ 2) := by
  have hu : Uniform.{u} fun V _ ρ ↦ CoherentTree.IndexTree V (ρ 0) (ρ 1) := by
    have h := Uniform.of_pure (CoherentTree.IndexTree.pureFormula.{u} 1 2 0)
    exact (Uniform.subst (F := fun _ _ ↦ ZFSet.omega) (fun _ _ ↦ omega_mem)
      (Uniform.of_pure (PureDelta0.isOmega 0).toPureFormula) h).of_iff
      fun _ _ _ _ ↦ ⟨(· rfl), fun h _ ↦ h⟩
  unfold Active Admissible
  uform_auto [hu]

/-- The test for a single comparison of two codes, with no implicit
parameters from the model. -/
def Step (V : Set ZFSet.{u}) (O C f E R p q : ZFSet.{u}) :=
  Active V O C R → Le O C f R (neg E p) (neg E q)

theorem uniform_step : Uniform.{u} fun V _ ρ ↦
    Step V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold Step Le neg pairSnd
  uform_auto [uniform_active, uniform_assign]

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
