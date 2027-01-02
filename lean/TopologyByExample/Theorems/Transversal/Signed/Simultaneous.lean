/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Basic
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Operators.SumExtendedTransfers
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Spaces.FewMapsLimits
import TopologyByExample.Spaces.LeafBundle008
import TopologyByExample.Spaces.TransversalCubeExtensions
import TopologyByExample.Theorems.AnticompactCriteria
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.LeafBundle002
import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.TinyBundle026
import TopologyByExample.Theorems.Transversal.Sums

/-!
# Simultaneous failures in a sum of four T₁ spaces

Use a tree of rigid stars for homotopy and homology, two limits of
hyperconnected blocks for quasicomponents and compact generation,
an uncountable discrete space for covering properties and a Cantor
cube for both transversal dichotomies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha

open CWComplexes SumExtendedTransfers

private theorem limits_not_coherent : ¬CompactlyCoherentSpace FewMapsLimits.Space := by
  intro h
  have : AnticompactSpace FewMapsLimits.Space :=
    CompactSetsCountable.anticompact_of_no_sequence
      CompactSetsCountable.of_countable FewMapsLimits.not_sequence
  have : DiscreteTopology FewMapsLimits.Space := CompactTests.anticompact_discrete
  exact FewMapsLimits.not_connectedQuasicomponents ConnectedQuasicomponents.of_totallySeparated

private theorem discrete_not_weak : ¬WeaklyLindelofSpace (WithDiscreteTopology ℝ) := by
  intro h
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim
    (fun x : WithDiscreteTopology ℝ ↦ {x}) (fun _ ↦ isOpen_discrete _) (fun x ↦ ⟨x, rfl⟩)
  have he : s = univ := (isClosed_discrete s).dense_iff.mp (by simpa using hd)
  exact DiscreteReals.not_countable (countable_univ_iff.mp (he ▸ hs))

/-- Both transversal dichotomies can fail in one T₁ space with all twelve other
obstructions, witnessed on four clopen subspaces. -/
theorem simultaneous_failures :
    ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧
      ¬FullTransversalDichotomy X ∧ ¬PartialTransversalDichotomy X ∧
      ¬AbelianFundamentalGroupSpace X ∧ ¬LocalHomotopy.SemiSimple X ∧
      ¬TorsionFreeFundamentalGroupSpace X ∧ ¬TorsionFreeHomologySpace X ∧
      ¬TrivialFirstHomologySpace X ∧
      ¬ConnectedQuasicomponents X ∧ ¬CozeroComplementedSpace X ∧
      ¬CompactlyCoherentSpace X ∧ ¬CompactlyGeneratedSpace X ∧
      ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧
      ¬(∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) ∧
      ¬WeaklyLindelofSpace X := by
  have : T1Space RigidStarTree.Example.Base := by
    have := RealProjectivePlane.t2Space
    unfold RigidStarTree.Example.Base
    infer_instance
  have : T1Space RigidStarTree.Example.Space :=
    (RigidStarTree.extension (X := RigidStarTree.Example.Base)).1
  refine ⟨(RigidStarTree.Example.Space ⊕ FewMapsLimits.Space) ⊕
    (WithDiscreteTopology ℝ ⊕ CantorCubeContinuum.Space), inferInstance, inferInstance,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact fun h ↦ CantorCubeContinuum.not_transversal.1 (full_sum_iff.mp (full_sum_iff.mp h).2).2
  · exact fun h ↦ CantorCubeContinuum.not_transversal.2
      (partial_sum_iff.mp (partial_sum_iff.mp h).2).2
  · exact fun h ↦ RigidStarTree.Example.not_abelian
      (sum_abelianFundamentalGroup_iff.mp (sum_abelianFundamentalGroup_iff.mp h).1).1
  · exact fun h ↦ RigidStarTree.Example.not_semiSimple
      (LocalHomotopy.sum_semiSimple_iff.mp (LocalHomotopy.sum_semiSimple_iff.mp h).1).1
  · exact fun h ↦ RigidStarTree.Example.not_tf
      (sum_torsionFreeFundamentalGroup_iff.mp (sum_torsionFreeFundamentalGroup_iff.mp h).1).1
  · exact fun h ↦ RigidStarTree.Example.not_torsionFreeHomology
      (sum_torsionFreeHomology_iff.mp (sum_torsionFreeHomology_iff.mp h).1).1
  · exact fun h ↦ RigidStarTree.Example.not_trivialFirstHomology
      (sum_trivialFirstHomology_iff.mp (sum_trivialFirstHomology_iff.mp h).1).1
  · exact fun h ↦ FewMapsLimits.not_connectedQuasicomponents
      (connectedQuasicomponents_sum_iff.mp (connectedQuasicomponents_sum_iff.mp h).1).2
  · exact fun h ↦ FewMapsLimits.not_cozeroComplemented
      (CozeroComplementedSpace.sum_iff.mp (CozeroComplementedSpace.sum_iff.mp h).1).2
  · exact fun h ↦ limits_not_coherent
      (compactlyCoherentSpace_sum_iff.mp (compactlyCoherentSpace_sum_iff.mp h).1).2
  · intro h
    have := (compactlyGeneratedSpace_sum_iff.mp (compactlyGeneratedSpace_sum_iff.mp h).1).2
    exact limits_not_coherent CompactTests.two_one
  · exact fun h ↦ discrete_not_weak
      (WeaklyLindelofSpace.of_ccc (ccc_sum_iff.mp (ccc_sum_iff.mp h).2).1)
  · have : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
    exact not_countableExtent_of_uncountable_closed_discrete (X := WithDiscreteTopology ℝ)
      (IsClosedEmbedding.inr.comp IsClosedEmbedding.inl)
  · exact fun h ↦ discrete_not_weak
      (weaklyLindelofSpace_sum_iff.mp (weaklyLindelofSpace_sum_iff.mp h).2).1

end TopologyByExample.Alpha
