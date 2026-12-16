/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Bases
import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.StandardCubeValues
import TopologyByExample.Cardinals.StandardProducts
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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AntipodalSequences
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalityOnlyMainClosures
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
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
import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomogeneousMoreArrow
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LongOrderArcs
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
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 07 for explicit study spaces.

The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
-- Per-command style linters for hand-written source are a large share of these modules' cost.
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
@[expose] public section
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spLL5ORHPEWMOA := TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))
private noncomputable abbrev spZO3KDVHJ45WT := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev spWIGOQVUVL67D := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)
private noncomputable abbrev spILXNEG2UHVXY := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev spFSTGQOUUYLDQ := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)
private noncomputable abbrev spLZ3EXCPP3YSG := (TopologyByExample.DoubleArrow) × (OnePoint (ℕ))
private noncomputable abbrev sp5MVBZC4RQOTZ := (TopologyByExample.DoubleArrow) ⊕ (unitInterval)
private theorem factW77UUABUBK42 : ¬(Finite (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPO3CHGZ4KQ2Y («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factXXXWQF3HF6EH : ¬(Countable (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact24UXJHF6T2GU («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factLXMAIQDUCQXU : ¬(Cardinal.mk (spZO3KDVHJ45WT) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWC3BLUILH223 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factR7GV43UHNKIM : ¬(TopologyByExample.WeightAtMostContinuum (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUCP4KUT76PMN («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6ULNHPPFLEPD : ¬(TopologicalSpace.MetrizableSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGW3PWAKDWMXW («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factVLKYFISGDMRM : ¬(TopologicalSpace.SeparableSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQCXVDIWNNY3G («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2MF6KHEV7TR6 : ¬(∀ S : Set (Set (spZO3KDVHJ45WT)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5CRK32YYBDWA («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7TJHYWC7IWDF : ¬(FirstCountableTopology (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7DDDC6CMZVUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factRNPFJ6ABD7H3 : ¬(FrechetUrysohnSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ4U6367FUL5I («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact27J7E2NVAF5K : ¬(SequentialSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRFCCHNRIFVT5 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factVCD3WLUAV2U6 : ¬(TopologyByExample.CountablyTightSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPEEJ4AJ35MHI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5TVIHMBRYB6N : TopologyByExample.RadialSpace (spZO3KDVHJ45WT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUV3DJFL5DEQC Shared00.fact3QMZTUJTHBIP («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factS3D5GBBZOS5G : SeqCompactSpace (spZO3KDVHJ45WT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2PASNVZOFM5D Shared00.factVYGS5PGUWMYV («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7KBRWCQBJASF : TopologyByExample.HasNontrivialConvergentSequence (spZO3KDVHJ45WT) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact2F3ZPCOCDNUF («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factKZ53J5MPJJQO : ¬(TopologyByExample.ContainsBetaNat (spZO3KDVHJ45WT)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factMGROI6TS6VYG Shared00.factQVCHBRIFVZHN («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factJUQUY7SYEBRC : ¬(PerfectlyNormalSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGGAFOKVAVQ36 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factBYZMBZVLAV4O : ¬(TopologyByExample.HereditarilyParacompactSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factT4RNSPEEPU7F («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factQAWV26DOOIWG : ¬(CompletelyNormalSpace (spZO3KDVHJ45WT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factK7EQZ7JVTK5G («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7TJT7TJHSPUU : ¬(TopologyByExample.HereditarilySeparableSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJU4JHWOSARPQ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5QVB2EG6ASLS : ¬(TopologyByExample.ScatteredSpace (spZO3KDVHJ45WT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKFBHHXQGKG22 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factY7YC2GAVA24B : ¬(ZeroDimensionalSpace (spZO3KDVHJ45WT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIHLEG57BBU3F («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factTMKNQBNFZMMX : ¬(ExtremallyDisconnected (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3QPC7TSPPBCH («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factSYSTMKEMSKXQ : ¬(TopologyByExample.FSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXQ2PFDZYLPOO («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factWYDHUSHYTB53 : ¬(∃ o : LinearOrder (spZO3KDVHJ45WT), @OrderTopology (spZO3KDVHJ45WT) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared00.factNDQ53TSBUXHU Shared00.fact3IBJFTWI3RUR Shared00.factGPLGFUPIBT24 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact536DYKIQRG3V : ¬(TopologyByExample.DyadicSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factB5E6FHQN75WR («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact4QHVMMYUP7ZN : ¬(TopologyByExample.EberleinCompactSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4O4WRQWK5ECZ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factRU3K23WTHMFG : ¬(TopologyByExample.CorsonCompactSpace (spZO3KDVHJ45WT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factF7FJU3ZAUPIR («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYD467XQHQ3N7 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h56 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMUVINPMIHQEM : Nonempty TopologyByExample.Helly.Space := by
  have h58 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h58
private theorem factRAY43DGFPMXY : ¬(PreconnectedSpace (spZO3KDVHJ45WT)) :=
  have _h57 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h59 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factT24Z5DBXQQPA : CompactSpace (spZO3KDVHJ45WT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNDQ53TSBUXHU Shared00.fact3IBJFTWI3RUR («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factKJZRF3COKYL2 : T2Space (spZO3KDVHJ45WT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCFKXWTVWWK5X Shared00.factCD4GP2WXJEGX («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factDUF7CBHZXH56 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) := mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.cantorCubePower_density.ge))
private theorem fact2TUTJM4HYS76 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factDUF7CBHZXH56 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factEYIDQFEX4HSV : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact2TUTJM4HYS76 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact4UPNLTKS4IVL : ¬(Finite (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEYIDQFEX4HSV («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factQ6QNGEN4PEKG : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factDUF7CBHZXH56 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factGI2IPLWIQJSO : ¬(Countable (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQ6QNGEN4PEKG («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factK5PRXOMEPJG6 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CardinalityOnlyMainClosures.cantorCubeTwoToC_not_cardinalityAtMostTwoToC
private theorem factS55KMJLQMUOP : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogicBTI3WTX5LYSO _ _ factK5PRXOMEPJG6 (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem factCFRRFTTP2SUM : ¬(Cardinal.mk (spILXNEG2UHVXY) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ factS55KMJLQMUOP («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factSFDE7JX2OU7U : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
private theorem fact7VOJMMRCJDGL : ¬(TopologyByExample.WeightAtMostContinuum (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSFDE7JX2OU7U («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factGKOT3TO4OO3I : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeTwoToC.Space) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_piCharacter))
private theorem factY2NHRWVP36J4 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGKOT3TO4OO3I (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factOKM42Z4ZAFMH : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factY2NHRWVP36J4 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factWJ2AKEGKL6B3 : ¬(TopologicalSpace.MetrizableSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOKM42Z4ZAFMH («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5WGBF64CEGBR : ¬(TopologicalSpace.SeparableSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDUF7CBHZXH56 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factEKNEEE4EWEPE : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
private theorem fact4KDRCWBWN26L : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact6FDHE66YQMVZ : ∀ S : Set (Set (spILXNEG2UHVXY)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4KDRCWBWN26L Shared00.factER6KDFUKZQIX («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factKJS3HMBGV42D : ¬(FirstCountableTopology (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factY2NHRWVP36J4 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2PAPJIJ5XSSL : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_tightness))
private theorem factZC7ODI7IEZ6M : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2PAPJIJ5XSSL (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact5TVYT6BTRTP7 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factZC7ODI7IEZ6M (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factRAHUQF6YFYLY : ¬(FrechetUrysohnSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5TVYT6BTRTP7 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factI7XGON34XEBG : ¬(SequentialSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZC7ODI7IEZ6M («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factC5RU47ODJLKY : ¬(TopologyByExample.CountablyTightSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2PAPJIJ5XSSL («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact3ZDTAQPN7RKZ : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
private theorem fact5X6XWKA2Q54V : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factQJQTSBY46DQW : ¬(TopologyByExample.RadialSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5X6XWKA2Q54V («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factXBZPXOXY5VBP : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factV4ZT25TNCAZG : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicAMRZNMI74BUA _ _ _ fact3ZDTAQPN7RKZ factXBZPXOXY5VBP (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factD2SGYGFA3ODX : ¬(SeqCompactSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factV4ZT25TNCAZG («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factSGLOI7U4JJWB : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicG7OYEYN7MLVW _ _ _ factEKNEEE4EWEPE factEYIDQFEX4HSV (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem factNYQLIJ333DAI : TopologyByExample.HasNontrivialConvergentSequence (spILXNEG2UHVXY) :=
  propLogicVQRFM6QVM4GF _ _ _ factSGLOI7U4JJWB («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factPAMLZYRUJHQ2 : TopologyByExample.ContainsBetaNat (spILXNEG2UHVXY) :=
  propLogicVQRFM6QVM4GF _ _ _ fact3ZDTAQPN7RKZ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factILACWWG2SPAU : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic27A7SAUGIGCQ _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factS4YV24X5KP5V : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factILACWWG2SPAU (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factPN5U2UGFXYGK : ¬(PerfectlyNormalSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factS4YV24X5KP5V («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factMOJHTABUNOMJ : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factYXUDCS4QGRQM : ¬(TopologyByExample.HereditarilyParacompactSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMOJHTABUNOMJ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6GS7MJXIKAJ3 : ¬(CompletelyNormalSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factILACWWG2SPAU («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factSPK6Q2JUXZ5J : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factDUF7CBHZXH56 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factWZPC7UQNW4LG : ¬(TopologyByExample.HereditarilySeparableSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSPK6Q2JUXZ5J («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factILOEXDHTQ7A2 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factQ6GPFBWHQBOF : ¬(TopologyByExample.ScatteredSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factILOEXDHTQ7A2 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factPCW3TVCJ7NKV : ¬(ZeroDimensionalSpace (spILXNEG2UHVXY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIHLEG57BBU3F («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factN76YTXBIFVDZ : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicMWKKQGY7A2YT _ _ factSGLOI7U4JJWB (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact2GH6AWTLR3W4 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factXBZPXOXY5VBP factN76YTXBIFVDZ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factINRSF73KX6IK : ¬(ExtremallyDisconnected (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2GH6AWTLR3W4 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6T573DSU623A : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
private theorem fact2KLBDNKPRDSA : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact6T573DSU623A (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factD36JBQRZMS3O : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ fact2KLBDNKPRDSA factXBZPXOXY5VBP factSGLOI7U4JJWB (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factYN6PYQRACPWL : ¬(TopologyByExample.FSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factD36JBQRZMS3O («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact74RRFT5PSA3N : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSWIFK54FSQUZ : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := by
  have h159 : (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h158 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) factILACWWG2SPAU h159
  exact h158
private theorem factLLMBJHET2N4L : ¬(∃ o : LinearOrder (spILXNEG2UHVXY), @OrderTopology (spILXNEG2UHVXY) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ fact74RRFT5PSA3N Shared00.fact3IBJFTWI3RUR factSWIFK54FSQUZ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factWT5DB7QO425O : ¬(TopologyByExample.DyadicSpace (spILXNEG2UHVXY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGFBWPIXXCZBY («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factYV4V4GBDRSVU : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ fact4KDRCWBWN26L factOKM42Z4ZAFMH (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem factOTES2KHINJTM : ¬(TopologyByExample.EberleinCompactSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYV4V4GBDRSVU («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factYFTJMXNZ33BU : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact5TVYT6BTRTP7 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factOEEXFLEGOZCP : ¬(TopologyByExample.CorsonCompactSpace (spILXNEG2UHVXY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYFTJMXNZ33BU («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRVJRPSX6ZI6J : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h172 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h172
private theorem fact4R2MQ44HZAL7 : ¬(PreconnectedSpace (spILXNEG2UHVXY)) :=
  have _h173 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  have _h174 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factEQ4T5HFQ6GRP : CompactSpace (spILXNEG2UHVXY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact74RRFT5PSA3N Shared00.fact3IBJFTWI3RUR («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact3JFP47HOGM3Q : T2Space (spILXNEG2UHVXY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXBZPXOXY5VBP Shared00.factCD4GP2WXJEGX («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factX57J4KNKATZC : ¬(Finite (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEYIDQFEX4HSV («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factPO5SY5G2AZK6 : ¬(Countable (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQ6QNGEN4PEKG («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factW5OURG4WHQRF : ¬(Cardinal.mk (spWIGOQVUVL67D) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ factS55KMJLQMUOP («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact4H3XXMH5JFMW : ¬(TopologyByExample.WeightAtMostContinuum (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSFDE7JX2OU7U («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact7UPWS6JEGFAZ : ¬(TopologicalSpace.MetrizableSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOKM42Z4ZAFMH («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factPWRKB7AKCWFW : ¬(TopologicalSpace.SeparableSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDUF7CBHZXH56 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factWPWRUFGKXYGU : ∀ S : Set (Set (spWIGOQVUVL67D)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4KDRCWBWN26L Shared00.factV5VTJHSSN3P3 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factFSMSX53KZXLF : ¬(FirstCountableTopology (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factY2NHRWVP36J4 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact6EGQA65WMF5G : ¬(FrechetUrysohnSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5TVYT6BTRTP7 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factAQFQ5XGQKOMN : ¬(SequentialSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZC7ODI7IEZ6M («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factAOKCQR55GHYW : ¬(TopologyByExample.CountablyTightSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2PAPJIJ5XSSL («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factKGBYUEATG4C5 : ¬(TopologyByExample.RadialSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5X6XWKA2Q54V («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factY56BI66J4ZBK : ¬(SeqCompactSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factV4ZT25TNCAZG («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factKCSSG7JEJTVK : TopologyByExample.HasNontrivialConvergentSequence (spWIGOQVUVL67D) :=
  propLogicVQRFM6QVM4GF _ _ _ factSGLOI7U4JJWB («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact56ZPXPBDN4GW : TopologyByExample.ContainsBetaNat (spWIGOQVUVL67D) :=
  propLogicVQRFM6QVM4GF _ _ _ fact3ZDTAQPN7RKZ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factUSQD7K5W5SB6 : ¬(PerfectlyNormalSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factS4YV24X5KP5V («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factAMI5BNH57DYQ : ¬(TopologyByExample.HereditarilyParacompactSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMOJHTABUNOMJ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factX7LFMOLYMZ4F : ¬(CompletelyNormalSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factILACWWG2SPAU («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factPLJ3M2G2YFNJ : ¬(TopologyByExample.HereditarilySeparableSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSPK6Q2JUXZ5J («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factPX6S45GFJ6B2 : ¬(TopologyByExample.ScatteredSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factILOEXDHTQ7A2 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factACNQAGIAZU7O : ZeroDimensionalSpace (spWIGOQVUVL67D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact6T573DSU623A Shared00.fact7VR2GSCPEPBW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factGKH3RSLHBV5L : ¬(ExtremallyDisconnected (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2GH6AWTLR3W4 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factY3O37A5HGYHG : ¬(TopologyByExample.FSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factD36JBQRZMS3O («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact7UVPMOHJQZ2Y : ¬(∃ o : LinearOrder (spWIGOQVUVL67D), @OrderTopology (spWIGOQVUVL67D) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ fact74RRFT5PSA3N Shared00.factWYYTXTCRNNG4 factSWIFK54FSQUZ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factX4KCRGOCWSWG : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factHEXU44SQF4N3 Shared00.factCNZIATXH7RDD (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem factLVL4OVQOVGFI : ¬(TopologyByExample.DyadicSpace (spWIGOQVUVL67D)) :=
  propLogicFV2LFWBCLOWO _ _ _ factX4KCRGOCWSWG («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factPBOJG2MZ7TOG : ¬(TopologyByExample.EberleinCompactSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYV4V4GBDRSVU («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factTMWRVX5U5TMC : ¬(TopologyByExample.CorsonCompactSpace (spWIGOQVUVL67D)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYFTJMXNZ33BU («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK2KBTH54XMGL : Nonempty TopologyByExample.DoubleArrow := by
  have h238 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h238
private theorem factOJIOPDKPOC2X : ¬(PreconnectedSpace (spWIGOQVUVL67D)) :=
  have _h237 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  have _h239 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factX74CDWGZ7MMJ : CompactSpace (spWIGOQVUVL67D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact74RRFT5PSA3N Shared00.factWYYTXTCRNNG4 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factDUS5B2RK53YZ : T2Space (spWIGOQVUVL67D) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXBZPXOXY5VBP Shared00.fact6RFMG6WABC4G («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factBJSHRXVHTKMW : T1Space TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact6RFMG6WABC4G (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem factRSWT63ZE73VV : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem factBDIO5CAMVCXU : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
private theorem factJQXWITHINZAS : TopologyByExample.VanDouwenDSpace (ℕ) :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-van-douwen-d-space» (X := (ℕ)))
private theorem factJLP57V5TYRIU : T1Space ℕ :=
  propLogicB6XQEAJICZUX _ _ _ factBDIO5CAMVCXU factJQXWITHINZAS (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X := (ℕ)) (h2 := h2))
private theorem factP72PPWU4RBKB : T1Space (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factJLP57V5TYRIU («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem factTRYOFBOVU6T7 : T1Space (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ factBJSHRXVHTKMW factP72PPWU4RBKB (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factTLLITFECCQSB : CompactSpace (OnePoint (ℕ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact3PQJRGBLGRZY : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
private theorem factSKNEE3JBF5W7 : T2Space ℕ :=
  propLogic2ONNXVYZFURY _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
private theorem factCB4WWIUZAGXW : WeaklyLocallyCompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem factGFJEFCLCHGM3 : T2Space (OnePoint (ℕ)) :=
  propLogicEKXBWKHCEO2D _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem factHOXYCXMPGV2K : Countable ℕ :=
  have h272 : Countable ℕ := inferInstance
  let : Countable ℕ := h272
  (by
    let X := ℕ
    let h_countable := h272
    exact (inferInstance))
private theorem factNVYIPQICL32K : Countable (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factHOXYCXMPGV2K («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact4Z7JRZS7IMMT : ¬(Finite ℕ) :=
  have h276 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h276
  (by
    let X := ℕ
    let h_infinite := h276
    exact (Infinite.not_finite))
private theorem factCUHIS3YR6WHI : ¬(Finite (OnePoint (ℕ))) :=
  propLogic65OWCPMFE6TS _ _ fact4Z7JRZS7IMMT («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem factCMEBLU7KVZJM : ¬(∃ o : LinearOrder (spLZ3EXCPP3YSG), @OrderTopology (spLZ3EXCPP3YSG) _ o.toPreorder) :=
  propLogicFHUIM4ZNSVQK _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factWYYTXTCRNNG4 Shared00.fact6RFMG6WABC4G Shared00.factNGROP5SNKD6D Shared00.factCNZIATXH7RDD factTLLITFECCQSB factGFJEFCLCHGM3 factNVYIPQICL32K factCUHIS3YR6WHI («conditional_rule.product-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factXXGXCEFHVQOS : ¬(Finite (spLZ3EXCPP3YSG)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTRYOFBOVU6T7 factCMEBLU7KVZJM (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (spLZ3EXCPP3YSG)))
private theorem factAQ7VRR5H6UAQ : CompactSpace (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factWYYTXTCRNNG4 factTLLITFECCQSB (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factUSKYHPAAZ2YF : T2Space (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact6RFMG6WABC4G factGFJEFCLCHGM3 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact6Z7CNMJFPSU6 : ¬(Countable (spLZ3EXCPP3YSG)) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factAQ7VRR5H6UAQ factUSKYHPAAZ2YF factCMEBLU7KVZJM (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (spLZ3EXCPP3YSG)))
private theorem factZW5LIOBLCAT2 : Cardinal.mk ℕ < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ)))
private theorem fact6HJWR7EZULLP : Cardinal.mk ℕ ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factZW5LIOBLCAT2 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (ℕ)) (h1 := h1))
private theorem factVTVRHTZ7RBBF : Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum :=
  propLogicKYWSBY647C7G _ _ fact6HJWR7EZULLP («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (ℕ)))
private theorem factYV62TD2LWQHY : Cardinal.mk (spLZ3EXCPP3YSG) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factM3H5PIHFB7P2 factVTVRHTZ7RBBF (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))) (h1 := h1) (h2 := h2))
private theorem factWB6YMYIJNWHG : TopologyByExample.WeightAtMostContinuum ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (ℕ)))
private theorem factSVQSXCZXNCFL : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogicS44743EOISYS _ _ _ _ factCB4WWIUZAGXW factSKNEE3JBF5W7 factWB6YMYIJNWHG («conditional_rule.one-point-compactification-weight-at-most-c» (X := (ℕ)))
private theorem factDG6VNGK4S3VP : TopologyByExample.WeightAtMostContinuum (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact35X5PUNVS27S factSVQSXCZXNCFL (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factBDRKDOJASCVW : ZeroDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
private theorem factMKPW5XQMTYOX : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogicVSDGXN4GWEPC _ _ _ factBDRKDOJASCVW factCB4WWIUZAGXW («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem factUHHD64SALN2R : ZeroDimensionalSpace (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact7VR2GSCPEPBW factMKPW5XQMTYOX (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factDDOEUKBJ7RVR : ¬(TopologicalSpace.MetrizableSpace (spLZ3EXCPP3YSG)) :=
  propLogicY2QE5RUJSBAF _ _ _ _ _ factAQ7VRR5H6UAQ factUSKYHPAAZ2YF factUHHD64SALN2R factCMEBLU7KVZJM (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (spLZ3EXCPP3YSG)))
private theorem factDA5EWWZ2Q4L7 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
private theorem fact233J6M3KDARZ : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factDA5EWWZ2Q4L7 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem factUU4OELDAEAOJ : TopologicalSpace.SeparableSpace (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factNGROP5SNKD6D fact233J6M3KDARZ (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factHG6OM35RZD73 : ∀ S : Set (Set (spLZ3EXCPP3YSG)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factUU4OELDAEAOJ (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spLZ3EXCPP3YSG)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLOMBIWWD4ENB : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h319 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h318 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic6UEUJWFMZNZJ (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) factHOXYCXMPGV2K factRSWT63ZE73VV h319
    exact h318
private theorem fact2S5UE5HDXDSS : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factDA5EWWZ2Q4L7 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem factE6GDLKGBURAA : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicKYWSBY647C7G _ _ fact2S5UE5HDXDSS («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSGUNF4LM6LTD : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h324 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h317 : FirstCountableTopology (OnePoint (ℕ)) := propLogicILAKSUV5ZV37 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) factLOMBIWWD4ENB factE6GDLKGBURAA h324
    exact h317
private theorem factOMBEWA2S6VCN : FirstCountableTopology (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factHEXU44SQF4N3 factSGUNF4LM6LTD (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factSOMHG7Z7YHCY : FrechetUrysohnSpace (spLZ3EXCPP3YSG) :=
  propLogic2ONNXVYZFURY _ _ factOMBEWA2S6VCN (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spLZ3EXCPP3YSG)))
private theorem factQCVMVQCGXYVL : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
private theorem factAAAXFOPGVBET : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogicNWOGHX4ZCO42 _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW factQCVMVQCGXYVL («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact63JQFD4OY5FH : FrechetUrysohnSpace (OnePoint (ℕ)) :=
  propLogicDNML6GFQF5Z4 _ _ _ _ factTLLITFECCQSB factGFJEFCLCHGM3 factAAAXFOPGVBET (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (ℕ))))
private theorem factBCSZ3SXOPXAD : SequentialSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ fact63JQFD4OY5FH (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (ℕ))))
private theorem factKA4ZMWVNLRF5 : SequentialSpace (spLZ3EXCPP3YSG) :=
  propLogic4QIHXSWCWTCT _ _ _ _ _ _ _ _ _ Shared00.factWYYTXTCRNNG4 Shared00.fact6RFMG6WABC4G Shared00.factHEXU44SQF4N3 factBCSZ3SXOPXAD («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factTGUHMB66GKOK : TopologyByExample.HereditarilySeparableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ)))
private theorem factSG7YXMBUWQW6 : TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factTGUHMB66GKOK («conditional_rule.one-point-compactification-hereditarily-separable» (X := (ℕ)))
private theorem factBHLULI5ILIDN : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factSG7YXMBUWQW6 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint (ℕ))))
private theorem fact352HJC6KWBZJ : TopologyByExample.CountablyTightSpace (spLZ3EXCPP3YSG) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ Shared00.factWYYTXTCRNNG4 Shared00.fact6RFMG6WABC4G Shared00.factE6XCIZ3EPA4N factBHLULI5ILIDN («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factVTMZPVWOP2L4 : TopologyByExample.RadialSpace (spLZ3EXCPP3YSG) :=
  propLogic2ONNXVYZFURY _ _ factSOMHG7Z7YHCY (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spLZ3EXCPP3YSG)))
private theorem factBT6N3LDMDCVD : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem factQKYQHGSQS6WJ : SecondCountableTopology ℕ :=
  propLogic2ONNXVYZFURY _ _ factBT6N3LDMDCVD (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem factFIEZQVDKPCEK : FirstCountableTopology ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factQKYQHGSQS6WJ (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
private theorem factCVXG5JL3E2IM : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogicDA662PRTXB2T _ _ factFIEZQVDKPCEK («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)))
private theorem factE6C7CJ2CROIJ : SeqCompactSpace (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factLC3GA4QODHDO factCVXG5JL3E2IM (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factVFGF4EY7LHEF : ¬(CompactSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
private theorem factPN2FTHQXD7NN : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogicAHLBXSEGHYIE _ _ factVFGF4EY7LHEF («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem factEZ4B6XFIYYV7 : ¬(DiscreteTopology (spLZ3EXCPP3YSG)) :=
  have _h363 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicFMFBO3QBI4TO _ _ factPN2FTHQXD7NN («conditional_rule.product-discrete-second-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factRTOB76PVKVKC : ¬(TopologyByExample.SequentiallyDiscreteSpace (spLZ3EXCPP3YSG)) :=
  propLogicHXGCY2TARWSJ _ _ _ factKA4ZMWVNLRF5 factEZ4B6XFIYYV7 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (spLZ3EXCPP3YSG)))
private theorem factERP5GXJ2VZ6S : TopologyByExample.HasNontrivialConvergentSequence (spLZ3EXCPP3YSG) :=
  propLogic64LFZQ3K5FAQ _ _ _ factTRYOFBOVU6T7 factRTOB76PVKVKC (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (spLZ3EXCPP3YSG)) (h2 := h2))
private theorem factM26RZIZ7RDIF : ¬(TopologyByExample.ContainsBetaNat (spLZ3EXCPP3YSG)) :=
  propLogic2LID34P6SCUI _ _ fact352HJC6KWBZJ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spLZ3EXCPP3YSG)))
private theorem fact3EIDJNJ3IJOV : NormalSpace TopologyByExample.DoubleArrow :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factWYYTXTCRNNG4 Shared00.fact6RFMG6WABC4G (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem fact45O62BFZJKVS : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogicJTYMEBWDRCVK _ _ _ _ _ Shared00.fact3PCUU5SJFOXK Shared00.factV5VTJHSSN3P3 fact3EIDJNJ3IJOV factBJSHRXVHTKMW (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
private theorem factGXUHF4DRHWDN : NormalSpace (OnePoint (ℕ)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem factDVMJHMEWSELT : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogicXGS5HABBK3YX _ _ _ _ factNVYIPQICL32K factP72PPWU4RBKB factGXUHF4DRHWDN (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))))
private theorem factIGRGQUIEWV2Y : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic5NROYUJ75XQI _ _ _ _ _ _ _ _ factRSWT63ZE73VV factHOXYCXMPGV2K («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem factYVTRC3FWFYOI : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factIGRGQUIEWV2Y (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem factKYOJ72I2YZH4 : PerfectlyNormalSpace (spLZ3EXCPP3YSG) :=
  propLogicGG47UDI7TZGC _ _ _ _ _ _ _ _ Shared00.factWYYTXTCRNNG4 Shared00.fact6RFMG6WABC4G fact45O62BFZJKVS factTLLITFECCQSB factGFJEFCLCHGM3 factDVMJHMEWSELT factYVTRC3FWFYOI («conditional_rule.product-compact-perfectly-normal-second-countable-second» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factDO6HJWHH2TP7 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factTLLITFECCQSB (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact7UPXDE6ZUES5 : ParacompactSpace (spLZ3EXCPP3YSG) :=
  propLogic6ZNVR5L35SKU _ _ _ Shared00.factWYYTXTCRNNG4 factDO6HJWHH2TP7 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factDH5U7UC35ONK : TopologyByExample.HereditarilyParacompactSpace (spLZ3EXCPP3YSG) :=
  propLogicNA4FZDH3CX7X _ _ _ fact7UPXDE6ZUES5 factKYOJ72I2YZH4 (fun _ _ ↦ «conditional_rule.paracompact-perfectly-normal-implies-hereditarily-paracompact» (X := (spLZ3EXCPP3YSG)))
private theorem fact7OTECBHGTRNC : CompletelyNormalSpace (spLZ3EXCPP3YSG) :=
  propLogicOVQ5B3QYRHE2 _ _ factKYOJ72I2YZH4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (spLZ3EXCPP3YSG)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVT6NVYSTNPYD : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h393 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h392 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogicNA4FZDH3CX7X (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) Shared00.factU3PRJYDN7N5L Shared00.factNGROP5SNKD6D h393
    exact h392
private theorem factIWC52QHRSVJT : TopologyByExample.HereditarilySeparableSpace (spLZ3EXCPP3YSG) :=
  propLogicKMXKTTGR5OUT _ _ _ _ _ factVT6NVYSTNPYD factYVTRC3FWFYOI («conditional_rule.product-hereditarily-separable-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factDDOI5OVHPCDN : TopologyByExample.HomogeneousSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.homogeneous
private theorem factHS75N6IJVJVX : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogicHSOW4744KAQM _ _ Shared00.factCNZIATXH7RDD (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem factKHEALUDO3QN4 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DoubleArrow) :=
  propLogic7P4VMALEVM6E _ _ _ factDDOI5OVHPCDN factHS75N6IJVJVX (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem factJOHOTC7UKL2H : ¬(TopologyByExample.HasIsolatedPoint (spLZ3EXCPP3YSG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKHEALUDO3QN4 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factFRBZALNUIN4W : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DoubleArrow) :=
  have _h404 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogic27A7SAUGIGCQ _ _ Shared00.factDGU55P33JTTY (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factJH233TVO7HYH : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogicHQO2MM37OGWX _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem factKROAQMEKLB36 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spLZ3EXCPP3YSG)) :=
  propLogicSDYYPOFVIXUN _ _ _ factFRBZALNUIN4W factJH233TVO7HYH («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factQ4KSV6NXA6ZN : ¬(TopologyByExample.ScatteredSpace (spLZ3EXCPP3YSG)) :=
  propLogicLWJE4IVQAAPA _ _ _ factJOHOTC7UKL2H factKROAQMEKLB36 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (spLZ3EXCPP3YSG)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJBRJOYQXFJLW : ¬(ExtremallyDisconnected (OnePoint (ℕ))) := by
  have h412 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (ExtremallyDisconnected (OnePoint (ℕ))) → (DiscreteTopology (OnePoint (ℕ))) := by
    clear * -
    let X : Type _ := OnePoint (ℕ)
    intro h1 h2
    let : ExtremallyDisconnected (OnePoint (ℕ)) := h2
    first
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := h1) : DiscreteTopology (OnePoint (ℕ)))
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : DiscreteTopology (OnePoint (ℕ)))
  have h411 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) := propLogic7P4VMALEVM6E (DiscreteTopology (OnePoint (ℕ))) (ExtremallyDisconnected (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) factLOMBIWWD4ENB factPN2FTHQXD7NN h412
  exact h411
private theorem factWYFDL37BGOM7 : ¬(ExtremallyDisconnected (spLZ3EXCPP3YSG)) :=
  have _h413 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicFMFBO3QBI4TO _ _ factJBRJOYQXFJLW («conditional_rule.product-extremally-disconnected-second-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factPEUVVML2QTN4 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factLLKCDQ2JHLPR (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.DoubleArrow)))
private theorem factUHG4XKVDHSKG : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem factJY2G4VY62ZXB : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
private theorem fact653MRF5ZY6ZJ : T0Space ℕ :=
  propLogic2ONNXVYZFURY _ _ factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
private theorem factKRYLONAQNAJ5 : T0Space (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ fact653MRF5ZY6ZJ («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact7QJLKADYNAKZ : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (ℕ)) :=
  propLogicB6XQEAJICZUX _ _ _ factUHG4XKVDHSKG factKRYLONAQNAJ5 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (ℕ))))
private theorem fact3KKQ2AAZS3HF : TopologyByExample.FunctionallyHausdorffSpace (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ factPEUVVML2QTN4 fact7QJLKADYNAKZ (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factZL4R7JCSYWQV : ¬(TopologyByExample.FSpace (spLZ3EXCPP3YSG)) :=
  propLogicNXLAYIACK4BU _ _ _ fact3KKQ2AAZS3HF factRTOB76PVKVKC (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (spLZ3EXCPP3YSG)))
private theorem fact4YAZ54QOC6NL : ¬(TopologyByExample.DyadicSpace (spLZ3EXCPP3YSG)) :=
  propLogicYBXLQPAK6EFF _ _ _ fact7OTECBHGTRNC factDDOEUKBJ7RVR (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (spLZ3EXCPP3YSG)))
private theorem factLISUBABSIBCR : ¬(TopologyByExample.EberleinCompactSpace (spLZ3EXCPP3YSG)) :=
  propLogicYBXLQPAK6EFF _ _ _ factHG6OM35RZD73 factDDOEUKBJ7RVR (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (spLZ3EXCPP3YSG)) (h2 := h2))
private theorem factLASASK4WO7PZ : ¬(TopologyByExample.CorsonCompactSpace (spLZ3EXCPP3YSG)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factUU4OELDAEAOJ factDDOEUKBJ7RVR (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (spLZ3EXCPP3YSG)))
private theorem factMFLQE2HNUPBX : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factJY2G4VY62ZXB («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem factARFJEBTB6GZC : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogicVXPYTCAQVOBL _ _ _ factMFLQE2HNUPBX factP72PPWU4RBKB (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact6Y5X6L5536BK : TotallyDisconnectedSpace (spLZ3EXCPP3YSG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factPI6UDWACMIBI factARFJEBTB6GZC (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem factG6DISXJ3OPIJ : ¬(PreconnectedSpace (spLZ3EXCPP3YSG)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact6Y5X6L5536BK factEZ4B6XFIYYV7 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (spLZ3EXCPP3YSG)))
private theorem fact4XG3IXVE3ISK : ¬(Finite (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPO3CHGZ4KQ2Y («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factB7ZULQWXZDJA : ¬(Countable (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact24UXJHF6T2GU («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factPSNOGSTUE4PY : ¬(Cardinal.mk (spFSTGQOUUYLDQ) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factWC3BLUILH223 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factETCNYIWHCFIC : ¬(TopologyByExample.WeightAtMostContinuum (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUCP4KUT76PMN («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact2NEOI2RD2R7P : ¬(TopologicalSpace.MetrizableSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGW3PWAKDWMXW («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factCAXX6WZGDYQM : ¬(TopologicalSpace.SeparableSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQCXVDIWNNY3G («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factGXWLVZ25QCPI : ¬(∀ S : Set (Set (spFSTGQOUUYLDQ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5CRK32YYBDWA («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact2PBHWTPD6NCJ : ¬(FirstCountableTopology (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7DDDC6CMZVUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factOXTVRLTWIS3G : ¬(FrechetUrysohnSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZ4U6367FUL5I («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factQZNUAFGKTQZ2 : ¬(SequentialSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factRFCCHNRIFVT5 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact3G6NZXM7C6IU : ¬(TopologyByExample.CountablyTightSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPEEJ4AJ35MHI («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact3J46DJHMDNEY : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKVSCJRHEWDIZ : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h469 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h468 : TopologyByExample.RadialSpace unitInterval := propLogic2ONNXVYZFURY (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) fact3J46DJHMDNEY h469
    exact h468
private theorem factSN2LF2VQJHSX : TopologyByExample.RadialSpace (spFSTGQOUUYLDQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUV3DJFL5DEQC factKVSCJRHEWDIZ («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact6JIIX4VPO64F : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem factS6JSQRD6IDGJ : SequentialSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact6JIIX4VPO64F (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (unitInterval)))
private theorem fact4WUNBJAIIFDP : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
private theorem factQYODYAPMIBSS : CountablyCompactSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact4WUNBJAIIFDP (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
private theorem fact4VECWXOSS2MP : SeqCompactSpace unitInterval :=
  propLogicIRMZMUXRMMDI _ _ _ factS6JSQRD6IDGJ factQYODYAPMIBSS (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (unitInterval)))
private theorem factKOINFMZ7BHIB : SeqCompactSpace (spFSTGQOUUYLDQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2PASNVZOFM5D fact4VECWXOSS2MP («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factYJO7OWFVUAKP : TopologyByExample.HasNontrivialConvergentSequence (spFSTGQOUUYLDQ) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact2F3ZPCOCDNUF («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEIH4TVAHEGEJ : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h484 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h483 : CompletelyNormalSpace unitInterval := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY h484
    exact h483
private theorem factG2O2FSNCXHUS : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogicMWKKQGY7A2YT _ _ factEIH4TVAHEGEJ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)))
private theorem factG4VGZI7KBGLH : ¬(TopologyByExample.ContainsBetaNat (spFSTGQOUUYLDQ)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factMGROI6TS6VYG factG2O2FSNCXHUS («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factBPJTFIZMW77U : ¬(PerfectlyNormalSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGGAFOKVAVQ36 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact6UUFIKB2JBQZ : ¬(TopologyByExample.HereditarilyParacompactSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factT4RNSPEEPU7F («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factYTKPTF5BUDFB : CompletelyNormalSpace (spFSTGQOUUYLDQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3R37JMNHRGKU factEIH4TVAHEGEJ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factRCS6YL2IDWCW : ¬(TopologyByExample.HereditarilySeparableSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJU4JHWOSARPQ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factDNN4XBDOGLKJ : TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval := TopologyByExample.locallyInjectivelyPathConnectedSpace_unitInterval
private theorem factUN2MJVDYFL6M : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
private theorem fact2ITWKRYHGREN : ¬(DiscreteTopology unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factUN2MJVDYFL6M (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
private theorem factLZJEORGIEESC : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factDNN4XBDOGLKJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
private theorem factGOVEIZ6MRDFS : ¬(TopologyByExample.ScatteredSpace (spFSTGQOUUYLDQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factLZJEORGIEESC («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factKUOPZWI4E7GA : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
private theorem factKQXR42J3PX3L : TopologyByExample.LocalHomotopy.WeakContractible (unitInterval) :=
  propLogic2ONNXVYZFURY _ _ factKUOPZWI4E7GA (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (unitInterval)))
private theorem factEMRU5SGVZJPA : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact62JPNCBVRHQM : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factKQXR42J3PX3L factEMRU5SGVZJPA (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X := (unitInterval)) (h1 := h1))
private theorem factJOIYMNY73UPL : ¬(ZeroDimensionalSpace (spFSTGQOUUYLDQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact62JPNCBVRHQM («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact5OO2T3RR6W56 : ¬(ExtremallyDisconnected (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3QPC7TSPPBCH («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factD4GX2YAYOWC5 : ¬(TopologyByExample.FSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXQ2PFDZYLPOO («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEB26XYFFXGAB : ∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h512 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h511 : ∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder := propLogicO7CHVQ2DCDCU (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (spFSTGQOUUYLDQ), @OrderTopology (spFSTGQOUUYLDQ) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared00.factNDQ53TSBUXHU fact4WUNBJAIIFDP Shared00.fact6HUXWP45RCCZ fact3J46DJHMDNEY h512
    exact h511
private theorem factXIRMHMZWUMCI : ¬(TopologyByExample.DyadicSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factB5E6FHQN75WR («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factMATHKYCN6YFO : ¬(TopologyByExample.EberleinCompactSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4O4WRQWK5ECZ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factTH5CR63TUE3P : ¬(TopologyByExample.CorsonCompactSpace (spFSTGQOUUYLDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factF7FJU3ZAUPIR («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h521 : Nonempty unitInterval := inferInstance
  exact h521
private theorem factREE6HNEQGOOU : ¬(PreconnectedSpace (spFSTGQOUUYLDQ)) :=
  have _h520 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h522 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factET4IJOYNWMJ7 : CompactSpace (spFSTGQOUUYLDQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNDQ53TSBUXHU fact4WUNBJAIIFDP («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factPWAVRZOKONXE : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
private theorem factSS6P6ERTSIAR : T2Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
private theorem factYQOHOY2P5LP7 : T2Space (spFSTGQOUUYLDQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCFKXWTVWWK5X factSS6P6ERTSIAR («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem factGKZQF3ARLCCH : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogicHSOW4744KAQM _ _ Shared00.factPRFJLNI6W5SF (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem factP7SQBRDUMJBG : ¬(Finite (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGKZQF3ARLCCH («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factGXKMS3MVKV7M : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem factWZOFG5OB7LVV : ¬(Countable (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGXKMS3MVKV7M («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factCXLT2KSOIZ5H : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem factMKMWRJW6O4OG : SecondCountableTopology unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem factIVXFGWZB3ELY : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
private theorem factRUTNTL5GGJM3 : T0Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (unitInterval)))
private theorem factHDKFGW7FKPZK : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ factMKMWRJW6O4OG factRUTNTL5GGJM3 (fun _ _ ↦ «conditional_rule.second-countable-t0-implies-cardinality-at-most-c» (X := (unitInterval)))
private theorem factXWYPZJCCA35U : Cardinal.mk (sp5MVBZC4RQOTZ) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factM3H5PIHFB7P2 factHDKFGW7FKPZK («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factIMD3C6CQSA7J : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic2ONNXVYZFURY _ _ factMKMWRJW6O4OG (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)))
private theorem factVARCFVLZIIE4 : TopologyByExample.WeightAtMostContinuum (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact35X5PUNVS27S factIMD3C6CQSA7J («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factD5O45N7ISCHI : ¬(TopologicalSpace.MetrizableSpace (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factCNZIATXH7RDD («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factT7JRU7IEPCOS : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4SX2UIMPHRR6 _ _ factUN2MJVDYFL6M (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
private theorem factXHQ7C62X6PJY : TopologicalSpace.SeparableSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNGROP5SNKD6D factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factSPL5QBGFTYGE : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factT7JRU7IEPCOS (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (unitInterval)))
private theorem factKAUF67WPI62N : ∀ S : Set (Set (sp5MVBZC4RQOTZ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factV5VTJHSSN3P3 factSPL5QBGFTYGE («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factDHOOFM3Q66K7 : FirstCountableTopology unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
private theorem fact3V4WVPGCWOTQ : FirstCountableTopology (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHEXU44SQF4N3 factDHOOFM3Q66K7 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factGGINIUSKKZXW : FrechetUrysohnSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factDHOOFM3Q66K7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)))
private theorem factGW4WLXYQ67XQ : FrechetUrysohnSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factEQVGDS6AE6EQ factGGINIUSKKZXW («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact5ZRTU7Q3WIIU : SequentialSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factJX3FBDEXTSWK factS6JSQRD6IDGJ («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact43MW2YSIKKT2 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factS6JSQRD6IDGJ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (unitInterval)))
private theorem fact7EAAD52KE4GN : TopologyByExample.CountablyTightSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factE6XCIZ3EPA4N fact43MW2YSIKKT2 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factSO6DL3OJEMIF : TopologyByExample.RadialSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVHFYORSRS3CG factKVSCJRHEWDIZ («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factZPWEE3NCYMQP : SeqCompactSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLC3GA4QODHDO fact4VECWXOSS2MP («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factIM45NXMC536B : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleArrow) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factWYYTXTCRNNG4 factGKZQF3ARLCCH (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.DoubleArrow)))
private theorem factOWUOFVWWDV4C : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogicOW3YLCBCYJKC _ _ _ Shared00.factHEXU44SQF4N3 factIM45NXMC536B (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
private theorem factHL5SANMGGIFU : TopologyByExample.HasNontrivialConvergentSequence (sp5MVBZC4RQOTZ) :=
  propLogicVQRFM6QVM4GF _ _ _ factOWUOFVWWDV4C («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factSSMSCYEUZDC4 : ¬(TopologyByExample.ContainsBetaNat (sp5MVBZC4RQOTZ)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factVF3U2OJLET55 factG2O2FSNCXHUS («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factLTUBBMGVPAQP : PerfectlyNormalSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem factLORDFP3CE23G : PerfectlyNormalSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact45O62BFZJKVS factLTUBBMGVPAQP («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factT4QESFQVSIEQ : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)))
private theorem factUOCZT7PG5AX5 : TopologyByExample.HereditarilyParacompactSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3PCUU5SJFOXK factT4QESFQVSIEQ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact3YYMLPV7CZY3 : CompletelyNormalSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6HYWVTPH4SIL factEIH4TVAHEGEJ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factNSLQLGZK7ROO : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factMKMWRJW6O4OG (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)))
private theorem factCQZR6ISOO5CI : TopologyByExample.HereditarilySeparableSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVT6NVYSTNPYD factNSLQLGZK7ROO («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factUC2XKORNQRYO : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogicHXGCY2TARWSJ _ _ _ Shared00.factF4U4SHSJAJP7 factGXKMS3MVKV7M (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem factTSMYWMIVBIS3 : ¬(TopologyByExample.ScatteredSpace (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUC2XKORNQRYO («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factECVD3O2ULQEC : ¬(ZeroDimensionalSpace (sp5MVBZC4RQOTZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact62JPNCBVRHQM («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factDLJ232FECOVJ : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ Shared00.factWYYTXTCRNNG4 Shared00.fact6RFMG6WABC4G factGKZQF3ARLCCH Shared00.factVF3U2OJLET55 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4))
private theorem factDOX6E3BB5WFO : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogicHSOW4744KAQM _ _ factDLJ232FECOVJ (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)))
private theorem factKPBCJYIA7JQK : ¬(ExtremallyDisconnected (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDOX6E3BB5WFO («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factDAVJHE5WHLDA : ¬(TopologyByExample.FSpace (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDLJ232FECOVJ («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFSIALBAUDAQ7 : ∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h613 : (((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h612 : ∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder := propLogicO7CHVQ2DCDCU (CompactSpace TopologyByExample.DoubleArrow) (CompactSpace unitInterval) (∃ o : LinearOrder (sp5MVBZC4RQOTZ), @OrderTopology (sp5MVBZC4RQOTZ) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared00.factWYYTXTCRNNG4 fact4WUNBJAIIFDP Shared00.factU3PRJYDN7N5L fact3J46DJHMDNEY h613
    exact h612
private theorem factUKXN64RI6HM7 : ¬(TopologyByExample.DyadicSpace (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factX4KCRGOCWSWG («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factSKBOBCKTYSFU : ¬(TopologyByExample.EberleinCompactSpace (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZHM3WHVCBBU4 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factT6GAB5KQ44CC : ¬(TopologyByExample.CorsonCompactSpace (sp5MVBZC4RQOTZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factJ6C33BNT56MB («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factI6QF2KJJOCLS : ¬(PreconnectedSpace (sp5MVBZC4RQOTZ)) :=
  have _h621 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  have _h622 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factQEKOITHMNKMQ : CompactSpace (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWYYTXTCRNNG4 fact4WUNBJAIIFDP («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem factO6BLWRQUKLPM : T2Space (sp5MVBZC4RQOTZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6RFMG6WABC4G factSS6P6ERTSIAR («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact4Y5L7CWU5NJF : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ Shared00.factS2AF2R5BT6WS (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact7MENM4UNML4U : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factX5YXNEM6WMTG fact4Y5L7CWU5NJF (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factPG3YYPGTPAKF : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact2TUTJM4HYS76 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factCMUIOSWEE3BE : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact6T573DSU623A factPG3YYPGTPAKF (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factRQ3K6JIYG5H3 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factIGRGQUIEWV2Y (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4NVSWH2EKXQU : TopologyByExample.RadialSpace (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h639 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
    have h638 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := propLogic2ONNXVYZFURY (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint (ℕ))) factLOMBIWWD4ENB h639
    exact h638
private theorem factN3OR6EDTEQA4 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogicFEAQZA76HAL6 _ _ _ factCVXG5JL3E2IM factCUHIS3YR6WHI (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact4OZEUY3PHVQU : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic2LID34P6SCUI _ _ factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (ℕ)))
private theorem factUCBUHSVE6LN4 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogicFMFBO3QBI4TO _ _ fact4OZEUY3PHVQU («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSP3NJSIZJDEP : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h649 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h648 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) factRSWT63ZE73VV h649
    exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIE2UXFCC4CJ2 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h650 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h647 : CompletelyNormalSpace ℕ := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) factSP3NJSIZJDEP h650
    exact h647
private theorem fact2V2JIREWTM3M : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factIE2UXFCC4CJ2 factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem factEPEZFXRCLJ75 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factTLLITFECCQSB factGFJEFCLCHGM3 factCUHIS3YR6WHI factUCBUHSVE6LN4 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem factFJRL4HSUMYLX : TopologyByExample.DyadicSpace (OnePoint (ℕ)) :=
  propLogicB6XQEAJICZUX _ _ _ factTLLITFECCQSB factRQ3K6JIYG5H3 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (OnePoint (ℕ))))
private theorem factI5YQ6XELMXKD : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogicSBGMVMDD4BV6 _ _ _ _ _ factTLLITFECCQSB factGFJEFCLCHGM3 factAAAXFOPGVBET factMFLQE2HNUPBX (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem factNCRVC6L6UQFU : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factI5YQ6XELMXKD (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (ℕ))))
private theorem fact5YUDBDNX7RN6 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factARFJEBTB6GZC factPN2FTHQXD7NN (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact55PIFMBGBVFT : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
private theorem factA2WU2J64DWF2 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact4Z6HLS5XEBDO : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factPRFJLNI6W5SF («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem factNVM67A2VEIPD : ¬(SecondCountableTopology (spLL5ORHPEWMOA)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact4Z6HLS5XEBDO («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factIRWWNIAUPYCA : ¬(Finite (spLL5ORHPEWMOA)) :=
  propLogicHSOW4744KAQM _ _ factNVM67A2VEIPD (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spLL5ORHPEWMOA)))
private theorem fact53ZXJ5O46ZQJ : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factWYYTXTCRNNG4 Shared00.fact6RFMG6WABC4G (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
private theorem factNBQX7EZZDTOF : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ fact53ZXJ5O46ZQJ (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem factJA6ZN7XXVE7F : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogicSJJIIGOIWS2F _ _ factNBQX7EZZDTOF («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem factXLPHAUQ7A3IM : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h681 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem factTTBQT4N3OCSJ : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogicYBXLQPAK6EFF _ _ _ factJA6ZN7XXVE7F factXLPHAUQ7A3IM (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem factBKWADJ3S3WJF : ¬(Countable (spLL5ORHPEWMOA)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factTTBQT4N3OCSJ («conditional_rule.wedge-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factB63FP62NODHX : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factJAUUCSAAW7HR («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factLFPCL5XYJ5LI : ¬(Cardinal.mk (spLL5ORHPEWMOA) ≤ Cardinal.continuum) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factB63FP62NODHX («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factRDABFXG5REI7 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factXWYCVWYRWMX5 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factO764JKV6TRYY : ¬(TopologyByExample.WeightAtMostContinuum (spLL5ORHPEWMOA)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factRDABFXG5REI7 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem fact6V5WCXEZ4HHO : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factCNZIATXH7RDD («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem factA7KVCUC5RBE7 : ¬(TopologicalSpace.MetrizableSpace (spLL5ORHPEWMOA)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact6V5WCXEZ4HHO («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factLBJMT6Z5QYHG : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factQG6BMXCF7JUF («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact3W5TQYBRTLXG : ¬(TopologicalSpace.SeparableSpace (spLL5ORHPEWMOA)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factLBJMT6Z5QYHG («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem fact3U2T7TCF7X4N : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factPTGROHKRHX5E («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factCAK7ZA7XFU2V : ¬(∀ S : Set (Set (spLL5ORHPEWMOA)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact3U2T7TCF7X4N («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factG7EQDN5KPYGL : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factOKC7UMYRLBZA («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact3J2DLQKZ2VJZ : ¬(FirstCountableTopology (spLL5ORHPEWMOA)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factG7EQDN5KPYGL («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem fact7A4BNGCI67B3 : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factPKUXGHPLNBNU («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factFM3RCWRT6WN4 : ¬(FrechetUrysohnSpace (spLL5ORHPEWMOA)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact7A4BNGCI67B3 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factR52OBYOHD5NU : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factE763N4FKNJ4K («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factN6W3SCYAR5WF : ¬(SequentialSpace (spLL5ORHPEWMOA)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factR52OBYOHD5NU («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factWCL43YRT7JTE : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factU3GB6ULNG6PR («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factEUTNUH7E77MQ : ¬(TopologyByExample.CountablyTightSpace (spLL5ORHPEWMOA)) :=
  propLogic6FZYLLB2UDBC _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factWCL43YRT7JTE («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem fact7KOORVB2AKQJ : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factHEXU44SQF4N3 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem factODFTC67TWR3E : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2ONNXVYZFURY _ _ fact7KOORVB2AKQJ (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem factMDTZRKHKA25F : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2ONNXVYZFURY _ _ factODFTC67TWR3E (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem factFJRIBBDY7WNI : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.fact3HX56MQAQOA2 Shared00.factXDSGXKHRDHY7 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factXZSWHPBRPHVH : TopologyByExample.RadialSpace (spLL5ORHPEWMOA) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factMDTZRKHKA25F factFJRIBBDY7WNI («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem fact4PXICHUQHZLS : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factLC3GA4QODHDO («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factJ6NT3XT6ZODE : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factNMGHZNL5JFJB Shared00.factO4I6DT6P2TF2 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact2KH7ODQ4UGC5 : SeqCompactSpace (spLL5ORHPEWMOA) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact4PXICHUQHZLS factJ6NT3XT6ZODE («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factVPVGCGO2PQXK : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  have _h739 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)))
private theorem factJZZ2E5RKLWC5 : TopologyByExample.HasNontrivialConvergentSequence (spLL5ORHPEWMOA) :=
  propLogicOTCWKXC46ZIQ _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factVPVGCGO2PQXK («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factSNK3ANCRPJYY : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factVF3U2OJLET55 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
private theorem factEGUMG63OASIO : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicD4BHRVL5I6VR _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factNIPWRXSF7Q33 Shared00.factTH4KO2XCZMLJ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factNINSINZNQGIG : ¬(TopologyByExample.ContainsBetaNat (spLL5ORHPEWMOA)) :=
  propLogicD4BHRVL5I6VR _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factSNK3ANCRPJYY factEGUMG63OASIO («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factRUSHKDETHCNP : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.fact2FEILW4WWLTP («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factTWN3H2IYCEHU : ¬(PerfectlyNormalSpace (spLL5ORHPEWMOA)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factRUSHKDETHCNP («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem fact5RXLLAOMHMMV : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.fact6ROQQOQTFA5G («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factXI7ZPYJLT5CK : ¬(TopologyByExample.HereditarilyParacompactSpace (spLL5ORHPEWMOA)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact5RXLLAOMHMMV («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factON226C5ZHBYF : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic4PMWLDHUWOJX _ _ fact45O62BFZJKVS («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem factF3CTDJHWT27Z : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogicOVQ5B3QYRHE2 _ _ factON226C5ZHBYF (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem factP6HBXNRYHZTS : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factXEGG5ADLQP7O Shared00.factO6TREBAM5TBR («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factWXIY7GVUVVXI : CompletelyNormalSpace (spLL5ORHPEWMOA) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factF3CTDJHWT27Z factP6HBXNRYHZTS («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factPS3FLDFN76P2 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factBKC3FESAINLV («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factCIQ72UNWQ3XS : ¬(TopologyByExample.HereditarilySeparableSpace (spLL5ORHPEWMOA)) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factPS3FLDFN76P2 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factVN7PJZ6QMR37 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h770 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.DoubleArrow)))
private theorem factJSIP5K5TELD7 : ¬(TopologyByExample.ScatteredSpace (spLL5ORHPEWMOA)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factVN7PJZ6QMR37 («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem fact4HXU23MQTZOM : ¬(ZeroDimensionalSpace (spLL5ORHPEWMOA)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factXLPHAUQ7A3IM («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factH7IDQMSR6K4P : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact6RFMG6WABC4G (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem factYA3VC2OR2EUM : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factG5LSWRJ6WG7V Shared00.factCPTUS6S7DHNH («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factD2WTIEMHI2XP : T2Space (spLL5ORHPEWMOA) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factH7IDQMSR6K4P factYA3VC2OR2EUM («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factGF6AEUNIZ3V7 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogicSJJIIGOIWS2F _ _ Shared00.factWYYTXTCRNNG4 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factUMJ4QAI3NBUV : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogicQ2XM2R4GORBT _ _ _ _ factH7IDQMSR6K4P factGF6AEUNIZ3V7 factXLPHAUQ7A3IM (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem factLPJBX5USTMNX : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogicBTI3WTX5LYSO _ _ factUMJ4QAI3NBUV (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem factT3UY43MJQOAF : ¬(TotallySeparatedSpace (spLL5ORHPEWMOA)) :=
  propLogicAWYAJSLNZPFD _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factLPJBX5USTMNX («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factZGMW22FWYKLY : ¬(ExtremallyDisconnected (spLL5ORHPEWMOA)) :=
  propLogicPO62FX7M2V75 _ _ _ factD2WTIEMHI2XP factT3UY43MJQOAF (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spLL5ORHPEWMOA)))
private theorem fact5ESAGR7VDUCM : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h793 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.DoubleArrow)))
private theorem factN3PMSDDN2QCY : ¬(TopologyByExample.FSpace (spLL5ORHPEWMOA)) :=
  propLogicHABJMQKQFIHE _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact5ESAGR7VDUCM («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factLTE72V6YD75M : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
private theorem factGI7CC2Z6X7VP : LocallyPathConnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factDJVSQMCECWSP (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factZ62XLZ5BTEUM : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicVXPYTCAQVOBL _ _ _ Shared00.factGS5LLJKJLRTH factGI7CC2Z6X7VP (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factWGKSDANLMGOW : TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.injectivelyPathConnectedSpace
private theorem factJJAHMHBDU2H3 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ factWGKSDANLMGOW (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
private theorem fact6JYH3RN624JF : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS factZ62XLZ5BTEUM factJJAHMHBDU2H3 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factHYG74F2HIIP7 : TopologyByExample.PathPreconnectedSpace (spLL5ORHPEWMOA) :=
  propLogicWCOUL6QGTS24 _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factLTE72V6YD75M fact6JYH3RN624JF («conditional_rule.wedge-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6DDHYAMR42XX : ¬(∃ o : LinearOrder (spLL5ORHPEWMOA), @OrderTopology (spLL5ORHPEWMOA) _ o.toPreorder) := by
  have h809 : (TopologyByExample.PathPreconnectedSpace (spLL5ORHPEWMOA)) → (∃ o : LinearOrder (spLL5ORHPEWMOA), @OrderTopology (spLL5ORHPEWMOA) _ o.toPreorder) → (FirstCountableTopology (spLL5ORHPEWMOA)) := by
    clear * -
    let X : Type _ := spLL5ORHPEWMOA
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (spLL5ORHPEWMOA) := h1
    first
    | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (spLL5ORHPEWMOA))
    | exact («conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (spLL5ORHPEWMOA))
  have h796 : ¬(∃ o : LinearOrder (spLL5ORHPEWMOA), @OrderTopology (spLL5ORHPEWMOA) _ o.toPreorder) := propLogic7P4VMALEVM6E (FirstCountableTopology (spLL5ORHPEWMOA)) (∃ o : LinearOrder (spLL5ORHPEWMOA), @OrderTopology (spLL5ORHPEWMOA) _ o.toPreorder) (TopologyByExample.PathPreconnectedSpace (spLL5ORHPEWMOA)) factHYG74F2HIIP7 fact3J2DLQKZ2VJZ h809
  exact h796
private theorem factCAMA3QRWKA2T : ¬(TopologyByExample.DyadicSpace (spLL5ORHPEWMOA)) :=
  propLogicBTI3WTX5LYSO _ _ factCAK7ZA7XFU2V (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spLL5ORHPEWMOA)))
private theorem fact7D2LWJF7HETG : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factZHM3WHVCBBU4 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factEWTFTPTWB5ZS : ¬(TopologyByExample.EberleinCompactSpace (spLL5ORHPEWMOA)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact7D2LWJF7HETG («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factDWAS7SMKHLPQ : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factJ6C33BNT56MB («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factXOL5SXIVNBHB : ¬(TopologyByExample.CorsonCompactSpace (spLL5ORHPEWMOA)) :=
  propLogicGBQ5FYZVU3G2 _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factDWAS7SMKHLPQ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem fact46XUUX3ENZMK : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogicOVQ5B3QYRHE2 _ _ factLTE72V6YD75M (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem factPG4XMWM6TSYB : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factGS5LLJKJLRTH Shared00.fact2IA6JFPZ7FDZ («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factBNU6EBXYKLAP : PreconnectedSpace (spLL5ORHPEWMOA) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 fact46XUUX3ENZMK factPG4XMWM6TSYB («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factEWVCHEAPZ6QD : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  have _h828 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogic2ONNXVYZFURY _ _ Shared00.factWYYTXTCRNNG4 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact5ZQWKGX46OTS : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ Shared00.factBI3ZXBUNPWKE Shared00.fact4OMAANSW3OAS Shared00.factBZONAKATQRLH Shared00.fact7YDBE7P2X2UL («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)))
private theorem factBB7C5K74TUBS : CompactSpace (spLL5ORHPEWMOA) :=
  propLogic46PKNTAQLXCM _ _ _ _ _ fact55PIFMBGBVFT factA2WU2J64DWF2 factEWVCHEAPZ6QD fact5ZQWKGX46OTS («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))
private theorem factIRWK4BDDJAYP : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem factBQDTTZMBYRRS : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ fact6JIIX4VPO64F factUN2MJVDYFL6M (fun _ h2 ↦ «conditional_rule.cw-complex-omega-rothberger-implies-countable-dense-homogeneous» (X := (unitInterval)) (h2 := h2))
private theorem factWLN3DWJUQCKK : ¬(Countable unitInterval) :=
  propLogicHSOW4744KAQM _ _ factBQDTTZMBYRRS (fun _ ↦ «conditional_rule.countable-implies-omega-rothberger» (X := (unitInterval)))
private theorem factPBJXBK65K7S5 : ¬(TopologyByExample.AnticompactSpace unitInterval) :=
  propLogicPO62FX7M2V75 _ _ _ fact4WUNBJAIIFDP factIRWK4BDDJAYP (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (unitInterval)))
private theorem factZLVWTKGY52HJ : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogicFEAQZA76HAL6 _ _ _ factLTUBBMGVPAQP factPBJXBK65K7S5 (fun _ h2 ↦ «conditional_rule.perfectly-normal-not-anticompact-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXW3OOPFCRJAX : ¬(ExtremallyDisconnected unitInterval) := by
  have h842 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (ExtremallyDisconnected unitInterval) → (DiscreteTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : ExtremallyDisconnected unitInterval := h2
    first
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := h1) : DiscreteTopology unitInterval)
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : DiscreteTopology unitInterval)
  have h841 : ¬(ExtremallyDisconnected unitInterval) := propLogic7P4VMALEVM6E (DiscreteTopology unitInterval) (ExtremallyDisconnected unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY fact2ITWKRYHGREN h842
  exact h841
private theorem factYU462C65I5O5 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
private theorem factIIAVJ3IW74HW : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factYU462C65I5O5 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
private theorem fact3L2LO44SH25B : ¬(TopologyByExample.SequentiallyDiscreteSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factS6JSQRD6IDGJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (unitInterval)))
private theorem fact7PPZYF5KTVV3 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogicNXLAYIACK4BU _ _ _ factIIAVJ3IW74HW fact3L2LO44SH25B (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (unitInterval)))
private theorem fact7R4GO6A2U2NP : TopologyByExample.DyadicSpace unitInterval :=
  propLogicB6XQEAJICZUX _ _ _ fact4WUNBJAIIFDP factPWAVRZOKONXE (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)))
private theorem fact63YWOHQ2NMYU : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogicB6XQEAJICZUX _ _ _ fact4WUNBJAIIFDP factPWAVRZOKONXE (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)))
private theorem factEIFD5A5V3QXF : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ fact63YWOHQ2NMYU (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)))
private theorem factS4LGU2DRFLIA : PreconnectedSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
-- 0000000000011100000000000000: sum(closed-ordinal-c-plus, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨factW77UUABUBK42, factXXXWQF3HF6EH, factLXMAIQDUCQXU, factR7GV43UHNKIM, fact6ULNHPPFLEPD, factVLKYFISGDMRM, fact2MF6KHEV7TR6, fact7TJHYWC7IWDF, factRNPFJ6ABD7H3, fact27J7E2NVAF5K, factVCD3WLUAV2U6, fact5TVIHMBRYB6N, factS3D5GBBZOS5G, fact7KBRWCQBJASF, factKZ53J5MPJJQO, factJUQUY7SYEBRC, factBYZMBZVLAV4O, factQAWV26DOOIWG, fact7TJT7TJHSPUU, fact5QVB2EG6ASLS, factY7YC2GAVA24B, factTMKNQBNFZMMX, factSYSTMKEMSKXQ, factWYDHUSHYTB53, fact536DYKIQRG3V, fact4QHVMMYUP7ZN, factRU3K23WTHMFG, factRAY43DGFPMXY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false factW77UUABUBK42) (dec_false factXXXWQF3HF6EH) (dec_false factLXMAIQDUCQXU) (dec_false factR7GV43UHNKIM) (dec_false fact6ULNHPPFLEPD) (dec_false factVLKYFISGDMRM) (dec_false fact2MF6KHEV7TR6) (dec_false fact7TJHYWC7IWDF) (dec_false factRNPFJ6ABD7H3) (dec_false fact27J7E2NVAF5K) (dec_false factVCD3WLUAV2U6) (dec_true fact5TVIHMBRYB6N) (dec_true factS3D5GBBZOS5G) (dec_true fact7KBRWCQBJASF) (dec_false factKZ53J5MPJJQO) (dec_false factJUQUY7SYEBRC) (dec_false factBYZMBZVLAV4O) (dec_false factQAWV26DOOIWG) (dec_false fact7TJT7TJHSPUU) (dec_false fact5QVB2EG6ASLS) (dec_false factY7YC2GAVA24B) (dec_false factTMKNQBNFZMMX) (dec_false factSYSTMKEMSKXQ) (dec_false factWYDHUSHYTB53) (dec_false fact536DYKIQRG3V) (dec_false fact4QHVMMYUP7ZN) (dec_false factRU3K23WTHMFG) (dec_false factRAY43DGFPMXY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨factT24Z5DBXQQPA, factKJZRF3COKYL2⟩, realises7⟩
-- 0000001000000110000000000000: sum(cantor-cube-two-to-c, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact4UPNLTKS4IVL, factGI2IPLWIQJSO, factCFRRFTTP2SUM, fact7VOJMMRCJDGL, factWJ2AKEGKL6B3, fact5WGBF64CEGBR, fact6FDHE66YQMVZ, factKJS3HMBGV42D, factRAHUQF6YFYLY, factI7XGON34XEBG, factC5RU47ODJLKY, factQJQTSBY46DQW, factD2SGYGFA3ODX, factNYQLIJ333DAI, factPAMLZYRUJHQ2, factPN5U2UGFXYGK, factYXUDCS4QGRQM, fact6GS7MJXIKAJ3, factWZPC7UQNW4LG, factQ6GPFBWHQBOF, factPCW3TVCJ7NKV, factINRSF73KX6IK, factYN6PYQRACPWL, factLLMBJHET2N4L, factWT5DB7QO425O, factOTES2KHINJTM, factOEEXFLEGOZCP, fact4R2MQ44HZAL7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24640 : Nat).testBit i.val) :=
  Core.mk_realises 24640 (dec_false fact4UPNLTKS4IVL) (dec_false factGI2IPLWIQJSO) (dec_false factCFRRFTTP2SUM) (dec_false fact7VOJMMRCJDGL) (dec_false factWJ2AKEGKL6B3) (dec_false fact5WGBF64CEGBR) (dec_true fact6FDHE66YQMVZ) (dec_false factKJS3HMBGV42D) (dec_false factRAHUQF6YFYLY) (dec_false factI7XGON34XEBG) (dec_false factC5RU47ODJLKY) (dec_false factQJQTSBY46DQW) (dec_false factD2SGYGFA3ODX) (dec_true factNYQLIJ333DAI) (dec_true factPAMLZYRUJHQ2) (dec_false factPN5U2UGFXYGK) (dec_false factYXUDCS4QGRQM) (dec_false fact6GS7MJXIKAJ3) (dec_false factWZPC7UQNW4LG) (dec_false factQ6GPFBWHQBOF) (dec_false factPCW3TVCJ7NKV) (dec_false factINRSF73KX6IK) (dec_false factYN6PYQRACPWL) (dec_false factLLMBJHET2N4L) (dec_false factWT5DB7QO425O) (dec_false factOTES2KHINJTM) (dec_false factOEEXFLEGOZCP) (dec_false fact4R2MQ44HZAL7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨factEQ4T5HFQ6GRP, fact3JFP47HOGM3Q⟩, realises19⟩
-- 0000001000000110000010000000: sum(cantor-cube-two-to-c, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨factX57J4KNKATZC, factPO5SY5G2AZK6, factW5OURG4WHQRF, fact4H3XXMH5JFMW, fact7UPWS6JEGFAZ, factPWRKB7AKCWFW, factWPWRUFGKXYGU, factFSMSX53KZXLF, fact6EGQA65WMF5G, factAQFQ5XGQKOMN, factAOKCQR55GHYW, factKGBYUEATG4C5, factY56BI66J4ZBK, factKCSSG7JEJTVK, fact56ZPXPBDN4GW, factUSQD7K5W5SB6, factAMI5BNH57DYQ, factX7LFMOLYMZ4F, factPLJ3M2G2YFNJ, factPX6S45GFJ6B2, factACNQAGIAZU7O, factGKH3RSLHBV5L, factY3O37A5HGYHG, fact7UVPMOHJQZ2Y, factLVL4OVQOVGFI, factPBOJG2MZ7TOG, factTMWRVX5U5TMC, factOJIOPDKPOC2X⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  Core.mk_realises 1073216 (dec_false factX57J4KNKATZC) (dec_false factPO5SY5G2AZK6) (dec_false factW5OURG4WHQRF) (dec_false fact4H3XXMH5JFMW) (dec_false fact7UPWS6JEGFAZ) (dec_false factPWRKB7AKCWFW) (dec_true factWPWRUFGKXYGU) (dec_false factFSMSX53KZXLF) (dec_false fact6EGQA65WMF5G) (dec_false factAQFQ5XGQKOMN) (dec_false factAOKCQR55GHYW) (dec_false factKGBYUEATG4C5) (dec_false factY56BI66J4ZBK) (dec_true factKCSSG7JEJTVK) (dec_true fact56ZPXPBDN4GW) (dec_false factUSQD7K5W5SB6) (dec_false factAMI5BNH57DYQ) (dec_false factX7LFMOLYMZ4F) (dec_false factPLJ3M2G2YFNJ) (dec_false factPX6S45GFJ6B2) (dec_true factACNQAGIAZU7O) (dec_false factGKH3RSLHBV5L) (dec_false factY3O37A5HGYHG) (dec_false fact7UVPMOHJQZ2Y) (dec_false factLVL4OVQOVGFI) (dec_false factPBOJG2MZ7TOG) (dec_false factTMWRVX5U5TMC) (dec_false factOJIOPDKPOC2X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨factX74CDWGZ7MMJ, factDUS5B2RK53YZ⟩, realises50⟩
-- 0011011111111101111010000000: product(double-arrow, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(Finite ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), @OrderTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) := ⟨factXXGXCEFHVQOS, fact6Z7CNMJFPSU6, factYV62TD2LWQHY, factDG6VNGK4S3VP, factDDOEUKBJ7RVR, factUU4OELDAEAOJ, factHG6OM35RZD73, factOMBEWA2S6VCN, factSOMHG7Z7YHCY, factKA4ZMWVNLRF5, fact352HJC6KWBZJ, factVTMZPVWOP2L4, factE6C7CJ2CROIJ, factERP5GXJ2VZ6S, factM26RZIZ7RDIF, factKYOJ72I2YZH4, factDH5U7UC35ONK, fact7OTECBHGTRNC, factIWC52QHRSVJT, factQ4KSV6NXA6ZN, factUHHD64SALN2R, factWYFDL37BGOM7, factZL4R7JCSYWQV, factCMEBLU7KVZJM, fact4YAZ54QOC6NL, factLISUBABSIBCR, factLASASK4WO7PZ, factG6DISXJ3OPIJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  Core.mk_realises 1556460 (dec_false factXXGXCEFHVQOS) (dec_false fact6Z7CNMJFPSU6) (dec_true factYV62TD2LWQHY) (dec_true factDG6VNGK4S3VP) (dec_false factDDOEUKBJ7RVR) (dec_true factUU4OELDAEAOJ) (dec_true factHG6OM35RZD73) (dec_true factOMBEWA2S6VCN) (dec_true factSOMHG7Z7YHCY) (dec_true factKA4ZMWVNLRF5) (dec_true fact352HJC6KWBZJ) (dec_true factVTMZPVWOP2L4) (dec_true factE6C7CJ2CROIJ) (dec_true factERP5GXJ2VZ6S) (dec_false factM26RZIZ7RDIF) (dec_true factKYOJ72I2YZH4) (dec_true factDH5U7UC35ONK) (dec_true fact7OTECBHGTRNC) (dec_true factIWC52QHRSVJT) (dec_false factQ4KSV6NXA6ZN) (dec_true factUHHD64SALN2R) (dec_false factWYFDL37BGOM7) (dec_false factZL4R7JCSYWQV) (dec_false factCMEBLU7KVZJM) (dec_false fact4YAZ54QOC6NL) (dec_false factLISUBABSIBCR) (dec_false factLASASK4WO7PZ) (dec_false factG6DISXJ3OPIJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), inferInstance, ⟨factAQ7VRR5H6UAQ, factUSKYHPAAZ2YF⟩, realises59⟩
-- 0000000000011100010000010000: sum(closed-ordinal-c-plus, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact4XG3IXVE3ISK, factB7ZULQWXZDJA, factPSNOGSTUE4PY, factETCNYIWHCFIC, fact2NEOI2RD2R7P, factCAXX6WZGDYQM, factGXWLVZ25QCPI, fact2PBHWTPD6NCJ, factOXTVRLTWIS3G, factQZNUAFGKTQZ2, fact3G6NZXM7C6IU, factSN2LF2VQJHSX, factKOINFMZ7BHIB, factYJO7OWFVUAKP, factG4VGZI7KBGLH, factBPJTFIZMW77U, fact6UUFIKB2JBQZ, factYTKPTF5BUDFB, factRCS6YL2IDWCW, factGOVEIZ6MRDFS, factJOIYMNY73UPL, fact5OO2T3RR6W56, factD4GX2YAYOWC5, factEB26XYFFXGAB, factXIRMHMZWUMCI, factMATHKYCN6YFO, factTH5CR63TUE3P, factREE6HNEQGOOU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact4XG3IXVE3ISK) (dec_false factB7ZULQWXZDJA) (dec_false factPSNOGSTUE4PY) (dec_false factETCNYIWHCFIC) (dec_false fact2NEOI2RD2R7P) (dec_false factCAXX6WZGDYQM) (dec_false factGXWLVZ25QCPI) (dec_false fact2PBHWTPD6NCJ) (dec_false factOXTVRLTWIS3G) (dec_false factQZNUAFGKTQZ2) (dec_false fact3G6NZXM7C6IU) (dec_true factSN2LF2VQJHSX) (dec_true factKOINFMZ7BHIB) (dec_true factYJO7OWFVUAKP) (dec_false factG4VGZI7KBGLH) (dec_false factBPJTFIZMW77U) (dec_false fact6UUFIKB2JBQZ) (dec_true factYTKPTF5BUDFB) (dec_false factRCS6YL2IDWCW) (dec_false factGOVEIZ6MRDFS) (dec_false factJOIYMNY73UPL) (dec_false fact5OO2T3RR6W56) (dec_false factD4GX2YAYOWC5) (dec_true factEB26XYFFXGAB) (dec_false factXIRMHMZWUMCI) (dec_false factMATHKYCN6YFO) (dec_false factTH5CR63TUE3P) (dec_false factREE6HNEQGOOU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨factET4IJOYNWMJ7, factYQOHOY2P5LP7⟩, realises81⟩
-- 0011011111111101111000010000: sum(double-arrow, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) := ⟨factP7SQBRDUMJBG, factWZOFG5OB7LVV, factXWYPZJCCA35U, factVARCFVLZIIE4, factD5O45N7ISCHI, factXHQ7C62X6PJY, factKAUF67WPI62N, fact3V4WVPGCWOTQ, factGW4WLXYQ67XQ, fact5ZRTU7Q3WIIU, fact7EAAD52KE4GN, factSO6DL3OJEMIF, factZPWEE3NCYMQP, factHL5SANMGGIFU, factSSMSCYEUZDC4, factLORDFP3CE23G, factUOCZT7PG5AX5, fact3YYMLPV7CZY3, factCQZR6ISOO5CI, factTSMYWMIVBIS3, factECVD3O2ULQEC, factKPBCJYIA7JQK, factDAVJHE5WHLDA, factFSIALBAUDAQ7, factUKXN64RI6HM7, factSKBOBCKTYSFU, factT6GAB5KQ44CC, factI6QF2KJJOCLS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  Core.mk_realises 8896492 (dec_false factP7SQBRDUMJBG) (dec_false factWZOFG5OB7LVV) (dec_true factXWYPZJCCA35U) (dec_true factVARCFVLZIIE4) (dec_false factD5O45N7ISCHI) (dec_true factXHQ7C62X6PJY) (dec_true factKAUF67WPI62N) (dec_true fact3V4WVPGCWOTQ) (dec_true factGW4WLXYQ67XQ) (dec_true fact5ZRTU7Q3WIIU) (dec_true fact7EAAD52KE4GN) (dec_true factSO6DL3OJEMIF) (dec_true factZPWEE3NCYMQP) (dec_true factHL5SANMGGIFU) (dec_false factSSMSCYEUZDC4) (dec_true factLORDFP3CE23G) (dec_true factUOCZT7PG5AX5) (dec_true fact3YYMLPV7CZY3) (dec_true factCQZR6ISOO5CI) (dec_false factTSMYWMIVBIS3) (dec_false factECVD3O2ULQEC) (dec_false factKPBCJYIA7JQK) (dec_false factDAVJHE5WHLDA) (dec_true factFSIALBAUDAQ7) (dec_false factUKXN64RI6HM7) (dec_false factSKBOBCKTYSFU) (dec_false factT6GAB5KQ44CC) (dec_false factI6QF2KJJOCLS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), inferInstance, ⟨factQEKOITHMNKMQ, factO6BLWRQUKLPM⟩, realises85⟩
-- 0000000000011100010110010000: closed-ordinal-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space)) := ⟨Shared00.factPO3CHGZ4KQ2Y, Shared00.fact24UXJHF6T2GU, Shared00.factWC3BLUILH223, Shared00.factUCP4KUT76PMN, Shared00.factGW3PWAKDWMXW, Shared00.factQCXVDIWNNY3G, Shared00.fact5CRK32YYBDWA, Shared00.fact7DDDC6CMZVUL, Shared00.factZ4U6367FUL5I, Shared00.factRFCCHNRIFVT5, Shared00.factPEEJ4AJ35MHI, Shared00.factUV3DJFL5DEQC, Shared00.fact2PASNVZOFM5D, Shared00.fact2F3ZPCOCDNUF, Shared00.factMGROI6TS6VYG, Shared00.factGGAFOKVAVQ36, Shared00.factT4RNSPEEPU7F, Shared00.fact3R37JMNHRGKU, Shared00.factJU4JHWOSARPQ, Shared00.factFI3U2AZJSOAV, Shared00.factX5YXNEM6WMTG, Shared00.fact3QPC7TSPPBCH, Shared00.factXQ2PFDZYLPOO, Shared00.fact6HUXWP45RCCZ, Shared00.factB5E6FHQN75WR, Shared00.fact4O4WRQWK5ECZ, Shared00.factF7FJU3ZAUPIR, fact7MENM4UNML4U⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow (TopologyByExample.ClosedOrdinalCPlus.Space) = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  Core.mk_realises 10106880 (dec_false Shared00.factPO3CHGZ4KQ2Y) (dec_false Shared00.fact24UXJHF6T2GU) (dec_false Shared00.factWC3BLUILH223) (dec_false Shared00.factUCP4KUT76PMN) (dec_false Shared00.factGW3PWAKDWMXW) (dec_false Shared00.factQCXVDIWNNY3G) (dec_false Shared00.fact5CRK32YYBDWA) (dec_false Shared00.fact7DDDC6CMZVUL) (dec_false Shared00.factZ4U6367FUL5I) (dec_false Shared00.factRFCCHNRIFVT5) (dec_false Shared00.factPEEJ4AJ35MHI) (dec_true Shared00.factUV3DJFL5DEQC) (dec_true Shared00.fact2PASNVZOFM5D) (dec_true Shared00.fact2F3ZPCOCDNUF) (dec_false Shared00.factMGROI6TS6VYG) (dec_false Shared00.factGGAFOKVAVQ36) (dec_false Shared00.factT4RNSPEEPU7F) (dec_true Shared00.fact3R37JMNHRGKU) (dec_false Shared00.factJU4JHWOSARPQ) (dec_true Shared00.factFI3U2AZJSOAV) (dec_true Shared00.factX5YXNEM6WMTG) (dec_false Shared00.fact3QPC7TSPPBCH) (dec_false Shared00.factXQ2PFDZYLPOO) (dec_true Shared00.fact6HUXWP45RCCZ) (dec_false Shared00.factB5E6FHQN75WR) (dec_false Shared00.fact4O4WRQWK5ECZ) (dec_false Shared00.factF7FJU3ZAUPIR) (dec_false fact7MENM4UNML4U)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedOrdinalCPlus.Space), inferInstance, ⟨Shared00.factNDQ53TSBUXHU, Shared00.factCFKXWTVWWK5X⟩, realises91⟩
-- 0000001000000110000010001000: cantor-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(Finite TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)) := ⟨factEYIDQFEX4HSV, factQ6QNGEN4PEKG, factS55KMJLQMUOP, factSFDE7JX2OU7U, factOKM42Z4ZAFMH, factDUF7CBHZXH56, fact4KDRCWBWN26L, factY2NHRWVP36J4, fact5TVYT6BTRTP7, factZC7ODI7IEZ6M, fact2PAPJIJ5XSSL, fact5X6XWKA2Q54V, factV4ZT25TNCAZG, factSGLOI7U4JJWB, fact3ZDTAQPN7RKZ, factS4YV24X5KP5V, factMOJHTABUNOMJ, factILACWWG2SPAU, factSPK6Q2JUXZ5J, factILOEXDHTQ7A2, fact6T573DSU623A, fact2GH6AWTLR3W4, factD36JBQRZMS3O, factSWIFK54FSQUZ, factEKNEEE4EWEPE, factYV4V4GBDRSVU, factYFTJMXNZ33BU, factCMUIOSWEE3BE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.CantorCubeTwoToC.Space) = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  Core.mk_realises 17850432 (dec_false factEYIDQFEX4HSV) (dec_false factQ6QNGEN4PEKG) (dec_false factS55KMJLQMUOP) (dec_false factSFDE7JX2OU7U) (dec_false factOKM42Z4ZAFMH) (dec_false factDUF7CBHZXH56) (dec_true fact4KDRCWBWN26L) (dec_false factY2NHRWVP36J4) (dec_false fact5TVYT6BTRTP7) (dec_false factZC7ODI7IEZ6M) (dec_false fact2PAPJIJ5XSSL) (dec_false fact5X6XWKA2Q54V) (dec_false factV4ZT25TNCAZG) (dec_true factSGLOI7U4JJWB) (dec_true fact3ZDTAQPN7RKZ) (dec_false factS4YV24X5KP5V) (dec_false factMOJHTABUNOMJ) (dec_false factILACWWG2SPAU) (dec_false factSPK6Q2JUXZ5J) (dec_false factILOEXDHTQ7A2) (dec_true fact6T573DSU623A) (dec_false fact2GH6AWTLR3W4) (dec_false factD36JBQRZMS3O) (dec_false factSWIFK54FSQUZ) (dec_true factEKNEEE4EWEPE) (dec_false factYV4V4GBDRSVU) (dec_false factYFTJMXNZ33BU) (dec_false factCMUIOSWEE3BE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, ⟨fact74RRFT5PSA3N, factXBZPXOXY5VBP⟩, realises95⟩
-- 0111111111111101111110011110: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FrechetUrysohnSpace (OnePoint (ℕ))) ∧ (SequentialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) ∧ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(ExtremallyDisconnected (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (¬(PreconnectedSpace (OnePoint (ℕ)))) := ⟨factCUHIS3YR6WHI, factNVYIPQICL32K, factVTVRHTZ7RBBF, factSVQSXCZXNCFL, factRQ3K6JIYG5H3, fact233J6M3KDARZ, factE6GDLKGBURAA, factSGUNF4LM6LTD, fact63JQFD4OY5FH, factBCSZ3SXOPXAD, factBHLULI5ILIDN, fact4NVSWH2EKXQU, factCVXG5JL3E2IM, factN3OR6EDTEQA4, factUCBUHSVE6LN4, factDVMJHMEWSELT, factAAAXFOPGVBET, fact2V2JIREWTM3M, factSG7YXMBUWQW6, factMFLQE2HNUPBX, factMKPW5XQMTYOX, factJBRJOYQXFJLW, factEPEZFXRCLJ75, factLOMBIWWD4ENB, factFJRL4HSUMYLX, factI5YQ6XELMXKD, factNCRVC6L6UQFU, fact5YUDBDNX7RN6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  Core.mk_realises 127909886 (dec_false factCUHIS3YR6WHI) (dec_true factNVYIPQICL32K) (dec_true factVTVRHTZ7RBBF) (dec_true factSVQSXCZXNCFL) (dec_true factRQ3K6JIYG5H3) (dec_true fact233J6M3KDARZ) (dec_true factE6GDLKGBURAA) (dec_true factSGUNF4LM6LTD) (dec_true fact63JQFD4OY5FH) (dec_true factBCSZ3SXOPXAD) (dec_true factBHLULI5ILIDN) (dec_true fact4NVSWH2EKXQU) (dec_true factCVXG5JL3E2IM) (dec_true factN3OR6EDTEQA4) (dec_false factUCBUHSVE6LN4) (dec_true factDVMJHMEWSELT) (dec_true factAAAXFOPGVBET) (dec_true fact2V2JIREWTM3M) (dec_true factSG7YXMBUWQW6) (dec_true factMFLQE2HNUPBX) (dec_true factMKPW5XQMTYOX) (dec_false factJBRJOYQXFJLW) (dec_false factEPEZFXRCLJ75) (dec_true factLOMBIWWD4ENB) (dec_true factFJRL4HSUMYLX) (dec_true factI5YQ6XELMXKD) (dec_true factNCRVC6L6UQFU) (dec_false fact5YUDBDNX7RN6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨factTLLITFECCQSB, factGFJEFCLCHGM3⟩, realises128⟩
-- 0000000000011100010000000001: wedge(uniform-cone(double-arrow), wedge(compact-supercontinuum-star, long-circle))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) := ⟨factIRWWNIAUPYCA, factBKWADJ3S3WJF, factLFPCL5XYJ5LI, factO764JKV6TRYY, factA7KVCUC5RBE7, fact3W5TQYBRTLXG, factCAK7ZA7XFU2V, fact3J2DLQKZ2VJZ, factFM3RCWRT6WN4, factN6W3SCYAR5WF, factEUTNUH7E77MQ, factXZSWHPBRPHVH, fact2KH7ODQ4UGC5, factJZZ2E5RKLWC5, factNINSINZNQGIG, factTWN3H2IYCEHU, factXI7ZPYJLT5CK, factWXIY7GVUVVXI, factCIQ72UNWQ3XS, factJSIP5K5TELD7, fact4HXU23MQTZOM, factZGMW22FWYKLY, factN3PMSDDN2QCY, fact6DDHYAMR42XX, factCAMA3QRWKA2T, factEWTFTPTWB5ZS, factXOL5SXIVNBHB, factBNU6EBXYKLAP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  Core.mk_realises 134363136 (dec_false factIRWWNIAUPYCA) (dec_false factBKWADJ3S3WJF) (dec_false factLFPCL5XYJ5LI) (dec_false factO764JKV6TRYY) (dec_false factA7KVCUC5RBE7) (dec_false fact3W5TQYBRTLXG) (dec_false factCAK7ZA7XFU2V) (dec_false fact3J2DLQKZ2VJZ) (dec_false factFM3RCWRT6WN4) (dec_false factN6W3SCYAR5WF) (dec_false factEUTNUH7E77MQ) (dec_true factXZSWHPBRPHVH) (dec_true fact2KH7ODQ4UGC5) (dec_true factJZZ2E5RKLWC5) (dec_false factNINSINZNQGIG) (dec_false factTWN3H2IYCEHU) (dec_false factXI7ZPYJLT5CK) (dec_true factWXIY7GVUVVXI) (dec_false factCIQ72UNWQ3XS) (dec_false factJSIP5K5TELD7) (dec_false fact4HXU23MQTZOM) (dec_false factZGMW22FWYKLY) (dec_false factN3PMSDDN2QCY) (dec_false fact6DDHYAMR42XX) (dec_false factCAMA3QRWKA2T) (dec_false factEWTFTPTWB5ZS) (dec_false factXOL5SXIVNBHB) (dec_true factBNU6EBXYKLAP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), inferInstance, ⟨factBB7C5K74TUBS, factD2WTIEMHI2XP⟩, realises152⟩
-- 0011111111111101111000011111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(Finite unitInterval)) ∧ (¬(Countable unitInterval)) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (TopologicalSpace.SeparableSpace unitInterval) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology unitInterval) ∧ (FrechetUrysohnSpace unitInterval) ∧ (SequentialSpace unitInterval) ∧ (TopologyByExample.CountablyTightSpace unitInterval) ∧ (TopologyByExample.RadialSpace unitInterval) ∧ (SeqCompactSpace unitInterval) ∧ (TopologyByExample.HasNontrivialConvergentSequence unitInterval) ∧ (¬(TopologyByExample.ContainsBetaNat unitInterval)) ∧ (PerfectlyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval) ∧ (CompletelyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(ExtremallyDisconnected unitInterval)) ∧ (¬(TopologyByExample.FSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace unitInterval) ∧ (TopologyByExample.EberleinCompactSpace unitInterval) ∧ (TopologyByExample.CorsonCompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) := ⟨factIRWK4BDDJAYP, factWLN3DWJUQCKK, factHDKFGW7FKPZK, factIMD3C6CQSA7J, factPWAVRZOKONXE, factT7JRU7IEPCOS, factSPL5QBGFTYGE, factDHOOFM3Q66K7, factGGINIUSKKZXW, factS6JSQRD6IDGJ, fact43MW2YSIKKT2, factKVSCJRHEWDIZ, fact4VECWXOSS2MP, factZLVWTKGY52HJ, factG2O2FSNCXHUS, factLTUBBMGVPAQP, factT4QESFQVSIEQ, factEIH4TVAHEGEJ, factNSLQLGZK7ROO, factLZJEORGIEESC, fact62JPNCBVRHQM, factXW3OOPFCRJAX, fact7PPZYF5KTVV3, fact3J46DJHMDNEY, fact7R4GO6A2U2NP, fact63YWOHQ2NMYU, factEIFD5A5V3QXF, factS4LGU2DRFLIA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (unitInterval) = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  Core.mk_realises 260554748 (dec_false factIRWK4BDDJAYP) (dec_false factWLN3DWJUQCKK) (dec_true factHDKFGW7FKPZK) (dec_true factIMD3C6CQSA7J) (dec_true factPWAVRZOKONXE) (dec_true factT7JRU7IEPCOS) (dec_true factSPL5QBGFTYGE) (dec_true factDHOOFM3Q66K7) (dec_true factGGINIUSKKZXW) (dec_true factS6JSQRD6IDGJ) (dec_true fact43MW2YSIKKT2) (dec_true factKVSCJRHEWDIZ) (dec_true fact4VECWXOSS2MP) (dec_true factZLVWTKGY52HJ) (dec_false factG2O2FSNCXHUS) (dec_true factLTUBBMGVPAQP) (dec_true factT4QESFQVSIEQ) (dec_true factEIH4TVAHEGEJ) (dec_true factNSLQLGZK7ROO) (dec_false factLZJEORGIEESC) (dec_false fact62JPNCBVRHQM) (dec_false factXW3OOPFCRJAX) (dec_false fact7PPZYF5KTVV3) (dec_true fact3J46DJHMDNEY) (dec_true fact7R4GO6A2U2NP) (dec_true fact63YWOHQ2NMYU) (dec_true factEIFD5A5V3QXF) (dec_true factS4LGU2DRFLIA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨fact4WUNBJAIIFDP, factSS6P6ERTSIAR⟩, realises177⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
