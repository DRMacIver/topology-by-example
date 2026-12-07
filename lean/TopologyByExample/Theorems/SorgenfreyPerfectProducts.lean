/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SorgenfreyResidual
public import TopologyByExample.Theorems.PerfectCountableProducts
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Heath–Michael perfectness of Sorgenfrey powers

Every finite power of the Sorgenfrey line has G-delta closed sets. Induction
replaces one coordinate by the usual real topology and uses the closed residual
levels. The finite-initial-product criterion then gives the countable power.
These statements assert perfectness, not normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyPower

/-- Every closed set in a finite Sorgenfrey power is G-delta. -/
theorem isGδ_closed_fin (n : ℕ) (F : Set (Fin n → ℝₗ)) (hF : IsClosed F) : IsGδ F := by
  classical
  induction n with
  | zero => exact (isOpen_discrete F).isGδ
  | succ n ih =>
    have hmix (i : Fin (n + 1)) (K : Set (Mixed i)) (hK : IsClosed K) : IsGδ K := by
      apply isGδ_closed_prod_of_secondCountable_right ?_ (fun _ h ↦ h.isGδ) hK
      intro A hA
      let e : (Fin n → ℝₗ) ≃ₜ ({j : Fin (n + 1) // j ≠ i} → ℝₗ) :=
        Homeomorph.piCongrLeft (Y := fun _ ↦ ℝₗ) (finSuccAboveEquiv i)
      have hg := (ih (e ⁻¹' A) (hA.preimage e.continuous)).preimage e.symm.continuous
      convert hg using 1
      ext x
      simp
    simpa only [compl_compl] using isGδ_compl_of_mixed_products hmix hF.isOpen_compl

/-- Heath–Michael's theorem: every closed set in the countable Sorgenfrey power is G-delta. -/
theorem isGδ_closed_countable (F : Set (ℕ → ℝₗ)) (hF : IsClosed F) : IsGδ F :=
  isGδ_closed_pi_of_finite_initial_products (fun _ ↦ ℝₗ) isGδ_closed_fin hF

end TopologyByExample.SorgenfreyPower
