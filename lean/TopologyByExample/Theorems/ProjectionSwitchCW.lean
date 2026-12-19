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
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Spaces.LeafBundle011
import TopologyByExample.Spaces.Presentation.Results
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle041
import TopologyByExample.Theorems.TinyBundle057
public import TopologyByExample.Theorems.ProjectionSwitch

/-!
# Five changes and a neutral interval for the independent projection

Compact CW complexes provide the three changes involving homotopy and homology.
Two totally disconnected examples change finite dimensionality and the existence
of a closed discrete subspace of size continuum. All five examples are metrizable
Baire spaces of countable dimension and cardinality at most continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds

private theorem metricValues (X : Type) [TopologicalSpace X] [MetrizableSpace X]
    [BaireSpace X] [CountableDimensionalSpace X] {k : ℕ} (hk : k ∈ [0, 2, 9, 16, 22, 25])
    (hc : #X ≤ 𝔠) (hd : FiniteDimensionalSpace X ↔ k ≠ 2)
    (ha : AbelianFundamentalGroupSpace X ↔ k ≠ 9)
    (hs : property X 15 ↔ k = 16) (hf : TrivialFirstHomologySpace X ↔ k ≠ 22)
    (ht : TorsionFreeHomologySpace X ↔ k ≠ 25) : SwitchValues k X := by
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := X)
  have other (n : ℕ) (hn : n ∉ [0, 2, 9, 16, 22, 25]) : k ≠ n := fun h ↦ hn (h ▸ hk)
  intro i hi
  fin_cases i <;> simp +decide only at hi
  · exact hd
  · exact iff_of_true SigmaLocallyFiniteBase.metaLindelof (other 6 (by decide))
  · exact iff_of_true CompactHausdorff.frechetUrysohn_radial (other 8 (by decide))
  · exact ha
  · exact iff_of_true shrinking_of_perfectlyNormal (other 10 (by decide))
  · exact iff_of_true (Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable)))
      (other 12 (by decide))
  · exact iff_of_true (hc.trans_lt (cantor _)) (other 15 (by decide))
  · exact hs
  · exact iff_of_true (inferInstance : BaireSpace X) (other 19 (by decide))
  · exact iff_of_true CountablePiCharacter.of_first (other 21 (by decide))
  · exact hf
  · exact iff_of_true perfectlyNormal_cozeroComplemented (other 23 (by decide))
  · exact ht
  · exact iff_of_true (inferInstance : CompletelyNormalSpace X) (other 27 (by decide))
  · exact iff_of_true (inferInstance : CompactlyCoherentSpace X) (other 29 (by decide))
  · exact iff_of_true (inferInstance : CountableDimensionalSpace X) (other 31 (by decide))

