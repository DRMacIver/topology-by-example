/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
public import TopologyByExample.Spaces.CWComplexes.Bundle02
public import TopologyByExample.Spaces.CWComplexes.Bundle03
public import TopologyByExample.Spaces.CWComplexes.Bundle06
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.CWComplexes.Bundle04
public import TopologyByExample.Theorems.CWComplexes.Bundle05
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# `TopologyByExample.Spaces.CWComplexes.Bundle07`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CWCylinderExamples
section _Consolidated_001

/-!
# Cylinders over spheres, projective spaces and their products with a circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Cylinders

open CWComplexes CWManifolds


/-- The cylinder on the sphere is not homogeneous. -/
theorem sphere : ¬HomogeneousSpace (EuclSphere 2 × I) := by
  have : CWComplexSpace (EuclSphere 2) := sphere_cwComplexSpace
  have : Nonempty (EuclSphere 2) := Sphere.nonempty
  have : CompactSpace (EuclSphere 2) := Sphere.compactSpace
  exact cylinder_not_homogeneous

/-- The cylinder on the circle times the sphere is not homogeneous. -/
theorem sphereCircle :
    ¬HomogeneousSpace ((Circle × EuclSphere 2) × I) := by
  have : CWComplexSpace (EuclSphere 2) := sphere_cwComplexSpace
  have : Nonempty (EuclSphere 2) := Sphere.nonempty
  have : CompactSpace (EuclSphere 2) := Sphere.compactSpace
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace (Circle × EuclSphere 2) := prod_cwComplex_of_locallyCompact_left
  exact cylinder_not_homogeneous

/-- The cylinder on the three-sphere is not homogeneous. -/
theorem threeSphere : ¬HomogeneousSpace (ThreeSphere × I) := by
  have : CWComplexSpace (ThreeSphere) := threeSphere_cwComplexSpace
  have : Nonempty (ThreeSphere) := inferInstance
  have : CompactSpace (ThreeSphere) := threeSphere_compactSpace
  exact cylinder_not_homogeneous

/-- The cylinder on the circle times the three-sphere is not homogeneous. -/
theorem threeSphereCircle :
    ¬HomogeneousSpace ((Circle × ThreeSphere) × I) := by
  have : CWComplexSpace (ThreeSphere) := threeSphere_cwComplexSpace
  have : Nonempty (ThreeSphere) := inferInstance
  have : CompactSpace (ThreeSphere) := threeSphere_compactSpace
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace (Circle × ThreeSphere) := prod_cwComplex_of_locallyCompact_left
  exact cylinder_not_homogeneous

/-- The cylinder on the real projective plane is not homogeneous. -/
theorem realProjectivePlane : ¬HomogeneousSpace (RealProjectivePlane × I) := by
  have : CWComplexSpace (RealProjectivePlane) := realProjectivePlane_cwComplexSpace
  have : Nonempty (RealProjectivePlane) := RealProjectivePlane.nonempty
  have : CompactSpace (RealProjectivePlane) := RealProjectivePlane.compactSpace
  exact cylinder_not_homogeneous

/-- The cylinder on the circle times the real projective plane is not homogeneous. -/
theorem realProjectivePlaneCircle :
    ¬HomogeneousSpace ((Circle × RealProjectivePlane) × I) := by
  have : CWComplexSpace (RealProjectivePlane) := realProjectivePlane_cwComplexSpace
  have : Nonempty (RealProjectivePlane) := RealProjectivePlane.nonempty
  have : CompactSpace (RealProjectivePlane) := RealProjectivePlane.compactSpace
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace (Circle × RealProjectivePlane) := prod_cwComplex_of_locallyCompact_left
  exact cylinder_not_homogeneous

/-- The cylinder on the real projective three-space is not homogeneous. -/
theorem realProjectiveThreeSpace : ¬HomogeneousSpace (RealProjectiveThreeSpace × I) := by
  have : CWComplexSpace (RealProjectiveThreeSpace) := realProjectiveThreeSpace_cwComplexSpace
  have : Nonempty (RealProjectiveThreeSpace) := inferInstance
  have : CompactSpace (RealProjectiveThreeSpace) := realProjectiveThreeSpace_compactSpace
  exact cylinder_not_homogeneous

/-- The cylinder on the circle times the real projective three-space is not homogeneous. -/
theorem realProjectiveThreeSpaceCircle :
    ¬HomogeneousSpace ((Circle × RealProjectiveThreeSpace) × I) := by
  have : CWComplexSpace (RealProjectiveThreeSpace) := realProjectiveThreeSpace_cwComplexSpace
  have : Nonempty (RealProjectiveThreeSpace) := inferInstance
  have : CompactSpace (RealProjectiveThreeSpace) := realProjectiveThreeSpace_compactSpace
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace (Circle × RealProjectiveThreeSpace) := prod_cwComplex_of_locallyCompact_left
  exact cylinder_not_homogeneous

end TopologyByExample.Cylinders

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWKlein
section _Consolidated_002

/-!
# The Klein bottle

A homogeneous compact connected aspherical CW complex whose fundamental group
is torsion-free but whose first integral homology contains two-torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWKleinBottle

theorem compact : CompactSpace CWKleinBottle := inferInstance

theorem pathConnected : PathConnectedSpace CWKleinBottle := inferInstance

theorem connected : PreconnectedSpace CWKleinBottle := inferInstance

theorem nonempty : Nonempty CWKleinBottle := inferInstance

theorem nontrivial : Nontrivial CWKleinBottle := by
  apply not_subsingleton_iff_nontrivial.mp
  intro h
  exact not_hfpp ⟨fun _ ↦ ⟨q 0, Subsingleton.elim _ _⟩⟩

/-- The fundamental group is isomorphic to the group of the planar covering. -/
theorem fundamental_group : Nonempty (FundamentalGroup CWKleinBottle (q 0) ≃* Deck) :=
  ⟨fundamentalGroupEquiv⟩

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace CWKleinBottle := by
  have := cwComplexSpace
  have := aspherical
  exact CWComplexes.cw_compact_connected_aspherical_torsionFree

theorem not_dimAtMostOne : ¬DimAtMostOneSpace CWKleinBottle := by
  have := cwComplexSpace
  have := euler
  intro h
  exact nonabelian CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1

theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace CWKleinBottle := by
  intro h
  obtain ⟨x, hx, _⟩ := first_homology_torsion
  exact hx (h.out.elim _ _)

end TopologyByExample.CWKleinBottle

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CWSuspendedPlane
section _Consolidated_003

/-!
# Suspension of the real projective plane

Suspension moves integral torsion up one degree, while the two cones
form an open cover giving simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWManifolds CWComplexes CWSuspension

/-- The unreduced suspension of the real projective plane. -/
abbrev SuspendedPlane := CWSuspension RealProjectivePlane

theorem CWSuspension.not_free {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [PathConnectedSpace X] (hx : ¬TorsionFreeHomologySpace X) :
    ¬TorsionFreeHomologySpace (CWSuspension X) := by
  intro h
  apply hx
  refine ⟨fun n x k hk he ↦ ?_⟩
  cases n with
  | zero =>
    let e : SingularHomology ℤ X 0 ≃ₗ[ℤ] ℤ :=
      pathConnectedSingularHomologyZeroEquiv ℤ
    have hs := congrArg e he
    rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
    apply e.injective
    rw [map_zero]
    exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hk)
  | succ n =>
    let e := (shift (X := X) ℤ (Nat.succ_pos n)).symm
    apply e.injective
    rw [map_zero]
    exact h.out _ _ k hk (by rw [← map_nsmul, he, map_zero])

namespace SuspendedPlane

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

theorem nonempty : Nonempty SuspendedPlane := inferInstance

theorem compact : CompactSpace SuspendedPlane := inferInstance

theorem cwComplexSpace : CWComplexSpace SuspendedPlane := by
  obtain ⟨c⟩ := realProjectivePlane_cwComplexSpace.cw
  let := c
  exact CWSuspension.cw

theorem simply : SimplyConnectedSpace SuspendedPlane := CWSuspension.simplyConnected

attribute [local instance] simply

theorem connected : PreconnectedSpace SuspendedPlane := inferInstance

theorem trivialFirst : TrivialFirstHomologySpace SuspendedPlane :=
  simplyConnected_trivialFirstHomology

theorem torsion : ¬TorsionFreeHomologySpace SuspendedPlane :=
  CWSuspension.not_free realProjectivePlane_not_torsionFreeHomology

theorem rational : RationallyAcyclicSpace SuspendedPlane := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  match n with
  | 0 => omega
  | 1 =>
    let := lower_contractible (X := RealProjectivePlane)
    let := upper_contractible (X := RealProjectivePlane)
    let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
      (convex_Ioo (0 : ℝ) 1).contractibleSpace (nonempty_Ioo.mpr zero_lt_one)
    let := (middle (X := RealProjectivePlane)).symm.pathConnectedSpace
    exact mayerVietoris_trivial_H1_of_pathConnected_inter ℚ (open_away 1) (open_away 0) cover
  | n+2 =>
    have := realProjectivePlane_rationallyAcyclic.vanish (n + 1) (Nat.succ_pos n)
    exact (shift ℚ (Nat.succ_pos n)).toEquiv.subsingleton

end SuspendedPlane

namespace CWSuspension

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private def move (e : X ≃ₜ X) (f : I ≃ₜ I) (z : CWSuspension X) :=
  q (e (base z), f (ht z))

private theorem move_q (e : X ≃ₜ X) (f : I ≃ₜ I) (x : X) (t : I) :
    move e f (q (x,t)) = q (e x, f t) := by
  apply (eq_iff _ _ _ _).mpr
  refine ⟨rfl, ?_⟩
  by_cases h0 : t = 0
  · subst t
    exact (PolishSpaces.unitInterval_homeomorph_maps_zero f).imp_right Or.inl
  by_cases h1 : t = 1
  · subst t
    have h := PolishSpaces.unitInterval_homeomorph_maps_zero (unitInterval.symmHomeomorph.trans f)
    change f (unitInterval.symm 0) = 0 ∨ f (unitInterval.symm 0) = 1 at h
    rw [unitInterval.symm_zero] at h
    exact h.imp_right Or.inl
  exact Or.inr (Or.inr (congrArg e (base_q h0 h1)))

private theorem move_cont (e : X ≃ₜ X) (f : I ≃ₜ I) : Continuous (move e f) := by
  apply quotient.continuous_iff.mpr
  rw [show move e f ∘ q = fun p ↦ q (e p.1, f p.2) from funext fun p ↦ move_q e f p.1 p.2]
  fun_prop

/-- The action on the suspension of homeomorphisms of the base and the interval. -/
private def action (e : X ≃ₜ X) (f : I ≃ₜ I) : CWSuspension X ≃ₜ CWSuspension X where
  toFun := move e f
  invFun := move e.symm f.symm
  left_inv z := by obtain ⟨⟨x,t⟩,rfl⟩ := onto z; simp [move_q]
  right_inv z := by obtain ⟨⟨x,t⟩,rfl⟩ := onto z; simp [move_q]
  continuous_toFun := move_cont e f
  continuous_invFun := move_cont e.symm f.symm

theorem not_hfpp (h : ¬ HomeomorphismFixedPointProperty X) :
    ¬ HomeomorphismFixedPointProperty (CWSuspension X) := by
  intro hs
  apply h
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨z,hz⟩ := hs.out (action e unitInterval.symmHomeomorph)
  obtain ⟨⟨x,t⟩,rfl⟩ := onto z
  change move _ _ _ = _ at hz
  rw [move_q,eq_iff] at hz
  change unitInterval.symm t = t ∧ _ at hz
  refine ⟨x, ?_⟩
  rcases hz with ⟨ht, h | h | h⟩
  · have h0 := ht.symm.trans h
    simp [h0] at ht
  · have h0 := ht.symm.trans h
    simp [h0] at ht
  · exact h

theorem orbits [Nonempty X] [HomogeneousSpace X] : FinitelyManyOrbitsSpace (CWSuspension X) := by
  obtain ⟨s,hs,hs'⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    HomeoGroups.unitInterval_finitelyManyOrbits
  let a := Classical.arbitrary X
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨(fun t ↦ q (a,t)) '' s, hs.image _, fun z ↦ ?_⟩
  obtain ⟨⟨x,t⟩,rfl⟩ := onto z
  obtain ⟨b,hb,f,hf⟩ := hs' t
  obtain ⟨e,he⟩ := HomogeneousSpace.out a x
  refine ⟨q (a,b), ⟨b,hb,rfl⟩, action e f, ?_⟩
  change move e f _ = _
  rw [move_q, he, hf]

end CWSuspension
namespace CWSuspension

private theorem torsionCompl {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d)
    (hc : ContractibleSpace ({ca.center}ᶜ : Set Y)) (n : ℕ) (hn : 1 ≤ n)
    (x : SingularHomology ℤ Y (n + 1)) (r : ℕ) (hr : r ≠ 0) (hx : r • x = 0) : x = 0 := by
  let U : Set Y := {ca.center}ᶜ
  let V : Set Y := Aᶜ
  have hU : IsOpen U := isClosed_singleton.isOpen_compl
  have hV : IsOpen V := ca.isClosed_A.isOpen_compl
  have hUV : U ∪ V = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y = ca.center
    · subst hy; exact Or.inr ca.center_mem_compl
    · exact Or.inl hy
  have : ContractibleSpace (V : Set Y) := ca.openCell_contractible
  let e := mayerVietorisIsoOfContractibleCover ℤ hU hV hUV hn
  apply e.injective
  rw [map_zero]
  cases d with
  | zero =>
    have : IsEmpty (U ∩ V : Set Y) := by
      refine ⟨fun ⟨y,hy,hv⟩ ↦ hy ?_⟩
      exact ca.compl_eq_singleton_zero ▸ hv
    exact @Subsingleton.elim _ (isEmpty_singularHomology_subsingleton ℤ n) _ _
  | succ k =>
    let f : SingularHomology ℤ (U ∩ V : Set Y) n ≃ₗ[ℤ] SingularHomology ℤ (EuclSphere k) n :=
      (Homeomorph.singularHomologyEquiv ℤ ca.interHomeomorphPuncturedBall n).trans <|
        (homotopyEquivSingularHomologyEquiv ℤ (puncturedBallHomotopyEquivSphere k) n).trans
          (Homeomorph.singularHomologyEquiv ℤ (piSphereHomeomorphEuclSphere k) n)
    apply f.injective
    rw [map_zero]
    by_cases hk : k = 0
    · subst k
      have : Subsingleton (SingularHomology ℤ Bool n) :=
        totallyDisconnected_singularHomology_subsingleton ℤ hn
      have : Subsingleton (SingularHomology ℤ (EuclSphere 0) n) :=
        (Homeomorph.singularHomologyEquiv ℤ euclSphereZeroHomeomorphBool n).toEquiv.subsingleton
      exact Subsingleton.elim _ _
    by_cases he : n = k
    · subst k
      let g := singularHomologyEuclSphereTopEquiv ℤ n hn
      have hh := congrArg (fun y ↦ g (f (e y))) hx
      simp only [map_nsmul, map_zero, nsmul_eq_mul] at hh
      apply g.injective
      rw [map_zero]
      exact (mul_eq_zero.mp hh).resolve_left (by exact_mod_cast hr)
    have := singularHomology_euclSphere_subsingleton ℤ k (by omega) n (by omega) he
    exact Subsingleton.elim _ _

private theorem free {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [SimplyConnectedSpace X] [h : CWComplexSpace X] [HomogeneousSpace X]
    (p : X) (hp : ContractibleSpace ({p}ᶜ : Set X)) : TorsionFreeHomologySpace X := by
  classical
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  have hfin : Finite (Σ n, hCW.cell n) :=
    (Topology.CWComplex.finite_iff_finite_cells).mp cw_compact_finiteCells
  have : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, hCW.cell n)), cwOpenCell c.1 c.2) = Set.univ := by
    have hEq : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = Set.univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (Set.univ : Set X))
    ext x
    simp only [Finset.mem_univ, Set.iUnion_true, Set.mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [hEq]; trivial
    simp only [Set.mem_iUnion] at hx ⊢
    obtain ⟨n, i, hxi⟩ := hx
    exact ⟨⟨n, i⟩, hxi⟩
  let S : Finset (Σ n, hCW.cell n) := Finset.univ
  have hne : S.Nonempty := by
    have hp' : p ∈ ⋃ c ∈ S, cwOpenCell c.1 c.2 := by unfold S; rw [hall]; trivial
    obtain ⟨c,hc,_⟩ := mem_iUnion₂.mp hp'
    exact ⟨c,hc⟩
  obtain ⟨c,_,_,_,⟨ca⟩⟩ := cw_peel_max_cell S hne (by unfold S; rw [hall]; exact isClosed_univ)
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  obtain ⟨f,hf⟩ := HomogeneousSpace.out (e ca.center) p
  let g := e.trans f
  let j : ({ca.center}ᶜ : Set ↥(⋃ c ∈ S, cwOpenCell c.1 c.2)) ≃ₜ ({p}ᶜ : Set X) :=
    g.subtype (fun y ↦ by
      change y ≠ ca.center ↔ g y ≠ p
      rw [← show g ca.center = p from hf, g.injective.ne_iff])
  have hc := j.contractibleSpace_iff.mpr hp
  refine ⟨fun n x r hr hx ↦ ?_⟩
  match n with
  | 0 =>
    let k : SingularHomology ℤ X 0 ≃ₗ[ℤ] ℤ := pathConnectedSingularHomologyZeroEquiv ℤ
    have hs := congrArg k hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
    apply k.injective
    rw [map_zero]
    exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hr)
  | 1 => exact (simplyConnected_trivialFirstHomology (X := X)).out.elim x 0
  | n+2 =>
    let k := (Homeomorph.singularHomologyEquiv ℤ e (n + 2)).symm
    apply k.injective
    rw [map_zero]
    exact torsionCompl ca hc (n + 1) (Nat.succ_pos n) _ r hr (by rw [← map_nsmul,hx,map_zero])

