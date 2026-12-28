/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Aleph
public import TopologyByExample.Forcing.Cichon.Reflection.SectionTransfer
public import TopologyByExample.Forcing.Cichon.SmallChange.Uncountable

/-!
# Cardinal tests in the original universe profile

The bounding and dominating tests are the first uncountable cases of
their exact minima. The two continuum tests give the same values as
the two corresponding internal cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon.ExactIn

open ZFSet Reflection

variable {N : Set ZFSet.{u}} [TransitiveModel N] {v : Fin 10 → ZFSet.{u}}

theorem bounding_iff (h : ExactIn N v) : BoundingNumberEqAleph1In N ↔ v 3 = aleph1In N :=
  (h.bounding.aleph1_iff (h.meagreIdeal.add_uncountable h.addMeagre)).symm

theorem dominating_iff (h : ExactIn N v) : DominatingNumberEqAleph1In N ↔ v 6 = aleph1In N :=
  (h.dominating.aleph1_iff (h.meagreIdeal.cof_uncountable h.cofMeagre)).symm

theorem ch_iff (h : ExactIn N v) : CHIn N ↔ v 9 = aleph1In N := by
  have hw : omega ∈ N := TransitiveModel.omega_mem
  have hp := TransitiveModel.powersetIn_mem hw
  have hi := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hp hw
    not_isCountableIn_powersetIn_omega
  constructor
  · intro hc
    have h₁ : ContinuumIn N (aleph1In N) := ⟨aleph1In_mem, isCardinalIn_aleph1In, hi, hc⟩
    exact (minimum_continuum_iff.mpr h.continuum).unique (minimum_continuum_iff.mpr h₁)
  · intro he
    rw [CHIn, ← he]
    exact h.continuum.2.2.2

theorem aleph2_iff (h : ExactIn N v) : ContinuumEqAleph2In N ↔ v 9 = aleph2In N := by
  have hm := minimum_continuum_iff.mpr h.continuum
  exact ⟨fun h => hm.unique (minimum_aleph2_iff.mpr h), fun he => minimum_aleph2_iff.mp (he ▸ hm)⟩

end TopologyByExample.Forcing.Cichon.ExactIn
