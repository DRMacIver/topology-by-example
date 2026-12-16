/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

meta import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Slices.BiconnectedPolishSpaces.StudyClassification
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
import TopologyByExample.Spaces.CollapsedErdosInfinity
import TopologyByExample.Spaces.CompleteErdosInfinity
import TopologyByExample.Spaces.DispersionDouble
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
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
# Machine check of sparse study `biconnected-polish-spaces`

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

namespace TopologyByExample.Generated.SliceCheckSparseBiconnectedPolishSpaces

/-! Sparse study biconnected-polish-spaces: exact properties, tables and witness carriers. -/
namespace «sparse.biconnected-polish-spaces»
open _root_.Set Filter Topology Cardinal
-- Exact equalities can unfold large finite tables.
set_option maxRecDepth 20000

example : Fin 125 → Fin 12 → Bool := TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates
example : Fin 1 → Fin 12 → Bool := TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.witnessRows
example : (Fin 12 → Bool) → TopologyByExample.Slices.Sparse.Outcome 1 125 := TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.classify
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨0, by decide⟩ =
      @decide (TopologyByExample.HasDispersionPoint X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨1, by decide⟩ =
      @decide (TopologyByExample.DimAtMostOneSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨2, by decide⟩ =
      @decide (TopologyByExample.FiniteDimensionalSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨3, by decide⟩ =
      @decide (TopologyByExample.CountableDimensionalSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨4, by decide⟩ =
      @decide (TopologyByExample.WeaklyInfiniteDimensionalSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨5, by decide⟩ =
      @decide (TopologyByExample.RigidSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨6, by decide⟩ =
      @decide (TopologyByExample.FiniteHomeomorphismGroup X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨7, by decide⟩ =
      @decide (TopologyByExample.CountableHomeomorphismGroup X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨8, by decide⟩ =
      @decide (TopologyByExample.AbelianHomeomorphismGroup X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨9, by decide⟩ =
      @decide (TopologyByExample.HomeomorphismFixedPointProperty X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨10, by decide⟩ =
      @decide (TopologyByExample.HomogeneousSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] :
    TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X ⟨11, by decide⟩ =
      @decide (TopologyByExample.CountableDenseHomogeneousSpace X) (Classical.propDecidable _) := rfl
example (X : Type u) [TopologicalSpace X] : TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.ambient X = ((TopologyByExample.BiconnectedSpace X) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologicalSpace.SeparableSpace X) ∧ (Nontrivial X)) := rfl
example : TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.realisedRows =
    {r : Fin 12 → Bool | ∃ X : Type, ∃ t : TopologicalSpace X, @TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.ambient X t ∧ @TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X t = r} := rfl
example : (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨0, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (0 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨1, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1024 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨2, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3072 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨3, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (512 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨4, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1536 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨5, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3584 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨6, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (256 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨7, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1280 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨8, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (768 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨9, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (128 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨10, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (640 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨11, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (384 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨12, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (896 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨13, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (192 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨14, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (704 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨15, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (448 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨16, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (960 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨17, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (992 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨18, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (16 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨19, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1040 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨20, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3088 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨21, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (528 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨22, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1552 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨23, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3600 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨24, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (272 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨25, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1296 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨26, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (784 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨27, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (144 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨28, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (656 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨29, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (400 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨30, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (912 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨31, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (208 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨32, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (720 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨33, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (464 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨34, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (976 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨35, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1008 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨36, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (24 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨37, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1048 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨38, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3096 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨39, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (536 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨40, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1560 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨41, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3608 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨42, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (280 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨43, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1304 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨44, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (792 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨45, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (152 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨46, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (664 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨47, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (408 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨48, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (920 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨49, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (216 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨50, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (728 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨51, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (472 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨52, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (984 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨53, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1016 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨54, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (28 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨55, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1052 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨56, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3100 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨57, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (540 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨58, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1564 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨59, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3612 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨60, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (284 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨61, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1308 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨62, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (796 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨63, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (156 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨64, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (668 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨65, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (412 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨66, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (924 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨67, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (220 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨68, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (732 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨69, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (476 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨70, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (988 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨71, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1020 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨72, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (30 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨73, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1054 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨74, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3102 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨75, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (542 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨76, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1566 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨77, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (3614 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨78, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (286 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨79, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1310 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨80, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (798 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨81, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (158 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨82, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (670 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨83, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (414 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨84, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (926 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨85, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (222 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨86, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (734 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨87, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (478 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨88, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (990 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨89, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1022 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨90, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (513 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨91, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (769 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨92, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (641 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨93, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (897 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨94, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (705 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨95, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (961 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨96, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (993 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨97, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (529 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨98, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (785 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨99, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (657 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨100, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (913 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨101, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (721 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨102, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (977 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨103, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1009 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨104, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (537 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨105, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (793 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨106, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (665 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨107, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (921 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨108, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (729 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨109, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (985 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨110, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1017 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨111, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (541 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨112, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (797 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨113, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (669 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨114, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (925 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨115, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (733 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨116, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (989 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨117, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1021 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨118, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (543 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨119, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (799 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨120, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (671 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨121, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (927 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨122, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (735 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨123, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (991 : Nat).testBit j.val)) ∧ (TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates ⟨124, of_decide_eq_true rfl⟩ = (fun j : Fin 12 ↦ (1023 : Nat).testBit j.val)) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
example : TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.witnessRows ⟨0, by decide⟩ = (fun j : Fin 12 ↦ (543 : Nat).testBit j.val) := rfl
example : TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow (TopologyByExample.CompleteErdosInfinity) = (fun j : Fin 12 ↦ (543 : Nat).testBit j.val) := TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.realises0
example (r : Fin 12 → Bool) : TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.classify r =
    TopologyByExample.Slices.Sparse.classify TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.witnessRows TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates r := rfl
example (r : Fin 12 → Bool) :
    TopologyByExample.Slices.Sparse.Outcome.Correct TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.realisedRows
      TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.witnessRows TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates r (TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.classify r) := TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.classify_correct r
example (X : Type u) [TopologicalSpace X] (h_amb_0 : TopologyByExample.BiconnectedSpace X) (h_amb_1 : TopologicalSpace.IsCompletelyMetrizableSpace X) (h_amb_2 : TopologicalSpace.SeparableSpace X) (h_amb_3 : Nontrivial X) :
    ∃ i, TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.studyRow X = TopologyByExample.Slices.BiconnectedPolishSpaces.Candidates.candidates i := TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.topology_cover X h_amb_0 h_amb_1 h_amb_2 h_amb_3
example : TopologyByExample.Slices.BiconnectedPolishSpaces.Witnesses.realisedRows.ncard ∈ Set.Icc 1 125 := TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.bounds
assert_standard_axioms TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.classify_correct
assert_standard_axioms TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.topology_cover
assert_standard_axioms TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.bounds
end «sparse.biconnected-polish-spaces»

end TopologyByExample.Generated.SliceCheckSparseBiconnectedPolishSpaces