end CWSuspension

theorem CWSuspension.not_homogeneous {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [PathConnectedSpace X] [CWComplexSpace (CWSuspension X)] (hx : ¬TorsionFreeHomologySpace X) :
    ¬HomogeneousSpace (CWSuspension X) := by
  have := CWSuspension.simplyConnected (X := X)
  intro h
  let p : CWSuspension X := q (Classical.arbitrary X, 0)
  have he : ({p}ᶜ : Set (CWSuspension X)) = away 0 := by
    ext z
    obtain ⟨⟨x,t⟩,rfl⟩ := onto z
    change q (x,t) ≠ q (_,0) ↔ t ≠ 0
    by_cases ht : t = 0 <;> simp [eq_iff, ht]
  exact CWSuspension.not_free hx (CWSuspension.free p (by rw [he]; exact upper_contractible))

namespace SuspendedPlane

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous simply cwComplexSpace

theorem orbits : FinitelyManyOrbitsSpace SuspendedPlane := CWSuspension.orbits

theorem nonhomogeneous : ¬HomogeneousSpace SuspendedPlane := by
  have := realProjectivePlane_rationallyAcyclic.pathConnected
  exact CWSuspension.not_homogeneous realProjectivePlane_not_torsionFreeHomology

end SuspendedPlane
end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CWTheta
section _Consolidated_004

/-!
# The theta graph

Three parallel edges join two vertices. Reversing the endpoints and cyclically
permuting the edges gives a fixed-point-free homeomorphism. Collapsing one
edge gives the homotopy type of a bouquet of two circles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set
open scoped unitInterval

namespace TopologyByExample

open CWComplexes FinGraph

/-- The multigraph with three edges, all directed from `false` to `true`. -/
abbrev theta : FinGraph where
  V := Bool
  E := Fin 3
  src _ := false
  tgt _ := true

/-- The geometric realization of the theta graph. -/
abbrev ThetaGraph := theta.Space

namespace ThetaGraph

instance : Nonempty ThetaGraph := ⟨.vtx false⟩

/-- The two vertices and three open edges give a CW decomposition. -/
theorem cwComplexSpace : CWComplexSpace ThetaGraph := theta.cwComplexSpace

/-- The theta graph is a finite union of compact arcs. -/
theorem compactSpace : CompactSpace ThetaGraph := inferInstance

/-- The theta graph has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace ThetaGraph := theta.dimAtMostOneSpace

/-- All three closed edges meet at the initial vertex. -/
theorem preconnectedSpace : PreconnectedSpace ThetaGraph := by
  have h : (⋃ e, range (theta.edge e)) = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v =>
      apply mem_iUnion.mpr
      refine ⟨(0 : Fin 3), ?_⟩
      change Bool at v
      cases v
      · exact ⟨0, edge_zero _⟩
      · exact ⟨1, edge_one _⟩
    | edgePt e r =>
      exact mem_iUnion.mpr ⟨e, ⟨r.val, r.property.1.le, r.property.2.le⟩,
        edge_of_mem_Ioo e r.property.1 r.property.2⟩
  constructor
  rw [← h]
  exact isPreconnected_iUnion ⟨.vtx false, mem_iInter.mpr fun e ↦ ⟨0, edge_zero e⟩⟩
    (fun e ↦ isPreconnected_range (continuous_edge e))

/-- A spanning tree has one edge, leaving two independent generators. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace ThetaGraph := by
  have : PreconnectedSpace theta.Space := preconnectedSpace
  have : Nonempty theta.V := ⟨false⟩
  obtain ⟨_, ⟨h⟩⟩ := FinGraph.homotopyEquiv_bouquet_card _ theta rfl
  have hr : Fintype.card theta.E + 1 - Fintype.card theta.V = 2 := by decide
  rw [hr] at h
  exact fun ha ↦ Bouquet.not_abelianFundamentalGroupSpace
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv h).mp ha)

private def turn (p : Equiv.Perm (Fin 3)) : ThetaGraph → ThetaGraph
  | .vtx v => .vtx (!v)
  | .edgePt e r => .edgePt (p e) ⟨1 - r.val, sub_pos.mpr r.property.2,
      sub_lt_self _ r.property.1⟩

private lemma turn_edge (p : Equiv.Perm (Fin 3)) (e : theta.E) :
    turn p ∘ theta.edge e = theta.edge (p e) ∘ unitInterval.symm := by
  ext t
  simp only [Function.comp_apply]
  rcases unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
  · rw [edge_zero, unitInterval.symm_zero, edge_one]
    rfl
  · rw [edge_one, unitInterval.symm_one, edge_zero]
    rfl
  · rw [edge_of_mem_Ioo e h0 h1,
      edge_of_mem_Ioo (G := theta) (p e) (t := unitInterval.symm t)
        (sub_pos.mpr h1) (sub_lt_self 1 h0)]
    rfl

private lemma turn_inverse (p : Equiv.Perm (Fin 3)) :
    Function.LeftInverse (turn p.symm) (turn p) := by
  intro x
  cases x with
  | vtx v => simp [turn]
  | edgePt e r =>
    simp only [turn, Equiv.symm_apply_apply, Space.edgePt.injEq, true_and]
    exact Subtype.ext (sub_sub_cancel 1 r.val)

private def turnHomeomorph (p : Equiv.Perm (Fin 3)) : ThetaGraph ≃ₜ ThetaGraph where
  toFun := turn p
  invFun := turn p.symm
  left_inv := turn_inverse p
  right_inv := turn_inverse p.symm
  continuous_toFun := (FinGraph.continuous_iff _).mpr fun e ↦ by
    rw [turn_edge]
    exact (continuous_edge _).comp unitInterval.continuous_symm
  continuous_invFun := (FinGraph.continuous_iff _).mpr fun e ↦ by
    rw [turn_edge]
    exact (continuous_edge _).comp unitInterval.continuous_symm

/-- Swap the vertices while rotating the three edges. No open edge maps to itself. -/
theorem exists_swapping :
    ∃ e : ThetaGraph ≃ₜ ThetaGraph, e (.vtx false) = .vtx true ∧ e (.vtx true) = .vtx false ∧
      ∀ x, e x ≠ x := by
  let p := Equiv.addRight (1 : Fin 3)
  refine ⟨turnHomeomorph p, rfl, rfl, fun x hx ↦ ?_⟩
  change turn p x = x at hx
  cases x with
  | vtx v => cases v <;> cases hx
  | edgePt e r =>
    have hne : ∀ a : Fin 3, p a ≠ a := by decide
    exact hne e (Space.edgePt.inj hx).1

/-- A simultaneous swap of vertices and rotation of edges has no fixed point. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty ThetaGraph := by
  intro h
  obtain ⟨e, _, _, he⟩ := exists_swapping
  obtain ⟨x, hx⟩ := h.out e
  exact he x hx

end ThetaGraph

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CWThetaProducts
section _Consolidated_005

/-!
# Finite graph products containing an open half-strip

An open copy of a half-strip contains a closed square and exhibits both interior
and boundary points. Apply these two obstructions to the cylinder on the theta graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.CWComplexes

open TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- A Hausdorff space containing an open half-strip has dimension greater than one and
cannot be homogeneous. -/
theorem halfStrip_obstructions {X : Type*} [TopologicalSpace X] [T2Space X]
    {f : Ioo (0 : ℝ) 1 × Ico (0 : ℝ) 1 → X} (hf : IsOpenEmbedding f) :
    ¬DimAtMostOneSpace X ∧ ¬HomogeneousSpace X := by
  constructor
  · intro hdim
    let a : I → Ioo (0 : ℝ) 1 := fun t ↦
      ⟨(t.val + 1) / 3, by linarith [t.property.1], by linarith [t.property.2]⟩
    let b : I → Ico (0 : ℝ) 1 := fun t ↦ ⟨(a t).val, (a t).property.1.le, (a t).property.2⟩
    have ha : Continuous a :=
      ((continuous_subtypeVal.add continuous_const).div_const _).subtype_mk _
    have hb : Continuous b := (continuous_subtypeVal.comp ha).subtype_mk _
    have hai : Injective a := by
      intro t u h
      have he : (t.val + 1) / 3 = (u.val + 1) / 3 := congrArg Subtype.val h
      exact Subtype.ext (by linarith)
    have hbi : Injective b :=
      fun _ _ h ↦ hai (Subtype.ext (congrArg (Subtype.val : Ico (0 : ℝ) 1 → ℝ) h))
    have hsq : IsClosedEmbedding (f ∘ Prod.map a b) :=
      (hf.continuous.comp (ha.prodMap hb)).isClosedEmbedding
        (hf.injective.comp (hai.prodMap hbi))
    exact PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
      (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding hsq)
  · intro hhom
    let x : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let y : Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let z : Ico (0 : ℝ) 1 := ⟨0, le_rfl, zero_lt_one⟩
    have hi : IsOpenEmbedding
        (Prod.map (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (id : Ico (0 : ℝ) 1 → _)) :=
      isOpen_Ioo.isOpenEmbedding_subtypeVal.prodMap IsOpenEmbedding.id
    have hlocal (q : Ico (0 : ℝ) 1) :
        HasNullHomotopicPuncturedLoops X (f (x, q)) ↔
          HasNullHomotopicPuncturedLoops (ℝ × Ico (0 : ℝ) 1) (x.val, q) :=
      (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding hf (x, q)).symm.trans
        (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding hi (x, q))
    obtain ⟨e, he⟩ := hhom.out (f (x, z)) (f (x, y))
    have h := hasNullHomotopicPuncturedLoops_of_homeomorph e
      ((hlocal z).mpr (closedHalfPlane_boundary_loops x.val))
    rw [he] at h
    exact closedHalfPlane_interior_not_loops x.val y (by norm_num [y]) ((hlocal y).mp h)

namespace FinGraph

variable {G : FinGraph} {e : G.E}

/-- A closed edge with distinct endpoints is an embedded interval. -/
theorem isEmbedding_edge (hne : G.src e ≠ G.tgt e) : IsEmbedding (G.edge e) := by
  refine ((continuous_edge e).isClosedEmbedding ?_).isEmbedding
  intro t u h
  rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩ <;>
    rcases unitInterval_cases u with rfl | rfl | ⟨hu, hu'⟩ <;>
    simp_all only [edge_zero, edge_one, Space.vtx.injEq, Ne.symm hne,
      edge_of_mem_Ioo, Space.edgePt.injEq, true_and, Subtype.mk.injEq]
  all_goals first | exact Subtype.ext h | cases h

/-- An open edge with distinct endpoints is an open copy of the open unit interval. -/
theorem isOpenEmbedding_edgePt (hne : G.src e ≠ G.tgt e) :
    IsOpenEmbedding (Space.edgePt (G := G) e) := by
  have he : Space.edgePt (G := G) e = G.edge e ∘ Set.inclusion Ioo_subset_Icc_self :=
    funext fun r ↦
      (edge_of_mem_Ioo e (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
        r.property.1 r.property.2).symm
  refine ⟨by rw [he]; exact (isEmbedding_edge hne).comp (.inclusion _), ?_⟩
  convert isOpen_openEdge e using 1
  ext x
  simp [openEdge, eq_comm]

end FinGraph

private theorem theta_interval_obstructions :
    ¬DimAtMostOneSpace (ThetaGraph × I) ∧ ¬HomogeneousSpace (ThetaGraph × I) := by
  have h : IsOpenEmbedding (Set.inclusion (Ico_subset_Icc_self : Ico (0 : ℝ) 1 ⊆ Icc 0 1)) := by
    apply IsOpenEmbedding.inclusion
    have he : (Subtype.val : I → ℝ) ⁻¹' Ico (0 : ℝ) 1 =
        (Subtype.val : I → ℝ) ⁻¹' Iio 1 := by
      ext t
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨t.property.1, h⟩⟩
    rw [he]
    exact isOpen_Iio.preimage continuous_subtypeVal
  exact halfStrip_obstructions
    ((FinGraph.isOpenEmbedding_edgePt (G := theta) (e := 0) (by decide)).prodMap h)

/-- The cylinder over the theta graph contains a closed square. -/
theorem theta_interval_not_dimAtMostOne : ¬DimAtMostOneSpace (ThetaGraph × I) :=
  theta_interval_obstructions.1

/-- Boundary and interior points of an open half-strip lie in distinct orbits. -/
theorem theta_interval_not_homogeneous : ¬HomogeneousSpace (ThetaGraph × I) :=
  theta_interval_obstructions.2

end TopologyByExample.CWComplexes

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CWThetaProductsCircle
section _Consolidated_006

/-!
# The product of a circle with a figure-eight with a tail

The tail supplies a half-open interval chart. Its product with an open arc of
the circle distinguishes boundary from interior points. The homotopy type is
that of the product of the circle with the figure-eight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWComplexes FinGraph

/-- A stem directed from its free end to the common vertex of two loops. -/
abbrev tailedBouquet : FinGraph where
  V := Bool
  E := Fin 3
  src e := decide (e ≠ 0)
  tgt _ := true

/-- A figure-eight with a closed interval attached at the common vertex. -/
abbrev TailedFigureEight := tailedBouquet.Space

namespace TailedFigureEight

instance : Nonempty TailedFigureEight := ⟨.vtx true⟩

/-- Two vertices, two loops, and a stem give a finite CW decomposition. -/
theorem cwComplexSpace : CWComplexSpace TailedFigureEight := tailedBouquet.cwComplexSpace

/-- Each closed edge is compact. -/
theorem compactSpace : CompactSpace TailedFigureEight := inferInstance

/-- The tailed figure-eight has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace TailedFigureEight :=
  tailedBouquet.dimAtMostOneSpace

/-- The three edges have a common endpoint. -/
theorem preconnectedSpace : PreconnectedSpace TailedFigureEight := by
  have h : (⋃ e, range (tailedBouquet.edge e)) = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v =>
      refine mem_iUnion.mpr ⟨(0 : Fin 3), ?_⟩
      cases v
      · exact ⟨0, edge_zero _⟩
      · exact ⟨1, edge_one _⟩
    | edgePt e r =>
      exact mem_iUnion.mpr ⟨e, ⟨r.val, r.property.1.le, r.property.2.le⟩,
        edge_of_mem_Ioo e r.property.1 r.property.2⟩
  constructor
  rw [← h]
  exact isPreconnected_iUnion ⟨.vtx true, mem_iInter.mpr fun e ↦ ⟨1, edge_one e⟩⟩
    (fun e ↦ isPreconnected_range (continuous_edge e))

private theorem homotopyType : Nonempty (ContinuousMap.HomotopyEquiv TailedFigureEight
    FigureEight) := by
  have : PreconnectedSpace TailedFigureEight := preconnectedSpace
  have : Nonempty tailedBouquet.V := ⟨false⟩
  obtain ⟨_, ⟨h⟩⟩ := FinGraph.homotopyEquiv_bouquet_card _ tailedBouquet rfl
  have hr : Fintype.card tailedBouquet.E + 1 - Fintype.card tailedBouquet.V = 2 := by decide
  rw [hr] at h
  exact ⟨h.trans (bouquetCongr finTwoEquiv).toHomotopyEquiv⟩

/-- Collapsing the stem leaves two free generators. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace TailedFigureEight := by
  obtain ⟨h⟩ := homotopyType
  exact fun ha ↦ FigureEight.not_abelianFundamentalGroupSpace
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv h).mp ha)

/-- The common vertex of the two loops is the only branch point. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty TailedFigureEight := by
  refine ⟨fun f ↦ ⟨.vtx true, ?_⟩⟩
  have h := HasThreeWaySplit.of_homeomorph f
    (FinGraph.hasThreeWaySplit_vtx_of_three_le_deg (G := tailedBouquet) (v := true) (by decide))
  generalize f (.vtx true) = z at h ⊢
  cases z with
  | edgePt e r => exact (FinGraph.not_hasThreeWaySplit_edgePt e r h).elim
  | vtx v =>
    cases v
    · obtain ⟨U, hU, hv, hs⟩ := h
      obtain ⟨V, hV, hv', hVU, hc⟩ := FinGraph.hasLocalConnectedPuncturedNbhd_vtx_of_deg_eq_one
        (G := tailedBouquet) (v := false) (by decide) U hU hv
      obtain ⟨A, B, C, hA, hB, hC, hAB, hAC, hBC, hcov, ⟨x, hx, hxA⟩, ⟨y, hy, hyB⟩, _⟩ :=
        hs V hV hv' hVU
      exfalso
      rcases isConnected_subset_of_triple_open hc hA hB hC hAB hAC hBC hcov with ha | hb | hC'
      · exact disjoint_left.mp hAB (ha hy) hyB
      · exact disjoint_left.mp hAB hxA (hb hx)
      · exact disjoint_left.mp hAC hxA (hC' hx)
    · rfl

private lemma stem_open :
    IsOpenEmbedding (tailedBouquet.edge 0 ∘
      Set.inclusion (Ico_subset_Icc_self : Ico (0 : ℝ) 1 ⊆ Icc 0 1)) := by
  have he := isEmbedding_edge (G := tailedBouquet) (e := 0) (by decide)
  refine ⟨he.comp (.inclusion _), ?_⟩
  rw [FinGraph.isOpen_iff]
  intro e
  by_cases he0 : e = 0
  · subst e
    have hr : tailedBouquet.edge 0 ⁻¹' range (tailedBouquet.edge 0 ∘
        Set.inclusion (Ico_subset_Icc_self : Ico (0 : ℝ) 1 ⊆ Icc 0 1)) =
        (Subtype.val : I → ℝ) ⁻¹' Iio 1 := by
      ext t
      constructor
      · rintro ⟨r, hr⟩
        rw [← he.injective hr]
        exact r.property.2
      · intro ht
        exact ⟨⟨t.val, t.property.1, ht⟩, rfl⟩
    rw [hr]
    exact isOpen_Iio.preimage continuous_subtypeVal
  · convert isOpen_empty using 1
    apply eq_empty_of_forall_notMem
    rintro t ⟨r, hr⟩
    let u : I := ⟨r.val, r.property.1, r.property.2.le⟩
    change tailedBouquet.edge 0 u = tailedBouquet.edge e t at hr
    have hs : tailedBouquet.src e = true := by simp [tailedBouquet, he0]
    have ht : tailedBouquet.tgt e = true := rfl
    have hcases : tailedBouquet.edge 0 u = .vtx false ∨
        ∃ s, tailedBouquet.edge 0 u = .edgePt 0 s := by
      rcases unitInterval_cases u with h | h | ⟨h0, h1⟩
      · left
        rw [h, edge_zero]
        rfl
      · exact (r.property.2.ne (congrArg Subtype.val h)).elim
      · exact Or.inr ⟨_, edge_of_mem_Ioo _ h0 h1⟩
    rcases unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
    · rw [edge_zero, hs] at hr
      rcases hcases with h | ⟨_, h⟩ <;> rw [h] at hr <;> cases hr
    · rw [edge_one, ht] at hr
      rcases hcases with h | ⟨_, h⟩ <;> rw [h] at hr <;> cases hr
    · rw [edge_of_mem_Ioo e h0 h1] at hr
      rcases hcases with h | ⟨_, h⟩
      · rw [h] at hr
        cases hr
      · rw [h] at hr
        exact he0 (Space.edgePt.inj hr).1.symm

