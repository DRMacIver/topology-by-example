/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClopenTests
public import TopologyByExample.Theorems.OpenFamilyCriteria
import Mathlib.Tactic.TypeStar

/-!
# Projections and clopen sections

Projections reflect countability of the topology or clopen algebra.
Clopen sets in a product with a space having finitely many components
are determined by finitely many sections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Projection onto the first factor is a quotient map if the second factor is nonempty. -/
theorem CountablyManyOpenSets.of_prod [Nonempty Y] [CountablyManyOpenSets (X × Y)] :
    CountablyManyOpenSets X :=
  image (f := (Prod.fst : X × Y → X)) continuous_fst Prod.fst_surjective

namespace CountablyManyClopenSets

/-- Projection reflects countability of the clopen algebra. -/
theorem of_prod [Nonempty Y] [CountablyManyClopenSets (X × Y)] :
    CountablyManyClopenSets X :=
  image (f := (Prod.fst : X × Y → X)) continuous_fst Prod.fst_surjective

/-- Finitely many horizontal sections suffice when the second factor has finitely
many connected components. -/
theorem prod_finite_components [CountablyManyClopenSets X] [Finite (ConnectedComponents Y)] :
    CountablyManyClopenSets (X × Y) := by
  choose y hy using (ConnectedComponents.surjective_coe (α := Y))
  let f (U : {W : Set (X × Y) | IsClopen W}) (c : ConnectedComponents Y) :
      {V : Set X | IsClopen V} :=
    ⟨_, (show IsClopen U.val from U.property).preimage
      (continuous_id.prodMk (continuous_const (y := y c)))⟩
  have h (U : {W : Set (X × Y) | IsClopen W}) (x : X) (z : Y) :
      (x, z) ∈ U.val ↔ x ∈ (f U z).val := by
    have hc : IsClopen ((Prod.mk x) ⁻¹' U.val) :=
      (show IsClopen U.val from U.property).preimage (continuous_const.prodMk continuous_id)
    exact ⟨fun hm ↦ hc.connectedComponent_subset hm (ConnectedComponents.coe_eq_coe'.mp (hy z)),
      fun hm ↦ hc.connectedComponent_subset hm (ConnectedComponents.coe_eq_coe'.mp (hy z).symm)⟩
  refine Injective.countable (f := f) fun U V e ↦ Subtype.ext ?_
  ext ⟨x, z⟩
  rw [h U, h V, e]

/-- Connected factors preserve countability of the clopen algebra. -/
theorem prod_connected [CountablyManyClopenSets X] [PreconnectedSpace Y] :
    CountablyManyClopenSets (X × Y) :=
  prod_finite_components

/-- A factor with countably many clopen sets and open components has finitely
many components. -/
theorem prod_open_components [CountablyManyClopenSets X] [CountablyManyClopenSets Y]
    (h : LocalHomotopy.OpenComponents Y) : CountablyManyClopenSets (X × Y) :=
  have := finite_components h
  prod_finite_components

end CountablyManyClopenSets

end TopologyByExample