private theorem cwValues (X : Type) [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    {k : ℕ} (hk : k ∈ [0, 9, 22, 25]) (ha : AbelianFundamentalGroupSpace X ↔ k ≠ 9)
    (hf : TrivialFirstHomologySpace X ↔ k ≠ 22) (ht : TorsionFreeHomologySpace X ↔ k ≠ 25) :
    SwitchValues k X := by
  have := cw_compact_metrizable (X := X)
  have := cw_compact_separable (X := X)
  have := CWComplexes.countableDimensional (X := X)
  have hn : ¬ property X 15 := fun h ↦
    not_normalSpace_of_exists_closed_discrete_continuum_le h inferInstance
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  exact metricValues X (by simp only [List.mem_cons, List.not_mem_nil, or_false]; tauto)
    CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
    (iff_of_true cw_compact_finiteDimensional (by omega)) ha
    (iff_of_false hn (by omega)) hf ht

private theorem cwSwitch (X : Type) [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [ConnectedSpace X] {k : ℕ} (hk : k ∈ [9, 22, 25])
    (ha : AbelianFundamentalGroupSpace X ↔ k ≠ 9)
    (hf : TrivialFirstHomologySpace X ↔ k ≠ 22) (ht : TorsionFreeHomologySpace X ↔ k ≠ 25) :
    Switch k := by
  refine ⟨X, inferInstance, MarkerAvoids.of_connected ?_,
    cwValues X (List.mem_cons_of_mem 0 hk) ha hf ht⟩
  rintro ⟨e⟩
  have := e.contractibleSpace_iff.mp PolishSpaces.unitInterval_contractible
  have := contractible_simplyConnected (X := X)
  have := contractible_acyclic (X := X)
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  exact hk.elim (ha.mp simplyConnected_abelianFundamentalGroup)
    (Or.rec (hf.mp acyclic_trivialFirstHomology) (ht.mp acyclic_torsionFreeHomology))

/-- The unit interval meets every positive requirement and has small extent. -/
theorem neutral : SwitchValues 0 unitInterval := by
  have := unitInterval_cwComplexSpace
  have := PolishSpaces.unitInterval_contractible
  have := contractible_simplyConnected (X := unitInterval)
  have := contractible_acyclic (X := unitInterval)
  exact cwValues unitInterval (by decide)
    (iff_of_true simplyConnected_abelianFundamentalGroup (by decide))
    (iff_of_true acyclic_trivialFirstHomology (by decide))
    (iff_of_true acyclic_torsionFreeHomology (by decide))

/-- The interval gives a fixed point for every self-homeomorphism. -/
theorem interval_hfpp : HomeomorphismFixedPointProperty unitInterval := by
  have := PolishSpaces.unitInterval_fixedPointProperty
  exact HomeoGroups.fixedPointProperty_hfpp

/-- The five-sheeted presentation complex has nonabelian fundamental group. -/
theorem switch_9 : Switch 9 := by
  have := Presentation.Five.cw
  have := Presentation.Five.compact
  have := Presentation.Five.acyclic
  have := Presentation.Five.acyclic.pathConnected
  exact cwSwitch Presentation.Five.Space (by decide)
    (iff_of_false Presentation.Five.not_abelian (by decide))
    (iff_of_true acyclic_trivialFirstHomology (by decide))
    (iff_of_true acyclic_torsionFreeHomology (by decide))

/-- The product of a circle and a sphere has nontrivial first homology. -/
theorem switch_22 : Switch 22 := by
  have := circle_cwComplexSpace
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have : CWComplexSpace (Circle × EuclSphere 2) := prod_cwComplex_of_locallyCompact_left
  have ha : AbelianFundamentalGroupSpace (Circle × EuclSphere 2) :=
    prod_abelianFundamentalGroup_iff.mpr
      ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩
  have nf : ¬ TrivialFirstHomologySpace (Circle × EuclSphere 2) :=
    fun h ↦ circle_not_trivialFirstHomology (prod_trivialFirstHomology_reflect.1 h)
  exact cwSwitch (Circle × EuclSphere 2) (by decide) (iff_of_true ha (by decide))
    (iff_of_false nf (by decide))
    (iff_of_true CircleSphereStick.torsionFreeProduct (by decide))

/-- Suspending the real projective plane gives torsion in degree two. -/
theorem switch_25 : Switch 25 := by
  have := SuspendedPlane.cwComplexSpace
  have := SuspendedPlane.compact
  have := SuspendedPlane.simply
  exact cwSwitch SuspendedPlane (by decide)
    (iff_of_true simplyConnected_abelianFundamentalGroup (by decide))
    (iff_of_true SuspendedPlane.trivialFirst (by decide))
    (iff_of_false SuspendedPlane.torsion (by decide))

/-- The sum of finite-coordinate Rubin–Schori–Walsh sections has unbounded dimension. -/
theorem switch_2 : Switch 2 := by
  have := FiniteRSW.sum_totallySeparated
  have hn : ¬ property FiniteRSW.SumSpace 15 := fun h ↦
    not_normalSpace_of_exists_closed_discrete_continuum_le h inferInstance
  exact ⟨FiniteRSW.SumSpace, inferInstance, avoids_of_totallyDisconnected _,
    metricValues _ (by decide) CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
      (iff_of_false FiniteRSW.not_finiteDimensional (by decide))
      (iff_of_true TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace (by decide))
      (iff_of_false hn (by decide))
      (iff_of_true TotallyPathDisconnectedSpace.trivialFirstHomologySpace (by decide))
      (iff_of_true TotallyPathDisconnectedSpace.torsionFreeHomologySpace (by decide))⟩

/-- The discrete real line is its own closed discrete set of size continuum. -/
theorem switch_16 : Switch 16 := by
  have : FiniteDimensionalSpace Unit := PolishSpaces.finiteDimensional_of_subsingleton
  have hd : FiniteDimensionalSpace (WithDiscreteTopology ℝ) :=
    (Homeomorph.finiteDimensionalSpace_iff (Homeomorph.prodUnique _ Unit)).mp
      PolishSpaces.prod_finiteDimensional_of_discrete
  have := PolishSpaces.zeroDimensional_countableDimensional (X := WithDiscreteTopology ℝ)
  have hc : #(WithDiscreteTopology ℝ) ≤ 𝔠 := by
    rw [mk_congr (WithTopology.equiv ℝ ⊥), mk_real]
  exact ⟨WithDiscreteTopology ℝ, inferInstance, avoids_of_totallyDisconnected _,
    metricValues _ (by decide) hc (iff_of_true hd (by decide))
      (iff_of_true TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace (by decide))
      (iff_of_true SizeTwoGapResolutions.discreteReals_closedDiscreteContinuum rfl)
      (iff_of_true TotallyPathDisconnectedSpace.trivialFirstHomologySpace (by decide))
      (iff_of_true TotallyPathDisconnectedSpace.torsionFreeHomologySpace (by decide))⟩

end TopologyByExample.IndependentProjection