private theorem obstructions :
    ¬DimAtMostOneSpace (Circle × TailedFigureEight) ∧
      ¬HomogeneousSpace (Circle × TailedFigureEight) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  have hi : IsOpenEmbedding (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) :=
    isOpen_Ioo.isOpenEmbedding_subtypeVal
  exact halfStrip_obstructions
    ((e.isOpenEmbedding.comp (OnePoint.isOpenEmbedding_coe.comp hi)).prodMap stem_open)

/-- The product contains a closed square. -/
theorem circle_not_dimAtMostOne : ¬DimAtMostOneSpace (Circle × TailedFigureEight) :=
  obstructions.1

/-- The product has both boundary and interior points of a half-strip. -/
theorem circle_not_homogeneous : ¬HomogeneousSpace (Circle × TailedFigureEight) :=
  obstructions.2

/-- The first homology contains the first homology of the figure-eight. -/
theorem circle_not_trivialFirstHomology :
    ¬TrivialFirstHomologySpace (Circle × TailedFigureEight) := by
  intro hh
  have : Subsingleton (SingularHomology ℤ (Circle × TailedFigureEight) 1) := hh.out
  have h := (singularHomologyCircleProdSuccEquiv ℤ TailedFigureEight 0).symm.toEquiv.subsingleton
  have h₁ : TrivialFirstHomologySpace TailedFigureEight :=
    ⟨⟨fun a b ↦ congrArg Prod.fst (@Subsingleton.elim _ h (a, 0) (b, 0))⟩⟩
  obtain ⟨e⟩ := homotopyType
  exact FigureEight.not_trivialFirstHomologySpace
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h₁)

/-- The circle product splitting preserves torsion-free homology. -/
theorem circle_torsionFreeHomology : TorsionFreeHomologySpace (Circle × TailedFigureEight) := by
  obtain ⟨h⟩ := homotopyType
  have : TorsionFreeHomologySpace FigureEight := FigureEight.torsionFreeHomologySpace
  exact (torsionFreeHomologySpace_iff_of_homotopyEquiv
    ((ContinuousMap.HomotopyEquiv.refl Circle).prodCongr h)).mpr
      (circleProd_torsionFreeHomology FigureEight)

/-- The Betti numbers of the circle product have alternating sum zero. -/
theorem circle_eulerCharacteristicZero :
    EulerCharacteristicZeroSpace (Circle × TailedFigureEight) := by
  obtain ⟨h⟩ := homotopyType
  apply (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    ((ContinuousMap.HomotopyEquiv.refl Circle).prodCongr h)).mpr
  apply circleProd_eulerCharacteristicZero FigureEight (N := 2)
  · exact fun _ hn ↦ Bouquet.singularHomology_ge_two_subsingleton ℚ hn
  · intro n
    match n with
    | 0 => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
    | 1 =>
      apply Module.finite_of_finrank_pos
      rw [Bouquet.finrank_singularHomology_rat_one_figureEight]
      decide
    | k + 2 =>
      have : Subsingleton (SingularHomology ℚ FigureEight (k + 2)) :=
        Bouquet.singularHomology_ge_two_subsingleton ℚ (by omega)
      infer_instance

end TailedFigureEight

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.CWThetaProductsStick
section _Consolidated_007

/-!
# Stick attachments to products of graphs

The product of two nontrivial connected finite graphs has no cut points, so
every homeomorphism of a stick attachment fixes the point of attachment.
Product stabilizers give a finite set of orbit representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphStick

open CWComplexes CWManifolds

section General

variable (X : Type) [TopologicalSpace X] [h : CWComplexSpace X] [Nonempty X]

/-- Choose a vertex of a CW structure for the attachment. -/
def point : X :=
  let cw := Classical.choice h.cw
  cw.map 0 (Classical.choice (cwComplex_exists_zeroCell cw (Classical.arbitrary X))) 0

/-- A stick attached at a chosen vertex is a CW-complex. -/
theorem point_cw : CWComplexSpace (CWStick X (point X)) := by
  have := h.t2
  exact cwStick_cwComplexSpace_of_zeroCell (Classical.choice h.cw)
    (Classical.choice (cwComplex_exists_zeroCell _ (Classical.arbitrary X)))

end General

section Product

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] [T2Space Y] [PathConnectedSpace X] [PathConnectedSpace Y]
  [Nontrivial X] [Nontrivial Y] {p : X × Y}

/-- All homeomorphisms of a stick attached to a nontrivial product fix its gluing point. -/
theorem fixes (h : CWStick (X × Y) p ≃ₜ CWStick (X × Y) p) : h WedgeAt.glue = WedgeAt.glue :=
  cwStick_homeo_fixes_glue_of_noCutPoints (fun q ↦ prod_compl_singleton_isPreconnected q.1 q.2) h

/-- The gluing point cannot be taken to the tip. -/
theorem not_homogeneous : ¬HomogeneousSpace (CWStick (X × Y) p) := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out WedgeAt.glue cwStickTip
  rw [fixes h] at hh
  exact zero_ne_one (WedgeAt.inr_injective (WedgeAt.inr_base.trans hh))

omit [T2Space X] [T2Space Y] [PathConnectedSpace X] [PathConnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] in
/-- The point stabilizer of a pair contains both factor stabilizers. -/
theorem orbits [CWComplexSpace X] [CWComplexSpace Y] [CompactSpace X] [CompactSpace Y]
    [DimAtMostOneSpace X] [DimAtMostOneSpace Y] :
    FinitelyManyOrbitsSpace (CWStick (X × Y) p) :=
  ((finiteStabilizerOrbits_of_dimAtMostOne p.1).prod
    (finiteStabilizerOrbits_of_dimAtMostOne p.2)).stick

end Product

attribute [local instance] ThetaGraph.cwComplexSpace ThetaGraph.dimAtMostOneSpace
  ThetaGraph.preconnectedSpace TailedFigureEight.cwComplexSpace
  TailedFigureEight.dimAtMostOneSpace TailedFigureEight.preconnectedSpace
  unitInterval_cwComplexSpace unitInterval_dimAtMostOne circle_cwComplexSpace
  circle_dimAtMostOne PolishSpaces.unitInterval_contractible Circle.nontrivial

local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace TailedFigureEight := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected

local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : Nontrivial TailedFigureEight := ⟨.vtx false, .vtx true, by simp⟩
local instance : CWComplexSpace (ThetaGraph × I) := prod_cwComplex_of_locallyCompact_left
local instance : CWComplexSpace (Circle × TailedFigureEight) :=
  prod_cwComplex_of_locallyCompact_left

/-- Cylinder on the theta graph with an interval attached at a vertex. -/
abbrev Cylinder := CWStick (ThetaGraph × I) (point (ThetaGraph × I))

/-- Product of the circle and the tailed figure-eight with an interval attached at a vertex. -/
abbrev Loops := CWStick (Circle × TailedFigureEight) (point (Circle × TailedFigureEight))

private theorem theta_not_contractible : ¬ContractibleSpace ThetaGraph := by
  intro h
  have := contractible_simplyConnected (X := ThetaGraph)
  exact ThetaGraph.not_abelianFundamentalGroupSpace simplyConnected_abelianFundamentalGroup

namespace Cylinder

/-- The new interval contributes a vertex and an edge. -/
theorem cw : CWComplexSpace Cylinder := point_cw (ThetaGraph × I)

/-- The product and the attached interval are compact. -/
theorem compact : CompactSpace Cylinder := cwStick_compactSpace

/-- The interval meets the connected product. -/
theorem connected : PreconnectedSpace Cylinder :=
  (cwStick_connectedSpace (x₀ := point (ThetaGraph × I))).toPreconnectedSpace

/-- The fundamental group has a nonabelian factor. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Cylinder :=
  fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace (prod_abelianFundamentalGroup_iff.mp
    (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- Both graphs have torsion-free fundamental groups. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Cylinder :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup,
      cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup⟩)

/-- The product is aspherical, and the stick retracts. -/
theorem aspherical : AsphericalSpace Cylinder :=
  cwStick_aspherical_iff.mpr (prod_aspherical_iff.mpr
    ⟨cw_compact_connected_dimAtMostOne_aspherical, cw_compact_connected_dimAtMostOne_aspherical⟩)

/-- First homology detects a cycle in the product. -/
theorem first : ¬TrivialFirstHomologySpace Cylinder := by
  intro h
  have : TrivialFirstHomologySpace ThetaGraph :=
    prod_trivialFirstHomology_iff_of_contractible_right.mp (cwStick_trivialFirstHomology_iff.mp h)
  exact theta_not_contractible
    (cw_compact_connected_dimAtMostOne_trivialH1_contractible (not_subsingleton ThetaGraph))

/-- Attaching the stick preserves torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace Cylinder := by
  exact cwStick_torsionFreeHomology_iff.mpr
    (prod_torsionFreeHomology_iff_of_contractible_right.mpr
      cw_compact_dimAtMostOne_torsionFreeHomology)

/-- The Euler characteristic is inherited from the product. -/
theorem euler : ¬EulerCharacteristicZeroSpace Cylinder := by
  intro h
  have : EulerCharacteristicZeroSpace ThetaGraph :=
    prod_eulerCharacteristicZero_iff_of_contractible_right.mp
      (cwStick_eulerCharacteristicZero_iff.mp h)
  exact ThetaGraph.not_abelianFundamentalGroupSpace
    cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1

/-- A fixed-point-free map extends via the retraction. -/
theorem noFpp : ¬FixedPointProperty Cylinder :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    (cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty
      theta_not_contractible (not_subsingleton ThetaGraph)))

/-- The product contains a closed square. -/
theorem dimension : ¬DimAtMostOneSpace Cylinder :=
  cwStick_not_dimAtMostOne CWComplexes.theta_interval_not_dimAtMostOne

/-- The attachment point is fixed by all homeomorphisms. -/
theorem hfpp : HomeomorphismFixedPointProperty Cylinder := ⟨fun h ↦ ⟨_, fixes h⟩⟩

/-- Attachment point and tip are in different orbits. -/
theorem nonhomogeneous : ¬HomogeneousSpace Cylinder := not_homogeneous

/-- A finite subdivision provides orbit representatives. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Cylinder := orbits

end Cylinder

namespace Loops

/-- The new interval contributes a vertex and an edge. -/
theorem cw : CWComplexSpace Loops := point_cw (Circle × TailedFigureEight)

/-- The product and the attached interval are compact. -/
theorem compact : CompactSpace Loops := cwStick_compactSpace

/-- The interval meets the connected product. -/
theorem connected : PreconnectedSpace Loops :=
  (cwStick_connectedSpace (x₀ := point (Circle × TailedFigureEight))).toPreconnectedSpace

/-- The fundamental group has a nonabelian factor. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Loops :=
  fun h ↦ TailedFigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).2

/-- Both graphs have torsion-free fundamental groups. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Loops :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup,
      cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup⟩)

/-- The product is aspherical, and the stick retracts. -/
theorem aspherical : AsphericalSpace Loops :=
  cwStick_aspherical_iff.mpr (prod_aspherical_iff.mpr
    ⟨cw_compact_connected_dimAtMostOne_aspherical, cw_compact_connected_dimAtMostOne_aspherical⟩)

/-- First homology detects a cycle in the product. -/
theorem first : ¬TrivialFirstHomologySpace Loops := by
  exact fun h ↦ TailedFigureEight.circle_not_trivialFirstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- Attaching the stick preserves torsion-free homology. -/
theorem homology : TorsionFreeHomologySpace Loops := by
  exact cwStick_torsionFreeHomology_iff.mpr TailedFigureEight.circle_torsionFreeHomology

/-- The Euler characteristic is inherited from the product. -/
theorem euler : EulerCharacteristicZeroSpace Loops := by
  exact cwStick_eulerCharacteristicZero_iff.mpr TailedFigureEight.circle_eulerCharacteristicZero

/-- A fixed-point-free map extends via the retraction. -/
theorem noFpp : ¬FixedPointProperty Loops :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    (cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty
      circle_not_contractible (not_subsingleton Circle)))

/-- The product contains a closed square. -/
theorem dimension : ¬DimAtMostOneSpace Loops :=
  cwStick_not_dimAtMostOne TailedFigureEight.circle_not_dimAtMostOne

/-- The attachment point is fixed by all homeomorphisms. -/
theorem hfpp : HomeomorphismFixedPointProperty Loops := ⟨fun h ↦ ⟨_, fixes h⟩⟩

/-- Attachment point and tip are in different orbits. -/
theorem nonhomogeneous : ¬HomogeneousSpace Loops := not_homogeneous

/-- A finite subdivision provides orbit representatives. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Loops := orbits

end Loops

end TopologyByExample.GraphStick

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.CWThetaProductsSurface
section _Consolidated_008

/-!
# Attaching an interval to the sphere and the real projective plane

The point of attachment is fixed by every homeomorphism. The two surfaces differ
on the existence of a fixed-point-free continuous map after attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_stronglyLocallyHomogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : FiniteDimensionalSpace (EuclSphere 2) := PolishSpaces.sphere_finiteDimensional

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

local instance : StronglyLocallyHomogeneousSpace (EuclSphere 2) :=
  cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The sphere with an interval attached at one endpoint. -/
abbrev SphereStick := CWStick (EuclSphere 2) (Classical.choice Sphere.nonempty)

/-- The projective plane with an interval attached at one endpoint. -/
abbrev RP2Stick := CWStick RealProjectivePlane (Classical.choice RealProjectivePlane.nonempty)

namespace RP2Stick

open RealProjectivePlane

private theorem punctured (x : RealProjectivePlane) :
    IsPreconnected ({x}ᶜ : Set RealProjectivePlane) := by
  obtain ⟨p, rfl⟩ := surjective_ofSphere x
  let q : EuclSphere 2 := ⟨-p.val, by simp⟩
  have h : ofSphere ⁻¹' ({ofSphere p}ᶜ : Set RealProjectivePlane) = {p, q}ᶜ := by
    ext z
    simp [ofSphere_eq_iff, q, Subtype.ext_iff]
  rw [← Set.image_preimage_eq ({ofSphere p}ᶜ : Set RealProjectivePlane) surjective_ofSphere, h]
  exact (Sphere.isPreconnected_compl_pair p q).image _ continuous_ofSphere.continuousOn

/-- A loop generating the fundamental group remains nontrivial. -/
theorem notSimply : ¬SimplyConnectedSpace RP2Stick :=
  fun h ↦ realProjectivePlane_not_simplyConnected (cwStick_simplyConnected_iff.mp h)

/-- The fundamental group is cyclic of order two. -/
theorem abelian : AbelianFundamentalGroupSpace RP2Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr realProjectivePlane_abelianFundamentalGroup

/-- The fundamental group is finite. -/
theorem finite : FiniteFundamentalGroupSpace RP2Stick :=
  cwStick_finiteFundamentalGroup_iff.mpr realProjectivePlane_finiteFundamentalGroup

/-- Collapsing the interval preserves rational acyclicity. -/
theorem rational : RationallyAcyclicSpace RP2Stick :=
  cwStick_rationallyAcyclic_iff.mpr realProjectivePlane_rationallyAcyclic

/-- A multiplication would induce one on the projective plane. -/
theorem noHSpace : ¬AdmitsHSpaceStructure RP2Stick :=
  fun h ↦ realProjectivePlane_not_hSpace (cwStick_hSpace_imp h)

/-- Both wedge summands have the fixed-point property. -/
theorem fpp : FixedPointProperty RP2Stick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨PolishSpaces.realProjectivePlane_fixedPointProperty,
      PolishSpaces.unitInterval_fixedPointProperty⟩

/-- The attachment contributes one vertex and one edge. -/
theorem cw : CWComplexSpace RP2Stick := cwStick_cwComplexSpace

/-- A union of two compact sets. -/
theorem compact : CompactSpace RP2Stick := cwStick_compactSpace

/-- The two connected summands meet at the attachment point. -/
theorem connected : PreconnectedSpace RP2Stick :=
  (cwStick_connectedSpace (x₀ := Classical.choice RealProjectivePlane.nonempty)).toPreconnectedSpace

/-- The surface is a closed subspace. -/
theorem dimension : ¬DimAtMostOneSpace RP2Stick :=
  cwStick_not_dimAtMostOne realProjectivePlane_not_dimAtMostOne

/-- Every homeomorphism fixes the point of attachment. -/
theorem nonhomogeneous : ¬HomogeneousSpace RP2Stick :=
  cwStick_not_homogeneous (punctured _)

/-- The punctured surface and open interval are each contained in a single orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace RP2Stick :=
  cwStick_finitelyManyOrbits (punctured _)

end RP2Stick

namespace SphereStick

private theorem punctured (x : EuclSphere 2) :
    IsPreconnected ({x}ᶜ : Set (EuclSphere 2)) := by
  simpa using Sphere.isPreconnected_compl_pair x x

