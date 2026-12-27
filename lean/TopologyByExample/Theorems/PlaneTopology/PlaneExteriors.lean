/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExteriorPolar
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.FDeriv.Defs
import TauCetiPlane.Analysis.Complex.Conformal.SimplyConnected
import TauCetiPlane.Analysis.Complex.Conformal.Biholomorph

/-!
# Topology of exteriors in the plane

Every nonempty compact subset of the plane produces an obstruction
to simple connectivity in its complement. A conformal chart from
outside the unit disc identifies the complement with a punctured
plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti

namespace TopologyByExample

variable {K : Set ℂ}

/-- The complement of a nonempty compactum in the plane is never
simply connected. -/
theorem not_isSimplyConnected_compl_of_isCompact (hk : IsCompact K) (hne : K.Nonempty) :
    ¬IsSimplyConnected Kᶜ := by
  intro h
  obtain ⟨x, hx⟩ := hne
  have hh : x ∈ filledHull Kᶜ := by
    rw [mem_filledHull_iff, compl_compl]
    exact hk.isBounded.subset (connectedComponentIn_subset _ _)
  exact h.filledHull_subset hk.isClosed.isOpen_compl hh hx

/-- In particular the exterior cannot be contractible. -/
theorem not_contractibleSpace_compl_of_isCompact (hk : IsCompact K) (hne : K.Nonempty) :
    ¬ContractibleSpace (Kᶜ : Set ℂ) :=
  fun _ ↦ not_isSimplyConnected_compl_of_isCompact hk hne
    (inferInstance : SimplyConnectedSpace (Kᶜ : Set ℂ))

/-- Exterior conformal coordinates identify a complement with the punctured plane. -/
theorem homeomorph_punctured_of_exterior {φ : ℂ → ℂ}
    (hφ : DifferentiableOn ℂ φ {w | 1 < ‖w‖}) (hb : BijOn φ {w | 1 < ‖w‖} Kᶜ) :
    Nonempty ((Kᶜ : Set ℂ) ≃ₜ ({0}ᶜ : Set ℂ)) :=
  ⟨(hφ.toHomeomorphOfBijOn (isOpen_lt continuous_const continuous_norm) hb).symm.trans
    (exteriorHomeomorphPunctured ℂ zero_le_one)⟩

end TopologyByExample
