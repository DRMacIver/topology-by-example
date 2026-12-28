/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaAction
public import TopologyByExample.Spaces.HomogeneousSigmaFixed
public import TopologyByExample.Spaces.HomogeneousSigmaIteration
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ErdosInfinityFixed
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.PseudocompactMeta

/-!
# A homogeneous space with fixed points and an unbounded function

In the complete Erdős dispersion space any selfmap moving the dispersion
point is constant. This makes its powers and its homogeneous Σ-products
fixed-point spaces. Projection rules out pseudocompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

/-- Pseudocompactness would descend along a coordinate projection. -/
theorem not_pseudocompact {X I : Type} [TopologicalSpace X] [Nonempty X] [Nonempty I]
    (h : ¬ PseudocompactSpace X) : ¬ PseudocompactSpace (Space X I) := by
  intro _
  let i : X × I := Classical.arbitrary _
  exact h (.of_surjective (continuous_project (b := Prod.fst) i) (surjective_project i))

open CompleteErdosInfinity

/-- Any continuous selfmap moving the dispersion point is constant. -/
theorem erdos_constant : ConstantIfMoved point :=
  fun _ hf hp ↦ constant_of_moves_point isTotallyDisconnected_compl_point hf hp

/-- All powers of the complete Erdős dispersion space have the fixed-point property. -/
theorem erdos_power_fixed (A : Type*) : FixedPointProperty (A → CompleteErdosInfinity) :=
  fixed_power erdos_constant A

/-- This metrizable factor is not pseudocompact. -/
theorem erdos_not_pseudocompact : ¬ PseudocompactSpace CompleteErdosInfinity := by
  intro _
  have := compactSpace_of_pseudocompact_metacompact (X := CompleteErdosInfinity)
  exact not_sigmaCompactSpace inferInstance

/-- Homogeneous Σ-products with the fixed-point property and without pseudocompactness. -/
theorem erdos (I : Type) [Uncountable I] :
    FixedPointProperty (Space CompleteErdosInfinity I) ∧
      HomogeneousSpace (Space CompleteErdosInfinity I) ∧
      ¬ PseudocompactSpace (Space CompleteErdosInfinity I) :=
  ⟨fixed_of_power (erdos_power_fixed ℕ), homogeneous _ _,
    not_pseudocompact erdos_not_pseudocompact⟩

end TopologyByExample.HomogeneousSigma
