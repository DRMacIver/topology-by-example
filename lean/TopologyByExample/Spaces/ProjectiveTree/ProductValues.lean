/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveTree.Values
public import TopologyByExample.Theorems.ProjectiveTree.Diagonal
public import TopologyByExample.Theorems.ProjectiveTree.Products
public import TopologyByExample.Theorems.ProjectiveTree.Delta

/-!
# Diagonal and product obstructions on the interval-coloured tree

The diagonal obstruction uses the fact that in the construction
each node represents a different point. The products of colour
fibres supply non-Lindelöf closed subspaces of the square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

namespace Data

variable {Y : Type} (D : Data Y) [TopologicalSpace Y] [SecondCountableTopology Y]

/-- With a second-countable colour space the marker construction
always fails the small diagonal property. -/
theorem not_small_diagonal : ¬ SmallDiagonal D.Space :=
  D.presentation.not_small_diagonal (fun _ _ h ↦ h)

end Data

/-- In the interval-coloured tree the product of the two endpoint
fibres is a non-Lindelöf closed subset of the square. -/
theorem endpoint_product (ht : ExistsBinarySouslinTree)
    (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    let q := (interval ht ch).colour
    IsClosed ((q ⁻¹' {0}) ×ˢ (q ⁻¹' {1})) ∧
      ¬ IsLindelof ((q ⁻¹' {0}) ×ˢ (q ⁻¹' {1})) := by
  let D := interval ht ch
  have hc (t : unitInterval) : IsClosed (D.colour ⁻¹' {t}) :=
    isClosed_singleton.preimage D.continuous_colour
  exact ⟨(hc 0).prod (hc 1),D.not_lindelof_fibres zero_ne_one⟩

end TopologyByExample.ProjectiveTree
