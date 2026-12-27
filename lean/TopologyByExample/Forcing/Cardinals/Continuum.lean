/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.Tower
public import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# Statements on the size of the continuum

Each of the statements `𝔠 = ℵ₂`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠` and `2 ^ ℵ₁ = 𝔠` refutes CH, and `𝔠 = ℵ₂`
refutes `ℵ₂ < 𝔠` and `ℵ_ω ≤ 𝔠`. If CH fails and `𝔱 = ℵ₁`, then `𝔱 = 𝔠` fails.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `𝔠 = ℵ₂` implies `¬ CH`. -/
theorem continuumEqAleph2In_implies_not_chIn (h : ContinuumEqAleph2In M) : ¬ CHIn M :=
  fun hCH => chIn_implies_not_continuumEqAleph2In hCH h

/-- `𝔠 = ℵ₂` implies `¬ (ℵ₂ < 𝔠)`. -/
theorem continuumEqAleph2In_implies_not_continuumGtAleph2In (h : ContinuumEqAleph2In M) :
    ¬ ContinuumGtAleph2In M :=
  fun hGt => hGt h.2

/-- `𝔠 = ℵ₂` implies `¬ (ℵ_ω ≤ 𝔠)`. -/
theorem continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn (h : ContinuumEqAleph2In M) :
    ¬ ContinuumGeAlephOmegaIn M :=
  fun hGe => continuumEqAleph2In_implies_not_continuumGtAleph2In h
    (continuumGeAlephOmegaIn_implies_continuumGtAleph2In hGe)

/-- `ℵ₂ < 𝔠` implies `¬ CH`. -/
theorem continuumGtAleph2In_implies_not_chIn (h : ContinuumGtAleph2In M) : ¬ CHIn M :=
  fun hCH => chIn_implies_not_continuumGtAleph2In hCH h

/-- `ℵ₂ < 𝔠` implies `¬ (𝔠 = ℵ₂)`. -/
theorem continuumGtAleph2In_implies_not_continuumEqAleph2In (h : ContinuumGtAleph2In M) :
    ¬ ContinuumEqAleph2In M :=
  fun hEq => h hEq.2

/-- `ℵ_ω ≤ 𝔠` implies `¬ CH`. -/
theorem continuumGeAlephOmegaIn_implies_not_chIn (h : ContinuumGeAlephOmegaIn M) : ¬ CHIn M :=
  fun hCH => chIn_implies_not_continuumGeAlephOmegaIn hCH h

/-- `ℵ_ω ≤ 𝔠` implies `¬ (𝔠 = ℵ₂)`. -/
theorem continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In (h : ContinuumGeAlephOmegaIn M) :
    ¬ ContinuumEqAleph2In M :=
  continuumGtAleph2In_implies_not_continuumEqAleph2In
    (continuumGeAlephOmegaIn_implies_continuumGtAleph2In h)

/-- `2^{ℵ₁} = 𝔠` implies `¬ CH`. -/
theorem powerAleph1EqContinuumIn_implies_not_chIn (h : PowerAleph1EqContinuumIn M) : ¬ CHIn M :=
  fun hCH => chIn_implies_not_powerAleph1EqContinuumIn hCH h

/-- `¬ CH ∧ 𝔱 = ℵ₁` implies `¬ (𝔱 = 𝔠)`. -/
theorem not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn
    (hNotCH : ¬ CHIn M) (hT : TowerNumberEqAleph1In M) : ¬ TowerNumberEqContinuumIn M :=
  fun hTC => hNotCH (hTC (aleph1In M) aleph1In_mem isOrdinal_aleph1In hT)

end

end TopologyByExample.Forcing
