/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IcosahedralComplexCW
public import TopologyByExample.Theorems.CWSphereGadgets
public import TopologyByExample.Spaces.HigmanAspherical
public import TopologyByExample.Spaces.HigmanDismantling

/-!
# A compact aspherical acyclic complex with Higman's fundamental group

The chains of the opposite four-block order form a finite simplicial complex.
McCord's comparison carries over the fundamental group, asphericity and
integral homology computed on the finite order.

This adapts the realization argument of `HigmanRealization` and the
asphericity transfer of `KleinCircleOrder`. The compactness and isotopy
results are from Deklan Webster's work on CW-complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.HigmanAsphericalRealization

open FinitePoset FinitePoset.HigmanAspherical CWComplexes

/-- The geometric realization of the chains in the opposite 161-point order. -/
abbrev Space : Type := FiniteT0.OrderRealization hopCode.Space

/-- The open simplices are the cells. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- The realization has only finitely many simplices. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- Paths in the comparability graph connect the vertices. -/
theorem pathConnected : PathConnectedSpace Space :=
  FiniteT0.orderRealization_pathConnected hopCode.Space

attribute [local instance] pathConnected

/-- McCord's comparison identifies the positive homology groups with zero groups. -/
theorem acyclic : AcyclicSpace Space := by
  refine ⟨pathConnected, fun n hn ↦ ?_⟩
  have := hop_acyclic.vanish n hn
  let e := FiniteT0.singularHomologyOrderRealizationEquiv hopCode.Space ℤ n
  exact e.toEquiv.subsingleton

/-- McCord's comparison preserves the vanishing of the higher homotopy groups. -/
theorem asph : AsphericalSpace Space := by
  let : PartialOrder hopCode.Space := specializationOrder hopCode.Space
  let : Fintype hopCode.Space := Fintype.ofFinite hopCode.Space
  let : Topology.IsUpperSet hopCode.Space := FiniteT0.isUpperSet_specializationOrder hopCode.Space
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := hopCode.Space)
  exact (@McCord.Realization.asphericalSpace_iff hopCode.Space (specializationOrder hopCode.Space)
    (Fintype.ofFinite hopCode.Space)).mpr
      ((asphericalSpace_iff_of_homotopyEquiv e.toHomotopyEquiv).mpr asphericalSpace_hop)

/-- The two gluing steps identify the fundamental group with Higman's group. -/
def fundamentalGroup (x : Space) : FundamentalGroup Space x ≃* GroupCert.higmanPres.Group := by
  letI : PartialOrder hopCode.Space := specializationOrder hopCode.Space
  letI : Fintype hopCode.Space := Fintype.ofFinite hopCode.Space
  letI : Topology.IsUpperSet hopCode.Space :=
    FiniteT0.isUpperSet_specializationOrder hopCode.Space
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := hopCode.Space)
  exact (@McCord.Realization.fundamentalGroupMulEquiv hopCode.Space
    (specializationOrder hopCode.Space) (Fintype.ofFinite hopCode.Space) x).trans
    ((PoincareMinusBall.homeomorphFundamentalGroupMulEquiv e _).trans
      ((hopPi1 _).trans GroupCert.higmanPresEquiv.symm))

/-- Higman's group contains a noncommuting pair. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space := by
  obtain ⟨g, h, hne⟩ := GroupCert.higmanPres_exists_mul_ne_mul
  obtain ⟨x⟩ := (inferInstance : Nonempty Space)
  exact fun ha ↦ hne ((Pi1Cert.abelianFundamentalGroupSpace_iff_of_mulEquiv
    (fundamentalGroup x)).mp ha g h)

/-- Higman's generators have infinite order. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  obtain ⟨x⟩ := (inferInstance : Nonempty Space)
  intro hf
  have := (Pi1Cert.finiteFundamentalGroupSpace_iff_of_mulEquiv (fundamentalGroup x)).mp hf
  exact not_finite GroupCert.higmanPres.Group

/-- The two amalgamations describing Higman's group preserve torsion-freeness. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space := by
  obtain ⟨x⟩ := (inferInstance : Nonempty Space)
  exact (Pi1Cert.torsionFreeFundamentalGroupSpace_iff_of_mulEquiv
    (fundamentalGroup x)).mpr GroupCert.higmanPres_torsionFree

/-- A one-point complex would have trivial fundamental group. -/
theorem nontrivial : Nontrivial Space := by
  by_contra hn
  have : Subsingleton Space := not_nontrivial_iff_subsingleton.mp hn
  have : ContractibleSpace Space := nonempty_subsingleton_contractible
  have : SimplyConnectedSpace Space := contractible_simplyConnected
  exact infinite simplyConnected_finiteFundamentalGroup

/-- One representative in each open simplex suffices up to isotopy. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  @SphereGadgets.realization_hasFiniteIsotopyReps _ (specializationOrder _) (Fintype.ofFinite _)

/-- Each isotopy representative lies in a single homeomorphism orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := reps.finitelyManyOrbits

/-- The first homology vanishes by acyclicity. -/
theorem trivialFirst : TrivialFirstHomologySpace Space :=
  acyclic_trivialFirstHomology (h := acyclic)

/-- Only the free group in degree zero survives. -/
theorem homology : TorsionFreeHomologySpace Space := acyclic_torsionFreeHomology (h := acyclic)

/-- The positive rational homology groups vanish as well. -/
theorem rational : RationallyAcyclicSpace Space := acyclic_rationallyAcyclic (h := acyclic)

/-- The sole nonzero rational Betti number is one. -/
theorem euler : ¬EulerCharacteristicZeroSpace Space :=
  rationallyAcyclic_not_eulerCharacteristicZero (h := rational)

end TopologyByExample.HigmanAsphericalRealization
