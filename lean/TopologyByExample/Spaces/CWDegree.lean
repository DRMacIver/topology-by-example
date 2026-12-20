/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWDegreeHomology
public import TopologyByExample.Spaces.IcosahedralComplexCW
public import TopologyByExample.Theorems.CWSphereGadgets
public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# An aspherical rationally acyclic finite complex with higher torsion

Take the order complex of the two successive attachments, first along the
two-sheeted cover of the torus and then along its horizontal circle.
McCord's comparison transfers the homotopy and homology calculations to
the geometric realization. The first integral homology vanishes, but the
torsion in higher homology precludes simple connectivity.

This adapts the transfer to realizations of `HigmanAsphericalRealization`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.CWDegree

open CWComplexes FinitePoset.DoubleCylinder.Degree

local instance : T0Space Model := FinitePoset.t0Space_of_isUpperSet (α := Model)

/-- The geometric realization of the chains in the 1501-point order. -/
abbrev Space := FiniteT0.OrderRealization Model

/-- The cells are the relative interiors of the simplices. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- The complex has finitely many simplices. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- Vertex paths connect the two ends of each cylinder. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := model_connected
  exact FiniteT0.orderRealization_pathConnected Model

/-- Comparison with the finite space gives vanishing higher homotopy groups. -/
theorem asph : AsphericalSpace Space := by
  let : PartialOrder Model := specializationOrder Model
  let : Fintype Model := Fintype.ofFinite Model
  let : Topology.IsUpperSet Model := FiniteT0.isUpperSet_specializationOrder Model
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := Model)
  exact (@McCord.Realization.asphericalSpace_iff Model (specializationOrder Model)
    (Fintype.ofFinite Model)).mpr
      ((asphericalSpace_iff_of_homotopyEquiv e.toHomotopyEquiv).mpr model_aspherical)

attribute [local instance] cw compact pathConnected asph

/-- The rational homology is that of a point. -/
theorem rational : RationallyAcyclicSpace Space := by
  refine ⟨pathConnected, fun n hn ↦ ?_⟩
  have := FinitePoset.DoubleCylinder.Degree.homology.1.vanish n hn
  exact (FiniteT0.singularHomologyOrderRealizationEquiv Model ℚ n).injective.subsingleton

/-- The last attachment kills the first homology of the first cylinder. -/
theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have := FinitePoset.DoubleCylinder.Degree.homology.2.1.out
  exact ⟨(FiniteT0.singularHomologyOrderRealizationEquiv Model ℤ 1).injective.subsingleton⟩

/-- Integral homology retains torsion from the degree-two attachment. -/
theorem homology : ¬TorsionFreeHomologySpace Space := by
  intro h
  refine FinitePoset.DoubleCylinder.Degree.homology.2.2 ⟨fun n x k hk hx ↦ ?_⟩
  let e := (FiniteT0.singularHomologyOrderRealizationEquiv Model ℤ n).symm
  apply e.injective
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

private theorem not_simple : ¬SimplyConnectedSpace Space := by
  intro h
  have := acyclic_of_simplyConnected_aspherical asph
  exact homology acyclic_torsionFreeHomology

/-- Compact asphericity precludes torsion in the fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  cw_compact_connected_aspherical_torsionFree

/-- A finite torsion-free group would be trivial. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  have := torsionFree
  exact not_simple pathConnected_finite_torsionFree_simplyConnected

/-- The fundamental group is nontrivial with trivial abelianization. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space := by
  intro h
  have := trivialFirst
  exact not_simple pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected

/-- A singleton would have trivial fundamental group. -/
theorem nontrivial : Nontrivial Space := by
  by_contra hn
  have : Subsingleton Space := not_nontrivial_iff_subsingleton.mp hn
  have : ContractibleSpace Space := nonempty_subsingleton_contractible
  exact not_simple contractible_simplyConnected

/-- One point in each open simplex suffices up to isotopy. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  @SphereGadgets.realization_hasFiniteIsotopyReps _ (specializationOrder _) (Fintype.ofFinite _)

/-- Isotopies are particular homeomorphisms at their endpoints. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := reps.finitelyManyOrbits

/-- The sole nonzero rational Betti number is one. -/
theorem euler : ¬EulerCharacteristicZeroSpace Space :=
  rationallyAcyclic_not_eulerCharacteristicZero (h := rational)

end TopologyByExample.CWDegree
