/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Euler
public import TopologyByExample.Theorems.TriangleGroups.FixedLabels

/-!
# Integral homology for the alternating-group fibre product

The rotation orders and the two lists of vertex labels give the
required free actions. The finite set of labels gives a finite set
of representatives on pairs of chambers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Letters

open Signature

/-- The integral groups of any aspherical space with this fundamental group. -/
theorem integral_homology (h : Infinite first.W) (k : Infinite second.W)
    {X : Type} [TopologicalSpace X] [PathConnectedSpace X]
    [AsphericalSpace X] (x : X) (iso : Gamma ≃* FundamentalGroup X x) : Dual.Homology X := by
  have := h
  have := k
  exact Dual.homology (t := first) (u := second) x iso first_realizes.exact_order
    second_realizes.exact_order one two even_one even_two vertex_free transversal

assert_standard_axioms integral_homology

end TopologyByExample.TriangleGroups.Letters
