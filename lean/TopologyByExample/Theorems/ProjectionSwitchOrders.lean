/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionSwitch
import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.RootedFork
import TopologyByExample.Theorems.BouquetClassical
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CofinitePairs
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.LeafBundle011
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.LeafBundle023
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.TinyBundle009

/-!
# Five independent choices from ultraconnected spaces

Three right order topologies distinguish shrinking, the Baire property and
countable dimension. A rooted fork distinguishes complete normality and a
large indiscrete space distinguishes the cardinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal TopologicalSpace Topology Set

namespace TopologyByExample.IndependentProjection

open CWComplexes PolishSpaces RightOrderTopologies

private theorem switch_of_ultraconnected (k : ℕ) (hk : k ∈ [10, 15, 19, 27, 31])
    (X : Type) [TopologicalSpace X] [UltraconnectedSpace X] [FirstCountableTopology X]
    [ContractibleSpace X] [LindelofSpace X]
    (hsh : ShrinkingSpace X ↔ k ≠ 10) (hsize : #X < 2 ^ 𝔠 ↔ k ≠ 15)
    (hb : BaireSpace X ↔ k ≠ 19) (hcn : CompletelyNormalSpace X ↔ k ≠ 27)
    (hd : CountableDimensionalSpace X ↔ k ≠ 31) : Switch k := by
  have avoids : MarkerAvoids unitInterval X := by
    apply MarkerAvoids.of_connected
    rintro ⟨e⟩
    obtain ⟨z, h, h'⟩ := ultraconnectedSpace_iff_exists_specializes.mp
      (inferInstance : UltraconnectedSpace X) (e 0) (e 1)
    apply (zero_ne_one : (0 : unitInterval) ≠ 1)
    simpa using ((h.map e.symm.continuous).eq.trans (h'.map e.symm.continuous).eq.symm)
  have hne {i : ℕ} (hi : i ∉ [10, 15, 19, 27, 31]) : k ≠ i := fun e ↦ hi (e ▸ hk)
  have := dimAtMostOne_of_ultraconnected (X := X)
  have := para_of_lindelof (X := X)
  have := contractible_simplyConnected (X := X)
  have := contractible_acyclic (X := X)
  have := stronglyConnected_basicallyDisconnected (X := X)
  refine ⟨X, inferInstance, avoids, fun i hi ↦ ?_⟩
  fin_cases i <;> try (exfalso; revert hi; decide)
  · exact iff_of_true dimAtMostOne_finiteDimensional (hne (i := 2) (by decide))
  · exact iff_of_true meta_of_para (hne (i := 6) (by decide))
  · exact iff_of_true CompactHausdorff.frechetUrysohn_radial (hne (i := 8) (by decide))
  · exact iff_of_true simplyConnected_abelianFundamentalGroup (hne (i := 9) (by decide))
  · exact hsh
  · exact iff_of_true (Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable)))
      (hne (i := 12) (by decide))
  · exact hsize
  · refine iff_of_false ?_ (hne (i := 16) (by decide))
    exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le (X := X) h
      (countableExtent_of_limitPointCompact limitPointCompact_of_ultraconnectedSpace)
  · exact hb
  · exact iff_of_true CountablePiCharacter.of_first (hne (i := 21) (by decide))
  · exact iff_of_true acyclic_trivialFirstHomology (hne (i := 22) (by decide))
  · exact iff_of_true basicallyDisconnected_cozeroComplemented (hne (i := 23) (by decide))
  · exact iff_of_true acyclic_torsionFreeHomology (hne (i := 25) (by decide))
  · exact hcn
  · exact iff_of_true (inferInstance : CompactlyCoherentSpace X) (hne (i := 29) (by decide))
  · exact hd

private theorem small_card (X : Type) [Countable X] : #X < 2 ^ 𝔠 :=
  (mk_le_aleph0_iff.mpr inferInstance).trans_lt (aleph0_le_continuum.trans_lt (cantor _))

/-- The reversed natural numbers have a countable cover with no shrinking. -/
theorem switch_10 : Switch 10 := by
  let X := WithUpper ℕᵒᵈ
  have : Countable X := RightOrderTopologies.countable
  have : HereditarilyConnectedSpace X := hereditarilyConnectedSpace
  have : FirstCountableTopology X := firstCountableTopology countableCofinalBelow_of_countable
  have : ScatteredSpace X := scatteredSpace
  have : HasIsolatedPoint X := Classical.byContradiction fun h ↦
    not_isEmpty_iff.mpr (inferInstance : Nonempty X)
      (isEmpty_of_scatteredSpace_of_not_hasIsolatedPoint h)
  have := HasGenericPoint.of_isolated (X := X)
  have := HasGenericPoint.contractible (X := X)
  have hsh : ¬ ShrinkingSpace X := by
    intro _
    have := countably_paracompact_of_shrinking (X := X)
    exact not_countablyCompactSpace (X := ℕᵒᵈ) countableCoinitial_of_countable
      countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  exact switch_of_ultraconnected 10 (by decide) X (iff_of_false hsh (by decide))
    (iff_of_true (small_card X) (by decide)) (iff_of_true baireSpace_of_scatteredSpace (by decide))
    (iff_of_true inferInstance (by decide)) (iff_of_true countableDimensionalSpace_of_countable
      (by decide))

/-- The indiscrete power set of the real line attains the cardinal threshold. -/
theorem switch_15 : Switch 15 := by
  let X := WithTopology (Set ℝ) ⊤
  have := HasFocalPoint.of_compact (X := X)
  have := HasFocalPoint.contractible (X := X)
  have hsize : ¬ #X < 2 ^ 𝔠 := HasCofiniteTopology.indiscrete_card.ge.not_gt
  exact switch_of_ultraconnected 15 (by decide) X
    (iff_of_true shrinking_of_normal_paracompact (by decide)) (iff_of_false hsize (by decide))
    (iff_of_true inferInstance (by decide)) (iff_of_true inferInstance (by decide))
    (iff_of_true zeroDimensional_countableDimensional (by decide))

/-- The right order topology of the natural numbers is meagre. -/
theorem switch_19 : Switch 19 := by
  let X := WithUpper ℕ
  have : Countable X := RightOrderTopologies.countable
  have : HereditarilyConnectedSpace X := hereditarilyConnectedSpace
  have : FirstCountableTopology X := firstCountableTopology countableCofinalBelow_of_countable
  have : CompactSpace X := compactSpace ⟨⊥, isBot_bot⟩
  have := HasFocalPoint.of_compact (X := X)
  have := HasFocalPoint.contractible (X := X)
  have hb : ¬ BaireSpace X := by
    intro _
    apply not_not_isMeagre_univ (X := ℕ) countableCofinal_of_countable
    intro h
    exact not_isEmpty_iff.mpr (inferInstance : Nonempty X)
      (isEmpty_of_baireSpace_of_isMeagre_univ h)
  exact switch_of_ultraconnected 19 (by decide) X
    (iff_of_true shrinking_of_normal_paracompact (by decide))
    (iff_of_true (small_card X) (by decide)) (iff_of_false hb (by decide))
    (iff_of_true inferInstance (by decide)) (iff_of_true countableDimensionalSpace_of_countable
      (by decide))

/-- A focal point ensures shrinking, but the rooted fork is not completely normal. -/
theorem switch_27 : Switch 27 := by
  have := HasFocalPoint.ultraconnected (X := RootedFork)
  have := HasFocalPoint.contractible (X := RootedFork)
  have := HasFocalPoint.compact (X := RootedFork)
  exact switch_of_ultraconnected 27 (by decide) RootedFork
    (iff_of_true shrinking_of_normal_paracompact (by decide))
    (iff_of_true (small_card _) (by decide)) (iff_of_true baireSpace_of_scatteredSpace (by decide))
    (iff_of_false RootedFork.not_completelyNormal (by decide))
    (iff_of_true countableDimensionalSpace_of_countable (by decide))

/-- Every zero-dimensional subspace of this uncountable chain has at most one point. -/
theorem switch_31 : Switch 31 := by
  let X := WithUpper OmegaOne
  have : HereditarilyConnectedSpace X := hereditarilyConnectedSpace
  have : FirstCountableTopology X := firstCountableTopology omegaOne_countableCofinalBelow
  have : CompactSpace X := compactSpace ⟨⊥, isBot_bot⟩
  have := HasFocalPoint.of_compact (X := X)
  have := HasFocalPoint.contractible (X := X)
  have hb : BaireSpace X := baireSpace_of_preirreducible_not_meagre
    (not_isMeagre_univ fun _ hs ↦ OmegaOne.bddAbove_of_countable hs)
  have hd : ¬ CountableDimensionalSpace X := by
    intro _
    have h := mk_le_aleph0_iff.mpr
      (countable_of_countableDimensional_hereditarilyConnected (X := X))
    exact aleph0_lt_aleph_one.not_ge (OrdinalCardinalities.rightOrder.ge.trans h)
  have hsize : #X < 2 ^ 𝔠 := OrdinalCardinalities.rightOrder.le.trans_lt
    (aleph_one_le_continuum.trans_lt (cantor _))
  exact switch_of_ultraconnected 31 (by decide) X
    (iff_of_true shrinking_of_normal_paracompact (by decide)) (iff_of_true hsize (by decide))
    (iff_of_true hb (by decide)) (iff_of_true inferInstance (by decide))
    (iff_of_false hd (by decide))

end TopologyByExample.IndependentProjection
