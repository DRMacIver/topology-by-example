/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateHomotopy
public import TopologyByExample.Theorems.ProjectionEuler

/-!
# Rational finiteness for a private extension

Projection is a homotopy equivalence. It preserves both the bound
on degrees and the finite dimension in each degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PrivateExtension

open IndependentProjection

/-- Rational homology remains finite in total after adjoining the private leaves. -/
theorem finiteRational {X : Type} [TopologicalSpace X] (h : FiniteRationalHomology X) :
    FiniteRationalHomology (PrivateExtension X) := by
  let e (n) := homotopyEquivSingularHomologyEquiv ℚ (homotopyEquiv X) n
  obtain ⟨⟨N, hv⟩, hf⟩ := h
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hv n hn
    exact (e n).injective.subsingleton
  · have := hf n
    exact Module.Finite.equiv (e n).symm

end TopologyByExample.PrivateExtension
