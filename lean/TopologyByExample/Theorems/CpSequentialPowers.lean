/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpClopenTargets
public import TopologyByExample.Theorems.CpTargetProducts
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Countable powers of sequential Boolean function spaces

Both parts of Gabriyelyan and Osipov's Problem 3.11 have affirmative answers.
For a nonempty domain countability is the precise bound on the exponent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open Develop

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Sequentiality for one nontrivial T₁ target gives strict selection for
countable products of developable targets on the same domain whenever each
factor has a zero-dimensional source or target. -/
theorem strict_pi_of_sequential {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [Countable ι] [∀ i, Developable (Z i)] [Nontrivial Y] [T1Space Y]
    (h : SequentialSpace (PointwiseFunctionSpace X Y))
    (hz : ∀ i, ZeroDimensionalSpace X ∨ ZeroDimensionalSpace (Z i)) :
    StrictlyFrechetUrysohn (∀ i, PointwiseFunctionSpace X (Z i)) :=
  (strict_pi_of_gerlitsNagy (Y := Z) (gerlitsNagy_clopen_of_sequential h)).inducing
    (_root_.Homeomorph.piCongrRight (fun i ↦ clopenHomeomorph (hz i))).isInducing

/-- Countable powers of sequential Boolean function spaces are strictly
Fréchet–Urysohn for arbitrary domains. -/
theorem strict_bool_power [Countable ι] (h : SequentialSpace (PointwiseFunctionSpace X Bool)) :
    StrictlyFrechetUrysohn (ι → PointwiseFunctionSpace X Bool) := by
  have := Develop.metric (X := Bool)
  exact strict_pi_of_sequential (Z := fun _ : ι ↦ Bool) h fun _ ↦ .inr inferInstance

/-- The two conclusions asked for in Gabriyelyan and Osipov, Problem 3.11. -/
theorem frechet_and_sequential_power_bool (h : SequentialSpace (PointwiseFunctionSpace X Bool)) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Bool) ∧
      SequentialSpace (ℕ → PointwiseFunctionSpace X Bool) := by
  have := (strict_bool_power (ι := ℕ) h).frechet
  exact ⟨frechet_of_sequential_bool_any X, inferInstance⟩

/-- The sharp exponent for sequential powers on a nonempty domain. -/
theorem sequential_power_iff_countable [Nonempty X] [Nontrivial Y] [T1Space Y] [Developable Y]
    (h : SequentialSpace (PointwiseFunctionSpace X Y))
    (hz : ZeroDimensionalSpace X ∨ ZeroDimensionalSpace Y) :
    SequentialSpace (ι → PointwiseFunctionSpace X Y) ↔ Countable ι := by
  constructor
  · intro hs
    by_contra hn
    have : Uncountable ι := ⟨hn⟩
    exact not_countablyTight_cp_power (X := X) (Z := Y) (ι := ι)
      CompactHausdorff.sequential_countablyTight
  · intro hi
    have := (strict_pi_of_sequential (Z := fun _ : ι ↦ Y) h (fun _ ↦ hz)).frechet
    infer_instance

end TopologyByExample.PointwiseFunctionSpace
