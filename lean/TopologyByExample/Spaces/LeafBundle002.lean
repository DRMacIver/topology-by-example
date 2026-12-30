/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.CWWildAttach
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalOrder
import Mathlib.Tactic.Lemma

/-!
# `TopologyByExample.Spaces.LeafBundle002`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CWGraphManifoldSticks
section _Consolidated_001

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
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWSuspendedWild
section _Consolidated_002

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
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CWTwinCircle
section _Consolidated_003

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
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CWWildProfiles
section _Consolidated_004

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

theorem circle_noFpp : ¬FixedPointProperty Circle := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (1 : Circle)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ a * x) (continuous_const.mul continuous_id)
  exact ha (mul_right_cancel (hx.trans (one_mul x).symm))

theorem circle_hSpace : AdmitsHSpaceStructure Circle := by
  have := topologicalGroup_admitsTopologicalGroupStructure Circle
  exact admitsTopologicalGroupStructure_admitsHSpaceStructure


open RealProjectivePlane

private theorem puncturedRP2 (x : RealProjectivePlane) :
    IsPreconnected ({x}ᶜ : Set RealProjectivePlane) := by
  obtain ⟨p, rfl⟩ := surjective_ofSphere x
  let q : EuclSphere 2 := ⟨-p.val, by simp⟩
  have h : ofSphere ⁻¹' ({ofSphere p}ᶜ : Set RealProjectivePlane) = {p, q}ᶜ := by
    ext z
    simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, ofSphere_eq_iff,
        Subtype.ext_iff, not_or, Nat.reduceAdd, mem_insert_iff, q]
  rw [← Set.image_preimage_eq ({ofSphere p}ᶜ : Set RealProjectivePlane) surjective_ofSphere, h]
  exact (Sphere.isPreconnected_compl_pair p q).image _ continuous_ofSphere.continuousOn

private theorem puncturedSphere (x : EuclSphere 2) :
    IsPreconnected ({x}ᶜ : Set (EuclSphere 2)) := by
  simpa only [mem_singleton_iff, insert_eq_of_mem] using Sphere.isPreconnected_compl_pair x x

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
  attach_infinite puncturedRP2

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
end _Consolidated_004

-- Source: TopologyByExample.Spaces.RudinManifoldBooking
section _Consolidated_005

/-!
# Rudin’s manifold and the choice of abscissae

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold

open Cardinal BernsteinRecursion

/-- Horizontal and vertical coordinate interval. -/
abbrev I := Ioo (0 : ℝ) 1

/-- The parameter square for each chart. -/
abbrev D := I × I

/-- The standard vertical parameter for the prescribed limit points. -/
def mid : I := ⟨1 / 2, by constructor <;> norm_num⟩

/-- The axis of the collapsed square. -/
def axis (x : I) : I × ℝ := (x, 0)

/-- Collapse the second square vertically onto the axis of the first. -/
def place (b : Bool) (d : D) : I × ℝ := (d.1, if b then 0 else d.2.val)

/-- The part of the axis approached by a given subset. -/
def trace (b : Bool) (s : Set D) : Set I := axis ⁻¹' closure (place b '' s)

/-- Traces are closed. -/
theorem trace_closed (b : Bool) (s : Set D) : IsClosed (trace b s) :=
  isClosed_closure.preimage (continuous_id.prodMk continuous_const)

/-- A requirement to approach a common point from two sequences. For upper points
the two sequences coincide. -/
def Req := {r : Bool × (ℕ → D) × (ℕ → D) //
  (r.1 = false → r.2.1 = r.2.2) ∧
  ¬ (trace r.1 (range r.2.1) ∩ trace r.1 (range r.2.2)).Countable}

namespace Req

/-- True for a pair from the lower square. -/
def kind (r : Req) := r.val.1

/-- First sequence. -/
def left (r : Req) := r.val.2.1

/-- Second sequence. -/
def right (r : Req) := r.val.2.2

/-- Possible abscissae for a common limit. -/
def target (r : Req) := trace r.kind (range r.left) ∩ trace r.kind (range r.right)

/-- All abscissae used by a requirement. -/
def used (r : Req) := range (Prod.fst ∘ r.left) ∪ range (Prod.fst ∘ r.right)

private theorem mk_I : #I = 𝔠 := mk_Ioo_real zero_lt_one

/-- The enumerated family has size at most continuum. -/
theorem card_req : #Req ≤ #Index := by
  rw [cardinal_index]
  refine (mk_subtype_le _).trans ?_
  simp only [D, mk_prod, mk_arrow, lift_id, mk_I, mk_nat, mk_bool,
    continuum_mul_self, continuum_power_aleph0, ofNat_mul_continuum, le_refl]

/-- Position in a well-order with small initial segments. -/
def serial : Req ↪ Index := ((Cardinal.le_def _ _).mp card_req).some

instance : LinearOrder Req := LinearOrder.lift' serial serial.injective

instance : WellFoundedLT Req := InvImage.wf serial wellFounded_lt

private theorem small (r : Req) : #(Iio r) < 𝔠 := by
  let f : Iio r → Iio (serial r) := fun s ↦ ⟨serial s.val, s.property⟩
  exact (mk_le_of_injective (f := f) fun _ _ h ↦ Subtype.ext <|
    serial.injective (congrArg Subtype.val h)).trans_lt (cardinal_initial _)

private theorem card_target (r : Req) : #r.target = 𝔠 := by
  have : PolishSpace I := isOpen_Ioo.polishSpace
  have h : IsClosed r.target := (trace_closed _ _).inter (trace_closed _ _)
  obtain ⟨f, hf, -, hi⟩ := h.exists_nat_bool_injection_of_not_countable r.property.2
  refine le_antisymm ((mk_set_le _).trans_eq mk_I) ?_
  let g : (ℕ → Bool) → r.target := fun n ↦ ⟨f n, hf (mem_range_self _)⟩
  simpa only [ge_iff_le, mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const,
      lift_eq_id, id_eq, mk_eq_aleph0,
      two_power_aleph0] using mk_le_of_injective (f := g) fun _ _ h ↦ hi (congrArg Subtype.val h)

