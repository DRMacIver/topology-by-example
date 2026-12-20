/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.SparseTwin030
public import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Spaces.CWPerfectBase
import TopologyByExample.Theorems.SparseTwin033

/-!
# Products of homogeneous compact CW complexes

Products with a simply connected torsion example and with the real projective
plane introduce torsion in homology. Multiplying by the two-sphere or the
three-sphere keeps the fundamental group and the presence or absence of
homology torsion unchanged, and gives a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TubeProducts

open CWComplexes CWManifolds

/-- A homogeneous compact path connected CW complex with nonzero Euler characteristic. -/
structure Base (a f t h u : Bool) where
  /-- The underlying set of the manifold. -/
  X : Type
  /-- The topology of the chosen space. -/
  [top : TopologicalSpace X]
  cw : CWComplexSpace X
  compact : CompactSpace X
  path : PathConnectedSpace X
  hom : HomogeneousSpace X
  euler : ¬EulerCharacteristicZeroSpace X
  abelian : AbelianFundamentalGroupSpace X ↔ a
  finite : FiniteFundamentalGroupSpace X ↔ f
  torsionFree : TorsionFreeFundamentalGroupSpace X ↔ t
  first : TrivialFirstHomologySpace X ↔ h
  homology : TorsionFreeHomologySpace X ↔ u

/-- The properties after adjoining a sphere of the specified parity. -/
structure Result (a f t h u odd : Bool) where
  /-- The underlying set of the manifold. -/
  X : Type
  /-- The topology of the chosen space. -/
  [top : TopologicalSpace X]
  cw : CWComplexSpace X
  compact : CompactSpace X
  path : PathConnectedSpace X
  hom : HomogeneousSpace X
  euler : EulerCharacteristicZeroSpace X ↔ odd
  abelian : AbelianFundamentalGroupSpace X ↔ a
  finite : FiniteFundamentalGroupSpace X ↔ f
  torsionFree : TorsionFreeFundamentalGroupSpace X ↔ t
  first : TrivialFirstHomologySpace X ↔ h
  homology : TorsionFreeHomologySpace X ↔ u
  asph : ¬AsphericalSpace X
  hfpp : ¬HomeomorphismFixedPointProperty X
  noH : ¬odd → ¬AdmitsHSpaceStructure X

attribute [local instance] Base.top Base.cw Base.compact Base.path Base.hom

variable {a f t h u : Bool}

/-- The compact first factor suffices for Whitehead's product theorem. -/
theorem product_cw {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CWComplexSpace X] [CompactSpace X] [CWComplexSpace Y] : CWComplexSpace (X × Y) :=
  have : LocallyCompactSpace X := cw_compact_locallyCompact
  prod_cwComplex_of_locallyCompact_left

/-- First homology vanishes exactly when it vanishes on both factors. -/
theorem product_first {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] :
    TrivialFirstHomologySpace (X × Y) ↔
      TrivialFirstHomologySpace X ∧ TrivialFirstHomologySpace Y :=
  ⟨fun p ↦ ⟨prod_trivialFirstHomology_reflect.1 p, prod_trivialFirstHomology_reflect.2 p⟩,
    fun p ↦ prod_trivialFirstHomology p.1 p.2⟩

/-- A finite abelian fundamental group preserves commutativity and finiteness
of the other factor's group. Homology torsion survives by retraction. -/
def Base.withTorsion {s q : Bool} (b : Base a f t h u) (c : Base true true s q false) :
    Base a f (s && t) (q && h) false where
  X := b.X × c.X
  cw := product_cw
  compact := inferInstance
  path := inferInstance
  hom := PolishSpaces.prod_homogeneous
  euler := fun e ↦ ((prod_euler_iff _ _).mp e).elim b.euler c.euler
  abelian := prod_abelianFundamentalGroup_iff.trans
    ((and_iff_left (c.abelian.mpr rfl)).trans b.abelian)
  finite := prod_finiteFundamentalGroup_iff.trans
    ((and_iff_left (c.finite.mpr rfl)).trans b.finite)
  torsionFree := by
    rw [prod_torsionFreeFundamentalGroup_iff, b.torsionFree, c.torsionFree,
      Bool.and_eq_true, and_comm]
  first := by rw [product_first, b.first, c.first, Bool.and_eq_true, and_comm]
  homology := ⟨fun p ↦ c.homology.mp (prod_torsionFreeHomology_reflect.2 p),
    fun p ↦ (Bool.false_ne_true p).elim⟩

