/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Compact connected CW-complexes in the open-problem catalogue

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CWFrontier

open FrontierMined CWComplexes CWManifolds

/-- Rational acyclicity forces a fixed point for every continuous self-map. -/
theorem row4968 :
    ¬CompactConnectedCwComplexesRowMUA2x007RationallyAcyclicAndNotFixedPointProperty := by
  rintro ⟨X, t, hc, _, hw, hn, hr⟩
  exact hn cw_compact_rationallyAcyclic_fixedPointProperty

/-- A compact connected aspherical CW-complex has torsion-free fundamental group. -/
theorem row4972 :
    ¬CompactConnectedCwComplexesRowMUA2x011NotTorsionFreeFundamentalGroupAndAsH6C95BB := by
  rintro ⟨X, t, ha, hc, hp, hw, hn⟩
  exact hn cw_compact_connected_aspherical_torsionFree

/-- Apply the fixed-point theorem for rationally acyclic complexes to homeomorphisms. -/
theorem row4978 :
    ¬CompactConnectedCwComplexesRowMUA2x017RationallyAcyclicAndNotHomeomorphisH3744E9 := by
  rintro ⟨X, t, hc, _, hw, hn, hr⟩
  have : FixedPointProperty X := cw_compact_rationallyAcyclic_fixedPointProperty
  exact hn HomeoGroups.fixedPointProperty_hfpp

/-- The two-sphere is simply connected and the cup square obstruction rules out an H-space. -/
theorem row4979 :
    CompactConnectedCwComplexesRowMUA2x018SimplyConnectedAndNotHSpace := by
  have := Sphere.pathConnectedSpace
  exact ⟨EuclSphere 2, inferInstance, Sphere.compactSpace, inferInstance,
    sphere_cwComplexSpace, sphere_not_hSpace, sphere_simplyConnected⟩

/-- A simply connected aspherical CW-complex contracts by cellular extension. -/
theorem row4981 :
    ¬CompactConnectedCwComplexesRowMUA3x020NotContractibleAndSimplyConnectedAnH573429 := by
  rintro ⟨X, t, ha, _, _, hn, hw, hs⟩
  exact hn cw_simplyConnected_aspherical_contractible

/-- The product of a circle and a two-sphere with an attached interval is a witness. -/
theorem row4982 :
    CompactConnectedCwComplexesRowMUA3x021AbelianFundamentalGroupAndNotFiniteH1F3BC7 := by
  exact ⟨CircleSphereStick, inferInstance, CircleSphereStick.abelian, CircleSphereStick.compact,
    CircleSphereStick.connected, CircleSphereStick.cw, CircleSphereStick.infiniteGroup,
    CircleSphereStick.noHSpace⟩

/-- The circle factor gives nontrivial first homology in the sphere product with a stem. -/
theorem row4985 :
    CompactConnectedCwComplexesRowMUA3x024AbelianFundamentalGroupAndNotHSpaceH4F6701 := by
  have := CircleSphereStick.abelian
  have := CircleSphereStick.connected
  have := CircleSphereStick.cw
  refine ⟨CircleSphereStick, inferInstance, CircleSphereStick.abelian, CircleSphereStick.compact,
    CircleSphereStick.connected, CircleSphereStick.cw, CircleSphereStick.noHSpace, ?_⟩
  intro ht
  have hn : ¬Subsingleton CircleSphereStick := fun _ ↦
    CircleSphereStick.infiniteGroup subsingleton_finiteFundamentalGroup
  have :=
    cw_connected_abelianFundamentalGroup_trivialFirstHomology_not_subsingleton_simplyConnected hn
  exact CircleSphereStick.infiniteGroup simplyConnected_finiteFundamentalGroup

/-- Integral acyclicity implies rational acyclicity, so the fixed-point theorem applies. -/
theorem row4989 :
    ¬CompactConnectedCwComplexesRowMUA2x028AcyclicAndNotFixedPointProperty := by
  rintro ⟨X, t, ha, hc, _, hw, hn⟩
  have : RationallyAcyclicSpace X := acyclic_rationallyAcyclic
  exact hn cw_compact_rationallyAcyclic_fixedPointProperty

/-- Simply connected aspherical CW-complexes are contractible and hence acyclic. -/
theorem row4991 :
    ¬CompactConnectedCwComplexesRowMUA3x030SimplyConnectedAndAsphericalAndNotAcyclic := by
  rintro ⟨X, t, hn, ha, _, _, hw, hs⟩
  have : ContractibleSpace X := cw_simplyConnected_aspherical_contractible
  exact hn contractible_acyclic

/-- The circle times the two-sphere is homogeneous but cannot be a topological group. -/
theorem row4996 :
    CompactConnectedCwComplexesRowMUA3x035NotFiniteFundamentalGroupAndHomogenH8D8AF4 := by
  have := circle_cwComplexSpace
  have := sphere_cwComplexSpace
  have : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
  have : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
  have : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
  have : CompactSpace (EuclSphere 2) := Sphere.compactSpace
  refine ⟨Circle × EuclSphere 2, inferInstance, ?_, inferInstance, inferInstance,
    prod_cwComplex_of_locallyCompact_left, ?_, PolishSpaces.prod_homogeneous⟩
  · intro hg
    have hs : AdmitsHSpaceStructure (Circle × EuclSphere 2) :=
      admitsTopologicalGroupStructure_admitsHSpaceStructure
    exact sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp hs).2
  · intro hf
    exact circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp hf).1

end TopologyByExample.OpenProblems.Solutions.CWFrontier
