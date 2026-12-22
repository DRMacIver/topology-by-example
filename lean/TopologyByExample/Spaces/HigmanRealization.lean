/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart03
public import TopologyByExample.Theorems.RationalProducts

/-!
# A finite acyclic complex with Higman's fundamental group

McCord's comparison transfers the homology and fundamental group of the
84-point order to its geometric realization. Taking the product with the
suspension of the projective plane introduces torsion in higher homology
while preserving rational acyclicity and the fundamental group.

The construction uses the basepoint change from `Pi1Cert`, the homeomorphism
lemma from `PoincareMinusBall` and the suspension product lemmas from
Deklan Webster's work on CW-complexes.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.HigmanRealization

open FinitePoset FinitePoset.Pi1Cert.Examples CWComplexes

/-- The finite simplicial complex of chains in the 84-point acyclic order. -/
abbrev Space : Type := FiniteT0.OrderRealization acyclic84Code.Space

/-- The open simplices are the cells. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- The realization has only finitely many simplices. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- Paths in the comparability graph connect the vertices. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := acyclic84_pathConnectedSpace
  exact FiniteT0.orderRealization_pathConnected acyclic84Code.Space

attribute [local instance] pathConnected

/-- McCord's comparison identifies the positive homology groups with zero groups. -/
theorem acyclic : AcyclicSpace Space := by
  refine ⟨pathConnected, fun n hn ↦ ?_⟩
  have := acyclic84_acyclic.vanish n hn
  let e := FiniteT0.singularHomologyOrderRealizationEquiv acyclic84Code.Space ℤ n
  exact e.toEquiv.subsingleton

/-- The presentation read from the edges of the finite order presents Higman's group. -/
def fundamentalGroup (x : Space) : FundamentalGroup Space x ≃* GroupCert.higmanPres.Group := by
  letI : PartialOrder acyclic84Code.Space := specializationOrder acyclic84Code.Space
  letI : Fintype acyclic84Code.Space := Fintype.ofFinite acyclic84Code.Space
  letI : Topology.IsUpperSet acyclic84Code.Space :=
    FiniteT0.isUpperSet_specializationOrder acyclic84Code.Space
  have := acyclic84_pathConnectedSpace
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := acyclic84Code.Space)
  exact (@McCord.Realization.fundamentalGroupMulEquiv acyclic84Code.Space
    (specializationOrder acyclic84Code.Space) (Fintype.ofFinite acyclic84Code.Space) x).trans
    ((PoincareMinusBall.homeomorphFundamentalGroupMulEquiv e _).trans
      (Pi1Cert.mulEquivAt acyclic84Pi1 _))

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

namespace Suspended

open CWManifolds

/-- Product with the unreduced suspension of the real projective plane. -/
abbrev Space := HigmanRealization.Space × SuspendedPlane

attribute [local instance] HigmanRealization.cw HigmanRealization.compact
  HigmanRealization.nontrivial HigmanRealization.rational
  SuspendedPlane.cwComplexSpace SuspendedPlane.compact SuspendedPlane.simply
  RealProjectivePlane.compactSpace RealProjectivePlane.t2Space

local instance : T2Space HigmanRealization.Space := HigmanRealization.cw.t2
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

/-- The first factor is locally compact, so the product has the CW topology. -/
theorem cw : CWComplexSpace Space := prod_cwComplex_of_locallyCompact_left

/-- Both factors are compact. -/
theorem compact : CompactSpace Space := inferInstance

/-- Both factors are path connected. -/
theorem pathConnected : PathConnectedSpace Space := inferInstance

/-- The projection onto the first factor is surjective. -/
theorem nontrivial : Nontrivial Space := inferInstance

/-- Projection onto the first factor exhibits a nonabelian quotient. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space :=
  fun h ↦ HigmanRealization.nonabelian (prod_abelianFundamentalGroup_iff.mp h).1

/-- The first factor contributes an infinite fundamental group. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space :=
  fun h ↦ HigmanRealization.infinite (prod_finiteFundamentalGroup_iff.mp h).1

/-- The simply connected suspension contributes no fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨HigmanRealization.torsionFree, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The first homology vanishes by Mayer–Vietoris on the two cones times the realization. -/
theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have := HigmanRealization.acyclic.vanish 1 le_rfl
  apply (trivialFirstHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm HigmanRealization.Space SuspendedPlane).toHomotopyEquiv).mpr
  exact ⟨AcyclicProducts.suspension_prod_h1 ℤ RealProjectivePlane HigmanRealization.Space⟩

/-- The retract given by the second factor has torsion in degree two. -/
theorem homology : ¬TorsionFreeHomologySpace Space :=
  fun h ↦ SuspendedPlane.torsion (prod_torsionFreeHomology_reflect.2 h)

/-- A simply connected aspherical suspension would have vanishing reduced homology. -/
theorem asph : ¬AsphericalSpace Space := by
  intro h
  have ha := acyclic_of_simplyConnected_aspherical (prod_aspherical_iff.mp h).2
  exact SuspendedPlane.torsion (acyclic_torsionFreeHomology (h := ha))

/-- The cone cover and its intersection are rationally acyclic after taking products. -/
theorem rational : RationallyAcyclicSpace Space := by
  have := RationalProducts.rp2_prod_rationallyAcyclic HigmanRealization.Space
  apply (rationallyAcyclicSpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm HigmanRealization.Space SuspendedPlane).toHomotopyEquiv).mpr
  exact RationalProducts.suspension_prod_rationallyAcyclic RealProjectivePlane
    HigmanRealization.Space

/-- The product still has Euler characteristic one. -/
theorem euler : ¬EulerCharacteristicZeroSpace Space :=
  rationallyAcyclic_not_eulerCharacteristicZero (h := rational)

end Suspended

end TopologyByExample.HigmanRealization
