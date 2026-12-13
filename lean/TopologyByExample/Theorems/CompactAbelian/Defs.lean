/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.PontryaginDual

/-!
# Shared definitions for the theory of determined compact abelian groups

`CharsSeparate G` says that the continuous characters `G → Circle` separate the points of `G`.
For compact Hausdorff abelian groups this is the abelian case of the Peter–Weyl theorem;
`CompactAbelianCharsSeparate` is that statement for every such group in `Type`. The files of
this directory prove it and use it to show that a compact Hausdorff abelian group is determined
exactly when it is metrizable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

/-- The continuous characters of `G` separate points: every `g ≠ 1` is moved by some
continuous homomorphism `G → Circle`. -/
def CharsSeparate (G : Type*) [Monoid G] [TopologicalSpace G] : Prop :=
  ∀ g : G, g ≠ 1 → ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1

/-- Continuous characters separate the points of every compact Hausdorff abelian topological
group in `Type`. -/
def CompactAbelianCharsSeparate : Prop :=
  ∀ (K : Type) [CommGroup K] [TopologicalSpace K],
    IsTopologicalGroup K → CompactSpace K → T2Space K → CharsSeparate K

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
