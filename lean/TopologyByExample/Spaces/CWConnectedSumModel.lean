/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumAxes
public import TopologyByExample.Theorems.Consolidated.ComplexPlane
public import TopologyByExample.Theorems.WedgeHomology

/-!
# The connected sum of the complex projective plane and the product of two spheres

Take the standard four-cells of the complex projective plane and of the
product of the circle and the three-sphere. The lower skeleta are a
two-sphere and a wedge of the other two spheres. In particular both
coordinate spheres in the second summand are retracts of the connected sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWConnectedSum.Projective

open CWComplexes CWManifolds ComplexPlane

attribute [local instance] plane_t2 plane_compact

/-- The projective line as a two-sphere. -/
def line : A ≃ₜ EuclSphere 2 := lineEquiv.symm.trans line_sphere.some

/-- The four-cell of the projective plane. -/
def a := (plane_attach plane_t2 line).some

/-- The four-cell of the product of the circle and the three-sphere. -/
def b : CellAttach _ (axes 1 3) 4 := productAttach 1 3

/-- The connected sum of the complex projective plane with the product
of the circle and three-sphere. -/
abbrev M := Space a b

/-- The punctured projective plane. -/
abbrev U : Set M := left a b

/-- The punctured product of spheres. -/
abbrev V : Set M := right a b

/-- The two punctured manifolds cover the connected sum. -/
theorem union_eq : U ∪ V = univ := cover a b

/-- The punctured projective plane is open. -/
theorem openU : IsOpen U := open_left a b

/-- The punctured sphere product is open. -/
theorem openV : IsOpen V := open_right a b

/-- The left open set is homotopy equivalent to a two-sphere. -/
def eU : ContinuousMap.HomotopyEquiv U (EuclSphere 2) :=
  (leftEquiv a b).trans line.toHomotopyEquiv

/-- The right open set is homotopy equivalent to the wedge of the axes. -/
def eV : ContinuousMap.HomotopyEquiv V (SphereWedge 1 3) :=
  (rightEquiv a b).trans (axesEquiv 1 3).symm.toHomotopyEquiv

/-- The intersection has the homotopy type of a three-sphere. -/
def eI : ContinuousMap.HomotopyEquiv (U ∩ V : Set M) (EuclSphere 3) := interEquiv a b

/-- Compactness of the connected sum. -/
theorem isCompact : CompactSpace M := compact a b

/-- The cover intersection is path connected. -/
theorem pathInter : PathConnectedSpace (U ∩ V : Set M) := pathConnected_inter a b

/-- Both lower skeleta and the overlap are path connected. -/
theorem path : PathConnectedSpace M := by
  have := euclSphere_pathConnected 0
  have := euclSphere_pathConnected 1
  have := euclSphere_pathConnected 2
  have : PathConnectedSpace A := pathConnectedSpace_of_homotopyEquiv line.toHomotopyEquiv
  have : PathConnectedSpace (SphereWedge 1 3) := WedgeAt.pathConnectedSpace_of_summands
  have : PathConnectedSpace (axes 1 3) :=
    pathConnectedSpace_of_homotopyEquiv (axesEquiv 1 3).symm.toHomotopyEquiv
  exact pathConnected a b

/-- Projection onto the circle. -/
def toCircle : C(M, EuclSphere 1) := ⟨fun z ↦ z.val.2.1, (snd a b).continuous.fst⟩

/-- Projection onto the three-sphere. -/
def toThree : C(M, EuclSphere 3) := ⟨fun z ↦ z.val.2.2, (snd a b).continuous.snd⟩

/-- The two-sphere at the projective end. -/
def putA : C(A, M) :=
  ⟨fun x ↦ ⟨(x.val, b.center), Or.inl (Or.inl ⟨x.property, rfl⟩)⟩,
    (continuous_subtypeVal.prodMk continuous_const).subtype_mk _⟩

/-- The two axes at the product end. -/
def putB : C(axes 1 3, M) :=
  ⟨fun y ↦ ⟨(a.center, y.val), Or.inl (Or.inr ⟨rfl, y.property⟩)⟩,
    (continuous_const.prodMk continuous_subtypeVal).subtype_mk _⟩

/-- The cylinder joining the two ends. -/
def tube : C(Boundary 4 × I, M) :=
  ⟨fun z ↦ ⟨bridge a b z, Or.inr (mem_range_self _)⟩,
    (continuous_bridge a b).subtype_mk _⟩

/-- The horizontal circle, a section of the circle projection. -/
def circle : C(EuclSphere 1, M) := putB.comp
  ⟨fun x ↦ ⟨(x, euclSphereSouthPole 3), Or.inr rfl⟩,
    (continuous_id.prodMk continuous_const).subtype_mk _⟩

/-- The vertical three-sphere, a section of the sphere projection. -/
def three : C(EuclSphere 3, M) := putB.comp
  ⟨fun y ↦ ⟨(euclSphereSouthPole 1, y), Or.inl rfl⟩,
    (continuous_const.prodMk continuous_id).subtype_mk _⟩

/-- The circle is a retract. -/
theorem toCircle_circle : Function.LeftInverse toCircle circle := fun _ ↦ rfl

/-- The three-sphere is a retract. -/
theorem toThree_three : Function.LeftInverse toThree three := fun _ ↦ rfl

/-- Inclusion of the punctured sphere product. -/
def incV : C(V, M) := ⟨Subtype.val, continuous_subtypeVal⟩

/-- On the coordinate wedge, the map into the right-hand side of the cover
is the inclusion of the axes. -/
theorem incV_wedge (x : SphereWedge 1 3) :
    incV (eV.invFun x) = putB (intoAxes 1 3 x) := by
  have he : (incV (eV.invFun x)).val.2 = (intoAxes 1 3 x).val :=
    rightEquiv_invFun a b ((axesEquiv 1 3) x)
  have hn : (incV (eV.invFun x)).val.2 ≠ b.center := (eV.invFun x).property
  exact (swap a b).injective (fst_injective_off_center b a hn he)

/-- The right inclusion of the wedge followed by the homotopy equivalence
and open inclusion is the circle section. -/
theorem incV_circle (x : EuclSphere 1) : incV (eV.invFun (WedgeAt.inr x)) = circle x := by
  rw [incV_wedge]
  exact congrArg putB (Subtype.ext (intoAxes_inr 1 3 x))

/-- The other summand gives the three-sphere section. -/
theorem incV_three (x : EuclSphere 3) : incV (eV.invFun (WedgeAt.inl x)) = three x := by
  rw [incV_wedge]
  exact congrArg putB (Subtype.ext (intoAxes_inl 1 3 x))

end TopologyByExample.CWConnectedSum.Projective
