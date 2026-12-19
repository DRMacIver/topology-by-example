/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KleinHigmanOrder
public import TopologyByExample.Spaces.HigmanAsphericalRealization
public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.RationalHurewicz

/-!
# Joining the Klein bottle to the four-block Higman complex

The common circle kills the free part of the homology of the Klein bottle.
The resulting finite complex is rationally acyclic with nonzero first homology.
The circle injections preserve asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.KleinHigman

open FinitePoset.DoubleCylinder.KleinAttachment CWComplexes

local instance : T0Space Model := FinitePoset.t0Space_of_isUpperSet (α := Model)

/-- The order complex of the 181 points of the double mapping cylinder. -/
abbrev Space := FiniteT0.OrderRealization Model

/-- The open simplices form a cell structure. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- The chains are finite in number. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- The circle joins two connected pieces. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := model_connected
  exact FiniteT0.orderRealization_pathConnected Model

attribute [local instance] cw compact pathConnected

/-- McCord's comparison preserves the vanishing of the higher homotopy groups. -/
theorem asph : AsphericalSpace Space := by
  let : PartialOrder Model := specializationOrder Model
  let : Fintype Model := Fintype.ofFinite Model
  let : Topology.IsUpperSet Model := FiniteT0.isUpperSet_specializationOrder Model
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := Model)
  exact (@McCord.Realization.asphericalSpace_iff Model (specializationOrder Model)
    (Fintype.ofFinite Model)).mpr
      ((asphericalSpace_iff_of_homotopyEquiv e.toHomotopyEquiv).mpr model_aspherical)

/-- Rational homology agrees with that of the cone of the section. -/
theorem rational : RationallyAcyclicSpace Space := by
  refine ⟨pathConnected, fun n hn ↦ ?_⟩
  have := homology.1.vanish n hn
  exact (FiniteT0.singularHomologyOrderRealizationEquiv Model ℚ n).toEquiv.subsingleton

/-- The remaining generator in degree one has order two. -/
theorem first : ¬TrivialFirstHomologySpace Space := by
  intro h
  have := h.out
  exact homology.2
    ⟨(FiniteT0.singularHomologyOrderRealizationEquiv Model ℤ 1).symm.toEquiv.subsingleton⟩

attribute [local instance] asph rational

/-- This finite aspherical complex has torsion-free fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  cw_compact_connected_aspherical_torsionFree

attribute [local instance] torsionFree

/-- A finite torsion-free group would be trivial. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  have := pathConnected_finite_torsionFree_simplyConnected (X := Space)
  exact first (acyclic_trivialFirstHomology (h := acyclic_of_simplyConnected_aspherical asph))

/-- A torsion-free abelian group with torsion abelianization would be trivial. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space := by
  intro h
  have := simplyConnected_of_rationallyAcyclic_of_abelian_of_torsionFree (X := Space)
  exact infinite simplyConnected_finiteFundamentalGroup

/-- Positive homology is torsion and is nonzero in degree one. -/
theorem torsion : ¬TorsionFreeHomologySpace Space := by
  intro h
  have := rationallyAcyclic_torsionFreeHomology_acyclic (X := Space)
  exact first acyclic_trivialFirstHomology

/-- The first homology rules out a singleton. -/
theorem nontrivial : Nontrivial Space := by
  by_contra hn
  have : Subsingleton Space := not_nontrivial_iff_subsingleton.mp hn
  have : ContractibleSpace Space := nonempty_subsingleton_contractible
  have : AcyclicSpace Space := contractible_acyclic
  exact first acyclic_trivialFirstHomology

/-- Isotopies move points within each open simplex. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  @SphereGadgets.realization_hasFiniteIsotopyReps _ (specializationOrder _) (Fintype.ofFinite _)

end TopologyByExample.KleinHigman
