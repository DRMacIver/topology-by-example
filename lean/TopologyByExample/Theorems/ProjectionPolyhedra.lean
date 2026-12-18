/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.CWSuspendedPlane
import TopologyByExample.Spaces.CWThetaProductsTubes
import TopologyByExample.Spaces.Presentation.Results
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.DiscreteCoverDimension
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.NetworkKernels
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.ProjectionAssembly

/-!
# Four independent changes from compact CW complexes

Among the 27 requirements on the initial summands, only four can vary on
compact CW complexes. A point, an acyclic presentation complex, the product
of a circle and a sphere, and the suspension of the projective plane each
change just one of these four answers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds

/-- The four possible changes for a compact CW complex. -/
@[expose] def cwChanges (X : Type) [TopologicalSpace X] : Pattern := fun i ↦
  (i = 8 ∧ ¬ AbelianFundamentalGroupSpace X) ∨
  (i = 13 ∧ AdmitsHSpaceStructure X) ∨
  (i = 21 ∧ ¬ TrivialFirstHomologySpace X) ∨
  (i = 24 ∧ ¬ TorsionFreeHomologySpace X)

/-- The remaining initial requirements hold uniformly on compact CW complexes. -/
theorem inputValues_compact_cw (X : Type) [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] : InputValues (cwChanges X) X := by
  have := cw_compact_metrizable (X := X)
  have := cw_locallyPathConnected (X := X)
  have := cw_perfectlyNormal (X := X)
  have := monotoneNormal_of_metrizable (X := X)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := X)
  have := CWComplexes.sigmaLocallyFiniteNetwork (X := X)
  have hl := Local.localContractible (X := X)
  intro i hi
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, cwChanges,
      true_and, false_and, false_or, or_false, not_false_eq_true, not_not, iff_true,
      iff_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
  · exact cw_compact_finiteDimensional
  · exact LocalHomotopy.weak_of_localSimple (LocalHomotopy.simple_of_local hl)
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact SigmaLocallyFiniteBase.metaLindelof
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact Iff.rfl
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact Iff.rfl
  · exact (mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
      (X := X)).trans_lt (cantor _)
  · have := cw_compact_separable (X := X)
    exact fun h ↦ not_finiteDimensional_of_separable_closedDiscreteContinuum h
      cw_compact_finiteDimensional
  · exact weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  · exact (inferInstance : BaireSpace X)
  · exact LocalHomotopy.semi_of_lc (LocalHomotopy.lc_of_local hl)
  · exact CountablePiCharacter.of_first
  · exact Iff.rfl
  · exact perfectlyNormal_cozeroComplemented
  · exact Iff.rfl
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace X)
  · exact (inferInstance : CompactlyCoherentSpace X)
  · exact cw_compact_finitelyGeneratedHomology
  · exact CWComplexes.countableDimensional
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

/-- Connected compact CW complexes meet the clopen and homological finiteness conditions. -/
theorem inputs_compact_cw (X : Type) [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] [PreconnectedSpace X] : Inputs (cwChanges X) := by
  obtain ⟨_, h⟩ := cw_compact_hasEuler_all X
  exact ⟨X, inferInstance, finiteClopens_of_preconnected X,
    fun _ ↦ ⟨Filter.eventually_atTop.mp (h ℚ).bounded, (h ℚ).finite⟩,
    inputValues_compact_cw X⟩

private theorem inputs_of_cwChanges (X : Type) [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] [PreconnectedSpace X] {p : Pattern}
    (h : ∀ i, cwChanges X i ↔ p i) : Inputs p := by
  rw [← show cwChanges X = p from funext fun i ↦ propext (h i)]
  exact inputs_compact_cw X

/-- A point changes only the existence of an H-space multiplication. -/
theorem inputs_h : Inputs (fun i ↦ i = 13) := by
  have := unit_cwComplexSpace
  refine inputs_of_cwChanges Unit fun i ↦ ?_
  simp [cwChanges, subsingleton_abelianFundamentalGroup,
    cw_compact_contractible_admitsHSpaceStructure, subsingleton_trivialFirstHomology,
    subsingleton_torsionFreeHomology]

/-- Acyclicity allows the five-sheeted presentation complex to change only
commutativity of the fundamental group. -/
theorem inputs_nonabelian : Inputs (fun i ↦ i = 8) := by
  have := Presentation.Five.cw
  have := Presentation.Five.compact
  have := Presentation.Five.acyclic
  have := Presentation.Five.acyclic.pathConnected
  have nh : ¬ AdmitsHSpaceStructure Presentation.Five.Space :=
    fun _ ↦ Presentation.Five.not_abelian
      pathConnected_admitsHSpaceStructure_abelianFundamentalGroup
  refine inputs_of_cwChanges Presentation.Five.Space fun i ↦ ?_
  simp [cwChanges, Presentation.Five.not_abelian, nh, acyclic_trivialFirstHomology,
    acyclic_torsionFreeHomology]

/-- The circle contributes first homology, and the sphere rules out an H-space structure. -/
theorem inputs_first : Inputs (fun i ↦ i = 21) := by
  have := circle_cwComplexSpace
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have : CWComplexSpace (Circle × EuclSphere 2) := prod_cwComplex_of_locallyCompact_left
  have ha : AbelianFundamentalGroupSpace (Circle × EuclSphere 2) :=
    prod_abelianFundamentalGroup_iff.mpr
      ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩
  have nh : ¬ AdmitsHSpaceStructure (Circle × EuclSphere 2) :=
    fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).2
  have nf : ¬ TrivialFirstHomologySpace (Circle × EuclSphere 2) :=
    fun h ↦ circle_not_trivialFirstHomology (prod_trivialFirstHomology_reflect.1 h)
  refine inputs_of_cwChanges (Circle × EuclSphere 2) fun i ↦ ?_
  simp [cwChanges, ha, nh, nf, CircleSphereStick.torsionFreeProduct]

/-- The suspended projective plane has torsion in degree two but trivial fundamental group. -/
theorem inputs_torsion : Inputs (fun i ↦ i = 24) := by
  have := SuspendedPlane.cwComplexSpace
  have := SuspendedPlane.compact
  have := SuspendedPlane.simply
  have := SuspendedPlane.rational
  have nh : ¬ AdmitsHSpaceStructure SuspendedPlane := by
    intro h
    have : ContractibleSpace SuspendedPlane := cw_compact_hSpace_rationallyAcyclic_contractible
    have : AcyclicSpace SuspendedPlane := contractible_acyclic
    exact SuspendedPlane.torsion acyclic_torsionFreeHomology
  refine inputs_of_cwChanges SuspendedPlane fun i ↦ ?_
  simp [cwChanges, simplyConnected_abelianFundamentalGroup, nh, SuspendedPlane.trivialFirst,
    SuspendedPlane.torsion]

end TopologyByExample.IndependentProjection
