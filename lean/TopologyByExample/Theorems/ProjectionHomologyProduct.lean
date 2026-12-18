/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionHomologyLocal
public import TopologyByExample.Theorems.ProjectionHomologyDimension
public import TopologyByExample.Theorems.ProjectionAssembly
import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.SparseTwin033
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# A sphere times the line with copies attached

The sphere factor rules out H-space structures. Taking its product with a
simply connected space preserves simple connectivity, reflects finite generation
of homology and preserves and reflects torsion-freeness. When the second factor
is rationally acyclic the product has finite total rational homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Topology

namespace TopologyByExample.IndependentProjection.LineWedge

open CWComplexes CWManifolds

private abbrev Sphere := EuclSphere 2

private theorem finiteSphereProduct (Y : Type) [TopologicalSpace Y]
    (h : RationallyAcyclicSpace Y) : FiniteRationalHomology (Sphere × Y) := by
  have := h.pathConnected
  have hf (n : ℕ) : Module.Finite ℚ (SingularHomology ℚ Y n) := by
    cases n with
    | zero => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
    | succ n =>
      have := h.vanish (n + 1) (by omega)
      exact module_finite_of_subsingleton
  refine ⟨⟨3, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    obtain ⟨e, _⟩ := SphereProd.splitting ℚ Y 2 (m + 3)
    have := h.vanish (m + 3) (by omega)
    have : Subsingleton (SphereProd.Extra ℚ Y 2 (m + 3)) := h.vanish (m + 1) (by omega)
    exact e.symm.toEquiv.subsingleton
  · obtain ⟨e, _⟩ := SphereProd.splitting ℚ Y 2 n
    have := hf n
    have : Module.Finite ℚ (SphereProd.Extra ℚ Y 2 n) := by
      match n with
      | 0 | 1 =>
        change Module.Finite ℚ (ModuleCat.of ℚ PUnit.{1})
        have : Subsingleton (ModuleCat.of ℚ PUnit.{1}) := inferInstanceAs (Subsingleton PUnit.{1})
        exact CWComplexes.module_finite_of_subsingleton
      | m + 2 => exact hf m
    exact Module.Finite.equiv e

/-- Failure of finite generation, with a second change determined by torsion.
In the torsion-free case no rational finiteness assertion is required. -/
@[expose] def homologyChanges (free : Prop) : Pattern := fun i ↦
  i = 29 ∨ (i = 12 ∧ free) ∨ (i = 24 ∧ ¬ free)

private theorem productValues {Y : Type} [TopologicalSpace Y] [SimplyConnectedSpace Y]
    [LocallyPathConnectedSpace Y] [MetrizableSpace Y] [SecondCountableTopology Y]
    [LocallyCompactSpace Y] [FiniteDimensionalSpace Y] {free : Prop}
    (hw : LocalHomotopy.WeakLocalContractible Y) (hh : ¬ AdmitsHSpaceStructure Y)
    (ht : TorsionFreeHomologySpace Y ↔ free) (hf : ¬ FinitelyGeneratedHomologySpace Y) :
    InputValues (homologyChanges free) Y := by
  have := monotoneNormal_of_metrizable (X := Y)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := Y)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := Y)
  have := SigmaLocallyFiniteKNetwork.network (X := Y)
  intro i hi
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, homologyChanges,
      true_and, false_and, false_or, or_false, not_false_eq_true, not_not, iff_true,
      iff_false, not_true_eq_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
  · exact (inferInstance : FiniteDimensionalSpace Y)
  · exact LocalHomotopy.simple_of_weak hw
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact SigmaLocallyFiniteBase.metaLindelof
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact hh
  · exact (CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
      (X := Y)).trans_lt (cantor _)
  · exact fun h ↦ not_normalSpace_of_exists_closed_discrete_continuum_le h inferInstance
  · exact CompactHausdorff.secondCountable_weightAtMostContinuum
  · exact (inferInstance : BaireSpace Y)
  · exact LocalHomotopy.semi_of_weak hw
  · exact CountablePiCharacter.of_first
  · exact simplyConnected_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact ht
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace Y)
  · exact (inferInstance : CompactlyCoherentSpace Y)
  · exact hf
  · exact PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  · exact HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup

/-- The line construction followed by multiplication by the two-sphere
transfers the homology of a weak wedge to the two required patterns. -/
theorem inputs {X : Type} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    {b : X} (g : CountableWedge.GoodBasepoint X b) (R : CylinderRetraction b) {free : Prop}
    (hs : SimplyConnectedSpace (CountableWedge X b))
    (ht : TorsionFreeHomologySpace (CountableWedge X b) ↔ free)
    (hf : ¬ FinitelyGeneratedHomologySpace (CountableWedge X b))
    (ha : ¬ free → RationallyAcyclicSpace (CountableWedge X b)) :
    Inputs (homologyChanges free) := by
  have := cw_compact_metrizable (X := X)
  have := cw_compact_separable (X := X)
  have := cw_locallyPathConnected (X := X)
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Sphere)
  have := locallyPathConnected b
  have he := (closed b).isClosedEmbedding_subtypeVal
  have : LocallyCompactSpace (LineWedge b) := he.locallyCompactSpace
  have : MetrizableSpace (LineWedge b) := he.isEmbedding.metrizableSpace
  have : SecondCountableTopology (LineWedge b) := he.isEmbedding.secondCountableTopology
  have := productFiniteDimensional Sphere b
  let e := equivalence R
  have := e.simplyConnectedSpace_iff.mpr hs
  have : SimplyConnectedSpace (Sphere × LineWedge b) :=
    prod_simplyConnected_iff.mpr ⟨sphere_simplyConnected, inferInstance⟩
  refine ⟨Sphere × LineWedge b, inferInstance, finiteClopens_of_preconnected _, fun h ↦ ?_,
    productValues ?_ (fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1) ?_ ?_⟩
  · exact finiteSphereProduct _ ((rationallyAcyclicSpace_iff_of_homotopyEquiv e).mpr
      (ha fun t ↦ h (Or.inr (Or.inl ⟨rfl, t⟩))))
  · rintro ⟨x, y⟩
    obtain ⟨U, hu, hc⟩ := LocalHomotopy.weak_of_local (Local.localContractible (X := Sphere)) x
    obtain ⟨V, hv, hd⟩ := weakLocal g Local.localContractible y
    exact ⟨U ×ˢ V, prod_mem_nhds hu hv, (Homeomorph.Set.prod _ _).contractibleSpace⟩
  · rw [← ht, ← torsionFreeHomologySpace_iff_of_homotopyEquiv e]
    exact ⟨prod_torsionFreeHomology_reflect.2, fun _ ↦ SphereProd.torsionFree _ 2⟩
  · exact fun h ↦ hf ((finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mp
      (prod_finitelyGeneratedHomology_reflect.2 h))

end TopologyByExample.IndependentProjection.LineWedge