/-- Collapsing the interval preserves simple connectivity. -/
theorem simply : SimplyConnectedSpace SphereStick :=
  cwStick_simplyConnected_iff.mpr sphere_simplyConnected

/-- The second rational homology of the sphere survives. -/
theorem notRational : ¬RationallyAcyclicSpace SphereStick :=
  fun h ↦ sphere_not_rationallyAcyclic (cwStick_rationallyAcyclic_iff.mp h)

/-- The integral homology is that of the sphere. -/
theorem torsionFree : TorsionFreeHomologySpace SphereStick :=
  cwStick_torsionFreeHomology_iff.mpr sphere_torsionFreeHomology

/-- The Euler characteristic remains two. -/
theorem euler : ¬EulerCharacteristicZeroSpace SphereStick :=
  fun h ↦ sphere_not_eulerCharacteristicZero (cwStick_eulerCharacteristicZero_iff.mp h)

/-- A multiplication would induce one on the sphere. -/
theorem noHSpace : ¬AdmitsHSpaceStructure SphereStick :=
  fun h ↦ sphere_not_hSpace (cwStick_hSpace_imp h)

/-- The antipodal map extends to a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty SphereStick :=
  cwStick_not_fixedPointProperty sphere_not_fixedPointProperty

/-- Every homeomorphism fixes the point of attachment. -/
theorem hfpp : HomeomorphismFixedPointProperty SphereStick :=
  cwStick_homeomorphismFixedPointProperty (punctured _)

/-- The attachment contributes one vertex and one edge. -/
theorem cw : CWComplexSpace SphereStick := cwStick_cwComplexSpace

/-- A union of two compact sets. -/
theorem compact : CompactSpace SphereStick := cwStick_compactSpace

/-- The two connected summands meet at the attachment point. -/
theorem connected : PreconnectedSpace SphereStick :=
  (cwStick_connectedSpace (x₀ := Classical.choice Sphere.nonempty)).toPreconnectedSpace

/-- The surface is a closed subspace. -/
theorem dimension : ¬DimAtMostOneSpace SphereStick :=
  cwStick_not_dimAtMostOne sphere_not_dimAtMostOne

/-- Every homeomorphism fixes the point of attachment. -/
theorem nonhomogeneous : ¬HomogeneousSpace SphereStick :=
  cwStick_not_homogeneous (punctured _)

/-- The punctured surface and open interval are each contained in a single orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace SphereStick :=
  cwStick_finitelyManyOrbits (punctured _)

end SphereStick

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.CWThetaProductsTubes
section _Consolidated_009

/-!
# Products of the circle and closed surfaces, with and without an attached interval

The two products are homogeneous. The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_stronglyLocallyHomogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : FiniteDimensionalSpace (EuclSphere 2) := PolishSpaces.sphere_finiteDimensional

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

attribute [local instance] circle_cwComplexSpace Circle.nontrivial sphere_simplyConnected

local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle

private theorem circleRotation : ¬FixedPointProperty Circle := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (1 : Circle)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ a * x) (continuous_const.mul continuous_id)
  exact ha (mul_right_cancel (hx.trans (one_mul x).symm))

section

variable {X : Type} [TopologicalSpace X]

local instance [CWComplexSpace X] : CWComplexSpace (Circle × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] : HomogeneousSpace (Circle × X) :=
  PolishSpaces.prod_homogeneous

local instance [HomogeneousSpace X] [CWComplexSpace X] [CompactSpace X] :
    StronglyLocallyHomogeneousSpace (Circle × X) := by
  have : FiniteDimensionalSpace (Circle × X) := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The product of a circle with the sphere, with an interval attached. -/
abbrev CircleSphereStick := CWStick (Circle × EuclSphere 2) (1, Classical.choice Sphere.nonempty)

namespace CircleSphereStick

/-- Shifting homology up a degree and adding preserves torsion-freeness. -/
theorem torsionFreeProduct : TorsionFreeHomologySpace (Circle × EuclSphere 2) := by
  have := sphere_torsionFreeHomology
  exact circleProd_torsionFreeHomology (EuclSphere 2)

/-- Adjacent Betti numbers contribute with opposite signs. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (Circle × EuclSphere 2) := by
  obtain ⟨h₀, h₁, h₂, h₃⟩ := singularHomologySphereEquiv ℚ
  refine circleProd_eulerCharacteristicZero _ (N := 3) h₃ ?_
  intro n
  match n with
  | 0 => exact Module.Finite.equiv h₀.symm
  | 1 => infer_instance
  | 2 => exact Module.Finite.equiv h₂.symm
  | n + 3 =>
    have := h₃ (n + 3) (by omega)
    infer_instance

/-- The fundamental group is infinite cyclic. -/
theorem torsionFreeGroup : TorsionFreeFundamentalGroupSpace CircleSphereStick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩)

/-- Collapsing the interval preserves torsion-freeness of homology. -/
theorem torsionFree : TorsionFreeHomologySpace CircleSphereStick :=
  cwStick_torsionFreeHomology_iff.mpr torsionFreeProduct

/-- The product and attachment are CW constructions. -/
theorem cw : CWComplexSpace CircleSphereStick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace CircleSphereStick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace CircleSphereStick :=
  (cwStick_connectedSpace
    (x₀ := ((1 : Circle), Classical.choice Sphere.nonempty))).toPreconnectedSpace

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace CircleSphereStick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩)

/-- The circle contributes an infinite cyclic factor. -/
theorem infiniteGroup : ¬FiniteFundamentalGroupSpace CircleSphereStick :=
  fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp
    (cwStick_finiteFundamentalGroup_iff.mp h)).1

/-- The second homotopy group of the surface survives. -/
theorem notAspherical : ¬AsphericalSpace CircleSphereStick :=
  fun h ↦ sphere_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- A multiplication would induce one on the surface. -/
theorem noHSpace : ¬AdmitsHSpaceStructure CircleSphereStick :=
  fun h ↦ sphere_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).2

/-- The attached interval has no effect on Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace CircleSphereStick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The surface is a closed subspace. -/
theorem dimension : ¬DimAtMostOneSpace CircleSphereStick :=
  cwStick_not_dimAtMostOne (PolishSpaces.prod_not_dimAtMostOne_of_right
    sphere_not_dimAtMostOne)

/-- A rotation of the circle extends to a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty CircleSphereStick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    circleRotation)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty CircleSphereStick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- No homeomorphism takes the attachment point to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace CircleSphereStick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The punctured product and open interval are each contained in a single orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace CircleSphereStick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end CircleSphereStick

/-- The product of a circle with the projective plane, with an interval attached. -/
abbrev CircleRP2Stick :=
  CWStick (Circle × RealProjectivePlane) (1, Classical.choice RealProjectivePlane.nonempty)

namespace CircleRP2Stick

/-- The rational homology agrees with that of the circle. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (Circle × RealProjectivePlane) := by
  have hv := realProjectivePlane_rationallyAcyclic.vanish
  refine circleProd_eulerCharacteristicZero _ (N := 1) hv ?_
  intro n
  match n with
  | 0 => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
  | n + 1 =>
    have := hv (n + 1) (by omega)
    infer_instance

/-- The projective plane contributes a cyclic subgroup of order two. -/
theorem groupTorsion : ¬TorsionFreeFundamentalGroupSpace CircleRP2Stick :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

/-- The product and attachment are CW constructions. -/
theorem cw : CWComplexSpace CircleRP2Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace CircleRP2Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace CircleRP2Stick :=
  (cwStick_connectedSpace
    (x₀ := ((1 : Circle), Classical.choice RealProjectivePlane.nonempty))).toPreconnectedSpace

/-- Both factors have abelian fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace CircleRP2Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩)

/-- The circle contributes an infinite cyclic factor. -/
theorem infiniteGroup : ¬FiniteFundamentalGroupSpace CircleRP2Stick :=
  fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp
    (cwStick_finiteFundamentalGroup_iff.mp h)).1

/-- The second homotopy group of the surface survives. -/
theorem notAspherical : ¬AsphericalSpace CircleRP2Stick :=
  fun h ↦ realProjectivePlane_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- A multiplication would induce one on the surface. -/
theorem noHSpace : ¬AdmitsHSpaceStructure CircleRP2Stick :=
  fun h ↦ realProjectivePlane_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).2

/-- The attached interval has no effect on Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace CircleRP2Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The surface is a closed subspace. -/
theorem dimension : ¬DimAtMostOneSpace CircleRP2Stick :=
  cwStick_not_dimAtMostOne (PolishSpaces.prod_not_dimAtMostOne_of_right
    realProjectivePlane_not_dimAtMostOne)

/-- A rotation of the circle extends to a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty CircleRP2Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    circleRotation)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty CircleRP2Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- No homeomorphism takes the attachment point to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace CircleRP2Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The punctured product and open interval are each contained in a single orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace CircleRP2Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end CircleRP2Stick

end

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.CWGraphProducts
section _Consolidated_010

/-!
# Products of graphs with spheres and real projective spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped unitInterval
open CategoryTheory

namespace TopologyByExample.GraphProducts

open CWComplexes CWManifolds

section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem inj (f : C(X, Y)) (g : C(Y, X)) (he : g.comp f = ContinuousMap.id X) (n : ℕ) :
    Function.Injective (singularHomologyMap ℤ f n).hom := by
  intro x y hxy
  change (𝟙 (SingularHomology ℤ X n)) x = (𝟙 (SingularHomology ℤ X n)) y
  rw [← singularHomologyMap_id, ← he, singularHomologyMap_comp]
  exact congrArg (singularHomologyMap ℤ g n) hxy

/-- A nonzero first homology group injects into the homology of any nonempty product. -/
theorem first [Nonempty Y] (h : ¬TrivialFirstHomologySpace X) :
    ¬TrivialFirstHomologySpace (X × Y) := by
  intro ht
  let f : C(X, X × Y) := ⟨fun x ↦ (x, Classical.arbitrary Y), by fun_prop⟩
  exact h ⟨⟨fun x y ↦ inj f ⟨Prod.fst, continuous_fst⟩ rfl 1 (ht.out.elim _ _)⟩⟩

/-- Torsion in the second factor persists in a nonempty product. -/
theorem torsion [Nonempty X] (h : ¬TorsionFreeHomologySpace Y) :
    ¬TorsionFreeHomologySpace (X × Y) := by
  intro ht
  let f : C(Y, X × Y) := ⟨fun y ↦ (Classical.arbitrary X, y), by fun_prop⟩
  refine h ⟨fun n x k hk hx ↦ inj f ⟨Prod.snd, continuous_snd⟩ rfl n ?_⟩
  rw [map_zero]
  apply ht.out n _ k hk
  rw [← map_nsmul, hx, map_zero]

end

attribute [local instance] FigureEight.cwComplexSpace FigureEight.compactSpace
  FigureEight.torsionFreeHomologySpace RealProjectivePlane.compactSpace
  RealProjectivePlane.nonempty realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace Sphere.compactSpace threeSphere_cwComplexSpace
  threeSphere_compactSpace threeSphere_homogeneous realProjectiveThreeSpace_compactSpace
  realProjectiveThreeSpace_cwComplexSpace realProjectiveThreeSpace_homogeneous
  ThetaGraph.cwComplexSpace unitInterval_cwComplexSpace

local instance : Nonempty (EuclSphere 2) := Sphere.nonempty
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : CWComplexSpace (ThetaGraph × I) := prod_cwComplex_of_locallyCompact_left

namespace Sphere

/-- The projection to the graph product has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (FigureEight × EuclSphere 2) :=
  first FigureEight.not_trivialFirstHomologySpace

/-- Both summands in the sphere product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace (FigureEight × EuclSphere 2) :=
  (Homeomorph.torsionFreeHomologySpace_iff (Homeomorph.prodComm _ _)).mpr
    (SphereProd.torsionFree FigureEight 2)

/-- Euler characteristic multiplies under products. -/
theorem euler : ¬EulerCharacteristicZeroSpace (FigureEight × EuclSphere 2) := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨FigureEight.not_eulerCharacteristicZeroSpace,
    sphere_not_eulerCharacteristicZero⟩

/-- The product retains the branch of the figure-eight. -/
theorem nonhomogeneous : ¬HomogeneousSpace (FigureEight × EuclSphere 2) :=
  figureEight_prod_not_homogeneous

end Sphere

namespace ThreeSphere

/-- The projection to the graph product has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (FigureEight × ThreeSphere) :=
  first FigureEight.not_trivialFirstHomologySpace

/-- Both summands in the sphere product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace (FigureEight × ThreeSphere) :=
  (Homeomorph.torsionFreeHomologySpace_iff ((Homeomorph.prodComm _ _).trans
    (threeSphereHomeomorphEuclSphere3.prodCongr (Homeomorph.refl FigureEight)))).mpr
    (SphereProd.torsionFree FigureEight 3)

/-- Euler characteristic multiplies under products. -/
theorem euler : EulerCharacteristicZeroSpace (FigureEight × ThreeSphere) := by
  rw [prod_euler_iff]
  exact Or.inr threeSphere_eulerCharacteristicZero

/-- The product retains the branch of the figure-eight. -/
theorem nonhomogeneous : ¬HomogeneousSpace (FigureEight × ThreeSphere) :=
  figureEight_prod_not_homogeneous

end ThreeSphere

namespace RealProjectivePlane

/-- The projection to the graph product has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace ((ThetaGraph × I) × RealProjectivePlane) :=
  first (fun h ↦ GraphStick.Cylinder.first (cwStick_trivialFirstHomology_iff.mpr h))

/-- The second factor contributes torsion. -/
theorem homology : ¬TorsionFreeHomologySpace ((ThetaGraph × I) × RealProjectivePlane) :=
  torsion realProjectivePlane_not_torsionFreeHomology

/-- Euler characteristic multiplies under products. -/
theorem euler : ¬EulerCharacteristicZeroSpace ((ThetaGraph × I) × RealProjectivePlane) := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨fun h ↦ GraphStick.Cylinder.euler (cwStick_eulerCharacteristicZero_iff.mpr h),
    realProjectivePlane_not_eulerCharacteristicZero⟩

/-- The product is itself a cylinder. -/
theorem nonhomogeneous : ¬HomogeneousSpace ((ThetaGraph × I) × RealProjectivePlane) :=
  by
    have : CWComplexSpace (ThetaGraph × RealProjectivePlane) :=
      prod_cwComplex_of_locallyCompact_left
    let e : ((ThetaGraph × I) × RealProjectivePlane) ≃ₜ ((ThetaGraph × RealProjectivePlane) × I) :=
      (Homeomorph.prodAssoc _ _ _).trans
        (((Homeomorph.refl ThetaGraph).prodCongr (Homeomorph.prodComm _ _)).trans
          (Homeomorph.prodAssoc _ _ _).symm)
    exact fun h ↦ cylinder_not_homogeneous ((Homeomorph.homogeneousSpace_iff e).mp h)

end RealProjectivePlane

namespace RealProjectiveThreeSpace

/-- The projection to the graph product has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (FigureEight × RealProjectiveThreeSpace) :=
  first FigureEight.not_trivialFirstHomologySpace

/-- The second factor contributes torsion. -/
theorem homology : ¬TorsionFreeHomologySpace (FigureEight × RealProjectiveThreeSpace) :=
  torsion realProjectiveThreeSpace_not_torsionFreeHomology

/-- Euler characteristic multiplies under products. -/
theorem euler : EulerCharacteristicZeroSpace (FigureEight × RealProjectiveThreeSpace) := by
  rw [prod_euler_iff]
  exact Or.inr realProjectiveThreeSpace_eulerCharacteristicZero

/-- The product retains the branch of the figure-eight. -/
theorem nonhomogeneous : ¬HomogeneousSpace (FigureEight × RealProjectiveThreeSpace) :=
  figureEight_prod_not_homogeneous

end RealProjectiveThreeSpace

end TopologyByExample.GraphProducts

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.CWGraphManifoldSticks
section _Consolidated_011

/-!
# Products of graphs and manifolds with an attached interval

The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphManifoldSticks

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace sphere_simplyConnected Sphere.compactSpace
  threeSphere_nontrivial threeSphere_simplyConnected threeSphere_compactSpace
  threeSphere_homogeneous threeSphere_cwComplexSpace threeSphere_torsionFreeHomology
  realProjectiveThreeSpace_nontrivial realProjectiveThreeSpace_pathConnectedSpace
  realProjectiveThreeSpace_compactSpace realProjectiveThreeSpace_homogeneous
  realProjectiveThreeSpace_cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

variable {X : Type} [TopologicalSpace X]

attribute [local instance] FigureEight.compactSpace FigureEight.cwComplexSpace
  FigureEight.dimAtMostOneSpace ThetaGraph.preconnectedSpace ThetaGraph.cwComplexSpace
  ThetaGraph.dimAtMostOneSpace unitInterval_cwComplexSpace unitInterval_dimAtMostOne

local instance : Nontrivial FigureEight := Bouquet.nontrivial
local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : CWComplexSpace (ThetaGraph × I) := prod_cwComplex_of_locallyCompact_left

local instance [CWComplexSpace X] : CWComplexSpace (FigureEight × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance : CWComplexSpace ((ThetaGraph × I) × RealProjectivePlane) :=
  prod_cwComplex_of_locallyCompact_left

namespace Sphere

/-- Adjoin the interval at a chosen vertex. -/
abbrev Stick := CWStick (FigureEight × EuclSphere 2) (GraphStick.point _)

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := GraphStick.point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (FigureEight × EuclSphere 2))).toPreconnectedSpace

/-- The manifold contributes nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ GraphProducts.Sphere.firstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem homology : TorsionFreeHomologySpace Stick :=
  cwStick_torsionFreeHomology_iff.mpr GraphProducts.Sphere.homology

/-- The retraction preserves Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace Stick :=
  fun h ↦ GraphProducts.Sphere.euler (cwStick_eulerCharacteristicZero_iff.mp h)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick := ⟨fun h ↦ ⟨_, GraphStick.fixes h⟩⟩

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick := GraphStick.not_homogeneous

