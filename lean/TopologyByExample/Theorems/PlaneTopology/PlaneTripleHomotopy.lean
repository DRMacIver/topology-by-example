/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlaneTriples
public import TopologyByExample.Spaces.TwicePuncturedPlane
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Spaces.Circle
import Mathlib.Analysis.Convex.Contractible

/-!
# Homotopy type of the space of ordered triples

After keeping only the ratio of the differences and the direction of the
first edge, the discarded coordinates form a contractible factor. This reduces the
pure braid group on three strands to a product of two familiar groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample

open CWComplexes

namespace PlaneTriples

/-- The product of the twice-punctured plane with the circle is the full
homotopy type. -/
def homotopyEquiv : ContinuousMap.HomotopyEquiv Space (TwoPunctures.Space × Circle) :=
  coordinates.toHomotopyEquiv.trans prodHomotopyEquivOfContractibleRight

/-- Explicit formula for the homotopy equivalence. -/
theorem homotopyEquiv_apply (x : Space) :
    homotopyEquiv x = (ratio x, circlePhase (difference x).val (difference x).property) :=
  coordinates_fst _

/-- Fundamental groups of the ratio and direction space. -/
theorem product_fundamental_group (x : TwoPunctures.Space × Circle) :
    Nonempty (FundamentalGroup _ x ≃* FreeGroup Bool × Multiplicative ℤ) := by
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int x.2
  exact ⟨(prodFundamentalGroupMulEquiv x.1 x.2).trans
    ((TwicePuncturedPlane.fundamentalGroupEquiv x.1).prodCongr e)⟩

/-- The pure braid group on three points is a product of a free group
on two generators with an infinite cyclic group. -/
theorem fundamental_group (x : Space) :
    Nonempty (FundamentalGroup _ x ≃* FreeGroup Bool × Multiplicative ℤ) := by
  obtain ⟨e⟩ := product_fundamental_group (homotopyEquiv x)
  exact ⟨(homotopyEquivFundamentalGroupMulEquiv homotopyEquiv x).trans e⟩

/-- Reorder the coordinates for the circle product formula in homology. -/
def circleFirst : ContinuousMap.HomotopyEquiv Space (Circle × TwoPunctures.Space) :=
  homotopyEquiv.trans (Homeomorph.prodComm _ _).toHomotopyEquiv

/-- Consecutive homology groups of the twice-punctured plane give all
the positive-degree homology of the configuration space. -/
def homology (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R Space (n + 1) ≃ₗ[R]
      SingularHomology R TwoPunctures.Space (n + 1) × SingularHomology R TwoPunctures.Space n :=
  (homotopyEquivSingularHomologyEquiv R circleFirst (n + 1)).trans
    (singularHomologyCircleProdSuccEquiv R _ n)

end PlaneTriples

end TopologyByExample