/-- Adjoin a simply connected factor with integral homology torsion. -/
def Base.withT (b : Base a f t h u) (c : Base true true true true false) : Base a f t h false :=
  b.withTorsion c

/-- Adjoin the projective plane to introduce torsion in the fundamental group
and in first homology. -/
def Base.withPlane (b : Base true false true false true) : Base true false false false false :=
  b.withTorsion (s := false) (q := false) {
    X := RealProjectivePlane
    cw := realProjectivePlane_cwComplexSpace
    compact := RealProjectivePlane.compactSpace
    path := realProjectivePlane_rationallyAcyclic.pathConnected
    hom := realProjectivePlane_homogeneous
    euler := realProjectivePlane_not_eulerCharacteristicZero
    abelian := iff_of_true realProjectivePlane_abelianFundamentalGroup rfl
    finite := iff_of_true realProjectivePlane_finiteFundamentalGroup rfl
    torsionFree := iff_of_false realProjectivePlane_not_torsionFreeFundamentalGroup
      Bool.false_ne_true
    first := iff_of_false realProjectivePlane_not_trivialFirstHomology Bool.false_ne_true
    homology := iff_of_false realProjectivePlane_not_torsionFreeHomology Bool.false_ne_true }

/-- The splitting for a product with a sphere preserves torsion-freeness.
The sphere factor obstructs asphericity and the homeomorphism fixed point property. -/
def Base.sphereFactor (b : Base a f t h u) {odd : Bool} {S : Type} [TopologicalSpace S]
    [CWComplexSpace S] [CompactSpace S] [HomogeneousSpace S] [SimplyConnectedSpace S]
    {k : ℕ} (e : S ≃ₜ EuclSphere k) (χ : EulerCharacteristicZeroSpace S ↔ odd)
    (asph : ¬AsphericalSpace S) (hfpp : ¬HomeomorphismFixedPointProperty S)
    (noH : ¬odd → ¬AdmitsHSpaceStructure S) : Result a f t h u odd where
  X := S × b.X
  cw := product_cw
  compact := inferInstance
  path := inferInstance
  hom := PolishSpaces.prod_homogeneous
  euler := (prod_euler_iff _ _).trans ((or_iff_left b.euler).trans χ)
  abelian := prod_abelianFundamentalGroup_iff.trans
    ((and_iff_right simplyConnected_abelianFundamentalGroup).trans b.abelian)
  finite := prod_finiteFundamentalGroup_iff.trans
    ((and_iff_right simplyConnected_finiteFundamentalGroup).trans b.finite)
  torsionFree := prod_torsionFreeFundamentalGroup_iff.trans
    ((and_iff_right simplyConnected_torsionFreeFundamentalGroup).trans b.torsionFree)
  first := product_first.trans ((and_iff_right simplyConnected_trivialFirstHomology).trans b.first)
  homology := by
    refine Iff.trans ?_ b.homology
    refine ⟨prod_torsionFreeHomology_reflect.2, fun p ↦ ?_⟩
    have := SphereProd.torsionFree b.X k
    exact torsionFreeHomologySpace_of_homeomorph (e.symm.prodCongr (Homeomorph.refl b.X))
  asph := fun p ↦ asph (prod_aspherical_iff.mp p).1
  hfpp := fun _ ↦ hfpp (HomeoGroups.prod_hfpp_reflects (X := S) (Y := b.X)).1
  noH := fun hodd p ↦ noH hodd (prod_admitsHSpaceStructure_iff.mp p).1

attribute [local instance] sphere_cwComplexSpace Sphere.compactSpace
  sphere_simplyConnected threeSphere_cwComplexSpace
  threeSphere_compactSpace threeSphere_homogeneous threeSphere_simplyConnected

/-- Use the two-sphere for nonzero Euler characteristic and the three-sphere for zero. -/
def Base.sphere (b : Base a f t h u) (odd : Bool) : Result a f t h u odd :=
  have : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
  match odd with
  | false => b.sphereFactor (Homeomorph.refl (EuclSphere 2))
      (iff_of_false sphere_not_eulerCharacteristicZero Bool.false_ne_true)
      sphere_not_aspherical sphere_not_homeomorphismFixedPointProperty (fun _ ↦ sphere_not_hSpace)
  | true => b.sphereFactor threeSphereHomeomorphEuclSphere3
      (iff_of_true threeSphere_eulerCharacteristicZero rfl)
      threeSphere_not_aspherical threeSphere_not_homeomorphismFixedPointProperty
      (fun h ↦ (h rfl).elim)

end TopologyByExample.TubeProducts