/-- The factor stabilizers suffice to give a finite orbit set. -/
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  let p := GraphStick.point (FigureEight × EuclSphere 2)
  have h : FiniteStabilizerOrbits p.1 :=
    finiteStabilizerOrbits_of_dimAtMostOne p.1
  exact (h.prod (finiteStabilizerOrbits_of_homogeneous p.2)).stick

/-- The graph factor admits a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The graph contributes a free group in the direct product of fundamental groups. -/
theorem torsion : TorsionFreeFundamentalGroupSpace Stick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩)

end Sphere

namespace ThreeSphere

/-- Adjoin the interval at a chosen vertex. -/
abbrev Stick := CWStick (FigureEight × ThreeSphere) (GraphStick.point _)

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := GraphStick.point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (FigureEight × ThreeSphere))).toPreconnectedSpace

/-- The manifold contributes nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ threeSphere_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ GraphProducts.ThreeSphere.firstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem homology : TorsionFreeHomologySpace Stick :=
  cwStick_torsionFreeHomology_iff.mpr GraphProducts.ThreeSphere.homology

/-- The retraction preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr GraphProducts.ThreeSphere.euler

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick := ⟨fun h ↦ ⟨_, GraphStick.fixes h⟩⟩

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick := GraphStick.not_homogeneous

/-- The factor stabilizers suffice to give a finite orbit set. -/
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  let p := GraphStick.point (FigureEight × ThreeSphere)
  have h : FiniteStabilizerOrbits p.1 :=
    finiteStabilizerOrbits_of_dimAtMostOne p.1
  exact (h.prod (finiteStabilizerOrbits_of_homogeneous p.2)).stick

/-- The graph factor admits a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The graph contributes a free group in the direct product of fundamental groups. -/
theorem torsion : TorsionFreeFundamentalGroupSpace Stick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨FigureEight.torsionFreeFundamentalGroupSpace, simplyConnected_torsionFreeFundamentalGroup⟩)

end ThreeSphere

namespace RealProjectivePlane

/-- Adjoin the interval at a chosen vertex. -/
abbrev Stick := CWStick ((ThetaGraph × I) × RealProjectivePlane) (GraphStick.point _)

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := GraphStick.point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point ((ThetaGraph × I) × RealProjectivePlane))).toPreconnectedSpace

/-- The manifold contributes nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ realProjectivePlane_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1).1

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ GraphProducts.RealProjectivePlane.firstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem homology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ GraphProducts.RealProjectivePlane.homology (cwStick_torsionFreeHomology_iff.mp h)

/-- The retraction preserves Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace Stick :=
  fun h ↦ GraphProducts.RealProjectivePlane.euler (cwStick_eulerCharacteristicZero_iff.mp h)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick := ⟨fun h ↦ ⟨_, GraphStick.fixes h⟩⟩

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick := GraphStick.not_homogeneous

/-- The factor stabilizers suffice to give a finite orbit set. -/
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  let p := GraphStick.point ((ThetaGraph × I) × RealProjectivePlane)
  have h : FiniteStabilizerOrbits p.1 :=
    (finiteStabilizerOrbits_of_dimAtMostOne p.1.1).prod
      (finiteStabilizerOrbits_of_dimAtMostOne p.1.2)
  exact (h.prod (finiteStabilizerOrbits_of_homogeneous p.2)).stick

/-- The graph factor admits a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    (PolishSpaces.prod_not_fixedPointProperty_of_left
      (cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty
        (fun h ↦ ThetaGraph.not_abelianFundamentalGroupSpace (by
          have := contractible_simplyConnected (X := ThetaGraph)
          exact simplyConnected_abelianFundamentalGroup)) (not_subsingleton ThetaGraph))))

/-- The graph contributes a free group in the direct product of fundamental groups. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

/-- The graph contributes an infinite subgroup. -/
theorem infiniteGroup : ¬FiniteFundamentalGroupSpace Stick := by
  intro h
  have : FiniteFundamentalGroupSpace ThetaGraph :=
    (prod_finiteFundamentalGroup_iff.mp
      (prod_finiteFundamentalGroup_iff.mp (cwStick_finiteFundamentalGroup_iff.mp h)).1).1
  have : TorsionFreeFundamentalGroupSpace ThetaGraph :=
    cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup
  have : SimplyConnectedSpace ThetaGraph := pathConnected_finite_torsionFree_simplyConnected
  exact ThetaGraph.not_abelianFundamentalGroupSpace simplyConnected_abelianFundamentalGroup

end RealProjectivePlane

namespace RealProjectiveThreeSpace

/-- Adjoin the interval at a chosen vertex. -/
abbrev Stick := CWStick (FigureEight × RealProjectiveThreeSpace) (GraphStick.point _)

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := GraphStick.point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (FigureEight × RealProjectiveThreeSpace))).toPreconnectedSpace

/-- The manifold contributes nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ realProjectiveThreeSpace_not_aspherical
    (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The graph has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The first homology of the product survives. -/
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ GraphProducts.RealProjectiveThreeSpace.firstHomology
    (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem homology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ GraphProducts.RealProjectiveThreeSpace.homology (cwStick_torsionFreeHomology_iff.mp h)

/-- The retraction preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr GraphProducts.RealProjectiveThreeSpace.euler

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick := ⟨fun h ↦ ⟨_, GraphStick.fixes h⟩⟩

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick := GraphStick.not_homogeneous

/-- The factor stabilizers suffice to give a finite orbit set. -/
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  let p := GraphStick.point (FigureEight × RealProjectiveThreeSpace)
  have h : FiniteStabilizerOrbits p.1 :=
    finiteStabilizerOrbits_of_dimAtMostOne p.1
  exact (h.prod (finiteStabilizerOrbits_of_homogeneous p.2)).stick

/-- The graph factor admits a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    FigureEight.not_fixedPointProperty)

/-- The graph contributes a free group in the direct product of fundamental groups. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

/-- The graph contributes an infinite subgroup. -/
theorem infiniteGroup : ¬FiniteFundamentalGroupSpace Stick :=
  fun h ↦ FigureEight.not_finiteFundamentalGroupSpace
    (prod_finiteFundamentalGroup_iff.mp (cwStick_finiteFundamentalGroup_iff.mp h)).1

end RealProjectiveThreeSpace

end TopologyByExample.GraphManifoldSticks

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.CWKleinProducts
section _Consolidated_012

/-!
# Products of the Klein bottle and closed surfaces, with and without an attached interval

The products are homogeneous. The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.KleinProducts

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace sphere_simplyConnected Sphere.compactSpace
  CWKleinBottle.homogeneous CWKleinBottle.nontrivial CWKleinBottle.cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

variable {X : Type} [TopologicalSpace X]

local instance [CWComplexSpace X] : CWComplexSpace (CWKleinBottle × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] : HomogeneousSpace (CWKleinBottle × X) :=
  PolishSpaces.prod_homogeneous

local instance [HomogeneousSpace X] [CWComplexSpace X] [CompactSpace X] :
    StronglyLocallyHomogeneousSpace (CWKleinBottle × X) := by
  have : FiniteDimensionalSpace (CWKleinBottle × X) := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The first factor contributes nontrivial first homology. -/
theorem first [Nonempty X] : ¬TrivialFirstHomologySpace (CWKleinBottle × X) :=
  GraphProducts.first CWKleinBottle.not_trivialFirstHomology

/-- The Klein bottle supplies a class of order two in first homology. -/
theorem torsion [Nonempty X] : ¬TorsionFreeHomologySpace (CWKleinBottle × X) :=
  fun h ↦ GraphProducts.torsion CWKleinBottle.not_torsionFreeHomology
    ((Homeomorph.torsionFreeHomologySpace_iff (Homeomorph.prodComm CWKleinBottle X)).mp h)

/-- The Euler characteristic of the Klein bottle vanishes. -/
theorem euler [CWComplexSpace X] [CompactSpace X] :
    EulerCharacteristicZeroSpace (CWKleinBottle × X) :=
  (prod_euler_iff _ _).mpr (.inl CWKleinBottle.euler)

namespace Sphere

/-- The cylinder has distinguishable ends and interior. -/
theorem cylinder : ¬HomogeneousSpace ((CWKleinBottle × EuclSphere 2) × I) :=
  cylinder_not_homogeneous

/-- The first projection has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (CWKleinBottle × EuclSphere 2) := first

/-- The first projection has a section. -/
theorem homology : ¬TorsionFreeHomologySpace (CWKleinBottle × EuclSphere 2) := torsion

/-- Euler characteristic is multiplicative. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (CWKleinBottle × EuclSphere 2) := euler

/-- Attach a closed interval at a vertex of the product. -/
abbrev Stick := CWStick (CWKleinBottle × EuclSphere 2) (GraphStick.point _)

/-- The interval adds a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- The interval meets the connected product. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (CWKleinBottle × EuclSphere 2))).toPreconnectedSpace

/-- The first factor has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ CWKleinBottle.nonabelian
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The fundamental group is that of the Klein bottle. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Stick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨CWKleinBottle.torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩)

/-- The sphere contributes nontrivial second homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The first homology of the product survives. -/
theorem stickFirst : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ firstHomology (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem stickHomology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ homology (cwStick_torsionFreeHomology_iff.mp h)

/-- The retraction preserves Euler characteristic. -/
theorem stickEuler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map gives a fixed-point-free continuous self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_right
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The homeomorphism group has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end Sphere

namespace RealProjectivePlane

/-- The cylinder has distinguishable ends and interior. -/
theorem cylinder : ¬HomogeneousSpace ((CWKleinBottle × RealProjectivePlane) × I) :=
  cylinder_not_homogeneous

/-- The first projection has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (CWKleinBottle × RealProjectivePlane) := first

/-- The first projection has a section. -/
theorem homology : ¬TorsionFreeHomologySpace (CWKleinBottle × RealProjectivePlane) := torsion

/-- Euler characteristic is multiplicative. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (CWKleinBottle × RealProjectivePlane) := euler

end RealProjectivePlane

end TopologyByExample.KleinProducts

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.CWSphereManifolds
section _Consolidated_013

/-!
# Products of the two-sphere and closed manifolds, with and without an attached interval

The products are homogeneous. The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.SphereManifolds

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace sphere_simplyConnected Sphere.compactSpace
  threeSphere_nontrivial threeSphere_simplyConnected threeSphere_compactSpace
  threeSphere_homogeneous threeSphere_cwComplexSpace threeSphere_torsionFreeHomology
  realProjectiveThreeSpace_nontrivial realProjectiveThreeSpace_pathConnectedSpace
  realProjectiveThreeSpace_compactSpace realProjectiveThreeSpace_homogeneous
  realProjectiveThreeSpace_cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

variable {X : Type} [TopologicalSpace X]

local instance [CWComplexSpace X] : CWComplexSpace (EuclSphere 2 × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] : HomogeneousSpace (EuclSphere 2 × X) :=
  PolishSpaces.prod_homogeneous

local instance [HomogeneousSpace X] [CWComplexSpace X] [CompactSpace X] :
    StronglyLocallyHomogeneousSpace (EuclSphere 2 × X) := by
  have : FiniteDimensionalSpace (EuclSphere 2 × X) := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

namespace ThreeSphere

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (EuclSphere 2 × ThreeSphere) := by
  rw [prod_euler_iff]
  exact Or.inr threeSphere_eulerCharacteristicZero

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × ThreeSphere) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × ThreeSphere) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × ThreeSphere))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- Both spheres have torsion-free integral homology. -/
theorem productHomology : TorsionFreeHomologySpace (EuclSphere 2 × ThreeSphere) :=
  SphereProd.torsionFree ThreeSphere 2

/-- The product is a deformation retract. -/
theorem homology : TorsionFreeHomologySpace Stick :=
  cwStick_torsionFreeHomology_iff.mpr productHomology

/-- Both spheres are simply connected. -/
theorem simply : SimplyConnectedSpace Stick :=
  cwStick_simplyConnected_iff.mpr (prod_simplyConnected_iff.mpr
    ⟨sphere_simplyConnected, threeSphere_simplyConnected⟩)

end ThreeSphere

namespace RealProjectivePlane

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : ¬EulerCharacteristicZeroSpace (EuclSphere 2 × RealProjectivePlane) := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨sphere_not_eulerCharacteristicZero,
    realProjectivePlane_not_eulerCharacteristicZero⟩

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × RealProjectivePlane) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × RealProjectivePlane) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × RealProjectivePlane))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace Stick :=
  fun h ↦ eulerProduct (cwStick_eulerCharacteristicZero_iff.mp h)

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- The fundamental group is cyclic of order two. -/
theorem abelian : AbelianFundamentalGroupSpace Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩)

/-- The fundamental group is finite. -/
theorem finiteGroup : FiniteFundamentalGroupSpace Stick :=
  cwStick_finiteFundamentalGroup_iff.mpr (prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectivePlane_finiteFundamentalGroup⟩)

/-- The second factor contributes torsion in the fundamental group. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

end RealProjectivePlane

namespace RealProjectiveThreeSpace

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (EuclSphere 2 × RealProjectiveThreeSpace) := by
  rw [prod_euler_iff]
  exact Or.inr realProjectiveThreeSpace_eulerCharacteristicZero

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × RealProjectiveThreeSpace) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × RealProjectiveThreeSpace) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × RealProjectiveThreeSpace))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- The fundamental group is cyclic of order two. -/
theorem abelian : AbelianFundamentalGroupSpace Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectiveThreeSpace_abelianFundamentalGroup⟩)

/-- The fundamental group is finite. -/
theorem finiteGroup : FiniteFundamentalGroupSpace Stick :=
  cwStick_finiteFundamentalGroup_iff.mpr (prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectiveThreeSpace_finiteFundamentalGroup⟩)

/-- The second factor contributes torsion in the fundamental group. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

end RealProjectiveThreeSpace

end TopologyByExample.SphereManifolds

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.CWTwinCircle
section _Consolidated_014

/-!
# The twin-tailed circle

Attaching two intervals to distinct points of the circle leaves the homotopy type
unchanged. A half-turn interchanges the intervals, so the resulting nonhomogeneous
graph admits a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWComplexes FinGraph

/-- The first bit indexes the two halves. In each half the second bit distinguishes
the branch point from the tip, or the circle arc from the tail. -/
abbrev twinGraph : FinGraph where
  V := Bool × Bool
  E := Bool × Bool
  src e := (e.1, false)
  tgt e := if e.2 then (e.1, true) else (!e.1, false)

/-- A circle with a pair of tails attached at opposite points. -/
abbrev TwinTailedCircle := twinGraph.Space

namespace TwinTailedCircle

private def branch (i : Bool) : TwinTailedCircle := Space.vtx (i, false)

private lemma fromZero (t : I) : Joined (0 : I) t :=
  ⟨⟨⟨fun s ↦ s * t, continuous_id.mul continuous_const⟩, zero_mul _, one_mul _⟩⟩

private lemma joinEdge (e : twinGraph.E) :
    Joined (branch e.1) (Space.vtx (twinGraph.tgt e)) := by
  simpa only [edge_zero, edge_one, branch] using
    (fromZero 1).map (continuous_edge (G := twinGraph) e)

private lemma joinBranch : ∀ i, Joined (branch false) (branch i)
  | false => Joined.refl _
  | true => joinEdge (false, false)

private lemma joinAll : ∀ x : TwinTailedCircle, Joined (branch false) x
  | .vtx (i, false) => joinBranch i
  | .vtx (i, true) => (joinBranch i).trans (joinEdge (i, true))
  | .edgePt e r => by
    let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
    have h := (fromZero t).map (continuous_edge (G := twinGraph) e)
    rw [edge_zero, edge_of_mem_Ioo e (t := t) r.property.1 r.property.2] at h
    exact (joinBranch e.1).trans h

/-- Paths from a common branch point connect the whole graph. -/
instance instPathConnectedSpace : PathConnectedSpace TwinTailedCircle :=
  ⟨⟨branch false⟩, fun x y ↦ (joinAll x).symm.trans (joinAll y)⟩

/-- The graph has four vertices and four edges. -/
theorem cwComplexSpace : CWComplexSpace TwinTailedCircle := twinGraph.cwComplexSpace

/-- Finite graph realizations have covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace TwinTailedCircle := twinGraph.dimAtMostOneSpace

/-- The graph has the homotopy type of a circle. -/
theorem homotopyEquivCircle :
    Nonempty (ContinuousMap.HomotopyEquiv TwinTailedCircle Circle) := by
  have : Nonempty twinGraph.V := ⟨(false, false)⟩
  obtain ⟨_, ⟨h⟩⟩ := FinGraph.homotopyEquiv_bouquet_card _ twinGraph rfl
  have hr : Fintype.card twinGraph.E + 1 - Fintype.card twinGraph.V = 1 := by decide
  rw [hr] at h
  exact ⟨h.trans bouquetFinOneHomeomorphCircle.toHomotopyEquiv⟩

/-- The Euler characteristic vanishes. -/
theorem eulerCharacteristicZeroSpace : EulerCharacteristicZeroSpace TwinTailedCircle := by
  obtain ⟨h⟩ := homotopyEquivCircle
  exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv h).mpr
    CWManifolds.circle_eulerCharacteristicZero

/-- The tails end in vertices of degree one, precluding homogeneity. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace TwinTailedCircle := by
  intro h
  have hns : ¬Subsingleton TwinTailedCircle := fun hs ↦
    (show branch false ≠ branch true by simp [branch]) (hs.elim _ _)
  have hdeg := (twinGraph.deg_eq_two_of_homogeneous hns).2 (false, true)
  exact (show twinGraph.deg (false, true) ≠ 2 by decide) hdeg

private def turn : TwinTailedCircle → TwinTailedCircle
  | .vtx (i, j) => .vtx (!i, j)
  | .edgePt (i, j) r => .edgePt (!i, j) r