/-- Left isolated points, rationals and used abscissae. -/
def exceptions (r : Req) :=
  {x | x ∈ r.target ∧ 𝓝[r.target ∩ Iio x] x = ⊥} ∪
    (Subtype.val ⁻¹' range (fun q : ℚ ↦ (q : ℝ)) : Set I) ∪ r.used

private theorem exceptions_countable (r : Req) : r.exceptions.Countable :=
  (countable_setOfPred_isolated_left_within.union
    ((countable_range _).preimage Subtype.val_injective)).union
      ((countable_range _).union (countable_range _))

/-- A fresh choice is available after every proper initial segment. -/
theorem available (r : Req) (old : ∀ s, s < r → I) :
    ∃ x ∈ r.target, x ∉ r.exceptions ∧ ∀ s (hs : s < r), x ∉ s.used ∧ x ≠ old s hs := by
  let M := r.exceptions ∪ ⋃ s : Iio r, insert (old s s.property) s.val.used
  have h : #M < 𝔠 := by
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
      ((le_aleph0_iff_set_countable.mpr r.exceptions_countable).trans_lt aleph0_lt_continuum)
      ((mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_lt_continuum.le r.small ?_)))
    refine lt_of_le_of_lt (ciSup_le' fun s ↦ le_aleph0_iff_set_countable.mpr ?_)
      aleph0_lt_continuum
    exact ((countable_range _).union (countable_range _)).insert _
  obtain ⟨x, hx, hn⟩ := exists_outside r.card_target h
  refine ⟨x, hx, fun h ↦ hn (.inl h), fun s hs ↦ ⟨?_, ?_⟩⟩
  · exact fun h ↦ hn (.inr (mem_iUnion.mpr ⟨⟨s, hs⟩, .inr h⟩))
  · exact fun h ↦ hn (.inr (mem_iUnion.mpr ⟨⟨s, hs⟩, .inl h⟩))

/-- The new abscissa at a stage of the recursion. -/
def tag : Req → I := wellFounded_lt.fix fun r old ↦ (available r old).choose

private theorem tag_spec (r : Req) :
    r.tag ∈ r.target ∧ r.tag ∉ r.exceptions ∧ ∀ s < r, r.tag ∉ s.used ∧ r.tag ≠ s.tag := by
  rw [tag, WellFounded.fix_eq]
  exact (available r fun s _ ↦ s.tag).choose_spec

/-- No two stages choose the same abscissa. -/
theorem tag_inj : Function.Injective tag := by
  intro r s h
  rcases lt_trichotomy r s with h' | h' | h'
  · exact ((s.tag_spec.2.2 r h').2 h.symm).elim
  · exact h'
  · exact ((r.tag_spec.2.2 s h').2 h).elim

/-- The dependencies of a chart all lie at earlier stages. -/
def Prior (x a : I) : Prop := ∃ r : Req, r.tag = a ∧ x ∈ r.used

/-- Well-foundedness allows charts to call all the charts they depend on. -/
theorem prior_wf : WellFounded Prior := by
  classical
  let rank : I → WithBot Req := fun x ↦ if h : ∃ r, tag r = x then ↑h.choose else ⊥
  have hr (r : Req) : rank r.tag = r := by
    have h : ∃ s, tag s = r.tag := ⟨r, rfl⟩
    simp only [rank, dite_eq_left h, tag_inj h.choose_spec]
  refine (InvImage.wf rank wellFounded_lt).mono ?_
  rintro x _ ⟨r, rfl, hx⟩
  change rank x < rank r.tag
  rw [hr]
  by_cases h : ∃ s, tag s = x
  · obtain ⟨s, rfl⟩ := h
    rw [hr, WithBot.coe_lt_coe]
    rcases lt_trichotomy s r with H | H | H
    · exact H
    · subst s
      exact (r.tag_spec.2.1 (.inr hx)).elim
    · exact ((s.tag_spec.2.2 r H).1 hx).elim
  · simp only [h, ↓reduceDIte, WithBot.bot_lt_coe, rank]

/-- The sequences alternate in the construction. -/
def side (r : Req) (n : ℕ) : ℕ → D := if n % 2 = 0 then r.left else r.right

/-- Geometric bounds on panel heights. -/
def bound (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

/-- The panel bounds are positive. -/
theorem bound_pos (n : ℕ) : 0 < bound n := by unfold bound; positivity

/-- No panel needs heights above one. -/
theorem bound_le (n : ℕ) : bound n ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

/-- The panel bounds converge to zero. -/
theorem bound_zero : Tendsto bound atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)

private theorem approach (r : Req) (n : ℕ) (x : I) (hx : x < r.tag) :
    ∃ d ∈ range (r.side n), x < d.1 ∧ d.1 < r.tag ∧ (place r.kind d).2 < bound (n + 1) := by
  have hn : (𝓝[r.target ∩ Iio r.tag] r.tag).NeBot :=
    ⟨fun h ↦ r.tag_spec.2.1 (.inl (.inl ⟨r.tag_spec.1, h⟩))⟩
  obtain ⟨y, ⟨hy, hyt⟩, hxy⟩ := Filter.nonempty_of_mem (f := 𝓝[r.target ∩ Iio r.tag] r.tag)
    (inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hx)))
  have hy' : y ∈ trace r.kind (range (r.side n)) := by
    unfold side
    split
    · exact hy.1
    · exact hy.2
  obtain ⟨_, ⟨hl, hh⟩, d, hd, rfl⟩ := mem_closure_iff.mp hy'
    (Ioo x r.tag ×ˢ Iio (bound (n + 1))) (isOpen_Ioo.prod isOpen_Iio)
      ⟨⟨hxy, hyt⟩, bound_pos _⟩
  exact ⟨d, hd, hl.1, hl.2, hh⟩

/-- A sequence of interpolation data approaching the tag strictly from the left. -/
structure Witness (r : Req) where
  /-- Points of interpolation. -/
  d : ℕ → D
  /-- Membership in the prescribed sequence. -/
  mem : ∀ n, d n ∈ range (r.side n)
  /-- Increasing abscissae. -/
  inc : StrictMono (fun n ↦ (d n).1)
  /-- Every abscissa lies below the tag. -/
  lt : ∀ n, (d n).1 < r.tag
  /-- Abscissae approach the tag. -/
  lim : Tendsto (fun n ↦ (d n).1) atTop (𝓝 r.tag)
  /-- Upper points approach the axis quickly. -/
  height : ∀ n, (place r.kind (d n)).2 < bound (n + 1)

/-- The sequences can be thinned to satisfy the interpolation bounds. -/
theorem witness_exists (r : Req) : Nonempty (Witness r) := by
  obtain ⟨u, -, hu, ht⟩ := exists_seq_strictMono_tendsto r.tag
  choose f hf h using r.approach
  let g : ℕ → {d : D // d.1 < r.tag} := Nat.rec
    ⟨f 0 _ (hu 0), (h 0 _ (hu 0)).2.1⟩
    (fun n p ↦ ⟨f (n + 1) _ (max_lt (hu (n + 1)) p.property),
      (h (n + 1) _ (max_lt (hu (n + 1)) p.property)).2.1⟩)
  have hg (n) : u n < (g n).val.1 ∧ (g n).val ∈ range (r.side n) ∧
      (place r.kind (g n).val).2 < bound (n + 1) := by
    cases n with
    | zero => exact ⟨(h _ _ (hu 0)).1, hf _ _ (hu 0), (h _ _ (hu 0)).2.2⟩
    | succ n =>
      have hh := h (n + 1) _ (max_lt (hu (n + 1)) (g n).property)
      exact ⟨(le_max_left _ _).trans_lt hh.1, hf _ _ _, hh.2.2⟩
  refine ⟨fun n ↦ (g n).val, fun n ↦ (hg n).2.1, strictMono_nat_of_lt_succ ?_,
    fun n ↦ (g n).property, tendsto_of_tendsto_of_tendsto_of_le_of_le ht tendsto_const_nhds
      (fun n ↦ (hg n).1.le) (fun n ↦ (g n).property.le), fun n ↦ (hg n).2.2⟩
  exact fun n ↦ (le_max_right _ _).trans_lt (h (n + 1) _
    (max_lt (hu (n + 1)) (g n).property)).1

/-- Each chosen point depends on an earlier chart. -/
theorem Witness.prior {r : Req} (w : Witness r) (n : ℕ) : Prior (w.d n).1 r.tag := by
  refine ⟨r, rfl, ?_⟩
  obtain ⟨m, hm⟩ := w.mem n
  unfold side at hm
  rw [← hm]
  split
  · exact .inl ⟨m, rfl⟩
  · exact .inr ⟨m, rfl⟩

end Req

end TopologyByExample.RudinManifold

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.RudinManifoldPanel
section _Consolidated_006

/-!
# Rudin’s manifold and interpolation between vertical strips

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


/-- A vertical parametrisation at each abscissa. True indicates a lower fibre. -/
abbrev Panel := I → Bool × (I → I)

namespace Panel

/-- Height after collapsing lower fibres to the axis. -/
def level (p : Panel) (x y : I) : ℝ := if (p x).1 then 0 else ((p x).2 y).val

/-- The lower support. -/
def supp (p : Panel) : Set I := {x | (p x).1 = true}

/-- Regularity required of all intermediate parametrisations. -/
structure Good (p : Panel) : Prop where
  /-- No vertical folding. -/
  mono : ∀ x, StrictMono (p x).2
  /-- Only countably many fibres are lower. -/
  small : (supp p).Countable
  /-- The collapsed height is jointly continuous. -/
  cont : Continuous (fun d : D ↦ level p d.1 d.2)
  /-- Entire fibres shrink towards every lower abscissa. -/
  thin : ∀ x ∈ supp p, ∀ ε : ℝ, 0 < ε → ∀ᶠ t in 𝓝 x, ∀ y, level p t y < ε

/-- Collapsed heights are nonnegative. -/
theorem level_nonneg (p : Panel) (x y : I) : 0 ≤ level p x y := by
  unfold level
  split
  · exact le_rfl
  · exact ((p x).2 y).property.1.le

/-- Collapsed heights are strictly below one. -/
theorem level_lt (p : Panel) (x y : I) : level p x y < 1 := by
  unfold level
  split
  · exact zero_lt_one
  · exact ((p x).2 y).property.2

/-- Upper fibres have strictly positive height. -/
theorem level_pos {p : Panel} {x : I} (h : (p x).1 = false) (y : I) :
    0 < level p x y := by
  simpa only [level, h, Bool.false_eq_true, ↓reduceIte] using ((p x).2 y).property.1

variable {p q : Panel} {a b : I}

/-- Affine interpolation of two heights. -/
def mix (a b x : I) (u v : ℝ) : ℝ :=
  ((b.val - x.val) * u + (x.val - a.val) * v) / (b.val - a.val)

/-- Interpolation preserves strict bounds. -/
theorem mix_between {x : I} {u v l r : ℝ} (hx : a < x) (hy : x < b)
    (hu : l < u ∧ u < r) (hv : l < v ∧ v < r) :
    l < mix a b x u v ∧ mix a b x u v < r := by
  have h₁ : 0 < b.val - x.val := sub_pos.mpr hy
  have h₂ : 0 < x.val - a.val := sub_pos.mpr hx
  have h₃ : 0 < b.val - a.val := sub_pos.mpr (hx.trans hy)
  unfold mix
  constructor
  · rw [lt_div_iff₀ h₃]
    nlinarith [mul_lt_mul_of_pos_left hu.1 h₁, mul_lt_mul_of_pos_left hv.1 h₂]
  · rw [div_lt_iff₀ h₃]
    nlinarith [mul_lt_mul_of_pos_left hu.2 h₁, mul_lt_mul_of_pos_left hv.2 h₂]

/-- Keep the left parametrisation through the first cut and the right one
from the second cut, filling the intervening gap by linear interpolation. -/
def splice (p q : Panel) (a b : I) : Panel := fun x ↦
  if hx : x ≤ a then p x else if hy : b ≤ x then q x else
    (false, fun y ↦ ⟨mix a b x ((p a).2 y).val ((q b).2 y).val,
      mix_between (lt_of_not_ge hx) (lt_of_not_ge hy) ((p a).2 y).property
        ((q b).2 y).property⟩)

/-- The left panel remains unchanged up to the first cut. -/
theorem splice_left {x : I} (h : x ≤ a) : splice p q a b x = p x := by
  simp only [splice, h, ↓reduceDIte]

/-- The right panel remains unchanged from the second cut onwards. -/
theorem splice_right (hab : a < b) {x : I} (h : b ≤ x) : splice p q a b x = q x := by
  simp only [splice, (hab.trans_le h).not_ge, ↓reduceDIte, h]

/-- The only lower points after splicing occur strictly inside the retained parts. -/
theorem splice_lower (ha : (p a).1 = false) (hb : (q b).1 = false)
    {x : I} (hx : x ∈ supp (splice p q a b)) :
    x < a ∧ x ∈ supp p ∨ b < x ∧ x ∈ supp q := by
  change (splice p q a b x).1 = true at hx
  unfold splice at hx
  split at hx
  · rename_i h
    exact .inl ⟨h.lt_of_ne (by rintro rfl; simp only [ha, Bool.false_eq_true] at hx), hx⟩
  split at hx
  · rename_i h
    exact .inr ⟨h.lt_of_ne (by rintro rfl; simp only [hb, Bool.false_eq_true] at hx), hx⟩
  · contradiction

private theorem splice_formula (ha : (p a).1 = false) (hb : (q b).1 = false) (x y : I) :
    level (splice p q a b) x y =
      if x ≤ a then level p x y else if b ≤ x then level q x y else
        mix a b x (level p a y) (level q b y) := by
  unfold level splice
  split
  · rfl
  split
  · rfl
  · simp only [Bool.false_eq_true, ↓reduceIte, ha, hb]

/-- A common strict upper bound at the cuts holds throughout the gap. -/
theorem splice_bound (ha : (p a).1 = false) (hb : (q b).1 = false)
    {x y : I} {ε : ℝ} (hx : a ≤ x) (hy : x ≤ b)
    (hu : level p a y < ε) (hv : level q b y < ε) :
    level (splice p q a b) x y < ε := by
  rw [splice_formula ha hb]
  split
  · rename_i h
    rwa [h.antisymm hx]
  split
  · rename_i h
    rwa [hy.antisymm h]
  · rename_i h₁ h₂
    exact (mix_between (lt_of_not_ge h₁) (lt_of_not_ge h₂)
      ⟨level_pos ha _, hu⟩ ⟨level_pos hb _, hv⟩).2

/-- Splicing at upper fibres preserves regularity. -/
theorem Good.splice_good (hp : Good p) (hq : Good q) (hab : a < b)
    (ha : (p a).1 = false) (hb : (q b).1 = false) : Good (splice p q a b) where
  mono x := by
    unfold splice
    split
    · exact hp.mono x
    split
    · exact hq.mono x
    rename_i h₁ h₂
    intro y z hy
    have h₃ : 0 < b.val - a.val := sub_pos.mpr hab
    exact div_lt_div_of_pos_right (add_lt_add
      (mul_lt_mul_of_pos_left (show ((p a).2 y).val < ((p a).2 z).val from hp.mono _ hy)
        (sub_pos.mpr (lt_of_not_ge h₂)))
      (mul_lt_mul_of_pos_left (show ((q b).2 y).val < ((q b).2 z).val from hq.mono _ hy)
        (sub_pos.mpr (lt_of_not_ge h₁)))) h₃
  small := (hp.small.union hq.small).mono fun _ hx ↦
    (splice_lower ha hb hx).imp And.right And.right
  cont := by
    have hn : b.val - a.val ≠ 0 := (sub_pos.mpr (show a.val < b.val from hab)).ne'
    have hc : Continuous (fun d : D ↦ mix a b d.1 (level p a d.2) (level q b d.2)) := by
      have hl : Continuous (fun d : D ↦ level p a d.2) :=
        hp.cont.comp (continuous_const.prodMk continuous_snd)
      have hr : Continuous (fun d : D ↦ level q b d.2) :=
        hq.cont.comp (continuous_const.prodMk continuous_snd)
      unfold mix
      fun_prop
    simp_rw [splice_formula ha hb]
    refine hp.cont.if_le (hq.cont.if_le hc continuous_const continuous_fst ?_)
      continuous_fst continuous_const ?_
    · intro d hd
      simp only [← hd, mix, sub_self, zero_mul, zero_add, ne_eq, hn, not_false_eq_true,
          mul_div_cancel_left₀]
    · intro d hd
      simp only [hd, hab.not_ge, ↓reduceIte, mix, sub_self, zero_mul, add_zero, ne_eq, hn,
          not_false_eq_true, mul_div_cancel_left₀]
  thin x hx ε hε := by
    rcases splice_lower ha hb hx with ⟨hl, hh⟩ | ⟨hr, hh⟩
    · filter_upwards [gt_mem_nhds hl, hp.thin x hh ε hε] with t ht hh'
      simpa only [level, splice_left (le_of_lt ht)] using hh'
    · filter_upwards [lt_mem_nhds hr, hq.thin x hh ε hε] with t ht hh'
      simpa only [level, splice_right hab (le_of_lt ht)] using hh'

/-- Every nonempty horizontal interval admits an upper fibre. -/
theorem Good.gap (hp : Good p) (hab : a < b) :
    ∃ x ∈ Ioo a b, (p x).1 = false := by
  by_contra! h
  have hc : (Ioo a.val b.val).Countable := by
    refine (hp.small.image Subtype.val).mono ?_
    intro t ht
    let x : I := ⟨t, a.property.1.trans ht.1, ht.2.trans b.property.2⟩
    exact ⟨x, Bool.eq_true_of_not_eq_false (h x ⟨ht.1, ht.2⟩), rfl⟩
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Ioo_real hab] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- The default chart, also used to the right of every new abscissa. -/
def basic (a : I) : Panel := fun x ↦
  if h : x = a then (true, id) else
    (false, fun y ↦ ⟨|x.val - a.val| * ((y.val + 1) / 2), by
      have hn : 0 < |x.val - a.val| := abs_pos.mpr (sub_ne_zero.mpr
        (fun he ↦ h (Subtype.ext he)))
      have hl : |x.val - a.val| < 1 := abs_lt.mpr (by
        constructor <;> linarith [x.property.1, x.property.2, a.property.1, a.property.2])
      have h₀ := y.property.1
      constructor
      · positivity
      · exact (mul_lt_of_lt_one_right hn (by linarith [y.property.2])).trans hl⟩)

/-- The default chart has the required central fibre. -/
theorem basic_at (a : I) : basic a a = (true, id) := by simp only [basic, ↓reduceDIte]

/-- The same formula for collapsed height works across the central fibre. -/
theorem basic_level (a x y : I) : level (basic a) x y = |x.val - a.val| * ((y.val + 1) / 2) := by
  by_cases h : x = a
  · simp only [level, h, basic_at, ↓reduceIte, sub_self, abs_zero, zero_mul]
  · simp only [level, basic, h, ↓reduceDIte, Bool.false_eq_true, ↓reduceIte]

/-- The default chart is regular. -/
theorem basic_good (a : I) : Good (basic a) where
  mono x := by
    unfold basic
    split
    · exact strictMono_id
    rename_i h
    intro y z hy
    have hn : 0 < |x.val - a.val| := abs_pos.mpr (sub_ne_zero.mpr
      (fun he ↦ h (Subtype.ext he)))
    exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right
      (add_lt_add_left (show y.val < z.val from hy) _) (by norm_num)) hn
  small := (countable_singleton a).mono fun x hx ↦ by
    by_contra hn
    simp only [supp, basic, mem_ofPred_eq, show x ≠ a from hn, ↓reduceDIte,
        Bool.false_eq_true] at hx
  cont := by
    simp_rw [basic_level]
    fun_prop
  thin x hx ε hε := by
    have he : x = a := by
      by_contra hn
      simp only [supp, basic, mem_ofPred_eq, hn, ↓reduceDIte, Bool.false_eq_true] at hx
    subst x
    filter_upwards [Metric.ball_mem_nhds a hε] with t ht
    intro y
    rw [basic_level]
    exact (mul_le_of_le_one_right (abs_nonneg _) (by linarith [y.property.2])).trans_lt
      (by simpa only [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using ht)

/-- Linear rescaling on each half of the interval. -/
def tilt (v y : I) : I :=
  if h : y.val ≤ 1 / 2 then ⟨2 * y.val * v.val, by
    have H := v.property.1
    have K := y.property.1
    exact ⟨by positivity, by nlinarith [v.property.2]⟩⟩
  else ⟨1 - 2 * (1 - y.val) * (1 - v.val), by
    have H := v.property.1
    have K := v.property.2
    have L := y.property.2
    constructor <;> nlinarith⟩

/-- Both linear pieces increase strictly and meet at the midpoint. -/
theorem tilt_strict (v : I) : StrictMono (tilt v) := by
  intro y z h
  change y.val < z.val at h
  change (tilt v y).val < (tilt v z).val
  have H := v.property.1
  have K := v.property.2
  unfold tilt
  split_ifs <;> dsimp <;> nlinarith

/-- The two linear pieces cover the entire interval. -/
theorem tilt_surj (v : I) : Function.Surjective (tilt v) := by
  intro z
  have H := v.property.1
  have K := v.property.2
  have H' := z.property.1
  have K' := z.property.2
  by_cases h : z.val ≤ v.val
  · have hp : 0 < 2 * v.val := by positivity
    have hl : z.val / (2 * v.val) ≤ 1 / 2 := (div_le_iff₀ hp).mpr (by linarith)
    refine ⟨⟨_, div_pos H' hp, hl.trans_lt (by norm_num)⟩, Subtype.ext ?_⟩
    simp only [tilt, dite_eq_left hl]
    field_simp
  · have hp : 0 < 2 * (1 - v.val) := by linarith
    have hl : (1 - z.val) / (2 * (1 - v.val)) < 1 / 2 :=
      (div_lt_iff₀ hp).mpr (by linarith)
    have h₁ : 0 < (1 - z.val) / (2 * (1 - v.val)) := div_pos (by linarith) hp
    have h₂ : ¬ 1 - (1 - z.val) / (2 * (1 - v.val)) ≤ 1 / 2 := by linarith
    refine ⟨⟨1 - (1 - z.val) / (2 * (1 - v.val)), by constructor <;> linarith⟩,
      Subtype.ext ?_⟩
    simp only [tilt, dite_eq_right h₂]
    have hh : 0 < 1 - v.val := by linarith
    field_simp
    ring

/-- A piecewise linear change of parameter sending the midpoint to a given height. -/
def changeHeight (v : I) : I ≃o I :=
  StrictMono.orderIsoOfSurjective _ (tilt_strict v) (tilt_surj v)

/-- The indicated height is attained at the midpoint. -/
theorem changeHeight_mid (v : I) : changeHeight v mid = v := by
  change tilt v mid = v
  exact Subtype.ext (by simp [tilt, mid])

/-- Reparametrisation along the fibres. -/
def reparam (p : Panel) (e : I ≃o I) : Panel := fun x ↦ ((p x).1, (p x).2 ∘ e)

/-- A fixed vertical coordinate change preserves regularity. -/
theorem Good.reparam_good (hp : Good p) (e : I ≃o I) : Good (reparam p e) where
  mono x := (hp.mono x).comp e.strictMono
  small := hp.small
  cont := hp.cont.comp (continuous_fst.prodMk (e.continuous.comp continuous_snd))
  thin x hx ε he := (hp.thin x hx ε he).mono fun _ h y ↦ h (e y)

end Panel

end TopologyByExample.RudinManifold

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.RudinManifoldStrips
section _Consolidated_007

/-!
# Rudin’s manifold and accumulation of strips

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel Req

/-- Strips converge to the distinguished abscissa from below. Their horizontal
gaps have upper fibres at both ends. -/
structure Strips (a : I) where
  /-- Parametrisations on successive strips. -/
  p : ℕ → Panel
  /-- Left cuts. The first strip extends indefinitely to the left. -/
  l : ℕ → I
  /-- Right cuts. -/
  r : ℕ → I
  /-- Each panel is regular. -/
  good : ∀ n, Good (p n)
  /-- Strips may be single fibres. -/
  width : ∀ n, l n ≤ r n
  /-- Consecutive strips are separated. -/
  gap : ∀ n, r n < l (n + 1)
  /-- Each strip lies below the limit. -/
  lt : ∀ n, r n < a
  /-- Accumulation at the distinguished abscissa. -/
  lim : Tendsto r atTop (𝓝 a)
  /-- The left endpoint is an upper fibre. -/
  left : ∀ n, (p n (l n)).1 = false
  /-- The right endpoint is an upper fibre. -/
  right : ∀ n, (p n (r n)).1 = false
  /-- All heights on a strip obey a geometric upper bound. -/
  size : ∀ n, ∀ x ∈ Icc (l n) (r n), ∀ y, level (p n) x y < bound n

namespace Strips

variable {a : I} (s : Strips a)

/-- The first strips glued by interpolating on each gap. -/
def stage : ℕ → Panel
  | 0 => s.p 0
  | n + 1 => splice (stage n) (s.p (n + 1)) (s.r n) (s.l (n + 1))

/-- Every finite gluing ends with the last specified panel. -/
theorem stage_last (n : ℕ) {x : I} (hx : s.l n ≤ x) : s.stage n x = s.p n x := by
  cases n with
  | zero => rfl
  | succ n => exact splice_right (s.gap n) hx

/-- The last cut of a finite gluing lies in the upper square. -/
theorem stage_upper (n : ℕ) : (s.stage n (s.r n)).1 = false := by
  rw [s.stage_last n (s.width n)]
  exact s.right n

/-- Regularity holds at every finite stage. -/
theorem stage_good (n : ℕ) : Good (s.stage n) := by
  induction n with
  | zero => exact s.good 0
  | succ n ih =>
    exact ih.splice_good (s.good (n + 1)) (s.gap n) (s.stage_upper n) (s.left _)

/-- Every lower fibre has a neighbourhood inherited from a single panel. -/
theorem stage_lower (n : ℕ) {x : I} (h : x ∈ supp (s.stage n)) :
    ∃ i, x ∈ supp (s.p i) ∧ s.stage n =ᶠ[𝓝 x] s.p i := by
  induction n with
  | zero => exact ⟨0, h, EventuallyEq.rfl⟩
  | succ n ih =>
    rcases splice_lower (s.stage_upper n) (s.left (n + 1)) h with ⟨hl, hh⟩ | ⟨hr, hh⟩
    · obtain ⟨i, hi, he⟩ := ih hh
      refine ⟨i, hi, EventuallyEq.trans ?_ he⟩
      filter_upwards [gt_mem_nhds hl] with t ht
      exact splice_left (le_of_lt ht)
    · refine ⟨n + 1, hh, ?_⟩
      filter_upwards [lt_mem_nhds hr] with t ht
      exact splice_right (s.gap n) (le_of_lt ht)

/-- The right cuts are strictly increasing. -/
theorem inc : StrictMono s.r := strictMono_nat_of_lt_succ fun n ↦
  (s.gap n).trans_le (s.width _)

/-- Adding strips leaves the region up to the last cut unchanged. -/
theorem stable {x : I} {m n : ℕ} (h : m ≤ n) (hx : x ≤ s.r m) :
    s.stage n x = s.stage m x := by
  induction n, h using Nat.le_induction with
  | base => rfl
  | succ n h ih =>
    rw [stage, splice_left (hx.trans (s.inc.monotone h)), ih]

/-- Every point below the limit is eventually passed by the cuts. -/
theorem reaches {x : I} (hx : x < a) : ∃ n, x < s.r n :=
  (s.lim.eventually (lt_mem_nhds hx)).exists

/-- The resulting chart, extended by the default formula at and above the limit. -/
def assemble : Panel := fun x ↦
  if h : x < a then s.stage (s.reaches h).choose x else basic a x

/-- The limit fibre is mapped onto the entire lower fibre. -/
theorem anchor : s.assemble a = (true, id) := by simp only [assemble, lt_self_iff_false,
    ↓reduceDIte, basic_at]

/-- Below a right cut the final parametrisation equals that finite gluing. -/
theorem assemble_stage {x : I} {n : ℕ} (hx : x ≤ s.r n) :
    s.assemble x = s.stage n x := by
  have h := hx.trans_lt (s.lt n)
  rw [assemble, dite_eq_left h]
  have h' := (s.reaches h).choose_spec
  rcases le_total n (s.reaches h).choose with hn | hn
  · exact s.stable hn hx
  · exact (s.stable hn h'.le).symm

/-- The parametrisation on each strip is the prescribed panel. -/
theorem assemble_strip {x : I} {n : ℕ} (hx : x ∈ Icc (s.l n) (s.r n)) :
    s.assemble x = s.p n x :=
  (s.assemble_stage hx.2).trans (s.stage_last n hx.1)

/-- Strictly below the limit only finitely many stages matter locally. -/
theorem assemble_below {x : I} (hx : x < a) :
    ∃ n, s.assemble =ᶠ[𝓝 x] s.stage n := by
  obtain ⟨n, hn⟩ := s.reaches hx
  refine ⟨n, ?_⟩
  filter_upwards [gt_mem_nhds hn] with t ht
  exact s.assemble_stage (le_of_lt ht)

/-- Above the limit the default formula holds locally. -/
theorem assemble_above {x : I} (hx : a < x) :
    s.assemble =ᶠ[𝓝 x] basic a := by
  filter_upwards [lt_mem_nhds hx] with t ht
  simp only [assemble, (show a < t from ht).not_gt, ↓reduceDIte]

/-- Each noncentral lower fibre locally comes from one of the panels. -/
theorem lower {x : I} (hx : x ∈ supp s.assemble) (hne : x ≠ a) :
    ∃ n, x ∈ supp (s.p n) ∧ s.assemble =ᶠ[𝓝 x] s.p n := by
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨n, hn⟩ := s.assemble_below h
    change (s.assemble x).1 = true at hx
    rw [hn.eq_of_nhds] at hx
    obtain ⟨i, hi, he⟩ := s.stage_lower n hx
    exact ⟨i, hi, hn.trans he⟩
  · simp only [supp, mem_ofPred_eq, (s.assemble_above h).eq_of_nhds, basic, hne, ↓reduceDIte,
      Bool.false_eq_true] at hx

private theorem stage_bound {ε : ℝ} {N : ℕ} (h : ∀ n ≥ N, bound n < ε)
    {x : I} (hx : s.r N < x) (n : ℕ) (hn : x ≤ s.r n) (y : I) :
    level (s.stage n) x y < ε := by
  induction n with
  | zero => exact (hx.not_ge (hn.trans (s.inc.monotone (Nat.zero_le _)))).elim
  | succ n ih =>
    have hi : N ≤ n := Nat.le_of_lt_succ (s.inc.lt_iff_lt.mp (hx.trans_le hn))
    rcases le_total x (s.r n) with hl | hl
    · simpa only [level, stage, splice_left hl] using ih hl
    rcases le_total (s.l (n + 1)) x with hr | hr
    · unfold level
      rw [s.stage_last _ hr]
      exact (s.size _ _ ⟨hr, hn⟩ y).trans (h _ (Nat.le.step hi))
    apply splice_bound (s.stage_upper n) (s.left (n + 1)) hl hr
    · unfold level
      rw [s.stage_last _ (s.width n)]
      exact (s.size _ _ ⟨s.width n, le_rfl⟩ y).trans (h _ hi)
    · exact (s.size _ _ ⟨le_rfl, s.width _⟩ y).trans (h _ (Nat.le.step hi))

/-- All collapsed heights tend uniformly to zero at the limit. -/
theorem small_near (ε : ℝ) (he : 0 < ε) :
    ∀ᶠ x in 𝓝 a, ∀ y, level s.assemble x y < ε := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (bound_zero.eventually (gt_mem_nhds he))
  filter_upwards [lt_mem_nhds (s.lt N), (basic_good a).thin a
    (show (basic a a).1 = true by rw [basic_at]) ε he] with x hx hb
  intro y
  by_cases h : x < a
  · obtain ⟨n, hn⟩ := s.reaches h
    unfold level
    rw [s.assemble_stage hn.le]
    exact s.stage_bound hN hx n hn.le y
  · simpa only [level, assemble, dite_eq_right h] using hb y

/-- The infinite gluing preserves regularity. -/
theorem assemble_good : Good s.assemble where
  mono x := by
    unfold assemble
    split
    · exact (s.stage_good _).mono x
    · exact (basic_good a).mono x
  small := by
    refine ((countable_iUnion fun n ↦ (s.good n).small).insert a).mono ?_
    intro x hx
    by_cases h : x = a
    · exact .inl h
    obtain ⟨n, hn, -⟩ := s.lower hx h
    exact .inr (mem_iUnion.mpr ⟨n, hn⟩)
  cont := by
    rw [continuous_iff_continuousAt]
    intro d
    by_cases h : d.1 = a
    · rw [ContinuousAt, show level s.assemble d.1 d.2 = 0 by simp [level, h, s.anchor]]
      refine tendsto_order.2 ⟨fun b hb ↦ Eventually.of_forall fun x ↦
        hb.trans_le (level_nonneg _ _ _), fun b hb ↦ ?_⟩
      have ht : Tendsto Prod.fst (𝓝 d) (𝓝 a) := h ▸ continuous_fst.continuousAt
      exact (ht.eventually (s.small_near b hb)).mono fun x hx ↦ hx x.2
    have hg : ∃ p, Good p ∧ s.assemble =ᶠ[𝓝 d.1] p := by
      rcases lt_or_gt_of_ne h with hl | hr
      · obtain ⟨n, hn⟩ := s.assemble_below hl
        exact ⟨_, s.stage_good n, hn⟩
      · exact ⟨_, basic_good a, s.assemble_above hr⟩
    obtain ⟨p, hp, he⟩ := hg
    apply hp.cont.continuousAt.congr
    filter_upwards [(continuous_fst.tendsto d).eventually he] with x hx
    simp only [level, hx]
  thin x hx ε he := by
    by_cases h : x = a
    · subst x
      exact s.small_near ε he
    obtain ⟨n, hn, hh⟩ := s.lower hx h
    filter_upwards [(s.good n).thin x hn ε he, hh] with t ht heq
    simpa only [level, heq] using ht

end Strips

end TopologyByExample.RudinManifold

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.RudinManifoldCharts
section _Consolidated_008

/-!
# The recursive charts of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel Req

/-- The inductively available data at a single abscissa. -/
structure Chart (a : I) where
  /-- The family of vertical parametrisations. -/
  p : Panel
  /-- Regularity in the collapsed coordinates. -/
  good : Good p
  /-- At the centre, use the entire lower fibre with unchanged coordinate. -/
  anchor : p a = (true, id)

/-- A chart honours a requirement if the prescribed points are hit at the midpoint. -/
def Hits (p : Panel) (r : Req) : Prop :=
  ∃ w : Witness r, ∀ n, (p (w.d n).1).1 = r.kind ∧ (p (w.d n).1).2 mid = (w.d n).2

/-- Retain the specified piecewise linear changes on the selected lower fibres.
The midpoint condition alone would also allow other choices of atlas. -/
def LinearHits (p : Panel) (r : Req) : Prop :=
  ∃ w : Witness r, ∀ n, (p (w.d n).1).1 = r.kind ∧ (p (w.d n).1).2 mid = (w.d n).2 ∧
    (r.kind = true → (p (w.d n).1).2 = changeHeight (w.d n).2)

/-- In particular the midpoint of each selected fibre hits its prescribed point. -/
theorem LinearHits.hits {p : Panel} {r : Req} (h : LinearHits p r) : Hits p r := by
  obtain ⟨w, hw⟩ := h
  exact ⟨w, fun n ↦ ⟨(hw n).1, (hw n).2.1⟩⟩

/-- The local parametrisation is inherited through a vertical order isomorphism. -/
def Inherits (p q : Panel) (x : I) : Prop :=
  ∃ e : I ≃o I, p =ᶠ[𝓝 x] reparam q e

/-- Changes of vertical coordinate compose on a common neighbourhood. -/
theorem Inherits.trans {p q s : Panel} {x : I} (h : Inherits p q x) (h' : Inherits q s x) :
    Inherits p s x := by
  obtain ⟨e, he⟩ := h
  obtain ⟨f, hf⟩ := h'
  refine ⟨e.trans f, ?_⟩
  filter_upwards [he, hf] with t ht ht'
  rw [ht]
  unfold reparam
  rw [ht']
  rfl

private theorem upper_panel (v : I) (n : ℕ) (h : v.val < bound (n + 1)) :
    ∃ p : Panel, Good p ∧ (∀ x, (p x).1 = false ∧ (p x).2 mid = v) ∧
      ∀ x y, level p x y < bound n := by
  have hh : bound (n + 1) = bound n * (1 / 2) := pow_succ _ _
  have hv := v.property.1
  have hm (y : I) : 0 < v.val * (y.val + 1 / 2) ∧ v.val * (y.val + 1 / 2) < bound n := by
    have hy := y.property.1
    exact ⟨by positivity, by nlinarith [y.property.2]⟩
  let g : I → I := fun y ↦ ⟨_, (hm y).1, (hm y).2.trans_le (bound_le n)⟩
  let p : Panel := fun _ ↦ (false, g)
  refine ⟨p, ?_, fun _ ↦ ⟨rfl, Subtype.ext (by norm_num [p, g, mid])⟩, fun _ y ↦ (hm y).2⟩
  refine ⟨fun _ y z hy ↦ mul_lt_mul_of_pos_left
    (add_lt_add_left (show y.val < z.val from hy) _) hv, ?_, ?_, ?_⟩
  · simp only [supp, Bool.false_eq_true, ofPred_false, countable_empty, p]
  · simp only [level, p, g, Bool.false_eq_true, ↓reduceIte]
    fun_prop
  · simp only [supp, Bool.false_eq_true, ofPred_false, mem_empty_iff_false, Subtype.forall,
      mem_Ioo, forall_and_index, IsEmpty.forall_iff, implies_true, p]


private theorem lower_strips {r : Req} (w : Witness r) (c : ∀ n, Chart (w.d n).1) :
    ∃ s : Strips r.tag, ∀ n, (w.d n).1 ∈ Icc (s.l n) (s.r n) ∧
      s.p n = reparam (c n).p (changeHeight (w.d n).2) := by
  let z (n : ℕ) := (w.d n).1
  let p (n : ℕ) := reparam (c n).p (changeHeight (w.d n).2)
  have good (n) : Good (p n) := (c n).good.reparam_good _
  have small (n) : {t | ∀ y, level (p n) t y < bound n} ∈ 𝓝 (z n) := by
    apply (good n).thin _ _ _ (bound_pos n)
    simp only [supp, reparam, mem_ofPred_eq, (c n).anchor, p, z]
  choose u v hu hv using fun n ↦ mem_nhds_iff_exists_Ioo_subset.mp (small n)
  have hz (n : ℕ) : z n < z (n + 1) := w.inc (Nat.lt_succ_self n)
  choose b hb hb' using fun n ↦ (good n).gap (lt_min (hu n).2 (hz n))
  have hb₁ (n) : z n < b n := (hb n).1
  have hb₂ (n) : b n < z (n + 1) := (hb n).2.trans_le (min_le_right _ _)
  have ex (n : ℕ) :
      ∃ a ∈ Ioo (u n) (z n), (p n a).1 = false ∧ ∀ m, n = m + 1 → b m < a := by
    cases n with
    | zero =>
      obtain ⟨a, ha, ha'⟩ := (good 0).gap (hu 0).1
      exact ⟨a, ha, ha', by simp⟩
    | succ n =>
      obtain ⟨a, ha, ha'⟩ := (good (n + 1)).gap (max_lt (hu (n + 1)).1 (hb₂ n))
      refine ⟨a, ⟨(le_max_left _ _).trans_lt ha.1, ha.2⟩, ha', fun m hm ↦ ?_⟩
      cases Nat.succ.inj hm
      exact (le_max_right _ _).trans_lt ha.1
  choose a ha ha' hg using ex
  have hlim : Tendsto b atTop (𝓝 r.tag) := tendsto_of_tendsto_of_tendsto_of_le_of_le
    w.lim tendsto_const_nhds (fun n ↦ (hb₁ n).le) (fun n ↦ ((hb₂ n).trans (w.lt _)).le)
  have hs (n) (x) (hx : x ∈ Icc (a n) (b n)) (y) : level (p n) x y < bound n :=
    hv n ⟨(ha n).1.trans_le hx.1,
      hx.2.trans_lt ((hb n).2.trans_le (min_le_left _ _))⟩ y
  exact ⟨⟨p, a, b, good, fun n ↦ ((ha n).2.trans (hb₁ n)).le,
    fun n ↦ hg _ n rfl, fun n ↦ (hb₂ n).trans (w.lt _), hlim, ha', hb', hs⟩,
    fun n ↦ ⟨⟨(ha n).2.le, (hb₁ n).le⟩, rfl⟩⟩

/-- The successor step of the chart construction. -/
theorem next_linear_chart (a : I) (old : ∀ b, Prior b a → Chart b) :
    ∃ c : Chart a, (∀ r : Req, r.tag = a → LinearHits c.p r) ∧
      ∀ x ∈ supp c.p, x ≠ a → ∃ b, ∃ h : Prior b a, Inherits c.p (old b h).p x := by
  by_cases h : ∃ r, tag r = a
  · obtain ⟨r, rfl⟩ := h
    obtain ⟨w⟩ := witness_exists r
    suffices ∃ c : Chart r.tag, LinearHits c.p r ∧ ∀ x ∈ supp c.p, x ≠ r.tag →
        ∃ b, ∃ h : Prior b r.tag, Inherits c.p (old b h).p x by
      obtain ⟨c, hc, ht⟩ := this
      exact ⟨c, fun s hs ↦ (tag_inj hs).symm ▸ hc, ht⟩
    cases hk : r.kind with
    | false =>
      have h₁ (n) : (w.d n).2.val < bound (n + 1) := by
        simpa only [place, hk, Bool.false_eq_true, ↓reduceIte] using w.height n
      choose p hp he hh using fun n ↦ upper_panel _ n (h₁ n)
      let z (n : ℕ) := (w.d n).1
      let s : Strips r.tag := ⟨p, z, z, hp, fun _ ↦ le_rfl, fun n ↦ w.inc (Nat.lt_succ_self n),
        w.lt, w.lim, fun _ ↦ (he _ _).1, fun _ ↦ (he _ _).1, fun n x _ ↦ hh n x⟩
      refine ⟨⟨s.assemble, s.assemble_good, s.anchor⟩, ⟨w, fun n ↦ ?_⟩, ?_⟩
      · have hz : s.assemble (w.d n).1 = p n (w.d n).1 :=
          s.assemble_strip (n := n) ⟨le_rfl, le_rfl⟩
        simp only [hz, hk, Bool.false_eq_true, false_implies, and_true]
        exact he _ _
      · intro x hx hn
        obtain ⟨n, hn, -⟩ := s.lower hx hn
        exact (Bool.false_ne_true ((he n x).1.symm.trans hn)).elim
    | true =>
      let c (n) := old _ (w.prior n)
      obtain ⟨s, hs⟩ := lower_strips w c
      refine ⟨⟨s.assemble, s.assemble_good, s.anchor⟩, ⟨w, fun n ↦ ?_⟩, ?_⟩
      · dsimp only
        rw [s.assemble_strip (hs n).1, (hs n).2]
        simp only [reparam, (c n).anchor, CompTriple.comp_eq, hk, changeHeight_mid,
          and_self, implies_true]
      · intro x hx hn
        obtain ⟨n, -, he⟩ := s.lower hx hn
        rw [(hs n).2] at he
        exact ⟨_, w.prior n, _, he⟩
  · refine ⟨⟨basic a, basic_good a, basic_at a⟩, fun r hr ↦ (h ⟨r, hr⟩).elim, ?_⟩
    intro x hx hn
    change x ∈ supp (basic a) at hx
    simp only [supp, basic, mem_ofPred_eq, hn, ↓reduceDIte, Bool.false_eq_true] at hx

/-- The successor step of the chart construction. -/
theorem next_chart (a : I) (old : ∀ b, Prior b a → Chart b) :
    ∃ c : Chart a, (∀ r : Req, r.tag = a → Hits c.p r) ∧
      ∀ x ∈ supp c.p, x ≠ a → ∃ b, ∃ h : Prior b a, Inherits c.p (old b h).p x := by
  obtain ⟨c, hc, hi⟩ := next_linear_chart a old
  exact ⟨c, fun r hr ↦ (hc r hr).hits, hi⟩

/-- The charts of the manifold. -/
def chart : ∀ a, Chart a :=
  prior_wf.fix fun a old ↦ (next_linear_chart a old).choose

private theorem linear_chart_spec (a : I) :
    (∀ r : Req, r.tag = a → LinearHits (chart a).p r) ∧
    ∀ x ∈ supp (chart a).p, x ≠ a →
      ∃ b, ∃ _ : Prior b a, Inherits (chart a).p (chart b).p x := by
  have he : chart a = (next_linear_chart a fun b _ ↦ chart b).choose := by
    rw [chart, WellFounded.fix_eq]
  rw [he]
  exact (next_linear_chart a fun b _ ↦ chart b).choose_spec

private theorem chart_spec (a : I) :
    (∀ r : Req, r.tag = a → Hits (chart a).p r) ∧
    ∀ x ∈ supp (chart a).p, x ≠ a →
      ∃ b, ∃ _ : Prior b a, Inherits (chart a).p (chart b).p x := by
  obtain ⟨h, hi⟩ := linear_chart_spec a
  exact ⟨fun r hr ↦ (h r hr).hits, hi⟩

/-- The selected lower fibres use the specified piecewise linear parametrisation. -/
theorem linear_hits (r : Req) : LinearHits (chart r.tag).p r := (linear_chart_spec _).1 _ rfl

/-- The stage tagged by a requirement fulfils it. -/
theorem hits (r : Req) : Hits (chart r.tag).p r := (chart_spec _).1 _ rfl

/-- At every lower fibre, the parametrisation agrees locally with the chart
centred there, up to a fixed vertical change of coordinate. -/
theorem inherits (a x : I) (h : x ∈ supp (chart a).p) :
    Inherits (chart a).p (chart x).p x := by
  induction a using prior_wf.induction with
  | h a ih =>
    by_cases he : x = a
    · subst x
      exact ⟨OrderIso.refl _, EventuallyEq.rfl⟩
    obtain ⟨b, hb, e⟩ := (chart_spec a).2 x h he
    apply e.trans
    apply ih b hb
    obtain ⟨f, hf⟩ := e
    change ((chart a).p x).1 = true at h
    rw [hf.eq_of_nhds] at h
    exact h

end TopologyByExample.RudinManifold

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.RudinManifoldTopology
section _Consolidated_009

/-!
# The topology of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel

/-- Two disjoint squares. A lower point has negative ordinate in the planar
description and is recorded here with its absolute ordinate. -/
@[ext]
structure Space where
  /-- True on the lower square. -/
  below : Bool
  /-- Coordinates in the square. -/
  pos : D

/-- Inclusion of either square. -/
def incl (b : Bool) (d : D) : Space := ⟨b, d⟩

/-- Collapse the lower square onto the horizontal axis. -/
def flat (z : Space) := place z.below z.pos

/-- Parametrisation associated to a family of fibres. -/
def run (p : Panel) (d : D) : Space := incl (p d.1).1 (d.1, (p d.1).2 d.2)

/-- The upper chart or a chart centred at a lower abscissa. -/
def sheet : Option I → Panel
  | none => fun _ ↦ (false, id)
  | some a => (chart a).p

/-- Every chart has a regular parametrisation. -/
theorem sheet_good (i : Option I) : Good (sheet i) := by
  cases i with
  | some a => exact (chart a).good
  | none =>
    refine ⟨fun _ ↦ strictMono_id, ?_, ?_, ?_⟩
    · simp only [supp, sheet, Bool.false_eq_true, ofPred_false, countable_empty]
    · exact continuous_subtypeVal.comp continuous_snd
    · simp only [supp, sheet, Bool.false_eq_true, ofPred_false, mem_empty_iff_false,
        Subtype.forall, mem_Ioo, forall_and_index, IsEmpty.forall_iff, implies_true]

/-- Any chart meeting a lower fibre inherits its central parametrisation. -/
theorem sheet_inherits {i : Option I} {x : I} (h : x ∈ supp (sheet i)) :
    Inherits (sheet i) (chart x).p x := by
  cases i with
  | some a => exact inherits a x h
  | none => simp only [supp, sheet, Bool.false_eq_true, ofPred_false, mem_empty_iff_false] at h

/-- Distinct chart parameters give distinct points. -/
theorem run_inj {p : Panel} (hp : Good p) : Function.Injective (run p) := by
  rintro ⟨x, y⟩ ⟨z, w⟩ h
  have he : x = z := congrArg (fun u ↦ u.pos.1) h
  subst z
  exact Prod.ext rfl ((hp.mono _).injective (congrArg (fun u ↦ u.pos.2) h))

/-- The centred chart covers its whole lower fibre. -/
theorem run_anchor (a y : I) : run (sheet (some a)) (a, y) = incl true (a, y) := by
  simp only [run, sheet, (chart a).anchor, id_eq]

/-- The charts cover the two squares. -/
theorem run_cover (z : Space) : ∃ i d, run (sheet i) d = z := by
  rcases z with ⟨_ | _, x, y⟩
  · exact ⟨none, (x, y), rfl⟩
  · exact ⟨some x, (x, y), run_anchor _ _⟩

instance : Nontrivial Space :=
  ⟨incl false (mid, mid), incl true (mid, mid), fun h ↦ Bool.false_ne_true
    (congrArg Space.below h)⟩

instance : TopologicalSpace Space :=
  ⨆ i, TopologicalSpace.coinduced (run (sheet i)) inferInstance


/-- Continuity of each chart follows from the final topology. -/
theorem continuous_run (i : Option I) : Continuous (run (sheet i)) :=
  continuous_iSup_rng (i := i) continuous_coinduced_rng

/-- The collapsed coordinates are continuous. -/
theorem continuous_flat : Continuous flat := by
  apply continuous_iSup_dom.mpr
  intro i
  exact continuous_coinduced_dom.mpr (continuous_fst.prodMk (sheet_good i).cont)

private theorem vertical_ivt {l u : I} (hl : l ≤ u) {f : I → ℝ} (hf : Continuous f)
    {z : ℝ} (hz : z ∈ Icc (f l) (f u)) : ∃ t ∈ Icc l u, f t = z := by
  let g : Icc l.val u.val → I := fun t ↦ ⟨t, l.property.1.trans_le t.property.1,
    t.property.2.trans_lt u.property.2⟩
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  have h : PreconnectedSpace (Icc l.val u.val) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  let a : Icc l.val u.val := ⟨_, le_rfl, hl⟩
  let b : Icc l.val u.val := ⟨_, hl, le_rfl⟩
  obtain ⟨t, -, ht⟩ := isPreconnected_univ.intermediate_value
    (mem_univ a) (mem_univ b) (hf.comp hg).continuousOn hz
  exact ⟨g t, t.property, ht⟩

private theorem upper_overlap {p q : Panel} (hp : Good p) (hq : Good q)
    {x y z : I} (hb : (p x).1 = false) (he : run p (x, y) = run q (x, z))
    {s : Set D} (hs : s ∈ 𝓝 (x, y)) : run q ⁻¹' (run p '' s) ∈ 𝓝 (x, z) := by
  obtain ⟨U, hU, V, hV, hs'⟩ := mem_nhds_prod_iff.mp hs
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV
  obtain ⟨v, hlv, hv⟩ := exists_between hl
  obtain ⟨w, hw, hwu⟩ := exists_between hu
  have hlvl : level p x y = level q x z := congrArg (fun a ↦ (flat a).2) he
  have hm : StrictMono (level p x) := by
    intro a b h
    simp only [level, hb, Bool.false_eq_true, ↓reduceIte]
    exact hp.mono _ h
  have hc (t : I) : Continuous (fun d : D ↦ level p d.1 t) :=
    hp.cont.comp (continuous_fst.prodMk continuous_const)
  have h₁ := (hc v).continuousAt.eventually_lt (hq.cont.continuousAt (x := (x, z)))
    ((hm hv).trans_eq hlvl)
  have h₂ := (hq.cont.continuousAt (x := (x, z))).eventually_lt (hc w).continuousAt
    (hlvl.symm.trans_lt (hm hw))
  filter_upwards [(continuous_fst.tendsto (x, z)) hU, h₁, h₂] with d hd hv' hw'
  have h₃ : 0 < level q d.1 d.2 := (level_nonneg _ _ _).trans_lt hv'
  have h₄ : (p d.1).1 = false := by
    by_contra! hn
    simp only [level, Bool.eq_true_of_not_eq_false hn, ↓reduceIte] at hw'
    exact h₃.not_ge hw'.le
  have h₅ : (q d.1).1 = false := by
    by_contra! hn
    simp only [level, Bool.eq_true_of_not_eq_false hn, ↓reduceIte, lt_self_iff_false] at h₃
  have ht : Continuous (level p d.1) := hp.cont.comp (continuous_const.prodMk continuous_id)
  obtain ⟨t, ht', he'⟩ := vertical_ivt (hv.trans hw).le ht ⟨le_of_lt hv', le_of_lt hw'⟩
  refine ⟨(d.1, t), hs' ⟨hd, hsub ⟨hlv.trans_le ht'.1, ht'.2.trans_lt hwu⟩⟩, ?_⟩
  change level p d.1 t = level q d.1 d.2 at he'
  simp only [level, h₄, Bool.false_eq_true, ↓reduceIte, h₅] at he'
  simp only [run, h₄, Subtype.ext he', h₅]

private theorem lower_overlap {i j : Option I} {x y z : I} (hb : (sheet i x).1 = true)
    (he : run (sheet i) (x, y) = run (sheet j) (x, z))
    {s : Set D} (hs : s ∈ 𝓝 (x, y)) : run (sheet j) ⁻¹' (run (sheet i) '' s) ∈ 𝓝 (x, z) := by
  have hb' : (sheet j x).1 = true := (congrArg Space.below he).symm.trans hb
  obtain ⟨e, he'⟩ := sheet_inherits (i := i) (x := x) hb
  obtain ⟨f, hf'⟩ := sheet_inherits (i := j) (x := x) hb'
  have heq : (sheet i x).2 y = (sheet j x).2 z := congrArg (fun a ↦ a.pos.2) he
  simp only [he'.eq_of_nhds, hf'.eq_of_nhds, reparam, (chart x).anchor,
    Function.comp_apply, id_eq] at heq
  let g : D → D := fun d ↦ (d.1, e.symm (f d.2))
  have hg : Continuous g := continuous_fst.prodMk
    (e.symm.continuous.comp (f.continuous.comp continuous_snd))
  have hg' : g (x, z) = (x, y) := by simp only [← heq, OrderIso.symm_apply_apply, g]
  have ht : Tendsto g (𝓝 (x, z)) (𝓝 (x, y)) := hg' ▸ hg.tendsto _
  filter_upwards [ht hs, (continuous_fst.tendsto (x, z)).eventually he',
    (continuous_fst.tendsto (x, z)).eventually hf'] with d hd h₁ h₂
  refine ⟨g d, hd, ?_⟩
  simp only [run, h₁, reparam, Function.comp_apply, OrderIso.apply_symm_apply, h₂, g]

/-- The overlap conditions make each chart an open map. -/
theorem open_run (i : Option I) : IsOpenMap (run (sheet i)) := by
  intro s hs
  apply isOpen_iSup_iff.mpr
  intro j
  apply isOpen_coinduced.mpr
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, z⟩ ⟨⟨u, y⟩, hy, he⟩
  have h : u = x := congrArg (fun t ↦ t.pos.1) he
  subst u
  cases hb : (sheet i x).1 with
  | false => exact upper_overlap (sheet_good i) (sheet_good j) hb he (hs.mem_nhds hy)
  | true => exact lower_overlap hb he (hs.mem_nhds hy)

/-- Each parametrisation identifies a square with an open subspace. -/
theorem embedding_run (i : Option I) : IsOpenEmbedding (run (sheet i)) :=
  .of_continuous_injective_isOpenMap (continuous_run i) (run_inj (sheet_good i)) (open_run i)


instance : T2Space Space where
  t2 := by
    intro x y hxy
    by_cases h : flat x = flat y
    · have hfst : x.pos.1 = y.pos.1 := congrArg (fun d : I × ℝ ↦ d.1) h
      have hsnd : (flat x).2 = (flat y).2 := congrArg Prod.snd h
      rcases x with ⟨_ | _, a, b⟩ <;> rcases y with ⟨_ | _, c, d⟩ <;>
        change a = c at hfst <;> subst c <;> simp only [flat, place, Bool.false_eq_true,
          ↓reduceIte] at hsnd
      · exact (hxy (by rw [show b = d from Subtype.ext hsnd])).elim
      · exact (b.property.1.ne hsnd.symm).elim
      · exact (d.property.1.ne hsnd).elim
      · have hn : (a, b) ≠ (a, d) := fun h ↦ hxy (congrArg (incl true) h)
        obtain ⟨U, V, hu, hv, hb, hd, hdis⟩ := t2_separation hn
        have ho := open_run (some a)
        exact ⟨_, _, ho _ hu, ho _ hv, ⟨_, hb, run_anchor _ _⟩,
          ⟨_, hd, run_anchor _ _⟩, disjoint_image_of_injective (run_inj (sheet_good _)) hdis⟩
    · obtain ⟨U, V, hu, hv, hx, hy, hdis⟩ := t2_separation h
      exact ⟨_, _, hu.preimage continuous_flat, hv.preimage continuous_flat,
        hx, hy, hdis.preimage flat⟩

instance : WeaklyLocallyCompactSpace Space where
  exists_compact_mem_nhds z := by
    have : LocallyCompactSpace I := isOpen_Ioo.locallyCompactSpace
    obtain ⟨i, d, rfl⟩ := run_cover z
    obtain ⟨K, hk, hd⟩ := exists_compact_mem_nhds d
    exact ⟨_, hk.image (continuous_run i), (open_run i).image_mem_nhds hd⟩

/-- A square chart has the whole plane as its model. -/
def plane : D ≃ₜ ℝ × ℝ :=
  (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).prodCongr
    (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one)

/-- Every point has an open chart of dimension two. -/
theorem locally_euclidean : LocalModels.Fixed false Space := by
  refine ⟨2, fun z ↦ ?_⟩
  obtain ⟨i, d, rfl⟩ := run_cover z
  exact (((LocalModels.self d).change plane).change
    _root_.Homeomorph.finTwoArrow.symm).push (embedding_run i)

/-- The upper plane rules out local orderability. -/
theorem not_locally_orderable : ¬LocallyOrderableSpace Space :=
  LocallyOrderableSpace.not_of_plane ((continuous_run none).comp plane.symm.continuous)
    ((run_inj (sheet_good none)).comp plane.symm.injective)

/-- Upper fibres are dense since each chart meets only countably many lower fibres. -/
theorem dense_upper : DenseRange (incl false) := by
  intro z
  obtain ⟨i, ⟨a, b⟩, rfl⟩ := run_cover z
  rw [mem_closure_iff]
  intro s hs h
  obtain ⟨U, hU, V, hV, hs'⟩ := mem_nhds_prod_iff.mp
    ((hs.preimage (continuous_run i)).mem_nhds h)
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  obtain ⟨x, hx, he⟩ := (sheet_good i).gap (hl.trans hu)
  refine ⟨run (sheet i) (x, b), hs' ⟨hsub hx, mem_of_mem_nhds hV⟩,
    (x, (sheet i x).2 b), ?_⟩
  simp only [run, he]

/-- A countable dense subset of the ordinary square suffices. -/
theorem separable : SeparableSpace Space := dense_upper.separableSpace (continuous_run none)

/-- The chart cover has no countable subcover. -/
theorem not_lindelof : ¬LindelofSpace Space := by
  intro h
  obtain ⟨J, hJ, hcover⟩ := isLindelof_univ.elim_countable_subcover
    (fun i ↦ range (run (sheet i))) (fun i ↦ (embedding_run i).isOpen_range)
    (fun x _ ↦ by obtain ⟨i, d, rfl⟩ := run_cover x; exact mem_iUnion.mpr ⟨i, d, rfl⟩)
  have hc : (univ : Set I).Countable := by
    refine (hJ.biUnion (fun i _ ↦ (sheet_good i).small)).mono ?_
    intro x _
    obtain ⟨i, hi, d, he⟩ := mem_iUnion₂.mp (hcover (mem_univ (incl true (x, mid))))
    have h₁ : d.1 = x := congrArg (fun t ↦ t.pos.1) he
    exact mem_iUnion₂.mpr ⟨i, hi, h₁ ▸ (show d.1 ∈ supp (sheet i) from
      congrArg Space.below he)⟩
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ,
    Cardinal.mk_Ioo_real zero_lt_one] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- Metrizability would give a countable base and hence a countable subcover. -/
theorem not_metrizable : ¬MetrizableSpace Space := by
  intro h
  have := separable
  let := pseudoMetrizableSpaceUniformity Space
  have := pseudoMetrizableSpaceUniformity_countably_generated Space
  have := UniformSpace.secondCountable_of_separable Space
  exact not_lindelof inferInstance

end TopologyByExample.RudinManifold

end
end _Consolidated_009

-- Source: TopologyByExample.Spaces.RudinManifold
section _Consolidated_010

/-!
# Normality of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Req

/-- View the portion of a set in one square in its usual planar coordinates. -/
def part (b : Bool) (S : Set Space) := incl b ⁻¹' S

/-- The two closed traces of a set on the collapsed axis. -/
def edge (b : Bool) (S : Set Space) := trace b (part b S)

private theorem limit_hits (r : Req) {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T)
    (hl : range r.left ⊆ part r.kind S) (hr : range r.right ⊆ part r.kind T) :
    incl true (r.tag, mid) ∈ S ∩ T := by
  obtain ⟨w, hw⟩ := hits r
  let f (n : ℕ) := run (sheet (some r.tag)) ((w.d n).1, mid)
  have h : Tendsto f atTop (𝓝 (incl true (r.tag, mid))) := by
    rw [← run_anchor]
    exact ((continuous_run _).tendsto _).comp (w.lim.prodMk_nhds tendsto_const_nhds)
  have hf (n : ℕ) : f n = incl r.kind (w.d n) := by
    simp only [run, sheet, (hw n).1, (hw n).2, Prod.mk.eta, f]
  constructor
  · have hd : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
    refine hs.mem_of_tendsto (h.comp hd) (Eventually.of_forall fun n ↦ ?_)
    rw [Function.comp_apply, hf]
    exact hl (by simpa only [mem_range, side, Nat.mul_mod_right, ↓reduceIte] using w.mem (2 * n))
  · have hd : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
    refine ht.mem_of_tendsto (h.comp hd) (Eventually.of_forall fun n ↦ ?_)
    rw [Function.comp_apply, hf]
    exact hr (by simpa [side, show (2 * n + 1) % 2 ≠ 0 by omega] using w.mem (2 * n + 1))


private theorem trace_sequence {b : Bool} {s : Set D} (h : ¬(trace b s).Countable) :
    ∃ u : ℕ → D, range u ⊆ s ∧ trace b s ⊆ trace b (range u) := by
  obtain ⟨t, hc, ht, hd⟩ := exists_countable_dense_subset s
  have hn : t.Nonempty := by
    by_contra! hn
    have hs : s = ∅ := by simpa only [hn, finite_empty, Finite.isClosed, IsClosed.closure_eq,
        subset_empty_iff] using hd
    simp only [trace, hs, image_empty, finite_empty, Finite.isClosed, IsClosed.closure_eq,
        preimage_empty, countable_empty, not_true_eq_false] at h
  obtain ⟨u, rfl⟩ := hc.exists_eq_range hn
  have hp : Continuous (place b) := by
    cases b
    · exact continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
    · exact continuous_fst.prodMk continuous_const
  refine ⟨u, ht, preimage_mono ?_⟩
  exact (closure_mono (image_mono hd)).trans_eq (closure_image_closure hp)

/-- Two disjoint closed sets have overlapping lower traces at only countably many points. -/
theorem lower_inter {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T) (hd : Disjoint S T) :
    (edge true S ∩ edge true T).Countable := by
  by_contra h
  obtain ⟨u, hu, h₁⟩ := trace_sequence (s := part true S) (b := true)
    (fun hc ↦ h (hc.mono inter_subset_left))
  obtain ⟨v, hv, h₂⟩ := trace_sequence (s := part true T) (b := true)
    (fun hc ↦ h (hc.mono inter_subset_right))
  let r : Req := ⟨(true, u, v), by simp, fun hc ↦ h (hc.mono (inter_subset_inter h₁ h₂))⟩
  exact disjoint_left.mp hd (limit_hits r hs ht hu hv).1 (limit_hits r hs ht hu hv).2

private theorem cover_away {X : Type} [TopologicalSpace X] [RegularSpace X]
    {S T : Set X} (hs : IsLindelof S) (ht : IsClosed T) (hd : Disjoint S T) :
    HasSeparatingCover S T := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact Set.hasSeparatingCover_empty_left _
  have : Nonempty S := hn.to_subtype
  have ex (x : S) : ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ Disjoint (closure U) T := by
    obtain ⟨V, hv, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
      (ht.compl_mem_nhds (disjoint_left.mp hd x.property))
    exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv,
      disjoint_left.mpr fun _ hx ↦ hsub (closure_minimal interior_subset hc hx)⟩
  choose U ho hm hd' using ex
  obtain ⟨f, hf⟩ := hs.indexed_countable_subcover U ho
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩)
  exact ⟨U ∘ f, hf, fun n ↦ ⟨ho _, hd' _⟩⟩

private theorem upper_local {S : Set Space} (hs : IsClosed S) {U : Set I} (ho : IsOpen U)
    (hd : Disjoint (closure U) (edge true S)) : (U ∩ edge false S).Countable := by
  let G := Prod.fst ⁻¹' U ∩ part false S
  have hsub : U ∩ edge false S ⊆ trace false G := by
    intro x hx
    apply closure_mono _ ((ho.preimage (continuous_fst (Y := ℝ))).inter_closure
      (show axis x ∈ Prod.fst ⁻¹' U ∩ closure (place false '' part false S) from hx))
    rintro _ ⟨hu, d, hd, rfl⟩
    exact ⟨d, ⟨hu, hd⟩, rfl⟩
  by_contra h
  obtain ⟨u, hu, h₁⟩ := trace_sequence (b := false) (s := G) fun hc ↦ h (hc.mono hsub)
  let r : Req := ⟨(false, u, u), fun _ ↦ rfl, fun hc ↦
    h (hc.mono (subset_inter (hsub.trans h₁) (hsub.trans h₁)))⟩
  have hl : range r.left ⊆ part r.kind S := fun _ h ↦ (hu h).2
  have he : incl true (r.tag, mid) ∈ S := (limit_hits r hs hs hl hl).1
  have hmem : r.tag ∈ edge true S :=
    subset_closure (show axis r.tag ∈ place true '' part true S from ⟨_, he, rfl⟩)
  apply disjoint_left.mp hd _ hmem
  obtain ⟨w⟩ := witness_exists r
  refine isClosed_closure.mem_of_tendsto w.lim (Eventually.of_forall fun n ↦ subset_closure ?_)
  have hmem' : w.d n ∈ range u := by
    have hl' : r.left = u := rfl
    have hr' : r.right = u := rfl
    simpa only [mem_range, side, hl', hr', ite_self] using w.mem n
  exact (hu hmem').1

/-- Apart from countably many abscissae, every approach to the axis by upper
points of a closed set is also seen from its lower part. -/
theorem upper_diff {S : Set Space} (hs : IsClosed S) :
    (edge false S \ edge true S).Countable := by
  obtain ⟨U, hcov, hu⟩ := cover_away (S := (edge true S)ᶜ)
    IsLindelof.of_coe (trace_closed true (part true S)) disjoint_compl_left
  refine (countable_iUnion fun n ↦ upper_local hs (hu n).1 (hu n).2).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hx.2)
  exact mem_iUnion.mpr ⟨n, hn, hx.1⟩


private theorem axis_mem {S : Set Space} {x : I} (hx : axis x ∈ closure (flat '' S)) :
    x ∈ edge false S ∪ edge true S := by
  have h : flat '' S ⊆ place false '' part false S ∪ place true '' part true S := by
    rintro _ ⟨⟨_ | _, d⟩, hd, rfl⟩
    · exact .inl ⟨d, hd, rfl⟩
    · exact .inr ⟨d, hd, rfl⟩
  have he := closure_mono h hx
  rw [closure_union] at he
  exact he

private theorem chart_lindelof (i : Option I) : IsLindelof (range (run (sheet i))) := by
  rw [← image_univ]
  exact isLindelof_univ.image (continuous_run i)

private theorem separating {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T)
    (hd : Disjoint S T) : HasSeparatingCover S T := by
  let E := (edge true S ∩ edge true T) ∪ (edge false T \ edge true T)
  have hc : E.Countable := (lower_inter hs ht hd).union (upper_diff ht)
  have : Countable E := hc.to_subtype
  let L := range (run (sheet none)) ∪ ⋃ x : E, range (run (sheet (some x.val)))
  have hl : IsLindelof L :=
    (chart_lindelof _).union (isLindelof_iUnion fun _ ↦ chart_lindelof _)
  obtain ⟨V, hv, hv'⟩ := cover_away (hl.inter_right hs) ht (hd.mono_left inter_subset_right)
  obtain ⟨U, hu, hu'⟩ := cover_away (S := (closure (flat '' T))ᶜ)
    IsLindelof.of_coe isClosed_closure disjoint_compl_left
  refine ⟨fun n ↦ V n ∪ flat ⁻¹' U n, ?_, fun n ↦ ⟨(hv' n).1.union
    ((hu' n).1.preimage continuous_flat), ?_⟩⟩
  · intro z hz
    by_cases h : flat z ∈ closure (flat '' T)
    · have hm : z ∈ L := by
        rcases z with ⟨_ | _, x, y⟩
        · exact .inl ⟨(x, y), rfl⟩
        have hx : x ∈ edge true S :=
          subset_closure (show axis x ∈ place true '' part true S from ⟨(x, y), hz, rfl⟩)
        have he : x ∈ E := by
          by_cases h' : x ∈ edge true T
          · exact .inl ⟨hx, h'⟩
          · exact .inr ⟨(axis_mem (x := x) h).resolve_right h', h'⟩
        exact .inr (mem_iUnion.mpr ⟨⟨x, he⟩, (x, y), run_anchor x y⟩)
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hv ⟨hm, hz⟩)
      exact mem_iUnion.mpr ⟨n, .inl hn⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hu h)
      exact mem_iUnion.mpr ⟨n, .inr hn⟩
  · rw [closure_union, disjoint_union_left]
    refine ⟨(hv' n).2, disjoint_left.mpr ?_⟩
    intro z hz ht'
    exact disjoint_left.mp (hu' n).2 (continuous_flat.closure_preimage_subset _ hz)
      (subset_closure (mem_image_of_mem flat ht'))

/-- The first manifold is normal Hausdorff. -/
theorem normal_hausdorff : NormalSpace Space ∧ T2Space Space :=
  ⟨⟨fun _ _ hs ht hd ↦ hasSeparatingCovers_iff_separatedNhds.mp
    ⟨separating hs ht hd, separating ht hs hd.symm⟩⟩, inferInstance⟩

end TopologyByExample.RudinManifold

end
end _Consolidated_010
