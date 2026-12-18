/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionSwitch
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CozeroMore
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.OrdinalExamples
import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle026
import Mathlib.Tactic.FinCases

/-!
# Five scattered spaces for the independent coordinates

The two ordinal spaces separate meta-Lindelöfness and countable π-character.
Arens space and the sequential fan separate radiality and the third α property.
The uncountable Fort space fails cozero complementation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

open CompactHausdorff PolishSpaces

variable {X : Type} [TopologicalSpace X]

private theorem alphaThree (h : Alpha.Space .one X) : Alpha.Space .three X :=
  Alpha.two_three (Alpha.half_two (Alpha.one_half h))

private theorem smallExtent [CountablyCompactSpace X] :
    ¬ ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
    (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)

private theorem scatteredSwitch (k : ℕ) (hk : k = 6 ∨ k = 8 ∨ k = 12 ∨ k = 21 ∨ k = 23)
    (X : Type) [TopologicalSpace X] [ZeroDimensionalSpace X] [T2Space X]
    [hfin : FiniteDimensionalSpace X] [hsh : ShrinkingSpace X] [hb : BaireSpace X]
    [hn : CompletelyNormalSpace X] [hco : CompactlyCoherentSpace X]
    (hc : #X ≤ 𝔠) (hd : ¬ ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s)
    (hm : MetaLindelofSpace X ↔ k ≠ 6) (hr : RadialSpace X ↔ k ≠ 8)
    (ha : Alpha.Space .three X ↔ k ≠ 12) (hp : CountablePiCharacter X ↔ k ≠ 21)
    (hz : CozeroComplementedSpace X ↔ k ≠ 23) : Switch k := by
  refine ⟨X, inferInstance, avoids_of_totallyDisconnected X, ?_⟩
  intro i hi
  fin_cases i <;> try exact absurd hi (by decide)
  · exact iff_of_true hfin (by change k ≠ 2; omega)
  · exact hm
  · exact hr
  · exact iff_of_true (LocalHomotopy.abelian_of_zeroDimensional (X := X))
      (by change k ≠ 9; omega)
  · exact iff_of_true hsh (by change k ≠ 10; omega)
  · exact ha
  · exact iff_of_true (hc.trans_lt (cantor 𝔠)) (by change k ≠ 15; omega)
  · exact iff_of_false hd (by change k ≠ 16; omega)
  · exact iff_of_true hb (by change k ≠ 19; omega)
  · exact hp
  · exact iff_of_true (LocalHomotopy.trivialFirst_of_zeroDimensional (X := X))
      (by change k ≠ 22; omega)
  · exact hz
  · exact iff_of_true (LocalHomotopy.torsionFreeHomology_of_zeroDimensional (X := X))
      (by change k ≠ 25; omega)
  · exact iff_of_true hn (by change k ≠ 27; omega)
  · exact iff_of_true hco (by change k ≠ 29; omega)
  · exact iff_of_true (zeroDimensional_countableDimensional (X := X)) (by change k ≠ 31; omega)

private theorem countableSwitch (k : ℕ) (hk : k = 8 ∨ k = 12)
    (X : Type) [TopologicalSpace X] [ZeroDimensionalSpace X] [ScatteredSpace X]
    [Countable X] [SequentialSpace X] (hr : RadialSpace X ↔ k ≠ 8)
    (ha : Alpha.Space .three X ↔ k ≠ 12) : Switch k := by
  have : T2Space X := inferInstance
  have : SigmaCompactSpace X := sigmaCompactSpace_of_countable
  have : HereditarilyParacompactSpace X := by
    refine ⟨fun S ↦ ?_⟩
    have : SigmaCompactSpace S := sigmaCompactSpace_of_countable
    exact paracompactSpace_of_regularSpace_of_lindelofSpace
  have : CompletelyNormalSpace X := hereditarilyParacompact_t2_completelyNormal
  have : ShrinkingSpace X := shrinking_of_normal_paracompact
  have : DimAtMostOneSpace X := zeroDimensional_lindelof_dimAtMostOne
  have : FiniteDimensionalSpace X := dimAtMostOne_finiteDimensional
  have : BaireSpace X := baireSpace_of_scatteredSpace
  have : CountablePiWeight X := CountablePiWeight.of_scattered
  have : ParaLindelofSpace X := para_of_lindelof
  refine scatteredSwitch k (by omega) X (mk_le_aleph0.trans aleph0_le_continuum) ?_
    (iff_of_true meta_of_para (by omega)) hr ha (iff_of_true CountablePiWeight.character (by omega))
    (iff_of_true (completelyRegular_ccc_cozeroComplemented
      countableChainCondition_of_separableSpace) (by omega))
  rintro ⟨S, _, _, h⟩
  exact aleph0_lt_continuum.not_ge (h.trans mk_le_aleph0)

/-- The countable ordinals are countably compact but fail meta-Lindelöfness. -/
theorem switch_6 : Switch 6 := by
  have := OmegaOne.ordinalTopology
  have : UltranormalSpace OmegaOne := OrdinalTopologySpace.ultranormal
  have : DimAtMostOneSpace OmegaOne := dimAtMostOne_of_ultranormal
  have : FiniteDimensionalSpace OmegaOne := dimAtMostOne_finiteDimensional
  have : ShrinkingSpace OmegaOne := OrdinalTopologySpace.shrinking
  exact scatteredSwitch 6 (by decide) OmegaOne omegaOne_cardinal_le_continuum smallExtent
    (iff_of_false (fun _ ↦ OmegaOne.not_compactSpace compactSpace_of_meta) (by decide))
    (iff_of_true frechetUrysohn_radial (by decide))
    (iff_of_true (alphaThree Alpha.firstCountable) (by decide))
    (iff_of_true CountablePiCharacter.of_first (by decide))
    (iff_of_true OrdinalTopologySpace.cozeroComplemented_of_ordinal (by decide))

/-- Arens space has the first α property and fails radiality. -/
theorem switch_8 : Switch 8 := by
  have := ArensSpace.scatteredSpace
  have : CountablyTightSpace ArensSpace := sequential_countablyTight
  exact countableSwitch 8 (by decide) ArensSpace
    (iff_of_false (fun _ ↦ ArensSpace.not_frechetUrysohnSpace
      radial_countablyTight_frechetUrysohn) (by decide))
    (iff_of_true (alphaThree Alpha.arens) (by decide))

/-- The sequential fan is Fréchet–Urysohn but fails the fourth α property. -/
theorem switch_12 : Switch 12 := by
  have : ScatteredSpace SequentialFan := SampleTrivialResolutions.scattered_of_almostDiscrete
  exact countableSwitch 12 (by decide) SequentialFan
    (iff_of_true frechetUrysohn_radial (by decide))
    (iff_of_false (fun h ↦ Alpha.sequentialFan (Alpha.three_four h)) (by decide))

/-- The terminal point of the compact ordinal interval has uncountable π-character. -/
theorem switch_21 : Switch 21 := by
  have := OmegaOnePlusOne.ordinalTopology
  have : RadialMore.WellBased (OnePoint OmegaOne) := OrdinalTopologySpace.wellBased_of_ordinal
  obtain ⟨o, ht⟩ := orderable_of_ordinal (X := OnePoint OmegaOne)
  have : ParaLindelofSpace (OnePoint OmegaOne) := para_of_lindelof
  have : ShrinkingSpace (OnePoint OmegaOne) := shrinking_of_normal_paracompact
  have : DimAtMostOneSpace (OnePoint OmegaOne) := zeroDimensional_lindelof_dimAtMostOne
  have : FiniteDimensionalSpace (OnePoint OmegaOne) := dimAtMostOne_finiteDimensional
  exact scatteredSwitch 21 (by decide) (OnePoint OmegaOne)
    omegaOnePlusOne_cardinalityAtMostContinuum smallExtent
    (iff_of_true meta_of_para (by decide))
    (iff_of_true (linearlyOrderable_radial ⟨o, ht⟩) (by decide))
    (iff_of_true (alphaThree Alpha.ordinal) (by decide))
    (iff_of_false (fun _ ↦ OmegaOnePlusOne.not_firstCountableTopology
      CountablePiCharacter.first_of_wellBased) (by decide))
    (iff_of_true OrdinalTopologySpace.cozeroComplemented_of_ordinal (by decide))

/-- The uncountable Fort space fails cozero complementation. -/
theorem switch_23 : Switch 23 := by
  let D := WithDiscreteTopology ℝ
  have : Uncountable D := ⟨DiscreteReals.not_countable⟩
  have : EberleinCompactSpace (OnePoint D) := fort_eberleinCompact
  have : CorsonCompactSpace (OnePoint D) := eberleinCompact_corsonCompact
  have : FrechetUrysohnSpace (OnePoint D) := corsonCompact_frechetUrysohn
  have : CountablyTightSpace (OnePoint D) := sequential_countablyTight
  have : HereditarilyParacompactSpace (OnePoint D) := fort_hereditarilyParacompact
  have : CompletelyNormalSpace (OnePoint D) := hereditarilyParacompact_t2_completelyNormal
  have : ParaLindelofSpace (OnePoint D) := para_of_lindelof
  have : ShrinkingSpace (OnePoint D) := shrinking_of_normal_paracompact
  have : DimAtMostOneSpace (OnePoint D) := zeroDimensional_lindelof_dimAtMostOne
  have : FiniteDimensionalSpace (OnePoint D) := dimAtMostOne_finiteDimensional
  have hc : #(OnePoint D) ≤ 𝔠 := by
    change #(Option (WithDiscreteTopology ℝ)) ≤ 𝔠
    rw [mk_option, mk_congr (WithTopology.equiv ℝ ⊥), mk_real, Cardinal.add_one_eq
      aleph0_le_continuum]
  exact scatteredSwitch 23 (by decide) (OnePoint D) hc smallExtent
    (iff_of_true meta_of_para (by decide))
    (iff_of_true frechetUrysohn_radial (by decide))
    (iff_of_true (alphaThree Alpha.fort) (by decide))
    (iff_of_true CountablePiCharacter.of_compact (by decide))
    (iff_of_false CozeroMore.fort (by decide))

end TopologyByExample.IndependentProjection
