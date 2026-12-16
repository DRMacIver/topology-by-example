/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

meta import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Slices.LiphamSpaces.StudyClassification
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CompactUltrafilterSpaces
import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
import TopologyByExample.Spaces.ParacompactCantorChains
import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
import TopologyByExample.Spaces.UltrafilterRudinDowker
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
import TopologyByExample.Theorems.Consolidated.TbeOp0172
import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.Consolidated.TbeOp4000
import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.Consolidated.WijsmanBaire
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationQuotientProduct
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets

/-!
# Machine check of sparse study `lipham-spaces`

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand.

The generator was written by Claude (Anthropic's AI model), Codex (OpenAI's AI model) and
Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/

set_option linter.style.longLine false
set_option linter.longDeclaration false
-- Per-command style linters for hand-written source are a large share of this module's cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false

universe u

namespace TopologyByExample.Generated.SliceCheckSparseLiphamSpaces00

/-! Sparse study lipham-spaces: exact properties, tables and witness carriers. -/
namespace «sparse.lipham-spaces»
open _root_.Set Filter Topology Cardinal
-- Exact equalities can unfold large finite tables.
set_option maxRecDepth 20000

example : Fin 871 → Fin 19 → Bool := TopologyByExample.Slices.LiphamSpaces.Candidates.candidates
example : Fin 24 → Fin 19 → Bool := TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows
example : (Fin 19 → Bool) → TopologyByExample.Slices.Sparse.Outcome 24 871 := TopologyByExample.Slices.LiphamSpaces.Classification.classify
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨0, by decide⟩ =
      @decide (T2Space X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨1, by decide⟩ =
      @decide (RegularSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨2, by decide⟩ =
      @decide (CompletelyRegularSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨3, by decide⟩ =
      @decide (NormalSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨4, by decide⟩ =
      @decide (PerfectlyNormalSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨5, by decide⟩ =
      @decide (FirstCountableTopology X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨6, by decide⟩ =
      @decide (TopologicalSpace.SeparableSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨7, by decide⟩ =
      @decide (SecondCountableTopology X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨8, by decide⟩ =
      @decide (TopologicalSpace.MetrizableSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨9, by decide⟩ =
      @decide (TopologicalSpace.IsCompletelyMetrizableSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨10, by decide⟩ =
      @decide (LindelofSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨11, by decide⟩ =
      @decide (ParacompactSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨12, by decide⟩ =
      @decide (BaireSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨13, by decide⟩ =
      @decide (TopologyByExample.HasCountableDispersionSet X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨14, by decide⟩ =
      @decide (CompactSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨15, by decide⟩ =
      @decide (SigmaCompactSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨16, by decide⟩ =
      @decide (LocallyConnectedSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨17, by decide⟩ =
      @decide (TopologyByExample.HomogeneousSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X ⟨18, by decide⟩ =
      @decide (TopologyByExample.CountableDenseHomogeneousSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] : TopologyByExample.Slices.LiphamSpaces.Witnesses.ambient X = ((Nontrivial X) ∧ (T1Space X) ∧ (TopologyByExample.BiconnectedSpace X) ∧ (¬ TopologyByExample.HasDispersionPoint X)) := rfl
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.realisedRows =
    {r : Fin 19 → Bool | ∃ X : Type, ∃ t : TopologicalSpace X, @TopologyByExample.Slices.LiphamSpaces.Witnesses.ambient X t ∧ @TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X t = r} := rfl
example : (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨0, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (262144 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨1, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (393216 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨2, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (327680 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨3, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (458752 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨4, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (270336 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨5, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (401408 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨6, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (266240 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨7, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (397312 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨8, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (331776 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨9, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (462848 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨10, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (274432 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨11, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (405504 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨12, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (264192 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨13, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (395264 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨14, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (272384 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨15, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (403456 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨16, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (268288 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨17, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (399360 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨18, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (276480 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨19, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (407552 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨20, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (263168 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨21, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (394240 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨22, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (328704 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨23, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (459776 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨24, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (295936 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨25, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (427008 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨26, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (361472 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨27, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (492544 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨28, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (271360 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨29, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (402432 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨30, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (304128 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨31, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (435200 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨32, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (267264 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨33, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (398336 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨34, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (332800 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨35, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (463872 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨36, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (300032 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨37, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (431104 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨38, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (365568 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨39, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (496640 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨40, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (275456 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨41, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (406528 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨42, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (308224 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨43, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (439296 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨44, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (265216 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨45, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (396288 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨46, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (297984 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨47, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (429056 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨48, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (314368 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨49, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (445440 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨50, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (379904 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨51, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (510976 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨52, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (273408 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨53, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (404480 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨54, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (306176 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨55, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (437248 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨56, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (322560 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨57, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (453632 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨58, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (269312 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨59, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (400384 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨60, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (302080 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨61, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (433152 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨62, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (318464 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨63, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (449536 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨64, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (384000 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨65, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (515072 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨66, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (277504 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨67, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (408576 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨68, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (310272 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨69, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (441344 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨70, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (326656 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨71, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (457728 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨72, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (64 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨73, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (262208 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨74, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (131136 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨75, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (393280 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨76, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (8256 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨77, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (270400 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨78, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (139328 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨79, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (401472 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨80, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (73792 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨81, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (204864 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨82, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (467008 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨83, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (4160 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨84, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (266304 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨85, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (135232 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨86, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (397376 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨87, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (12352 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨88, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (274496 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨89, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (143424 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨90, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (405568 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨91, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (1088 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨92, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (263232 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨93, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (132160 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨94, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (394304 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨95, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (33856 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨96, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (296000 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨97, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (164928 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨98, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (427072 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨99, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (9280 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨100, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (271424 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨101, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (140352 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨102, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (402496 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨103, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (74816 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨104, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (42048 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨105, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (304192 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨106, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (173120 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨107, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (435264 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨108, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (107584 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨109, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (238656 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨110, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (5184 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨111, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (267328 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨112, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (136256 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨113, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (398400 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨114, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (37952 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨115, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (300096 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨116, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (169024 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨117, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (431168 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨118, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (13376 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨119, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (275520 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨120, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (144448 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨121, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (406592 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨122, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (46144 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨123, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (308288 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨124, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (177216 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨125, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (439360 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨126, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (3136 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨127, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (265280 : Nat).testBit j.val)) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
example : (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨128, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (134208 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨129, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (396352 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨130, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (35904 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨131, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (298048 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨132, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (166976 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨133, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (429120 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨134, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (52288 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨135, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (314432 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨136, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (183360 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨137, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (445504 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨138, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (11328 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨139, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (273472 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨140, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (142400 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨141, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (404544 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨142, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (44096 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨143, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (306240 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨144, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (175168 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨145, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (437312 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨146, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (60480 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨147, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (322624 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨148, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (191552 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨149, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (453696 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨150, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (126016 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨151, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (257088 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨152, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (7232 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨153, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (269376 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨154, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (138304 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨155, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (400448 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨156, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (40000 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨157, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (302144 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨158, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (171072 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨159, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (433216 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨160, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (56384 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨161, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (318528 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨162, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (187456 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨163, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (449600 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨164, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (15424 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨165, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (277568 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨166, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (146496 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨167, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (408640 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨168, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (48192 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨169, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (310336 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨170, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (179264 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨171, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (441408 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨172, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (64576 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨173, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (326720 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨174, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (195648 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨175, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (457792 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨176, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (262176 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨177, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (393248 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨178, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (270368 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨179, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (401440 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨180, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (266272 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨181, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (397344 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨182, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (274464 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨183, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (405536 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨184, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (264224 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨185, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (395296 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨186, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (272416 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨187, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (403488 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨188, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (268320 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨189, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (399392 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨190, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (276512 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨191, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (407584 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨192, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (263200 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨193, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (394272 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨194, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (295968 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨195, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (427040 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨196, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (271392 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨197, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (402464 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨198, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (304160 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨199, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (435232 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨200, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (267296 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨201, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (398368 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨202, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (300064 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨203, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (431136 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨204, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (275488 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨205, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (406560 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨206, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (308256 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨207, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (439328 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨208, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (265248 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨209, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (396320 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨210, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (298016 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨211, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (429088 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨212, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (314400 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨213, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (445472 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨214, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (273440 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨215, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (404512 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨216, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (306208 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.LiphamSpaces.Candidates.candidates ⟨217, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (437280 : Nat).testBit j.val)) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows ⟨0, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (42048 : Nat).testBit j.val) := rfl
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows ⟨1, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (44096 : Nat).testBit j.val) := rfl
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows ⟨2, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (60480 : Nat).testBit j.val) := rfl
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows ⟨3, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (73792 : Nat).testBit j.val) := rfl
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows ⟨4, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (74816 : Nat).testBit j.val) := rfl
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows ⟨5, of_decide_eq_true rfl⟩ = (fun j : Fin 19 ↦ (107584 : Nat).testBit j.val) := rfl
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow (TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) = (fun j : Fin 19 ↦ (42048 : Nat).testBit j.val) := TopologyByExample.Slices.LiphamSpaces.Witnesses.realises0
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow (TopologyByExample.UltrafilterCantorChain) = (fun j : Fin 19 ↦ (44096 : Nat).testBit j.val) := TopologyByExample.Slices.LiphamSpaces.Witnesses.realises1
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow (TopologyByExample.CompactUltrafilterDoubledCantor) = (fun j : Fin 19 ↦ (60480 : Nat).testBit j.val) := TopologyByExample.Slices.LiphamSpaces.Witnesses.realises2
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow (TopologyByExample.UltrafilterRudinDowker) = (fun j : Fin 19 ↦ (73792 : Nat).testBit j.val) := TopologyByExample.Slices.LiphamSpaces.Witnesses.realises3
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow (TopologyByExample.UltrafilterBaireExtension) = (fun j : Fin 19 ↦ (74816 : Nat).testBit j.val) := TopologyByExample.Slices.LiphamSpaces.Witnesses.realises4
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow (TopologyByExample.UltrafilterHalfCompactExtension) = (fun j : Fin 19 ↦ (107584 : Nat).testBit j.val) := TopologyByExample.Slices.LiphamSpaces.Witnesses.realises5
example (r : Fin 19 → Bool) : TopologyByExample.Slices.LiphamSpaces.Classification.classify r =
    TopologyByExample.Slices.Sparse.classify TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows TopologyByExample.Slices.LiphamSpaces.Candidates.candidates r := rfl
example (r : Fin 19 → Bool) :
    TopologyByExample.Slices.Sparse.Outcome.Correct TopologyByExample.Slices.LiphamSpaces.Witnesses.realisedRows
      TopologyByExample.Slices.LiphamSpaces.Witnesses.witnessRows TopologyByExample.Slices.LiphamSpaces.Candidates.candidates r (TopologyByExample.Slices.LiphamSpaces.Classification.classify r) := TopologyByExample.Slices.LiphamSpaces.Classification.classify_correct r
example (X : Type u) [TopologicalSpace X] (h_amb_0 : Nontrivial X) (h_amb_1 : T1Space X) (h_amb_2 : TopologyByExample.BiconnectedSpace X) (h_amb_3 : ¬ TopologyByExample.HasDispersionPoint X) :
    ∃ i, TopologyByExample.Slices.LiphamSpaces.Witnesses.studyRow X = TopologyByExample.Slices.LiphamSpaces.Candidates.candidates i := TopologyByExample.Slices.LiphamSpaces.Classification.topology_cover X h_amb_0 h_amb_1 h_amb_2 h_amb_3
example : TopologyByExample.Slices.LiphamSpaces.Witnesses.realisedRows.ncard ∈ Set.Icc 24 871 := TopologyByExample.Slices.LiphamSpaces.Classification.bounds
assert_standard_axioms TopologyByExample.Slices.LiphamSpaces.Classification.classify_correct
assert_standard_axioms TopologyByExample.Slices.LiphamSpaces.Classification.topology_cover
assert_standard_axioms TopologyByExample.Slices.LiphamSpaces.Classification.bounds
end «sparse.lipham-spaces»

end TopologyByExample.Generated.SliceCheckSparseLiphamSpaces00