private lemma turn_edge (i j : Bool) (t : I) :
    turn (twinGraph.edge (i, j) t) = twinGraph.edge (!i, j) t := by
  rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
  · rw [edge_zero, edge_zero]
    rfl
  · rw [edge_one, edge_one]
    cases j <;> rfl
  · rw [edge_of_mem_Ioo _ h₀ h₁, edge_of_mem_Ioo _ h₀ h₁]
    rfl

private lemma continuous_turn : Continuous turn := by
  rw [FinGraph.continuous_iff]
  rintro ⟨i, j⟩
  rw [show turn ∘ twinGraph.edge (i, j) = twinGraph.edge (!i, j) from funext (turn_edge i j)]
  exact continuous_edge _

private lemma involutive_turn : Function.Involutive turn := by
  rintro (⟨i, j⟩ | ⟨⟨i, j⟩, r⟩) <;> simp [turn]

/-- Rotation of the circle by a half-turn, exchanging the tails. -/
private def halfTurn : TwinTailedCircle ≃ₜ TwinTailedCircle where
  toFun := turn
  invFun := turn
  left_inv := involutive_turn
  right_inv := involutive_turn
  continuous_toFun := continuous_turn
  continuous_invFun := continuous_turn

/-- The half-turn has no fixed point. -/
theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty TwinTailedCircle := by
  intro h
  obtain ⟨x, hx⟩ := h.out halfTurn
  change turn x = x at hx
  rcases x with ⟨i, j⟩ | ⟨⟨i, j⟩, r⟩ <;> cases i <;> cases hx

end TwinTailedCircle

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.CWWildAttach
section _Consolidated_015

/-!
# Attaching the oscillating cylinder at a vertex

The contraction to the bottom left vertex is relative to this vertex.
It gives a pointed deformation retraction of the wedge onto its first summand.
The attachment preserves H-space structures and reflects them when the first
summand is a compact homogeneous CW-complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open CWComplexes WedgeAt

/-- The basepoint of the oscillating cylinder. -/
abbrev origin : OscillatingCylinder := base teeth 0

private def ontoBase : C(OscillatingCylinder, OscillatingCylinder) :=
  ⟨fun p ↦ base teeth (proj p), continuous_base.comp continuous_proj⟩

private def contractBase :
    (ContinuousMap.const OscillatingCylinder origin).HomotopyRel ontoBase {origin} where
  toFun z := base teeth (z.1 * proj z.2)
  continuous_toFun :=
    continuous_base.comp (continuous_fst.mul (continuous_proj.comp continuous_snd))
  map_zero_left p := by rw [zero_mul]; rfl
  map_one_left p := by rw [one_mul]; rfl
  prop' := by
    intro t p hp
    change p = origin at hp
    subst p
    change base teeth (t * 0) = origin
    rw [mul_zero]

private def contractSheet :
    ontoBase.HomotopyRel (ContinuousMap.id OscillatingCylinder) {origin} where
  toFun z := scale z.1 z.2
  continuous_toFun := continuous_scale
  map_zero_left := scale_zero
  map_one_left := scale_one
  prop' := by
    intro t p hp
    change p = origin at hp
    subst p
    change scale t (base teeth 0) = base teeth 0
    apply Subtype.ext
    simp [scale, base, ht, coord, proj]

private def H := contractBase.trans contractSheet

variable {X : Type} [TopologicalSpace X] {x : X}

/-- Attach an oscillating cylinder at the chosen point. -/
abbrev Attach (x : X) := WedgeAt X OscillatingCylinder x origin

private def inc (x : X) : C(X, Attach x) := ⟨inl, WedgeAt.continuous_inl⟩
private def ret (x : X) : C(Attach x, X) := ⟨retractLeft, continuous_retractLeft⟩

private def F (t : I) (z : Attach x) : Attach x := paste inl (fun p ↦ inr (H (t, p))) z

omit [TopologicalSpace X] in
private lemma F_inr (t : I) (p : OscillatingCylinder) :
    F t (inr p : Attach x) = inr (H (t, p)) := by
  apply paste_inr
  have he : H (t, origin) = origin := H.eq_snd t rfl
  rw [he, inl_base, inr_base]

private lemma continuous_F [T1Space X] : Continuous (fun z : I × Attach x ↦ F z.1 z.2) := by
  let A : Set (I × Attach x) := univ ×ˢ range inl
  let B : Set (I × Attach x) := univ ×ˢ range inr
  have ha : IsClosed A :=
    isClosed_univ.prod (isClosedEmbedding_inl isClosed_singleton).isClosed_range
  have hb : IsClosed B :=
    isClosed_univ.prod (isClosedEmbedding_inr isClosed_singleton).isClosed_range
  have hab : A ∪ B = univ := by
    unfold A B
    rw [← prod_union, WedgeAt.range_inl_union_range_inr, univ_prod_univ]
  rw [← continuousOn_univ, ← hab]
  refine ContinuousOn.union_of_isClosed ?_ ?_ ha hb
  · refine continuous_snd.continuousOn.congr ?_
    rintro ⟨t, _⟩ ⟨_, u, rfl⟩
    exact paste_inl _ _ _
  · have hc : Continuous (fun z : I × Attach x ↦
        (inr (H (z.1, retractRight z.2)) : Attach x)) :=
      WedgeAt.continuous_inr.comp (H.continuous.comp
        (continuous_fst.prodMk (continuous_retractRight.comp continuous_snd)))
    refine hc.continuousOn.congr ?_
    rintro ⟨t, _⟩ ⟨_, p, rfl⟩
    dsimp only
    rw [F_inr, retractRight_inr]

omit [TopologicalSpace X] in
private theorem parts (z : Attach x) : (∃ u, z = inl u) ∨ ∃ p, z = inr p := by
  have hz : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hz with ⟨u, rfl⟩ | ⟨p, rfl⟩
  · exact Or.inl ⟨u, rfl⟩
  · exact Or.inr ⟨p, rfl⟩

private def deform [T1Space X] (x u : X) :
    ((inc x).comp (ret x)).HomotopyRel (ContinuousMap.id (Attach x)) {inc x u} where
  toFun z := F z.1 z.2
  continuous_toFun := continuous_F
  map_zero_left z := by
    change F 0 z = inl (retractLeft z)
    rcases parts z with ⟨q, rfl⟩ | ⟨p, rfl⟩
    · simp [F]
    rw [F_inr, H.apply_zero, retractLeft_inr, inl_base]
    exact inr_base
  map_one_left z := by
    change F 1 z = z
    rcases parts z with ⟨q, rfl⟩ | ⟨p, rfl⟩
    · simp [F]
    rw [F_inr, H.apply_one]; rfl
  prop' := by
    intro t z hz
    rw [show z = inc x u from hz]
    change F t (inl u) = inl (retractLeft (inl u))
    simp [F]

/-- Collapse the attached cylinder. -/
def attachEquiv [T1Space X] (x : X) : ContinuousMap.HomotopyEquiv (Attach x) X where
  toFun := ret x
  invFun := inc x
  left_inv := ⟨(deform x x).toHomotopy⟩
  right_inv := by
    have h : (ret x).comp (inc x) = ContinuousMap.id X := ContinuousMap.ext retractLeft_inl
    rw [h]

/-- A multiplication lifts along the pointed deformation retraction. -/
theorem attach_hSpace [T1Space X] (h : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (Attach x) := by
  obtain ⟨m⟩ := h.out
  exact hSpace_of_pointed_domination m (inc x) (ret x) _ rfl (retractLeft_inl m.e)
    (deform x m.e).symm

/-- The attachment reflects H-space structures on compact homogeneous complexes. -/
theorem attach_noHSpace [hc : CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    (h : ¬AdmitsHSpaceStructure X) : ¬AdmitsHSpaceStructure (Attach x) := by
  have := hc.t2
  intro ha
  apply h
  refine hSpace_of_fiber_paths (ret x) (inc x) retractLeft_inl ?_ ha
  intro z
  let D := deform x x
  refine ⟨⟨fun t ↦ D (t, z), by fun_prop⟩, D.map_zero_left z, D.map_one_left z, ?_⟩
  intro t
  change retractLeft (F t z) = retractLeft z
  rcases parts z with ⟨u, rfl⟩ | ⟨p, rfl⟩
  · simp [F]
  rw [F_inr, retractLeft_inr, retractLeft_inr]

/-- Attaching at a vertex of a compact CW-complex yields a CW-complex. -/
theorem attach_cw [h : CWComplexSpace X] [CompactSpace X] [Nonempty X] :
    CWComplexSpace (Attach (GraphStick.point X)) := by
  have := h.t2
  obtain ⟨b, v, hv⟩ := cwVertex teeth_zero teeth_one
  unfold Attach origin
  rw [← hv]
  exact wedge_cw (Classical.choice h.cw) b
    (Classical.choice (cwComplex_exists_zeroCell _ (Classical.arbitrary X))) v

/-- The two compact summands cover the wedge. -/
theorem attach_compact [CompactSpace X] : CompactSpace (Attach x) := by
  rw [← isCompact_univ_iff, ← WedgeAt.range_inl_union_range_inr]
  exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)

/-- The two connected summands meet at the gluing point. -/
theorem attach_connected [PreconnectedSpace X] : PreconnectedSpace (Attach x) := by
  have := OscillatingCylinder.contractible
  exact WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩

/-- A continuous fixed-point-free self-map extends via the retraction. -/
theorem attach_noFpp (h : ¬FixedPointProperty X) : ¬FixedPointProperty (Attach x) :=
  fun ha ↦ h (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp ha).1

/-- Finiteness of the fundamental group is invariant under this attachment. -/
theorem attach_finite_iff [T1Space X] :
    FiniteFundamentalGroupSpace (Attach x) ↔ FiniteFundamentalGroupSpace X := by
  constructor
  · exact fun h ↦ ⟨fun z ↦ by
      have := h.out ((attachEquiv x).symm z)
      exact Finite.of_injective _
        (homotopyEquivFundamentalGroupMulEquiv (attachEquiv x).symm z).injective⟩
  · exact fun h ↦ ⟨fun z ↦ by
      have := h.out (attachEquiv x z)
      exact Finite.of_injective _
        (homotopyEquivFundamentalGroupMulEquiv (attachEquiv x) z).injective⟩

variable [T1Space X] [PreconnectedSpace X] [Nontrivial X]

/-- Every homeomorphism fixes the common vertex. -/
theorem attach_hfpp (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X)) :
    HomeomorphismFixedPointProperty (Attach x) := by
  have := OscillatingCylinder.contractible
  exact ⟨fun h ↦ ⟨glue, fixes hx oscillating_no_cut h⟩⟩

/-- Distinct orbits of the cylinder remain distinct. -/
theorem attach_infinite (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X)) :
    ¬FinitelyManyOrbitsSpace (Attach x) := by
  have := OscillatingCylinder.contractible
  exact wedge_infinite_orbits hx oscillating_no_cut OscillatingCylinder.infinite_orbits

end TopologyByExample.Wild

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.CWSuspendedWild
section _Consolidated_016

/-!
# A suspended projective plane with infinitely many orbits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section
open Set Topology
open scoped unitInterval
namespace TopologyByExample
open CWManifolds CWComplexes CWSuspension
namespace Wild

open GraphStick

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial SuspendedPlane.simply SuspendedPlane.cwComplexSpace

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

local instance : Nontrivial SuspendedPlane := by
  let a := Classical.arbitrary RealProjectivePlane
  exact ⟨q (a,0),q (a,1), fun h ↦ (show (0 : I) ≠ 1 from zero_ne_one)
    (congrArg (CWSuspension.ht (X := RealProjectivePlane)) h)⟩

private theorem punctured (z : SuspendedPlane) : IsPreconnected ({z}ᶜ : Set SuspendedPlane) := by
  obtain ⟨⟨x,t⟩,rfl⟩ := onto z
  by_cases h : t = 0 ∨ t = 1
  · have he : ({q (x,t)}ᶜ : Set SuspendedPlane) = away t := by
      ext z
      obtain ⟨⟨y,s⟩,rfl⟩ := onto z
      change q (y,s) ≠ q (x,t) ↔ s ≠ t
      simp only [ne_eq, eq_iff]
      grind
    rw [he]
    have : ContractibleSpace (away (X := RealProjectivePlane) t) := by
      rcases h with rfl | rfl
      · exact upper_contractible
      · exact lower_contractible
    exact isPreconnected_iff_preconnectedSpace.mpr inferInstance
  have he : q ⁻¹' ({q (x,t)}ᶜ : Set SuspendedPlane) = {(x,t)}ᶜ := by
    ext ⟨y,s⟩
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, eq_iff, Prod.mk.injEq]
    grind
  rw [← image_preimage_eq ({q (x,t)}ᶜ : Set SuspendedPlane) onto, he]
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace
    (nonempty_Icc.mpr zero_le_one)
  exact (prod_compl_singleton_isPreconnected x t).image _ continuous_q.continuousOn

/-- Attach the oscillating cylinder at a vertex of the suspended projective plane. -/
abbrev WSuspendedPlane := Attach (point SuspendedPlane)

namespace WSuspendedPlane

theorem nonempty : Nonempty WSuspendedPlane := inferInstance
theorem compact : CompactSpace WSuspendedPlane := attach_compact
theorem cw : CWComplexSpace WSuspendedPlane := attach_cw
theorem orbits : ¬FinitelyManyOrbitsSpace WSuspendedPlane := attach_infinite punctured

theorem simply : SimplyConnectedSpace WSuspendedPlane := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact SuspendedPlane.simply

theorem torsion : ¬TorsionFreeHomologySpace WSuspendedPlane := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact SuspendedPlane.torsion

theorem rational : RationallyAcyclicSpace WSuspendedPlane := by
  rw [rationallyAcyclicSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact SuspendedPlane.rational

end WSuspendedPlane
end Wild
end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.CWWildProfiles
section _Consolidated_017

/-!
# Manifolds and graph products with infinitely many orbits

Attach the oscillating cylinder at a vertex. The original space is a strong
deformation retract. As neither summand has cut points, the common vertex
is fixed by all homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open CWComplexes CWManifolds GraphStick

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_cwComplexSpace sphere_cwComplexSpace circle_cwComplexSpace
  threeSphere_cwComplexSpace threeSphere_pathConnectedSpace threeSphere_homogeneous
  threeSphere_nontrivial realProjectiveThreeSpace_cwComplexSpace
  realProjectiveThreeSpace_pathConnectedSpace realProjectiveThreeSpace_homogeneous
  realProjectiveThreeSpace_nontrivial Circle.nontrivial ThetaGraph.cwComplexSpace
  sphere_simplyConnected threeSphere_simplyConnected
  ThetaGraph.preconnectedSpace TailedFigureEight.cwComplexSpace
  TailedFigureEight.preconnectedSpace unitInterval_cwComplexSpace

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace TailedFigureEight := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : Nontrivial TailedFigureEight := ⟨.vtx false, .vtx true, by simp⟩

section
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

local instance [CWComplexSpace X] [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] [HomogeneousSpace Y] :
    HomogeneousSpace (X × Y) := PolishSpaces.prod_homogeneous

private theorem move_puncture [HomogeneousSpace X] {z : X}
    (h : IsPreconnected ({z}ᶜ : Set X)) (x : X) : IsPreconnected ({x}ᶜ : Set X) := by
  obtain ⟨φ, rfl⟩ := HomogeneousSpace.out z x
  have hi := h.image φ φ.continuous.continuousOn
  change IsPreconnected (φ.toEquiv '' _) at hi
  rw [Equiv.image_compl, image_singleton] at hi
  exact hi

private theorem punctured_prod [PathConnectedSpace X] [PathConnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] (z : X × Y) :
    IsPreconnected ({z}ᶜ : Set (X × Y)) :=
  prod_compl_singleton_isPreconnected z.1 z.2

private theorem circle_noFpp : ¬FixedPointProperty Circle := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (1 : Circle)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ a * x) (continuous_const.mul continuous_id)
  exact ha (mul_right_cancel (hx.trans (one_mul x).symm))

private theorem circle_hSpace : AdmitsHSpaceStructure Circle := by
  have := topologicalGroup_admitsTopologicalGroupStructure Circle
  exact admitsTopologicalGroupStructure_admitsHSpaceStructure


open RealProjectivePlane

private theorem punctured_m017 (x : RealProjectivePlane) :
    IsPreconnected ({x}ᶜ : Set RealProjectivePlane) := by
  obtain ⟨p, rfl⟩ := surjective_ofSphere x
  let q : EuclSphere 2 := ⟨-p.val, by simp⟩
  have h : ofSphere ⁻¹' ({ofSphere p}ᶜ : Set RealProjectivePlane) = {p, q}ᶜ := by
    ext z
    simp [ofSphere_eq_iff, q, Subtype.ext_iff]
  rw [← Set.image_preimage_eq ({ofSphere p}ᶜ : Set RealProjectivePlane) surjective_ofSphere, h]
  exact (Sphere.isPreconnected_compl_pair p q).image _ continuous_ofSphere.continuousOn

private theorem puncturedSphere (x : EuclSphere 2) :
    IsPreconnected ({x}ᶜ : Set (EuclSphere 2)) := by
  simpa using Sphere.isPreconnected_compl_pair x x

/-- The sphere with an oscillating cylinder. -/
abbrev WSphere := Attach (point (EuclSphere 2))

namespace WSphere

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WSphere :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WSphere :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WSphere :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WSphere :=
  attach_infinite puncturedSphere

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WSphere :=
  attach_hfpp puncturedSphere

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WSphere :=
  attach_noFpp sphere_not_fixedPointProperty

/-- Collapse the attached cylinder. -/
theorem simply : SimplyConnectedSpace WSphere := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact sphere_simplyConnected

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WSphere := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact sphere_torsionFreeHomology

