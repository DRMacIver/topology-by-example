/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.BorelReductions
public import TopologyByExample.Theorems.TsabanSelection.BorelImages
public import TopologyByExample.Theorems.TsabanSelection.FinitePowers

/-!
# Selection principles for auxiliary topologies, finite powers and countable covers

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SelectionPrinciples

open Set TopologicalSpace
open scoped MeasureTheory

open CoverKind CardinalCharacteristics

variable {X : Type} [t : TopologicalSpace X]

/-- Any of the three Borel selection rules can be tested in second countable topologies. -/
theorem borel_transfer (i j : CoverKind) :
    (SOne (borels (X := X) i) (borels j) ↔
      ∀ s : TopologicalSpace X, @SecondCountableTopology X s → @borel X s ≤ @borel X t →
        SOne (@opens X s i) (@opens X s j)) ∧
    (SFinite (borels (X := X) i) (borels j) ↔
      ∀ s : TopologicalSpace X, @SecondCountableTopology X s → @borel X s ≤ @borel X t →
        SFinite (@opens X s i) (@opens X s j)) ∧
    (UFinite (borels (X := X) i) (borels j) ↔
      ∀ s : TopologicalSpace X, @SecondCountableTopology X s → @borel X s ≤ @borel X t →
        UFinite (@opens X s i) (@opens X s j)) :=
  ⟨sOne_borel_iff, sFinite_borel_iff, uFinite_borel_iff⟩

/-- Single and finite selections from ω-covers as properties of finite powers. -/
theorem omega_finite_powers :
    (SOne (omegaCovers X) (omegaCovers X) ↔ ∀ k : ℕ, Rothberger (Fin k → X)) ∧
    (SFinite (omegaCovers X) (omegaCovers X) ↔ ∀ k : ℕ, Menger (Fin k → X)) :=
  ⟨sOne_omega_omega_iff_finite_powers, sFinite_omega_omega_iff_finite_powers⟩

/-- Reductions of finite selections to single selections for open γ output. -/
theorem gamma_output :
    (SFinite (omegaCovers X) (gammaCovers X) ↔ GerlitsNagy X) ∧
    (SFinite (gammaCovers X) (gammaCovers X) ↔ SOne (gammaCovers X) (gammaCovers X)) :=
  ⟨sFinite_omega_gamma_iff, sFinite_gamma_gamma_iff⟩

/-- Reductions using the Borel tails of γ-covers. -/
theorem borel_gamma_input :
    (SOne (borelGammaCovers X) (borelGammaCovers X) ↔
      UFinite (borelCovers X) (borelGammaCovers X)) ∧
    (SOne (borelGammaCovers X) (borelOmegaCovers X) ↔
      UFinite (borelCovers X) (borelOmegaCovers X)) ∧
    (SFinite (borelGammaCovers X) (borelOmegaCovers X) ↔
      UFinite (borelCovers X) (borelOmegaCovers X)) ∧
    (SOne (borelGammaCovers X) (borelCovers X) ↔ SFinite (borelCovers X) (borelCovers X)) :=
  ⟨sOne_borel_gamma_gamma_iff, sOne_borel_gamma_omega_iff,
    sFinite_borel_gamma_omega_iff, sOne_borel_gamma_ordinary_iff⟩

/-- Further Borel equivalences inherited from open covers. -/
theorem borel_open_reductions :
    (SFinite (borelOmegaCovers X) (borelGammaCovers X) ↔
      SOne (borelOmegaCovers X) (borelGammaCovers X)) ∧
    (SFinite (borelGammaCovers X) (borelGammaCovers X) ↔
      SOne (borelGammaCovers X) (borelGammaCovers X)) ∧
    (SOne (borelOmegaCovers X) (borelCovers X) ↔ SOne (borelCovers X) (borelCovers X)) ∧
    (SFinite (borelGammaCovers X) (borelCovers X) ↔ SFinite (borelCovers X) (borelCovers X)) ∧
    (SFinite (borelOmegaCovers X) (borelCovers X) ↔ SFinite (borelCovers X) (borelCovers X)) ∧
    (UFinite (borelCovers X) (borelCovers X) ↔ SFinite (borelCovers X) (borelCovers X)) :=
  ⟨sFinite_borel_omega_gamma_iff, sFinite_borel_gamma_gamma_iff,
    sOne_borel_omega_ordinary_iff, sFinite_borel_gamma_ordinary_iff,
    sFinite_borel_omega_ordinary_iff, uFinite_borel_ordinary_iff⟩

/-- Borel image characterizations by the three domination conditions. -/
theorem borel_images :
    (SFinite (borelCovers X) (borelCovers X) ↔
      ∀ f : X → ℕ → ℕ, Measurable[borel X, borel _] f → ¬IsDominating (range f)) ∧
    (UFinite (borelCovers X) (borelOmegaCovers X) ↔
      ∀ f : X → ℕ → ℕ, Measurable[borel X, borel _] f → ¬IsFinitelyDominating (range f)) ∧
    (UFinite (borelCovers X) (borelGammaCovers X) ↔
      ∀ f : X → ℕ → ℕ, Measurable[borel X, borel _] f → IsEventuallyBounded (range f)) :=
  ⟨sFinite_borel_iff_not_dominating, uFinite_borel_omega_iff_not_finitely_dominating,
    uFinite_borel_gamma_iff_bounded⟩

end TopologyByExample.SelectionPrinciples
