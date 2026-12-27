/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionInterval
public import TopologyByExample.Theorems.CpExtraDimension
import TopologyByExample.Theorems.CpSigmaCompact

/-!
# Dimension and σ-compactness

The dimension tests for a target with a nonconstant path apply to
every member of the family, since its domain is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open PointwiseFunctionSpace

variable (A : Set ℝ)

theorem not_sigmaCompact : ¬ SigmaCompactSpace (Space A) :=
  fun hs ↦ not_finite_iff_infinite.mpr inferInstance (sigmaCompact_real_iff.mp hs)

private theorem obstruction : ¬ (Finite (Domain A) ∨ TotallyPathDisconnectedSpace ℝ) :=
  not_or.mpr ⟨not_finite_iff_infinite.mpr inferInstance, real_path⟩

theorem not_weaklyInfinite : ¬ WeaklyInfiniteDimensionalSpace (Space A) :=
  fun hd ↦ obstruction A (finite_or_totallyPathDisconnected_of_weaklyInfinite
    inferInstance inferInstance inferInstance hd)

theorem not_countableDimensional : ¬ CountableDimensionalSpace (Space A) :=
  fun hd ↦ obstruction A (finite_or_totallyPathDisconnected_of_countableDimensional
    inferInstance inferInstance inferInstance hd)

theorem not_finiteDimensional : ¬ FiniteDimensionalSpace (Space A) :=
  fun hd ↦ obstruction A (finite_or_totallyPathDisconnected_of_finiteDimensional
    inferInstance inferInstance inferInstance hd)

end TopologyByExample.PrueferFunction
