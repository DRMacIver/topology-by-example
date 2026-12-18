/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
public import TopologyByExample.Theorems.ProjectionWarsawLift
import Mathlib.Tactic.FinCases
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.LeafBundle001
import TopologyByExample.Theorems.LeafBundle002
import TopologyByExample.Theorems.LeafBundle003
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import all TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import all TopologyByExample.Theorems.ProjectionHomologyProduct
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.SparseTwin033
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# The Warsaw circle times a two-sphere

The Warsaw circle is simply connected and acyclic, but fails both local path
connectedness and semilocal contractibility. These failures persist on taking
the product with a sphere, while the sphere also precludes an H-space
multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Topology

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds PolishSpaces

private theorem finite_degree (R : Type) [CommRing R] {Y : Type} [TopologicalSpace Y]
    [PathConnectedSpace Y] (k n : ℕ) [Module.Finite R (SingularHomology R Y n)]
    [Module.Finite R (SphereProd.Extra R Y k n)] :
    Module.Finite R (SingularHomology R (EuclSphere k × Y) n) := by
  obtain ⟨e, _⟩ := SphereProd.splitting R Y k n
  exact Module.Finite.equiv e

/-- Products with spheres preserve finite generation of total homology
for path connected spaces. -/
theorem finitelyGeneratedSphereProduct {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y]
    [h : FinitelyGeneratedHomologySpace Y] (k : ℕ) :
    FinitelyGeneratedHomologySpace (EuclSphere k × Y) := by
  obtain ⟨d, hd⟩ := h.bounded
  have hv (k n : ℕ) (hn : d + k ≤ n) : Subsingleton (SphereProd.Extra ℤ Y k n) := by
    induction k generalizing n with
    | zero => exact hd n hn
    | succ k ih =>
      cases n with
      | zero => omega
      | succ n => exact ih n (by omega)
  have hf (k n : ℕ) : Module.Finite ℤ (SphereProd.Extra ℤ Y k n) := by
    induction k generalizing n with
    | zero => exact h.fg n
    | succ k ih =>
      cases n with
      | zero =>
        change Module.Finite ℤ (ModuleCat.of ℤ PUnit.{1})
        have : Subsingleton (ModuleCat.of ℤ PUnit.{1}) := inferInstanceAs (Subsingleton PUnit.{1})
        exact CWComplexes.module_finite_of_subsingleton
      | succ n => exact ih n
  refine ⟨⟨d + k, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨e, _⟩ := SphereProd.splitting ℤ Y k n
    have := hd n (by omega)
    have := hv k n hn
    exact e.symm.toEquiv.subsingleton
  · have := h.fg n
    have := hf k n
    exact finite_degree ℤ k n

private theorem semi_of_product {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] (h : LocalHomotopy.SemiContractible (X × Y)) :
    LocalHomotopy.SemiContractible Y := by
  intro y
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨U, hu, hn⟩ := h (x, y)
  let i : C(Y, X × Y) := ⟨fun z ↦ (x, z), continuous_const.prodMk continuous_id⟩
  let j : C(i ⁻¹' U, U) :=
    ⟨fun p ↦ ⟨i p.val, p.property⟩, (i.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  exact ⟨_, i.continuous.continuousAt.preimage_mem_nhds hu,
    (hn.comp_left j).comp_right ContinuousMap.snd⟩

private abbrev WarsawProduct := EuclSphere 2 × WarsawCircle

private theorem warsawDimension : FiniteDimensionalSpace WarsawProduct := by
  have := sphere_cwComplexSpace
  obtain ⟨n, hn⟩ := (cw_compact_finiteDimensional (X := EuclSphere 2)).out
  obtain ⟨m, hm⟩ := plane_finiteDimensional.out
  exact ⟨_, coveringDimLe_prod_of_compact hn (coveringDimLe_of_isClosedEmbedding
    WarsawCircle.isCompact_warsawCircle.isClosed.isClosedEmbedding_subtypeVal hm)⟩

/-- The Warsaw circle times a two-sphere changes exactly local injective path
connectedness and semilocal contractibility in the initial requirements. -/
theorem inputs_warsaw : Inputs (Generators.changes [4, 20]) := by
  have := sphere_simplyConnected
  have := HomotopyMore.warsaw
  have := SatW1Warsaw.warsawCircle_acyclicSpace
  have := acyclic_torsionFreeHomology (X := WarsawCircle)
  have := acyclic_finitelyGeneratedHomology (X := WarsawCircle)
  have : SimplyConnectedSpace WarsawProduct :=
    prod_simplyConnected_iff.mpr ⟨sphere_simplyConnected, HomotopyMore.warsaw⟩
  have := warsawDimension
  have := monotoneNormal_of_metrizable (X := WarsawProduct)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := WarsawProduct)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := WarsawProduct)
  have := SigmaLocallyFiniteKNetwork.network (X := WarsawProduct)
  refine ⟨WarsawProduct, inferInstance, finiteClopens_of_preconnected _,
    fun _ ↦ LineWedge.finiteSphereProduct _ acyclic_rationallyAcyclic, ?_⟩
  intro i hi
  fin_cases i <;> simp +decide only [Generators.changes, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    ↓reduceIte, not_false_eq_true, not_true_eq_false, iff_true, iff_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
  · exact warsawDimension
  · exact LocalHomotopy.weak_of_simple
  · change ¬ LocallyInjectivelyPathConnectedSpace WarsawProduct
    intro _
    exact WarsawCircle.not_locallyConnectedSpace
      (locallyConnectedSpace_of_prod_right (X := EuclSphere 2))
  · exact closedRetracts_of_t2
  · exact SigmaLocallyFiniteBase.metaLindelof
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1
  · exact (mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
      (X := WarsawProduct)).trans_lt (cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  · exact weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  · exact (inferInstance : BaireSpace WarsawProduct)
  · exact fun h ↦ WarsawLift.not_semiContractible (semi_of_product h)
  · exact CountablePiCharacter.of_first
  · exact simplyConnected_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact SphereProd.torsionFree _ 2
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace WarsawProduct)
  · exact (inferInstance : CompactlyCoherentSpace WarsawProduct)
  · exact finitelyGeneratedSphereProduct 2
  · exact finiteDimensional_secondCountable_regular_countableDimensional
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

end TopologyByExample.IndependentProjection