/-- The rational homology is unchanged. -/
theorem rat : ¬RationallyAcyclicSpace WSphere := by
  rw [(rationallyAcyclicSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact sphere_not_rationallyAcyclic

/-- The Euler characteristic is unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace WSphere := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact sphere_not_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure WSphere :=
  attach_noHSpace sphere_not_hSpace

end WSphere

/-- The real projective plane with an oscillating cylinder. -/
abbrev WRP2 := Attach (point (RealProjectivePlane))

namespace WRP2

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WRP2 :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WRP2 :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WRP2 :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WRP2 :=
  attach_infinite punctured_m017

/-- Collapse the attached cylinder. -/
theorem simply : ¬SimplyConnectedSpace WRP2 := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact realProjectivePlane_not_simplyConnected

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace WRP2 := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact realProjectivePlane_abelianFundamentalGroup

/-- The fundamental group is unchanged. -/
theorem finite : FiniteFundamentalGroupSpace WRP2 := by
  rw [attach_finite_iff]
  exact realProjectivePlane_finiteFundamentalGroup

/-- The rational homology is unchanged. -/
theorem rat : RationallyAcyclicSpace WRP2 := by
  rw [(rationallyAcyclicSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact realProjectivePlane_rationallyAcyclic

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure WRP2 :=
  attach_noHSpace realProjectivePlane_not_hSpace

end WRP2

/-- The three-sphere with an oscillating cylinder. -/
abbrev WThree := Attach (point (ThreeSphere))

namespace WThree

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WThree :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WThree :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WThree :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WThree :=
  attach_infinite (move_puncture threeSphere_compl_singleton_isPreconnected)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WThree :=
  attach_hfpp (move_puncture threeSphere_compl_singleton_isPreconnected)

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WThree :=
  attach_noFpp threeSphere_not_fixedPointProperty

/-- Collapse the attached cylinder. -/
theorem simply : SimplyConnectedSpace WThree := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact threeSphere_simplyConnected

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WThree := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact threeSphere_torsionFreeHomology

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WThree := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact threeSphere_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WThree :=
  attach_hSpace threeSphere_admitsHSpaceStructure

end WThree

/-- The real projective three-space with an oscillating cylinder. -/
abbrev WRP3 := Attach (point (RealProjectiveThreeSpace))

namespace WRP3

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WRP3 :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WRP3 :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WRP3 :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WRP3 :=
  attach_infinite (move_puncture realProjectiveThreeSpace_compl_singleton_isPreconnected)

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WRP3 :=
  attach_hfpp (move_puncture realProjectiveThreeSpace_compl_singleton_isPreconnected)

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WRP3 :=
  attach_noFpp realProjectiveThreeSpace_not_fixedPointProperty

/-- Collapse the attached cylinder. -/
theorem simply : ¬SimplyConnectedSpace WRP3 := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact realProjectiveThreeSpace_not_simplyConnected

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace WRP3 := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact realProjectiveThreeSpace_abelianFundamentalGroup

/-- The fundamental group is unchanged. -/
theorem finite : FiniteFundamentalGroupSpace WRP3 := by
  rw [attach_finite_iff]
  exact realProjectiveThreeSpace_finiteFundamentalGroup

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WRP3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact realProjectiveThreeSpace_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WRP3 :=
  attach_hSpace realProjectiveThreeSpace_admitsHSpaceStructure

end WRP3

/-- The torus with an oscillating cylinder. -/
abbrev WTorus := Attach (point (Circle × Circle))

namespace WTorus

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTorus :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTorus :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTorus :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTorus :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTorus :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTorus :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTorus := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTorus := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact torus_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WTorus :=
  attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, circle_hSpace⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace WTorus := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_aspherical_iff.mpr ⟨circle_aspherical, circle_aspherical⟩

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WTorus := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact torus_torsionFreeHomology

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WTorus := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, circle_torsionFreeFundamentalGroup⟩

end WTorus

/-- The product of the circle and the sphere with an oscillating cylinder. -/
abbrev WTube := Attach (point (Circle × EuclSphere 2))

namespace WTube

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTube :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTube :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTube :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTube :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTube :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTube :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTube := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure WTube :=
  attach_noHSpace (fun h ↦ sphere_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp h).2)

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTube := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact CircleSphereStick.eulerProduct

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace WTube := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WTube := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact CircleSphereStick.torsionFreeProduct

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WTube := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace WTube := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩

end WTube

/-- The product of the circle and the real projective plane with an oscillating cylinder. -/
abbrev WTubeP := Attach (point (Circle × RealProjectivePlane))

namespace WTubeP

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTubeP :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTubeP :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTubeP :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTubeP :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTubeP :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTubeP :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTubeP := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure WTubeP :=
  attach_noHSpace (fun h ↦ realProjectivePlane_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp h).2)

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTubeP := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact CircleRP2Stick.eulerProduct

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace WTubeP := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ realProjectivePlane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WTubeP := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace WTubeP := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩

end WTubeP

/-- The product of the circle and the three-sphere with an oscillating cylinder. -/
abbrev WTube3 := Attach (point (Circle × ThreeSphere))

namespace WTube3

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTube3 :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTube3 :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTube3 :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTube3 :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTube3 :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTube3 :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTube3 := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTube3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact circleCrossThreeSphere_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WTube3 :=
  attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, threeSphere_admitsHSpaceStructure⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace WTube3 := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WTube3 := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact circleCrossThreeSphere_torsionFreeHomology

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WTube3 := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

end WTube3

/-- The product of the circle and real projective three-space with an oscillating cylinder. -/
abbrev WTubeP3 := Attach (point (Circle × RealProjectiveThreeSpace))

namespace WTubeP3

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTubeP3 :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTubeP3 :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTubeP3 :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTubeP3 :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTubeP3 :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTubeP3 :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace WTubeP3 := by
  rw [attach_finite_iff]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WTubeP3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact circleCrossRP3_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure WTubeP3 :=
  attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, realProjectiveThreeSpace_admitsHSpaceStructure⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace WTubeP3 := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ realProjectiveThreeSpace_not_aspherical (prod_aspherical_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace WTubeP3 := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

end WTubeP3

/-- The cylinder on the theta graph with an oscillating cylinder. -/
abbrev WTheta := Attach (point (ThetaGraph × I))

namespace WTheta

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WTheta :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WTheta :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WTheta :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WTheta :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WTheta :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WTheta :=
  attach_noFpp (fun h ↦ GraphStick.Cylinder.noFpp
    (PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
      ⟨h, PolishSpaces.unitInterval_fixedPointProperty⟩))

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace WTheta := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_aspherical_iff.mp GraphStick.Cylinder.aspherical

/-- The fundamental group is unchanged. -/
theorem abelian : ¬AbelianFundamentalGroupSpace WTheta := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Cylinder.nonabelian (cwStick_abelianFundamentalGroup_iff.mpr h)

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WTheta := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_torsionFreeFundamentalGroup_iff.mp GraphStick.Cylinder.torsionFree

/-- The first homology group is unchanged. -/
theorem first : ¬TrivialFirstHomologySpace WTheta := by
  rw [(trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Cylinder.first (cwStick_trivialFirstHomology_iff.mpr h)

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WTheta := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_torsionFreeHomology_iff.mp GraphStick.Cylinder.homology

/-- The Euler characteristic is unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace WTheta := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Cylinder.euler (cwStick_eulerCharacteristicZero_iff.mpr h)

end WTheta

/-- The product of the circle and the tailed figure-eight with an oscillating cylinder. -/
abbrev WLoops := Attach (point (Circle × TailedFigureEight))

namespace WLoops

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace WLoops :=
  attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace WLoops :=
  attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace WLoops :=
  attach_connected

/-- The second summand contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace WLoops :=
  attach_infinite punctured_prod

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty WLoops :=
  attach_hfpp punctured_prod

/-- A fixed-point-free map extends via the retraction. -/
theorem fpp : ¬FixedPointProperty WLoops :=
  attach_noFpp (PolishSpaces.prod_not_fixedPointProperty_of_left circle_noFpp)

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace WLoops := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_aspherical_iff.mp GraphStick.Loops.aspherical

/-- The fundamental group is unchanged. -/
theorem abelian : ¬AbelianFundamentalGroupSpace WLoops := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Loops.nonabelian (cwStick_abelianFundamentalGroup_iff.mpr h)

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace WLoops := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_torsionFreeFundamentalGroup_iff.mp GraphStick.Loops.torsionFree

/-- The first homology group is unchanged. -/
theorem first : ¬TrivialFirstHomologySpace WLoops := by
  rw [(trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact fun h ↦ GraphStick.Loops.first (cwStick_trivialFirstHomology_iff.mpr h)

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace WLoops := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_torsionFreeHomology_iff.mp GraphStick.Loops.homology

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace WLoops := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _))]
  exact cwStick_eulerCharacteristicZero_iff.mp GraphStick.Loops.euler

end WLoops

end

end TopologyByExample.Wild

end

end _Consolidated_017

-- Source: TopologyByExample.Spaces.CWWildTwins
section _Consolidated_018

/-!
# Paired oscillating cylinders

Attaching two copies of the oscillating cylinder at points exchanged by a
fixed-point-free homeomorphism produces examples with infinitely many orbits
and a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open WedgeAt CWComplexes GraphStick

variable {X : Type} [TopologicalSpace X] {x y : X}

/-- Attach one oscillating cylinder at each of two points. -/
abbrev Twins (x y : X) := Attach (inl y : Attach x)

private abbrev core (z : X) : Twins x y := inl (inl z)
private abbrev first (p : OscillatingCylinder) : Twins x y := inl (inr p)

private def exchange (e : X ≃ₜ X) : Twins x y → Twins x y :=
  paste (paste (fun z ↦ core (e z)) inr) first

omit [TopologicalSpace X] in
private theorem core_first : (core x : Twins x y) = first origin := by
  unfold core first
  rw [inl_base, inr_base]

omit [TopologicalSpace X] in
private theorem core_second : (core y : Twins x y) = inr origin := by
  unfold core
  rw [inl_base, inr_base]

private theorem exchange_cont (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x) :
    Continuous (exchange (x := x) (y := y) e) := by
  refine continuous_paste (continuous_paste ?_ WedgeAt.continuous_inr ?_) ?_ ?_
  · exact WedgeAt.continuous_inl.comp (WedgeAt.continuous_inl.comp e.continuous)
  · rw [hx]; exact core_second
  · exact WedgeAt.continuous_inl.comp WedgeAt.continuous_inr
  · rw [paste_inl, hy]; exact core_first

private theorem exchange_core (e : X ≃ₜ X) (z : X) :
    exchange e (core z : Twins x y) = core (e z) := by
  simp [exchange, core]

private theorem exchange_first (e : X ≃ₜ X) (hx : e x = y) (p : OscillatingCylinder) :
    exchange e (first p : Twins x y) = inr p := by
  unfold exchange first
  rw [paste_inl]
  exact paste_inr _ _ (by rw [hx]; exact core_second) _

private theorem exchange_second (e : X ≃ₜ X) (hy : e y = x) (p : OscillatingCylinder) :
    exchange e (inr p : Twins x y) = first p :=
  paste_inr _ _ (by rw [paste_inl, hy]; exact core_first) _

omit [TopologicalSpace X] in
private theorem decompose (z : Twins x y) :
    (∃ u, z = core u) ∨ (∃ p, z = first p) ∨ (∃ q, z = inr q) := by
  have hz : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hz with ⟨u, rfl⟩ | ⟨p, rfl⟩
  · have hu : u ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
    rcases hu with ⟨u, rfl⟩ | ⟨p, rfl⟩
    · exact Or.inl ⟨u, rfl⟩
    · exact Or.inr (Or.inl ⟨p, rfl⟩)
  · exact Or.inr (Or.inr ⟨p, rfl⟩)

private theorem exchange_inv (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x) :
    LeftInverse (exchange (x := x) (y := y) e.symm) (exchange e) := by
  intro z
  rcases decompose z with ⟨z, rfl⟩ | ⟨p, rfl⟩ | ⟨q, rfl⟩
  · rw [exchange_core, exchange_core, e.symm_apply_apply]
  · rw [exchange_first e hx, exchange_second e.symm (e.symm_apply_eq.mpr hx.symm)]
  · rw [exchange_second e hy, exchange_first e.symm (e.symm_apply_eq.mpr hy.symm)]

/-- A fixed-point-free homeomorphism exchanging the two attachment points extends
by exchanging the attached copies. -/
theorem twins_noHfpp (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x)
    (hf : ∀ z, e z ≠ z) : ¬HomeomorphismFixedPointProperty (Twins x y) := by
  have hs := e.symm_apply_eq.mpr hy.symm
  have ht := e.symm_apply_eq.mpr hx.symm
  let E : Twins x y ≃ₜ Twins x y :=
    { toFun := exchange e
      invFun := exchange e.symm
      left_inv := exchange_inv e hx hy
      right_inv := exchange_inv e.symm hs ht
      continuous_toFun := exchange_cont e hx hy
      continuous_invFun := exchange_cont e.symm hs ht }
  have h (p : OscillatingCylinder) : (first p : Twins x y) ≠ inr p := by
    intro he
    have h' := (inl_eq_inr_iff.mp he).1
    have heq : (inl y : Attach x) = inr p := h'.symm
    exact hf x (hx.trans (inl_eq_inr_iff.mp heq).1)
  intro hfp
  obtain ⟨z, hz⟩ := hfp.out E
  change exchange e z = z at hz
  rcases decompose z with ⟨z, rfl⟩ | ⟨p, rfl⟩ | ⟨q, rfl⟩
  · rw [exchange_core] at hz
    exact hf z (inl_injective (inl_injective hz))
  · rw [exchange_first e hx] at hz
    exact h p hz.symm
  · rw [exchange_second e hy] at hz
    exact h q hz

/-- The first attachment preserves the marked vertex used by the second. -/
theorem twins_cw [T2Space X] [CompactSpace X] (a : CWComplex (univ : Set X))
    (u v : a.cell 0) :
    CWComplexSpace (Twins (a.map 0 u 0) (a.map 0 v 0)) := by
  obtain ⟨b, j, hj⟩ := cwVertex teeth_zero teeth_one
  unfold Twins Attach origin
  rw [← hj]
  obtain ⟨c, hc⟩ := wedge_marked a b u j
  obtain ⟨k, hk⟩ := hc v
  have : CompactSpace (WedgeAt X OscillatingCylinder (a.map 0 u 0) (b.map 0 j 0)) := by
    rw [hj]; exact attach_compact
  have := (wedge_cw a b u j).t2
  rw [← hk]
  exact wedge_cw c b k j

/-- The two attachments have infinitely many homeomorphism orbits. -/
theorem twins_infinite [T2Space X] [PreconnectedSpace X]
    (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X)) :
    ¬FinitelyManyOrbitsSpace (Twins x y) := by
  have := OscillatingCylinder.contractible
  have : T2Space (Attach x) :=
    (t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace (Attach x) := attach_connected
  have : Nontrivial (Attach x) := nontrivial_of_right
  refine infinite_of_finite_cuts oscillating_no_cut ?_ OscillatingCylinder.infinite_orbits
  refine (Set.finite_singleton glue).subset fun z hz ↦ ?_
  rcases cut_cases z hz with he | ⟨a, _, h⟩ | ⟨b, _, h⟩
  · exact he
  · exact (h (hx a)).elim
  · exact (h (oscillating_no_cut b)).elim

/-- Two attachments on opposite ends of the prism over a space. -/
abbrev Paired (x : X) := Twins (x, (0 : I)) (x, (1 : I))

/-- The prism construction retains both endpoints as vertices. -/
theorem paired_cw [h : CWComplexSpace X] [CompactSpace X] [Nonempty X] :
    CWComplexSpace (Paired (point X)) := by
  have := h.t2
  obtain ⟨a, i, j, hi, hj⟩ := Prism.marked (Classical.choice h.cw)
    (Classical.choice (cwComplex_exists_zeroCell _ (Classical.arbitrary X)))
  have hc := twins_cw a i j
  rw [hi, hj] at hc
  exact hc

/-- The union is compact. -/
theorem paired_compact [CompactSpace X] : CompactSpace (Paired x) := by
  have : CompactSpace (Attach (x, (0 : I))) := attach_compact
  exact attach_compact

/-- The union is connected. -/
theorem paired_connected [PreconnectedSpace X] : PreconnectedSpace (Paired x) := by
  have : PreconnectedSpace (Attach (x, (0 : I))) := attach_connected
  exact attach_connected

/-- Punctured nontrivial products are connected. -/
theorem paired_infinite [T2Space X] [PathConnectedSpace X] [Nontrivial X] :
    ¬FinitelyManyOrbitsSpace (Paired x) := by
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact twins_infinite (fun p ↦ prod_compl_singleton_isPreconnected p.1 p.2)

private def triangle (t : I) : I :=
  ⟨1 - |2*t.val - 1|, sub_nonneg.mpr
    (abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩),
    sub_le_self _ (abs_nonneg _)⟩

private theorem triangle_cont : Continuous triangle := by unfold triangle; fun_prop

/-- A family fixing the marked vertex at time zero and free at time one gives
a fixed-point-free homeomorphism exchanging the two attached copies. -/
theorem paired_motion (g : I → X ≃ₜ X) (hg : Continuous (fun z : I × X ↦ g z.1 z.2))
    (hi : Continuous (fun z : I × X ↦ (g z.1).symm z.2)) (h₀ : g 0 x = x)
    (h₁ : ∀ p, g 1 p ≠ p) : ¬HomeomorphismFixedPointProperty (Paired x) := by
  let E : (X × I) ≃ₜ (X × I) :=
    { toFun := fun z ↦ (g (triangle z.2) z.1, σ z.2)
      invFun := fun z ↦ ((g (triangle (σ z.2))).symm z.1, σ z.2)
      left_inv := by intro z; simp
      right_inv := by intro z; simp
      continuous_toFun :=
        (hg.comp ((triangle_cont.comp continuous_snd).prodMk continuous_fst)).prodMk
          (unitInterval.continuous_symm.comp continuous_snd)
      continuous_invFun :=
        (hi.comp ((triangle_cont.comp (unitInterval.continuous_symm.comp continuous_snd)).prodMk
          continuous_fst)).prodMk (unitInterval.continuous_symm.comp continuous_snd) }
  have ht₀ : triangle 0 = 0 := by norm_num [triangle, Subtype.ext_iff]
  have ht₁ : triangle 1 = 0 := by norm_num [triangle, Subtype.ext_iff]
  refine twins_noHfpp E ?_ ?_ ?_
  · simp [E, ht₀, h₀]
  · simp [E, ht₁, h₀]
  rintro ⟨p, t⟩ h
  have ht : 1 - t.val = t.val := congrArg (fun z ↦ z.2.val) h
  have hmid : triangle t = 1 := by
    apply Subtype.ext
    change 1 - |2*t.val - 1| = 1
    rw [show 2*t.val - 1 = 0 by linarith, abs_zero, sub_zero]
  have hp : g (triangle t) p = p := congrArg Prod.fst h
  rw [hmid] at hp
  exact h₁ p hp

section Group
variable [Group X] [IsTopologicalGroup X] [PathConnectedSpace X] [Nontrivial X]

/-- Translate along a path starting at the identity and ending elsewhere. -/
theorem paired_group : ¬HomeomorphismFixedPointProperty (Paired x) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : X)
  obtain ⟨p⟩ := PathConnectedSpace.joined 1 a
  refine paired_motion (fun t ↦ Homeomorph.mulLeft (p t)) ?_ ?_ ?_ ?_
  · exact (p.continuous.comp continuous_fst).mul continuous_snd
  · exact (p.continuous.comp continuous_fst).inv.mul continuous_snd
  · change p 0 * x = x
    rw [p.source, one_mul]
  · intro z h
    change p 1 * z = z at h
    rw [p.target] at h
    exact ha (mul_right_cancel (h.trans (one_mul _).symm))

/-- Translation in one factor suffices. -/
theorem paired_group_prod {Y : Type} [TopologicalSpace Y] {z : X × Y} :
    ¬HomeomorphismFixedPointProperty (Paired z) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : X)
  obtain ⟨p⟩ := PathConnectedSpace.joined 1 a
  refine paired_motion
    (fun t ↦ (Homeomorph.mulLeft (p t)).prodCongr (Homeomorph.refl Y)) ?_ ?_ ?_ ?_
  · exact ((p.continuous.comp continuous_fst).mul continuous_snd.fst).prodMk continuous_snd.snd
  · exact ((p.continuous.comp continuous_fst).inv.mul continuous_snd.fst).prodMk continuous_snd.snd
  · change (p 0 * z.1, z.2) = z
    rw [p.source, one_mul]
  · intro w h
    have he : p 1 * w.1 = w.1 := congrArg Prod.fst h
    rw [p.target] at he
    exact ha (mul_right_cancel (he.trans (one_mul _).symm))

end Group

private lemma t2_attach [T2Space X] : T2Space (Attach x) :=
  (t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩

/-- Collapse both attachments, then forget the interval coordinate. -/
def pairedEquiv [T2Space X] (x : X) : ContinuousMap.HomotopyEquiv (Paired x) X := by
  have : T2Space (Attach (x, (0 : I))) := t2_attach
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact (attachEquiv _).trans ((attachEquiv _).trans
    ((Homeomorph.prodComm X I).toHomotopyEquiv.trans (prodContractibleSndHomotopyEquiv I X)))

/-- Multiplication lifts through both pointed retractions. -/
theorem paired_hSpace [T2Space X] (h : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (Paired x) := by
  have : T2Space (Attach (x, (0 : I))) := t2_attach
  exact attach_hSpace (attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨h, CWManifolds.unitInterval_admitsHSpaceStructure⟩))

private theorem extend_path {Z : Type} [TopologicalSpace Z] (z : Z)
    {r : C(Z, X)} {j : C(X, Z)} (hr : ∀ y, r (j y) = y)
    (hp : ∀ y, JoinedIn {a | r a = r y} (j (r y)) y) :
    ∃ (R : C(Attach z, X)) (J : C(X, Attach z)), (∀ y, R (J y) = y) ∧
      ∀ y, JoinedIn {a | R a = R y} (J (R y)) y := by
  let R : C(Attach z, X) := ⟨fun y ↦ r (retractLeft y), r.continuous.comp continuous_retractLeft⟩
  let J : C(X, Attach z) := ⟨fun u ↦ inl (j u), WedgeAt.continuous_inl.comp j.continuous⟩
  refine ⟨R, J, fun u ↦ by simp [R, J, hr], fun y ↦ ?_⟩
  have aux (b : Z) : JoinedIn {a | R a = r b} (J (r b)) (inl b) := by
    obtain ⟨γ, hγ⟩ := hp b
    refine ⟨γ.map WedgeAt.continuous_inl, fun t ↦ ?_⟩
    change r (retractLeft (inl (γ t) : Attach z)) = r b
    rw [retractLeft_inl]
    exact hγ t
  have hy : y ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hy with ⟨b, rfl⟩ | ⟨b, rfl⟩
  · rw [show R (inl b) = r b by simp [R]]
    exact aux b
  · rw [show R (inr b) = r z by simp [R]]
    apply (aux z).trans
    have := OscillatingCylinder.contractible
    obtain ⟨γ⟩ := PathConnectedSpace.joined origin b
    rw [inl_base, ← inr_base]
    refine ⟨γ.map WedgeAt.continuous_inr, fun t ↦ ?_⟩
    change r (retractLeft (inr (γ t) : Attach z)) = r z
    rw [retractLeft_inr]

/-- A multiplication on the paired construction descends to a homogeneous base. -/
theorem paired_noHSpace [CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    (h : ¬AdmitsHSpaceStructure X) : ¬AdmitsHSpaceStructure (Paired x) := by
  let j : C(X, X × I) := ⟨fun z ↦ (z, 0), continuous_id.prodMk continuous_const⟩
  have hp (y : X × I) : JoinedIn {a | a.1 = y.1} (j y.1) y := by
    refine ⟨⟨⟨fun t ↦ (y.1, t * y.2), by fun_prop⟩, ?_, ?_⟩, fun t ↦ rfl⟩
    · exact Prod.ext rfl (zero_mul y.2)
    · exact Prod.ext rfl (one_mul y.2)
  obtain ⟨r, i, hr, hi⟩ := extend_path (x, (0 : I)) (r := ContinuousMap.fst) (j := j)
    (fun _ ↦ rfl) hp
  obtain ⟨R, J, hR, hJ⟩ := extend_path (inl (x, (1 : I)) : Attach (x, (0 : I))) hr hi
  intro hm
  apply h
  refine hSpace_of_fiber_paths R J hR ?_ hm
  intro y
  obtain ⟨γ, hγ⟩ := hJ y
  exact ⟨γ.toContinuousMap, γ.source, γ.target, hγ⟩

end TopologyByExample.Wild

end

end _Consolidated_018

-- Source: TopologyByExample.Spaces.CWKleinAttachments
section _Consolidated_019

/-!
# Contractible attachments to the Klein bottle

An attached interval leaves finitely many orbits and an attached oscillating
cylinder gives infinitely many. Attaching two oscillating cylinders on opposite
ends of a prism restores a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWKleinBottle

open CWComplexes Wild GraphStick

attribute [local instance] cwComplexSpace homogeneous nontrivial

theorem cylinder_not_homogeneous : ¬HomogeneousSpace (CWKleinBottle × I) :=
  CWComplexes.cylinder_not_homogeneous

theorem punctured (x : CWKleinBottle) : IsPreconnected ({x}ᶜ : Set CWKleinBottle) := by
  let J := Ico (-1 : ℝ) 1
  let a : J := ⟨0, by norm_num [J]⟩
  let b : J := ⟨-1, by norm_num [J]⟩
  have : Nontrivial J := ⟨a,b, fun h ↦ by
    have he : (0 : ℝ) = -1 := congrArg Subtype.val h
    norm_num at he⟩
  have : PathConnectedSpace J :=
    isPathConnected_iff_pathConnectedSpace.mp ((convex_Ico _ _).isPathConnected ⟨_, a.property⟩)
  let f (p : J × J) := q (p.1,p.2)
  have hc : Continuous f := q_cont.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))
  have he : f '' {(a,a)}ᶜ = {q 0}ᶜ := by
    ext z
    constructor
    · rintro ⟨⟨u,v⟩, h, rfl⟩ hz
      have hp : (u.val,v.val) = (0,0) :=
        square_inj ⟨u.property, v.property⟩ ⟨a.property,a.property⟩ hz
      exact h (Prod.ext (Subtype.ext (congrArg Prod.fst hp)) (Subtype.ext (congrArg Prod.snd hp)))
    · intro hz
      obtain ⟨⟨u,v⟩, ⟨hu,hv⟩, rfl⟩ := square_surj z
      exact ⟨(⟨u,hu⟩,⟨v,hv⟩), fun h ↦ hz (congrArg f (show _ = (a,a) from h)), rfl⟩
  have hp := (prod_compl_singleton_isPreconnected a a).image f hc.continuousOn
  rw [he] at hp
  obtain ⟨φ,rfl⟩ := homogeneous.out (q 0) x
  have hi := hp.image φ φ.continuous.continuousOn
  change IsPreconnected (φ.toEquiv '' _) at hi
  rw [Equiv.image_compl, image_singleton] at hi
  exact hi

private theorem noFpp : ¬FixedPointProperty CWKleinBottle :=
  fun _ ↦ not_hfpp HomeoGroups.fixedPointProperty_hfpp

/-- An interval attached at the image of the origin. -/
abbrev Stick := CWStick CWKleinBottle (q 0)

namespace Stick

theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace
theorem compact : CompactSpace Stick := cwStick_compactSpace
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace (x₀ := q 0)).toPreconnectedSpace
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (punctured _)
theorem fpp : ¬FixedPointProperty Stick := cwStick_not_fixedPointProperty noFpp
theorem not_homogeneous : ¬HomogeneousSpace Stick := cwStick_not_homogeneous (punctured _)
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  have := cw_compact_finiteDimensional (X := CWKleinBottle)
  have := cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous (X := CWKleinBottle)
  exact cwStick_finitelyManyOrbits (punctured _)
theorem asph : AsphericalSpace Stick := cwStick_aspherical_iff.mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr euler
theorem homology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ not_torsionFreeHomology (cwStick_torsionFreeHomology_iff.mp h)
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ not_trivialFirstHomology (cwStick_trivialFirstHomology_iff.mp h)

end Stick

/-- A single oscillating cylinder attached at a vertex. -/
abbrev Single := Attach (point CWKleinBottle)

namespace Single

theorem cw : CWComplexSpace Single := attach_cw
theorem compact : CompactSpace Single := attach_compact
theorem connected : PreconnectedSpace Single := attach_connected
theorem hfpp : HomeomorphismFixedPointProperty Single := attach_hfpp punctured
theorem orbits : ¬FinitelyManyOrbitsSpace Single := attach_infinite punctured
theorem fpp : ¬FixedPointProperty Single := attach_noFpp noFpp

theorem asph : AsphericalSpace Single :=
  (asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)).mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Single :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)).mpr euler
