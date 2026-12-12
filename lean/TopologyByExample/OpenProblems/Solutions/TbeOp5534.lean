/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-!
# TBE-OP-5534: the countable power of an uncountable discrete space is strongly locally homogeneous

The space `ℕ → D`, with `D` the reals carrying the discrete topology, is strongly locally
homogeneous. It is Hausdorff and zero-dimensional, and its homeomorphism group acts transitively
(coordinatewise transpositions of `D`, which are homeomorphisms since `D` is discrete). In such a
space, for `a ≠ b` in an open set `W` and a homeomorphism `τ` with `τ a = b`, a small clopen set
`A ∋ a` in `W` is disjoint from `τ '' A ⊆ W`, and the map equal to `τ` on `A`, to `τ⁻¹` on
`τ '' A` and to the identity elsewhere is a homeomorphism supported in `W` sending `a` to `b`. A
short standard argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5534

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5534 holds: `ℕ → WithDiscreteTopology ℝ` is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchBaireMetricCHasStronglyLocallyHomogeneous := by
  classical
  have : ZeroDimensionalSpace (ℕ → WithDiscreteTopology ℝ) := zeroDimensionalSpace_pi
  refine stronglyLocallyHomogeneousSpace_of_zeroDimensional (pi_transitive fun _ a b ↦ ?_)
  exact ⟨{ toEquiv := Equiv.swap a b
           continuous_toFun := continuous_of_discreteTopology
           continuous_invFun := continuous_of_discreteTopology }, by simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5534
