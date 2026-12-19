/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWAcyclicCollapse
public import TopologyByExample.Slices.FiniteT0.BundlePart12
public import TopologyByExample.Spaces.CWFreeCrossRim
public import TopologyByExample.Spaces.CWFreeCrossHomology

/-!
# An aspherical homology three-sphere with a free involution

Take two copies of the Higman square with its added circle. Keep the pairs
with at least one entry on the circle. Each of these entries moves under the
simultaneous factor exchange. Projection onto one of the original Higman
factors is split, so the fundamental group contains a Higman subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.FinitePoset.HigmanAspherical.FreeRim

open AsphericalUnion EdgePath CWComplexes Pi1Cert.Examples

/-- The cylinder retracts to a product of two acyclic spaces. -/
theorem acyclic : AcyclicSpace Model :=
  (acyclicSpace_iff_of_homotopyEquiv project.equiv).mpr (acyclicProduct hop_acyclic hop_acyclic)

local instance : PathConnectedSpace Model := acyclic.pathConnected
local instance : PathConnectedSpace circle4Code.Space := circle4_pathConnectedSpace

/-- Two cylinders over the open circle. -/
@[expose] def unionSpace : Set (Model × Model) :=
  range rim ×ˢ univ ∪ univ ×ˢ range rim

private theorem connected : IsPathConnected (range rim) := by
  rw [isPathConnected_iff_pathConnectedSpace]
  let e := homeomorphOfOrderIso rim.orderIso
  exact e.surjective.pathConnectedSpace e.continuous

/-- The strips are path connected and meet along the product of the circles. -/
theorem pathConnected : PathConnectedSpace unionSpace := by
  rw [← isPathConnected_iff_pathConnectedSpace]
  apply (connected.prod isPathConnected_univ).union (isPathConnected_univ.prod connected)
  rw [prod_inter_prod, inter_univ, univ_inter]
  exact connected.nonempty.prod connected.nonempty

/-- The circle and both strips have injective fundamental groups. -/
theorem asph : AsphericalSpace unionSpace := by
  have := t0Space_of_isUpperSet (α := Model)
  have : AsphericalSpace Model := (asphericalSpace_iff_of_homotopyEquiv project.equiv).mpr
    (prod_aspherical_iff.mpr ⟨inferInstance, inferInstance⟩)
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  exact aspherical_cross rim_open rim_open connected connected
    (asphericalSpace_range rim) (asphericalSpace_range rim) rim_injective rim_injective

/-- The positive homology over any Noetherian coefficient ring agrees with that of a
three-sphere whenever the ends have no positive homology over that ring. -/
theorem homology {R : Type} [CommRing R] [IsNoetherianRing R]
    (hz : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R Model n)) :
    Nonempty (SingularHomology R unionSpace 3 ≃ₗ[R] R) ∧
      ∀ n : ℕ, 1 ≤ n → n ≠ 3 → Subsingleton (SingularHomology R unionSpace n) :=
  circleUnion (CircleProduct.split R) (CircleProduct.first R) (CircleProduct.higher R)
    rim_open (homeomorphOfOrderIso rim.orderIso) hz

private def rotate (x : unionSpace) : unionSpace :=
  ⟨(exchange x.val.1, exchange x.val.2), x.property.imp
    (fun h ↦ ⟨(exchange_rim h.1).1, trivial⟩) (fun h ↦ ⟨trivial, (exchange_rim h.2).1⟩)⟩

private theorem twice (x : unionSpace) : rotate (rotate x) = x :=
  Subtype.ext (Prod.ext (exchange_twice _) (exchange_twice _))

private theorem moves (x : unionSpace) : rotate x ≠ x := by
  intro h
  rcases x.property with h' | h'
  · exact (exchange_rim h'.1).2 (congrArg (fun z : unionSpace ↦ z.val.1) h)
  · exact (exchange_rim h'.2).2 (congrArg (fun z : unionSpace ↦ z.val.2) h)

/-- Apply the cylinder exchange to both factors. -/
def rotation : Equiv.Perm unionSpace := ⟨rotate, rotate, twice, twice⟩

/-- The rotation preserves order and moves all points, with square the identity. -/
theorem rotation_spec : PreservesOrder rotation ∧ (∀ z, rotation z ≠ z) ∧
    ∀ z, rotation (rotation z) = z :=
  ⟨fun _ _ ↦ and_congr (exchange_order _ _) (exchange_order _ _), moves, twice⟩

end TopologyByExample.FinitePoset.HigmanAspherical.FreeRim