theorem homology : ¬TorsionFreeHomologySpace Single :=
  fun h ↦ not_torsionFreeHomology
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)).mp h)
theorem first : ¬TrivialFirstHomologySpace Single :=
  fun h ↦ not_trivialFirstHomology
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _)).mp h)

end Single

/-- Two oscillating cylinders attached at opposite prism vertices. -/
abbrev Double := Paired (point CWKleinBottle)

namespace Double

theorem cw : CWComplexSpace Double := paired_cw
theorem compact : CompactSpace Double := paired_compact
theorem connected : PreconnectedSpace Double := paired_connected
theorem hfpp : ¬HomeomorphismFixedPointProperty Double := by
  obtain ⟨g, hg, hi, h₀, h₁⟩ := vertical_motion
  exact paired_motion g hg hi (h₀ _) h₁
theorem orbits : ¬FinitelyManyOrbitsSpace Double := paired_infinite

theorem asph : AsphericalSpace Double :=
  (asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)).mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Double :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)).mpr euler
theorem homology : ¬TorsionFreeHomologySpace Double :=
  fun h ↦ not_torsionFreeHomology
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)).mp h)
theorem first : ¬TrivialFirstHomologySpace Double :=
  fun h ↦ not_trivialFirstHomology
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)).mp h)

end Double

end TopologyByExample.CWKleinBottle

end

end _Consolidated_019

-- Source: TopologyByExample.Spaces.CWWildMotion
section _Consolidated_020

/-!
# Moving the sphere between the ends of a prism

Join a reflection fixing the chosen vertex to the antipodal map by composing
two line reflections and a negation. Along the middle slice of the prism
the antipodal map acts without fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.Wild

local notation "S²" => EuclSphere 2
local notation "E" => EuclideanSpace ℝ (Fin 3)

private def reflectFun (v p : S²) : S² :=
  ⟨(Submodule.span ℝ ({v.val} : Set E)).reflection p.val, by
    rw [mem_sphere_zero_iff_norm, LinearIsometryEquiv.norm_map, norm_eq_of_mem_sphere p]⟩

private def reflect (v : S²) : S² ≃ₜ S² :=
  have hf : Continuous (reflectFun v) := by
    exact ((Submodule.span ℝ ({v.val} : Set E)).reflection.continuous.comp
      continuous_subtypeVal).subtype_mk (fun p ↦ (reflectFun v p).property)
  have hi : Function.LeftInverse (reflectFun v) (reflectFun v) := fun p ↦
    Subtype.ext (Submodule.reflection_reflection _ p.val)
  ⟨⟨reflectFun v, reflectFun v, hi, hi⟩, hf, hf⟩

private lemma reflected (v p : S²) :
    (reflect v p).val = (2 : ℕ) • inner ℝ v.val p.val • v.val - p.val := by
  change (Submodule.span ℝ ({v.val} : Set E)).reflection p.val = _
  rw [Submodule.reflection_singleton_apply, norm_eq_of_mem_sphere v,
    RCLike.ofReal_one, one_pow, div_one]

private lemma joint : Continuous (fun q : S² × S² ↦ reflect q.1 q.2) := by
  apply continuous_induced_rng.mpr
  change Continuous (fun q : S² × S² ↦ (reflect q.1 q.2).val)
  simp_rw [reflected]
  fun_prop

private lemma twice (v p : S²) : reflect v (reflect v p) = p :=
  (reflect v).left_inv p

private def anti : S² ≃ₜ S² :=
  let F : S² → S² := fun p ↦ ⟨-p.val, by simp⟩
  have hf : Continuous F := continuous_subtypeVal.neg.subtype_mk
    (fun p ↦ (F p).property)
  have hi : Function.LeftInverse F F := fun p ↦ Subtype.ext (neg_neg _)
  ⟨⟨F, F, hi, hi⟩, hf, hf⟩

private lemma reflect_symm (v : S²) : (reflect v).symm = reflect v := rfl

private lemma anti_symm : anti.symm = anti := rfl

private lemma apply_to (f g : I × S² → S²) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun z ↦ reflect (f z) (g z)) :=
  joint.comp (f := fun z : I × S² ↦ (f z, g z)) (hf.prodMk hg)

/-- The prism over the sphere with oscillating cylinders attached at both ends
has a fixed-point-free homeomorphism. -/
theorem paired_sphere {x : S²} : ¬HomeomorphismFixedPointProperty (Paired x) := by
  have : PathConnectedSpace S² := Sphere.pathConnectedSpace
  let f : S² → ℝ := fun y ↦ inner ℝ y.val x.val
  have cf : Continuous f := continuous_subtypeVal.inner continuous_const
  have hv : inner ℝ x.val x.val = 1 := by
    rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x, one_pow]
  obtain ⟨v, h⟩ := intermediate_value_univ (anti x) x cf
    (show (0 : ℝ) ∈ Icc (f (anti x)) (f x) from by
      change inner ℝ (-x.val) x.val ≤ 0 ∧ 0 ≤ inner ℝ x.val x.val
      rw [inner_neg_left, hv]; norm_num)
  obtain ⟨p⟩ := PathConnectedSpace.joined v x
  let g : I → S² ≃ₜ S² := fun t ↦ ((reflect (p t)).trans (reflect x)).trans anti
  refine paired_motion g ?_ ?_ ?_ ?_
  · simp only [g, Homeomorph.trans_apply]
    apply Continuous.comp (f := fun z : I × S² ↦ reflect x (reflect (p z.1) z.2))
      anti.continuous
    apply apply_to (fun _ ↦ x) (fun z ↦ reflect (p z.1) z.2) continuous_const
    exact apply_to (fun z ↦ p z.1) (fun z ↦ z.2) (p.continuous.comp continuous_fst) continuous_snd
  · simp only [g, Homeomorph.symm_trans_apply, reflect_symm, anti_symm]
    apply apply_to (fun z ↦ p z.1) (fun z ↦ reflect x (anti z.2))
      (p.continuous.comp continuous_fst)
    exact apply_to (fun _ ↦ x) (fun z ↦ anti z.2) continuous_const
      (anti.continuous.comp continuous_snd)
  · simp only [g, Homeomorph.trans_apply, p.source]
    apply Subtype.ext
    change -(reflect x (reflect v x)).val = x.val
    change inner ℝ v.val x.val = 0 at h
    rw [reflected, reflected, h, zero_smul, smul_zero, zero_sub, inner_neg_right, hv]
    simp
    abel
  · intro z hz
    simp only [g, Homeomorph.trans_apply, p.target, twice] at hz
    have hneg : -z.val = z.val := congrArg Subtype.val hz
    have hz1 : inner ℝ z.val z.val = 1 := by
      rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere z, one_pow]
    have h0 := congrArg (fun u : E ↦ inner ℝ u z.val) hneg
    change inner ℝ (-z.val) z.val = inner ℝ z.val z.val at h0
    rw [inner_neg_left, hz1] at h0
    norm_num at h0

end TopologyByExample.Wild

end

end _Consolidated_020
