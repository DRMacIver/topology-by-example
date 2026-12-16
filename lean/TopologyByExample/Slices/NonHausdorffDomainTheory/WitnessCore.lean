/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.GamesCompact
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CofinitePoint
import TopologyByExample.Operators.CofiniteSober
import TopologyByExample.Operators.CoreCardinalityTransfers
import TopologyByExample.Operators.CoreDuplicateTransfers
import TopologyByExample.Operators.CoreExtensionTransfers
import TopologyByExample.Operators.CoreOnePointTransfers
import TopologyByExample.Operators.CorePowerTransfers
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.DomainPowers
import TopologyByExample.Operators.DuplicateKC
import TopologyByExample.Operators.DuplicateSeparation
import TopologyByExample.Operators.DuplicateTransfers
import TopologyByExample.Operators.GapTransfers
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Countable
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.SmythPowerdomain.Scott
import TopologyByExample.Operators.SmythPowerdomain.Sober
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.ConcentricCircles
import TopologyByExample.Spaces.DoorPairs
import TopologyByExample.Spaces.OrbitPairs
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.AlphaPairs
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcScattered
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.ArtinianHomology
import TopologyByExample.Theorems.BiconnectedWellFiltered
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CardinalityAlephOne
import TopologyByExample.Theorems.CardinalityBounds
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ChainBases
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ChoquetPairs
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.ClosedExtensionObstructions
import TopologyByExample.Theorems.ClosedExtensionSelectionGames
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteConnected
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentFirstLocal
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.CompletelyNormalDSpaceSober
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.GeneralPart03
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
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CoreCompactNormal
import TopologyByExample.Theorems.CoreCompactPSpaceLocallyConnected
import TopologyByExample.Theorems.CoreCompactPower
import TopologyByExample.Theorems.CoreCompactTransfers
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableCompactBasis
import TopologyByExample.Theorems.CountableDimension
import TopologyByExample.Theorems.CountableDimensionExtensions
import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.CountableExtent
import TopologyByExample.Theorems.CountableScottSobriety
import TopologyByExample.Theorems.CountableT1Metacompact
import TopologyByExample.Theorems.CountableWellFiltered
import TopologyByExample.Theorems.CountablyCompactRegular
import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedHundredResolutions
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.DSpaceNoConvergentSequence
import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.DieudonneRealcompact
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainProducts
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
import TopologyByExample.Theorems.DomainTheoryLandmarks
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.DuplicateCovering
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtensionDispersion
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.FewMapsConsequences
import TopologyByExample.Theorems.FewerThanContinuum
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FiniteDimensionalSobriety
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GenericPairs
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HalfLineCharts
import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.HyperconnectedSobriety
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.InseparableActions
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
import TopologyByExample.Theorems.LocalArcCardinality
import TopologyByExample.Theorems.LocalBaseBounds
import TopologyByExample.Theorems.LocalCountabilityObstructions
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LocallyConnectedOrder
import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
import TopologyByExample.Theorems.LocallyOneEuclideanConnected
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.NoetherianDispersion
import TopologyByExample.Theorems.NoetherianGroups
import TopologyByExample.Theorems.NoetherianParacompact
import TopologyByExample.Theorems.NoetherianScott
import TopologyByExample.Theorems.NoetherianValues
import TopologyByExample.Theorems.NoetherianWellFiltered
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenExtensionArcs
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderScott
import TopologyByExample.Theorems.OrderTopology
import TopologyByExample.Theorems.OrdinalClosure
import TopologyByExample.Theorems.OrdinalExamples
import TopologyByExample.Theorems.PSpaceAnticompact
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesCompactness
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.PairDensity
import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.ParacompactScattered
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.PrespectralPower
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.ScatteredGaps
import TopologyByExample.Theorems.ScatteredZeroDimensional
import TopologyByExample.Theorems.ScottCompleteLattice
import TopologyByExample.Theorems.ScottKOneSpace
import TopologyByExample.Theorems.ScottPairs
import TopologyByExample.Theorems.ScottProductCore
import TopologyByExample.Theorems.SecondScottSobriety
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationPairs
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationQuotientProduct
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaCompactMetacompact
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SigmaRelativelyCompact
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalities
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TotallySeparatedInversion
import TopologyByExample.Theorems.TriageBatch10Theorems
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TriageBatch3Theorems
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TriageBatch5Theorems
import TopologyByExample.Theorems.TriageBatch6Theorems
import TopologyByExample.Theorems.TripleCuts
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UniqueSequentialPaths
import TopologyByExample.Theorems.WeakOnePoint
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WeightBounds
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared definitions, propositional schemas and deduction templates for study witnesses.

The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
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
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
@[expose] public section
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
universe u
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition at each coordinate of the ordered study. -/
def studyProperty (X : Type u) [TopologicalSpace X] (i : Fin 23) : Prop := (if i.val < 11 then (if i.val < 5 then (if i.val < 2 then (if i.val < 1 then (TopologyByExample.TDSpace X) else (T1Space X)) else (if i.val < 3 then (TopologyByExample.KCSpace X) else (if i.val < 4 then (T2Space X) else (TopologyByExample.DSpace X)))) else (if i.val < 8 then (if i.val < 6 then (TopologyByExample.WellFilteredSpace X) else (if i.val < 7 then (TopologyByExample.SoberSpace X) else (AlexandrovDiscrete X))) else (if i.val < 9 then (TopologyByExample.ScottTopologySpace X) else (if i.val < 10 then (TopologyByExample.BSpace X) else (TopologyByExample.CSpace X))))) else (if i.val < 17 then (if i.val < 14 then (if i.val < 12 then (TopologyByExample.CoreCompactSpace X) else (if i.val < 13 then (CompactSpace X) else (LocallyCompactSpace X))) else (if i.val < 15 then (PrespectralSpace X) else (if i.val < 16 then (TopologyByExample.CoherentSpace X) else (TopologicalSpace.NoetherianSpace X)))) else (if i.val < 20 then (if i.val < 18 then (ZeroDimensionalSpace X) else (if i.val < 19 then (Finite X) else (Countable X))) else (if i.val < 21 then (FirstCountableTopology X) else (if i.val < 22 then (SecondCountableTopology X) else (BaireSpace X))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the ordered study properties on a topological space. -/
noncomputable def studyRow (X : Type u) [TopologicalSpace X] : Fin 23 → Bool := fun i ↦ @decide (studyProperty X i) (Classical.propDecidable _)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The ambient hypotheses assumed for every space in this study. -/
def ambient (X : Type u) [TopologicalSpace X] : Prop := (T0Space X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem dec_true {p : Prop} (h : p) : @decide p (Classical.propDecidable _) = true :=
  (@decide_eq_true_eq p (Classical.propDecidable _)).mpr h
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem dec_false {p : Prop} (h : ¬p) : @decide p (Classical.propDecidable _) = false :=
  (@decide_eq_false_iff_not p (Classical.propDecidable _)).mpr h
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem mk_realises {X : Type u} [TopologicalSpace X] (w : Nat) (h0 : @decide (TopologyByExample.TDSpace X) (Classical.propDecidable _) = w.testBit 0) (h1 : @decide (T1Space X) (Classical.propDecidable _) = w.testBit 1) (h2 : @decide (TopologyByExample.KCSpace X) (Classical.propDecidable _) = w.testBit 2) (h3 : @decide (T2Space X) (Classical.propDecidable _) = w.testBit 3) (h4 : @decide (TopologyByExample.DSpace X) (Classical.propDecidable _) = w.testBit 4) (h5 : @decide (TopologyByExample.WellFilteredSpace X) (Classical.propDecidable _) = w.testBit 5) (h6 : @decide (TopologyByExample.SoberSpace X) (Classical.propDecidable _) = w.testBit 6) (h7 : @decide (AlexandrovDiscrete X) (Classical.propDecidable _) = w.testBit 7) (h8 : @decide (TopologyByExample.ScottTopologySpace X) (Classical.propDecidable _) = w.testBit 8) (h9 : @decide (TopologyByExample.BSpace X) (Classical.propDecidable _) = w.testBit 9) (h10 : @decide (TopologyByExample.CSpace X) (Classical.propDecidable _) = w.testBit 10) (h11 : @decide (TopologyByExample.CoreCompactSpace X) (Classical.propDecidable _) = w.testBit 11) (h12 : @decide (CompactSpace X) (Classical.propDecidable _) = w.testBit 12) (h13 : @decide (LocallyCompactSpace X) (Classical.propDecidable _) = w.testBit 13) (h14 : @decide (PrespectralSpace X) (Classical.propDecidable _) = w.testBit 14) (h15 : @decide (TopologyByExample.CoherentSpace X) (Classical.propDecidable _) = w.testBit 15) (h16 : @decide (TopologicalSpace.NoetherianSpace X) (Classical.propDecidable _) = w.testBit 16) (h17 : @decide (ZeroDimensionalSpace X) (Classical.propDecidable _) = w.testBit 17) (h18 : @decide (Finite X) (Classical.propDecidable _) = w.testBit 18) (h19 : @decide (Countable X) (Classical.propDecidable _) = w.testBit 19) (h20 : @decide (FirstCountableTopology X) (Classical.propDecidable _) = w.testBit 20) (h21 : @decide (SecondCountableTopology X) (Classical.propDecidable _) = w.testBit 21) (h22 : @decide (BaireSpace X) (Classical.propDecidable _) = w.testBit 22) :
    studyRow X = (fun i : Fin 23 ↦ w.testBit i.val) := by
  funext i
  fin_cases i <;> assumption
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicR6E4PL2BOPDS (P1 : Prop) : ((((P1) → False))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQ2XXCAEDUIB6 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDA662PRTXB2T (P1 P2 : Prop) : (P1) → ((((P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4PMWLDHUWOJX (P1 P2 : Prop) : (P1) → (((P2) ↔ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2ONNXVYZFURY (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5WFBFOOQH3TN (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMWKKQGY7A2YT (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic42THJ6MRAORO (P1 P2 : Prop) : (P1) → (P1) → ((P1) → (P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEPFZJR3ZG3VE (P1 P2 : Prop) : (P2) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSEI325XUY5XD (P1 P2 : Prop) : (P2) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQM2ZADIZB74N (P1 P2 : Prop) : (P2) → ((((P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKYWSBY647C7G (P1 P2 : Prop) : (P2) → (((P1) ↔ (P2))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2LID34P6SCUI (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOVQ5B3QYRHE2 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic27A7SAUGIGCQ (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5ZRIUPBRTMDM (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAHLBXSEGHYIE (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZ3UQKDYSAYKN (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNKU4AAMQSKQG (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBTI3WTX5LYSO (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFMFBO3QBI4TO (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic65OWCPMFE6TS (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHSOW4744KAQM (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6UEUJWFMZNZJ (P1 P2 P3 : Prop) : (P1) → (P2) → ((((P1) → (P2) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVXPYTCAQVOBL (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDQ53D6FEWALC (P1 P2 P3 : Prop) : (P1) → (P3) → (((P2) ↔ (P1) ∧ (P3))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNGKBBEF6NMG2 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P2) → (¬(P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicB6XQEAJICZUX (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic35ABAMOZBBM3 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCEAWPNL42FWE (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZZGHTQPGM6GV (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicM2RSJAKNBKPA (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYBXLQPAK6EFF (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZXIY5QOW2XW5 (P1 P2 P3 : Prop) : (P2) → (P1) → ((((P3) → (P2)) ∧ ((P2) → (P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSKMTQBF5QEOJ (P1 P2 P3 : Prop) : (P2) → (P1) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4VMYNYUZUSO5 (P1 P2 P3 : Prop) : (P2) → (P1) → (((P3) ↔ (P2) ∧ (P1))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIRMZMUXRMMDI (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLLVWTUDTSYOY (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (¬(P3)) → (¬(P1))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEKXBWKHCEO2D (P1 P2 P3 : Prop) : (P2) → (P3) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEZ2KJRZJYXM4 (P1 P2 P3 : Prop) : (P2) → (P3) → (((P1) ↔ (P2) ∧ (P3))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNA4FZDH3CX7X (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHXGCY2TARWSJ (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4Y7JZ2XRXGXJ (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7A6SSYA6ZX2L (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((((P2) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicPO62FX7M2V75 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNXLAYIACK4BU (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEZDTSLQAWMPP (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P2) → (P1)) ∧ ((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJL6ELNYPUCP3 (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P2) → (P3)) ∧ ((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVSDGXN4GWEPC (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKINAS5AIREAH (P1 P2 P3 : Prop) : (P3) → (P1) → (((P2) ↔ (P3) ∧ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicILAKSUV5ZV37 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOVDERZ3OLIMO (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (¬(P2)) → (¬(P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBSCFMXXAWFVF (P1 P2 P3 : Prop) : (P3) → (P2) → ((((P1) → (P2)) ∧ ((P3) → (P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWZFWVUAVDWQS (P1 P2 P3 : Prop) : (P3) → (P2) → (((P1) ↔ (P3) ∧ (P2))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZ5QG5UVBVFQI (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicT7T5LXDE5WUS (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((((P3) → (P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4UB2S7LKD7V7 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7P4VMALEVM6E (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicTEVUGE4BC52B (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicT6Q6UI2ZKA6R (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNDFIW4KYMVYV (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic3TNLXIT4J4LT (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (¬(P2)) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWCNE5ABPFISL (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P3) → (P1) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKMP7PUMGC7WI (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P3)) ∧ ((P2) → (P1)) ∧ ((P3) → (P1) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicT2NUDEUJ2DD7 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5AHXCUDKUIYD (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAHF5TYLWUN4T (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P3) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7WTFSRG6QWBW (P1 P2 P3 : Prop) : (¬(P1)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYFONIEFLNX4A (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P3)) → ((P2) → (¬(P1)) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNACS6WE5I6RT (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFBZTHO7HZHWT (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P3) → (P2) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYVBQRYXDBRBZ (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicI3DQJTH56BIC (P1 P2 P3 : Prop) : (¬(P2)) → ((((P2) → (P1) → (P3)) ∧ ((P3) → (P2)) ∧ ((P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXQOJDLPTMOJ7 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P2) → (P1) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCWHGSQWQXRQ7 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYQJOQOLHHV3I (P1 P2 P3 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P3) → (P2)) ∧ ((P2) → (P1) → (P3)) ∧ ((P1) → (P2) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6X4LPGK4BAIJ (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEORSNBC7IGRK (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLPSBYM6D73SM (P1 P2 P3 : Prop) : (¬(P2)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBG5G355GBDRN (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJTINVRQPEKBV (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAQEP42RROULG (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5Q76PBUOZFX5 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P2) → (P1)) ∧ ((P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic44LXJA634E5O (P1 P2 P3 : Prop) : (¬(P3)) → ((((P2) → (P3)) ∧ ((P1) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicP5W7WD3R6557 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P2) → (P3)) ∧ ((P3) → (P1) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFV2LFWBCLOWO (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6LDRQV7FJAA5 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOANGXDX5MQHV (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWFCSY5LTMVY4 (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P3) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicGTTHNNUEFQ6E (P1 P2 P3 : Prop) : (¬(P3)) → (P2) → ((P1) → (¬(P3)) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSZXJ64KJLYY4 (P1 P2 P3 P4 : Prop) : (P1) → (P2) → ((((P3) → (P2)) ∧ ((P4) → (P3) → (P1)) ∧ ((P1) → (P2) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQKUOGBVUO4YN (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (P3) → ((P1) → (P2) → (P3) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSIMARXJ2U5FZ (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P3)) → ((P1) → (P2) → (P4) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHCJW77YT22FH (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicW6TVNTFGHH6I (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P4)) → ((P1) → (P2) → (P3) → (P4)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5RDRREGPDRGY (P1 P2 P3 P4 : Prop) : (P1) → (P3) → ((((P2) → (P3)) ∧ ((P4) → (P2) → (P1)) ∧ ((P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDPJCKFJ5PK3S (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicTEYAXXKZ7HJ4 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P1) → (P3) → (P4) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5KWLIOTEXS7A (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2VY7WH4Z3PC5 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P4)) → ((P1) → (P3) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXGS5HABBK3YX (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → ((P1) → (P4) → (P2) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJ54KLJ3CLPXU (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIJ26MKNSFQHJ (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic3OLT7TDJOUCA (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P2) → (P4) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFWRLLQ4LAOT4 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEE4JCWCB7VBZ (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P4)) → ((P2) → (P1) → (P3) → (P4)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicA4B4UX3NDY6X (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P2) → (P4) → (P3) → (P1)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYIQJGPURAYZR (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicE2H5SYUSYDSF (P1 P2 P3 P4 : Prop) : (P2) → (¬(P4)) → ((((P2) → (P1) → (P3)) ∧ ((P2) → (P1) → (P4)) ∧ ((P3) → (P4) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDL7MGXRBHWKG (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2SQ2YRDKP7F7 (P1 P2 P3 P4 : Prop) : (P3) → (P2) → (¬(P4)) → ((P1) → (P3) → (P2) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXNMFIWURJSDA (P1 P2 P3 P4 : Prop) : (P3) → (P4) → ((((P2) → (P1) → (P3)) ∧ ((P2) → (P1) → (P4)) ∧ ((P3) → (P4) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNWOGHX4ZCO42 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (P2) → ((((P3) → (P4) → (P2) → (P1)) ∧ ((P1) → (P2)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2I2ZZXXGPT5M (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P3) → (P2) → (P4) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZYMMWGFEU2BH (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDYFBLI66A5FD (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQA6PLVWN7TXU (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (P3) → ((P4) → (P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIC6WYX7FFY7B (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNIEJQ5TUXVSI (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (P1) → ((P4) → (P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7WQE6H76QIW7 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → ((((P2) → (P3)) ∧ ((P1) → (P3) → (P2)) ∧ ((P4) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQIXLOE244LTL (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYUWVSCAYAYTS (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicK5XH5WZINRTU (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P4) → (P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWPS4JJWWGAEQ (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P4) → (P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVNGKTFJOVX25 (P1 P2 P3 P4 : Prop) : (¬(P1)) → ((((P1) → (P2)) ∧ ((P4) → (P1)) ∧ ((P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMICX4R2MOQQD (P1 P2 P3 P4 : Prop) : (¬(P2)) → ((((P2) → (P1)) ∧ ((P4) → (P2)) ∧ ((P3) → (P2)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJ6X55MKFM7MB (P1 P2 P3 P4 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P4) → (P3) → (P1)) ∧ ((P1) → (P2) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWILOIOGD5TML (P1 P2 P3 P4 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P1) → (P4)) ∧ ((P2) → (P3) → (P4) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5QI7FBEDR457 (P1 P2 P3 P4 : Prop) : (¬(P3)) → ((((P2) → (P1)) ∧ ((P2) → (P3)) ∧ ((P2) → (P4)) ∧ ((P1) → (P3) → (P4) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNOVE4E6IT7FP (P1 P2 P3 P4 : Prop) : (¬(P3)) → ((((P2) → (P3)) ∧ ((P1) → (P3) → (P2)) ∧ ((P4) → (P3) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicB3A2HBCEXQAI (P1 P2 P3 P4 : Prop) : (¬(P3)) → ((((P2) → (P3)) ∧ ((P4) → (P2) → (P1)) ∧ ((P1) → (P3) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicPE5CPNQI6E5V (P1 P2 P3 P4 : Prop) : (¬(P4)) → ((((P2) → (P1)) ∧ ((P2) → (P3)) ∧ ((P2) → (P4)) ∧ ((P1) → (P3) → (P4) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicISUY3U7A2D5D (P1 P2 P3 P4 : Prop) : (¬(P4)) → ((((P4) ∨ (P3)) ∧ ((P1) → (P2)) ∧ ((P2) → (P1)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicECFLC7Y7R4XN (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P3) → (¬(P2)) → ((P1) → (P5) → (P4) → (P3) → (P2)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNS7YNL7F35CO (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P5) → ((((P2) → (P1)) ∧ ((P2) → (P1)) ∧ ((P1) → (P3) → (P2)) ∧ ((P3) → (P1) → (P2)) ∧ ((P1) → (P4) → (P5) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEMO6OAIAHIKJ (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P4) → (¬(P2)) → ((P1) → (P5) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSVG3VOMXIFLB (P1 P2 P3 P4 P5 : Prop) : (P2) → (P3) → (P1) → (¬(P4)) → ((P2) → (P3) → (P5) → (P1) → (P4)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicX2NLH6GIBUDX (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → (P5) → (¬(P3)) → ((P2) → (P4) → (P5) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCUWE2WCPDQDY (P1 P2 P3 P4 P5 : Prop) : (P3) → (P2) → (P5) → (¬(P4)) → ((P1) → (P3) → (P2) → (P5) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIXT576GNHM7G (P1 P2 P3 P4 P5 : Prop) : (P3) → (P4) → ((((P1) → (P3)) ∧ ((P1) → (P2)) ∧ ((P3) → (P4) → (P1)) ∧ ((P5) → (P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEYEP47EUI3K6 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P1) → (P3) → (¬(P5)) → ((P4) → (P1) → (P2) → (P3) → (P5)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicT4OSLZHMGBUQ (P1 P2 P3 P4 P5 : Prop) : (P4) → (P2) → (P3) → (¬(P5)) → ((P4) → (P1) → (P2) → (P3) → (P5)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXU5LNLDXXACK (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P5) → (P1)) ∧ ((P4) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYEMSOUHGIUG7 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P1) → (¬(P5)) → ((P4) → (P2) → (P3) → (P1) → (P5)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLBNUS3INCX6L (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P5) → (¬(P2)) → ((P4) → (P1) → (P3) → (P5) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSCOYA2UEZPUK (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P1) → ((((P4) → (P5) → (P1) → (P3)) ∧ ((P4) → (P5) → (P2) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBIRLIO2HZNH7 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P2) → ((((P4) → (P5) → (P1) → (P3)) ∧ ((P4) → (P5) → (P2) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6FIA6GHAMZEL (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (P1) → ((((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNQCNDUI3BP3A (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (P2) → ((((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic67XSLXA7E6PV (P1 P2 P3 P4 P5 : Prop) : (P5) → (¬(P4)) → ((((P2) → (P3) ∨ (P1)) ∧ ((P5) → (P4) ∨ (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKPOH44IQ3XXS (P1 P2 P3 P4 P5 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P5) → (P1)) ∧ ((P4) → (P3) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicP6SEEQRQNG2X (P1 P2 P3 P4 P5 : Prop) : (¬(P2)) → ((((P1) → (P3)) ∧ ((P1) → (P2)) ∧ ((P3) → (P4) → (P1)) ∧ ((P5) → (P2) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFHVMBJQAZNBS (P1 P2 P3 P4 P5 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P5) → (P1)) ∧ ((P4) → (P3) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYHZ6A5A7DXWU (P1 P2 P3 P4 P5 : Prop) : (¬(P3)) → ((((P1) → (P3)) ∧ ((P1) → (P2)) ∧ ((P3) → (P4) → (P1)) ∧ ((P5) → (P2) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCU3OTMOKG6C2 (P1 P2 P3 P4 P5 : Prop) : (¬(P4)) → ((((P3) → (P4)) ∧ ((P3) → (P5)) ∧ ((P4) → (P2) → (P3)) ∧ ((P1) → (P5) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQKNP45YIRJHU (P1 P2 P3 P4 P5 : Prop) : (¬(P4)) → ((((P3) → (P5)) ∧ ((P3) → (P4)) ∧ ((P5) → (P1) → (P3)) ∧ ((P2) → (P4) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHWHFBNXUA7W7 (P1 P2 P3 P4 P5 : Prop) : (¬(P4)) → ((((P5) → (P4)) ∧ ((P5) → (P3)) ∧ ((P4) → (P1) → (P5)) ∧ ((P2) → (P3) → (P5)))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic3WPHR4RXFRDR (P1 P2 P3 P4 P5 : Prop) : (¬(P5)) → ((((P3) → (P4)) ∧ ((P3) → (P5)) ∧ ((P4) → (P2) → (P1) → (P5) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCPFNERVZF2OG (P1 P2 P3 P4 P5 : Prop) : (¬(P5)) → ((((P3) → (P4)) ∧ ((P3) → (P5)) ∧ ((P4) → (P2) → (P3)) ∧ ((P1) → (P5) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic3Y6D2DJI5WIE (P1 P2 P3 P4 P5 : Prop) : (¬(P5)) → ((((P3) → (P5)) ∧ ((P3) → (P4)) ∧ ((P5) → (P1) → (P3)) ∧ ((P2) → (P4) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic77KKFQWFQEKE (P1 P2 P3 P4 P5 : Prop) : (¬(P5)) → ((((P4) → (P3)) ∧ ((P4) → (P5)) ∧ ((P3) → (P2) → (P1) → (P5) → (P4)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6MCVFZMEVICZ (P1 P2 P3 P4 P5 P6 : Prop) : (P1) → (P4) → (P5) → (¬(P3)) → (¬(P2)) → ((P1) → (P6) → (P4) → (P5) → (¬(P3)) → (P2)) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicRZXETQMVSWNK (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P2) → (P6) → (P7) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P5) → (P1)) ∧ ((P4) → (P3) → (P1)) ∧ ((P2) → (P6) → (P7) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicG2J6RBBCFYJZ (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P3) → (P6) → (P7) → ((((P1) → (P3)) ∧ ((P1) → (P2)) ∧ ((P3) → (P4) → (P1)) ∧ ((P5) → (P2) → (P1)) ∧ ((P3) → (P6) → (P7) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5YTJKNO4HCCC (P1 P2 P3 P4 P5 P6 P7 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P5) → (P1)) ∧ ((P4) → (P3) → (P1)) ∧ ((P2) → (P6) → (P7) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHIYVFJHA66NW (P1 P2 P3 P4 P5 P6 P7 : Prop) : (¬(P2)) → ((((P1) → (P3)) ∧ ((P1) → (P2)) ∧ ((P3) → (P4) → (P1)) ∧ ((P5) → (P2) → (P1)) ∧ ((P3) → (P6) → (P7) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicPACP4EZRGIY2 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P4) → (P3)) ∧ ((P5) → (P1) → (P3)) ∧ ((P2) → (P6) → (P7) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFREB3P35OKOU (P1 P2 P3 P4 P5 P6 P7 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P5) → (P1)) ∧ ((P4) → (P3) → (P1)) ∧ ((P2) → (P6) → (P7) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5M5NXHB3P3OY (P1 P2 P3 P4 P5 P6 P7 : Prop) : (¬(P3)) → ((((P1) → (P3)) ∧ ((P1) → (P2)) ∧ ((P3) → (P4) → (P1)) ∧ ((P5) → (P2) → (P1)) ∧ ((P3) → (P6) → (P7) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5NROYUJ75XQI (P1 P2 P3 P4 P5 P6 P7 P8 : Prop) : (P4) → (P1) → ((((P8) → False) ∧ ((P7) → (P6)) ∧ ((P3) → (P2)) ∧ ((P4) → (P1) → (P5)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5VE62U24LDBI (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P9) → ((((P9) → (P8)) ∧ ((P9) → (P10)) ∧ ((P9) → (P3)) ∧ ((P9) → (P4) → (P5)) ∧ ((P6) → (P7)) ∧ ((P1) → (P2)))) → (P10) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOIS37JTDJG7Z (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P9) → ((((P9) → (P8)) ∧ ((P9) → (P10)) ∧ ((P9) → (P3)) ∧ ((P9) → (P4) → (P5)) ∧ ((P6) → (P7)) ∧ ((P1) → (P2)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6EVPMKMUMNJM (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P9) → ((((P9) → (P8)) ∧ ((P9) → (P10)) ∧ ((P9) → (P3)) ∧ ((P9) → (P4) → (P5)) ∧ ((P6) → (P7)) ∧ ((P1) → (P2)))) → (P8) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5Y3DNIZ7PJOH (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (P9) → (P4) → ((((P9) → (P8)) ∧ ((P9) → (P10)) ∧ ((P9) → (P3)) ∧ ((P9) → (P4) → (P5)) ∧ ((P6) → (P7)) ∧ ((P1) → (P2)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHMHMCJ4SUZI5 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (¬(P2)) → ((((P9) → (P8)) ∧ ((P9) → (P10)) ∧ ((P9) → (P3)) ∧ ((P9) → (P4) → (P5)) ∧ ((P6) → (P7)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicL35XBUOU4PSN (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 : Prop) : (¬(P7)) → ((((P9) → (P8)) ∧ ((P9) → (P10)) ∧ ((P9) → (P3)) ∧ ((P9) → (P4) → (P5)) ∧ ((P6) → (P7)) ∧ ((P1) → (P2)))) → (¬(P6)) := by
  classical
  tauto

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
  TopologyByExample.completelyRegularSpace_of_admitsGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-topological-group-structure-basically-disconnected-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T619 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
  TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-anticompact» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.AnticompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.anticompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-baire» (X : Type _) [TopologicalSpace X] :
    ((BaireSpace (TopologyByExample.AlexandroffDuplicate X))) :=
  TopologyByExample.AlexandroffDuplicate.baireSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-coherent» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.CoherentSpace X)) :=
  TopologyByExample.AlexandroffDuplicate.reflectCoherentSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-coherent-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.UniqueSequentialLimitsSpace X)) :=
  fun _ ↦ TopologyByExample.AlexandroffDuplicate.uniqueSequentialLimitsSpace_of_coherent

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-compact-open-basis» (X : Type _) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (PrespectralSpace X) :=
  TopologyByExample.AlexandroffDuplicate.prespectralSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-core-compact» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.coreCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (TopologyByExample.AlexandroffDuplicate X)) ↔ (Countable X) :=
  TopologyByExample.AlexandroffDuplicate.countable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-countable-chain-condition» (X : Type _) [TopologicalSpace X] :
    ((∀ S : Set (Set (TopologyByExample.AlexandroffDuplicate X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (Countable X)) :=
  fun h ↦ Classical.byContradiction (fun hn ↦ TopologyByExample.AlexandroffDuplicate.not_countableChainCondition hn h)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-discrete» (X : Type _) [TopologicalSpace X] :
    (DiscreteTopology (TopologyByExample.AlexandroffDuplicate X)) ↔ (DiscreteTopology X) :=
  TopologyByExample.AlexandroffDuplicate.discreteTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.AlexandroffDuplicate X)) ↔ (Finite X) :=
  TopologyByExample.AlexandroffDuplicate.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-first-countable» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.AlexandroffDuplicate X)) → (FirstCountableTopology X)) ∧ ((T1Space X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate X))) :=
  ⟨TopologyByExample.AlexandroffDuplicate.reflectFirstCountableTopology, fun _ _ ↦ TopologyByExample.AlexandroffDuplicate.firstCountableTopology⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-kc-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.KCSpace X) :=
  TopologyByExample.AlexandroffDuplicate.kcSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-locally-compact» (X : Type _) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (LocallyCompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.locallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-locally-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (LocallyConnectedSpace X)) :=
  TopologyByExample.AlexandroffDuplicate.locallyConnectedSpace_of_duplicate

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (LocallyPathConnectedSpace X)) :=
  TopologyByExample.AlexandroffDuplicate.locallyPathConnectedSpace_of_duplicate

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-reflects-sober» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.SoberSpace X)) :=
  TopologyByExample.AlexandroffDuplicate.reflectSoberSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T0Space X) :=
  TopologyByExample.AlexandroffDuplicate.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T1Space X) :=
  TopologyByExample.AlexandroffDuplicate.t1Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t2» (X : Type _) [TopologicalSpace X] :
    (T2Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T2Space X) :=
  TopologyByExample.AlexandroffDuplicate.t2Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-well-filtered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
  TopologyByExample.AlexandroffDuplicate.wellFilteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    (ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (ZeroDimensionalSpace X) :=
  TopologyByExample.AlexandroffDuplicate.zeroDimensionalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-b-space» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.BSpace X :=
  TopologyByExample.bSpace_of_alexandrovDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-first-countable» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-locally-compact» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-p-space» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.PSpace X :=
  TopologyByExample.alexandrov_pSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-quasi-sober-implies-scott» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [QuasiSober X] :
    TopologyByExample.ScottTopologySpace X :=
  TopologyByExample.scott_of_alexandrov_quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-t0-implies-t-d» (X : Type _) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] :
    TopologyByExample.TDSpace X :=
  TopologyByExample.tdSpace_of_alexandrovDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-t1-implies-discrete» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-ultraconnected-nonempty-implies-weakly-contractible» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
  TopologyByExample.LocalHomotopy.weak_of_ultraconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-weakly-contractible-implies-pseudocompact» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PseudocompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T489 _ _ inferInstance hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
  TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-door» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.DoorSpace X :=
  TopologyByExample.DoorSpace.of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-has-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
  TopologyByExample.AlmostDiscreteSpace.countableDispersion

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-not-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
  TopologyByExample.AlmostDiscreteSpace.not_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-scattered» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-compact-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
  TopologyByExample.AnticompactSpace.finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-implies-coherent» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.coherentSpace_of_anticompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.anticompact_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-omega-menger-implies-k-menger» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_1 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-kc-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.artinian-implies-quasi-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    QuasiSober X :=
  TopologyByExample.ArtinianSpace.quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.artinian-t1-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T1Space X] :
    Finite X :=
  TopologyByExample.ArtinianSpace.finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.at-least-three-points-implies-nontrivial» (X : Type _) [TopologicalSpace X] (h1 : 3 ≤ Cardinal.mk X) :
    ¬(Subsingleton X) :=
  TopologyByExample.SmallCardinalities.not_subsingleton h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.b-space-implies-c-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    TopologyByExample.CSpace X :=
  TopologyByExample.cSpace_of_bSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.b-space-implies-compact-open-basis» (X : Type _) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    PrespectralSpace X :=
  TopologyByExample.prespectralSpace_of_bSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-hyperconnected-countable-dimensional-implies-separable» (X : Type _) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.separable_of_baire_preirreducible_countableDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-hyperconnected-countable-dimensional-t1-implies-subsingleton» (X : Type _) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [T1Space X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_baire_preirreducible_t1_countableDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-locally-countable-t1-implies-isolated-point» (X : Type _) [TopologicalSpace X] [T1Space X] [BaireSpace X] [TopologyByExample.LocallyCountableSpace X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
  TopologyByExample.isolated_of_baire_locallyCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-nonempty-implies-second-category» (X : Type _) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
  TopologyByExample.not_isMeagre_univ_of_baireSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.basically-disconnected-completely-regular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.SatC.zeroDimensional_of_basicallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.basically-disconnected-connected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.SatH.stronglyConnected_of_basicallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.basically-disconnected-fully-normal-implies-has-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.HasCountableDispersionSet X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T627 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.basically-disconnected-implies-cozero-complemented» (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
  TopologyByExample.basicallyDisconnected_cozeroComplemented

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.basically-disconnected-k-omega-3-space-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallyDisconnectedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T812 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.BiconnectedSpace.wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.bihomogeneous-implies-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  TopologyByExample.PolishSpaces.bihomogeneous_homogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-d-space-implies-scott» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.ScottTopologySpace X :=
  TopologyByExample.scottTopologySpace_of_cSpace_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-d-space-implies-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.soberSpace_of_cSpace_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-implies-basically-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
  TopologyByExample.SatF.basicallyDisconnected_of_cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-implies-lc» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyContractibleSpace (X) :=
  TopologyByExample.LocalHomotopy.lc_of_cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.locallyCompactSpace_of_cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.SatF.locallyConnectedSpace_of_cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-implies-open-path-components» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
  TopologyByExample.SatM.openPathComponents_of_cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-t1-implies-van-douwen-d-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] [T1Space X] :
    TopologyByExample.VanDouwenDSpace (X) :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T160 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-aleph-one-implies-uncountable» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    ¬(Countable X) :=
  TopologyByExample.CardinalityAlephOne.not_countable h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
  TopologyByExample.cardinalityContinuum_not_less h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X : Type _) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.SizeTwoGapResolutions.hasClosedPoint_of_closedDiscreteContinuum h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X : Type _) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-alexandrov» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) :=
  TopologyByExample.ClosedExtension.instAlexandrovDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-alexandrov-reflection» (X : Type _) [TopologicalSpace X] :
    ((AlexandrovDiscrete (TopologyByExample.ClosedExtension X)) → (AlexandrovDiscrete X)) :=
  fun h ↦ TopologyByExample.ClosedExtension.alexandrovDiscrete_iff.1 h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-b-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.BSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.BSpace X) :=
  TopologyByExample.ClosedExtension.bSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-baire» (X : Type _) [TopologicalSpace X] :
    ((BaireSpace (TopologyByExample.ClosedExtension X))) :=
  TopologyByExample.ClosedExtension.baireSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-c-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CSpace X) :=
  TopologyByExample.ClosedExtension.cSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-cardinality-at-most-2-to-c» (X : Type _) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.ClosedExtension X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_closedExtension_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-coherent» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoherentSpace X) :=
  TopologyByExample.ClosedExtension.coherentSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CompactSpace X) :=
  TopologyByExample.ClosedExtension.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-compact-open-basis» (X : Type _) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.ClosedExtension X)) ↔ (PrespectralSpace X) :=
  TopologyByExample.ClosedExtension.prespectralSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-core-compact» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
  TopologyByExample.ClosedExtension.coreCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (TopologyByExample.ClosedExtension X)) ↔ (Countable X) :=
  TopologyByExample.ClosedExtension.countable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countable-dimensional» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
  TopologyByExample.ClosedExtension.countableDimensional_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countably-compact» (X : Type _) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CountablyCompactSpace X) :=
  TopologyByExample.ClosedExtension.countablyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-d-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.DSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.DSpace X) :=
  TopologyByExample.ClosedExtension.dSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.ClosedExtension X)) ↔ (Finite X) :=
  TopologyByExample.ClosedExtension.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.ClosedExtension.firstCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-has-generic-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasGenericPoint (TopologyByExample.ClosedExtension X))) :=
  TopologyByExample.ClosedExtension.hasGenericPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (HereditarilyLindelofSpace X) :=
  TopologyByExample.ClosedExtension.lindelof_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-lindelof» (X : Type _) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (LindelofSpace X) :=
  TopologyByExample.ClosedExtension.lindelofSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-locally-compact» (X : Type _) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (LocallyCompactSpace X) :=
  TopologyByExample.ClosedExtension.locallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.ClosedExtension X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-markov-rothberger» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .current (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .one .current X) :=
  TopologyByExample.SatX3.wins_closedExtension_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-noetherian» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
  TopologyByExample.ClosedExtension.noetherianSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
  fun h ↦ by
  by_contra hX
  exact TopologyByExample.ClosedExtension.not_injectivelyPathConnectedSpace_of_not_totallyPathDisconnected hX h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-kc-space» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.KCSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-locally-arc-connected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_locallyInjectivelyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-t1» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-t2» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-zero-dimensional» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-path-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.ClosedExtension.scatteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-scott» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (TopologyByExample.DSpace X) → (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension X))) :=
  ⟨fun h ↦ @TopologyByExample.ClosedExtension.scottTopologySpace_of_closedExtension X _ h, fun h₁ h₂ ↦ @TopologyByExample.ClosedExtension.scottTopologySpace_of_dSpace X _ h₁ h₂⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.ClosedExtension.secondCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-separable» (X : Type _) [TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-sober» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.SoberSpace X) :=
  TopologyByExample.ClosedExtension.soberSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-t-d» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.TDSpace X) :=
  TopologyByExample.ClosedExtension.tdSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.ClosedExtension X)) ↔ (T0Space X) :=
  TopologyByExample.ClosedExtension.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-ultraconnected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.UltraconnectedSpace X) :=
  TopologyByExample.ClosedExtension.ultraconnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-well-filtered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
  TopologyByExample.ClosedExtension.wellFilteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-baire» (X : Type _) [TopologicalSpace X] :
    (BaireSpace (TopologyByExample.CofinitePoint X)) ↔ (BaireSpace X) :=
  TopologyByExample.CofinitePoint.baireSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-coherent» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.CoherentSpace X)) :=
  TopologyByExample.CofinitePoint.reflectCoherentSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-coherent-kc-implies-anticompact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace X) → (TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.AnticompactSpace X)) :=
  fun _ ↦ TopologyByExample.CofinitePoint.anticompact_of_coherent

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.CofinitePoint X))) :=
  TopologyByExample.CofinitePoint.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-compact-open-basis» (X : Type _) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.CofinitePoint X)) ↔ (PrespectralSpace X) :=
  TopologyByExample.CofinitePoint.prespectralSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-connected» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (Finite X) ∨ (PreconnectedSpace (TopologyByExample.CofinitePoint X))) ∧ ((T1Space X) → (TopologyByExample.HasIsolatedPoint X) ∨ (PreconnectedSpace (TopologyByExample.CofinitePoint X))) :=
  ⟨fun _ ↦ or_iff_not_imp_left.mpr (fun hn ↦ by have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.preconnected), fun _ ↦ or_iff_not_imp_left.mpr TopologyByExample.CofinitePoint.preconnected_of_no_isolated⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-core-compact» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
  TopologyByExample.CofinitePoint.coreCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (TopologyByExample.CofinitePoint X)) ↔ (Countable X) :=
  TopologyByExample.CofinitePoint.countable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.CofinitePoint X)) ↔ (Finite X) :=
  TopologyByExample.CofinitePoint.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
  TopologyByExample.CofinitePoint.rank_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-first-countable» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.CofinitePoint X)) → (FirstCountableTopology X)) ∧ ((T1Space X) → (FirstCountableTopology (TopologyByExample.CofinitePoint X)) → (Countable X)) ∧ ((Countable X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.CofinitePoint X))) :=
  ⟨TopologyByExample.CofinitePoint.reflectFirstCountable, fun _ _ ↦ TopologyByExample.CofinitePoint.countable_of_firstCountable, fun _ _ ↦ TopologyByExample.CofinitePoint.firstCountable⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-kc» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace (TopologyByExample.CofinitePoint X)) → (DiscreteTopology X)) ∧ ((DiscreteTopology X) → (TopologyByExample.KCSpace (TopologyByExample.CofinitePoint X))) :=
  ⟨TopologyByExample.CofinitePoint.kcSpace_iff.mp, TopologyByExample.CofinitePoint.kcSpace_iff.mpr⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-locally-compact» (X : Type _) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.CofinitePoint X)) ↔ (LocallyCompactSpace X) :=
  TopologyByExample.CofinitePoint.locallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-noetherian» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
  TopologyByExample.CofinitePoint.noetherian_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-p-space-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.PSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.PSpace X)) :=
  fun _ ↦ TopologyByExample.CofinitePoint.pSpace_reflect

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-sequential» (X : Type _) [TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.CofinitePoint X)) ↔ (SequentialSpace X) :=
  TopologyByExample.CofinitePoint.sequential_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-sober» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.SoberSpace X) :=
  TopologyByExample.CofinitePoint.soberSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.CofinitePoint X)) ↔ (T0Space X) :=
  TopologyByExample.CofinitePoint.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (TopologyByExample.CofinitePoint X)) ↔ (T1Space X) :=
  TopologyByExample.CofinitePoint.t1Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cofinite-point-t2» (X : Type _) [TopologicalSpace X] :
    ((T2Space (TopologyByExample.CofinitePoint X)) → (DiscreteTopology X)) ∧ ((DiscreteTopology X) → (T2Space (TopologyByExample.CofinitePoint X))) :=
  ⟨TopologyByExample.CofinitePoint.t2Space_iff.mp, TopologyByExample.CofinitePoint.t2Space_iff.mpr⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-k-omega-1-space» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
  TopologyByExample.CompactTests.compact_omega

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-paracompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-open-basis-implies-locally-compact» (X : Type _) [TopologicalSpace X] [PrespectralSpace X] :
    LocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-open-basis-regular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [PrespectralSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X : Type _) [TopologicalSpace X] [PrespectralSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.SecondScott.soberSpace_of_compactOpenBasis

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-scattered-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T0Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.hasClosedPoint_of_compactSpace_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-countable-implies-scattered» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.CompactHausdorff.compact_t2_countable_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-implies-normal» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
  TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    ContractibleSpace X :=
  TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X : Type _) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [Nonempty X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h5

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.complete-linearly-orderable-implies-compact» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_exists_completeLinearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-implies-baire» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-core-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.SatQ.weaklyLocallyCompact_of_completelyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-d-space-implies-sober» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.CompletelyNormalDSpaceSober.soberSpace_of_completelyNormal_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-implies-coherent» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.CompletelyNormalSpace.coherentSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-implies-regular» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensional_of_completelyRegular_strong

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-countable-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [Countable X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-locally-path-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    Subsingleton X :=
  TopologyByExample.PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-totally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-implies-weakly-contractible» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
  TopologyByExample.LocalHomotopy.weakContractible_of_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-linearly-orderable-implies-completely-metrizable» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
  by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.core-compact-hereditarily-paracompact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.SatQ.locallyCompact_of_hereditarilyParacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.core-compact-lindelof-implies-sigma-relatively-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [LindelofSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
  TopologyByExample.SatE.coreCompact_lindelof_sigmaRelative

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.core-compact-paracompact-implies-locally-relatively-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [ParacompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
  TopologyByExample.SatQ.locallyRelativelyCompact_of_paracompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.core-compact-t1-p-space-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [TopologyByExample.CoreCompactSpace X] :
    DiscreteTopology X :=
  TopologyByExample.PSpace.discreteTopology_of_coreCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
  TopologyByExample.CompactHausdorff.corsonCompact_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-embeds-in-w-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
  TopologyByExample.PointGames.corson_group

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
  TopologyByExample.CompactHausdorff.corsonCompact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-arc-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_countable_of_injectivelyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-c-space-d-space-implies-b-space» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.BSpace X :=
  TopologyByExample.bSpace_of_countable_of_cSpace_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-c-space-implies-second-countable» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.CSpace X] :
    SecondCountableTopology X :=
  TopologyByExample.secondCountableTopology_of_countable_of_cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-chain-condition-discrete-implies-countable» (X : Type _) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
  TopologyByExample.countable_of_ccc_of_discreteTopology h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-coherent-core-compact-d-space-implies-compact-open-basis» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    PrespectralSpace X :=
  TopologyByExample.CountableCoherentCore.prespectralSpace_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-core-compact-scott-implies-second-countable» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ScottTopologySpace X] :
    SecondCountableTopology X :=
  TopologyByExample.CountableScott.secondCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-discrete-implies-ordinal-space» (X : Type _) [TopologicalSpace X] [Countable X] [DiscreteTopology X] :
    TopologyByExample.OrdinalTopologySpace X :=
  TopologyByExample.OrdinalTopologySpace.of_countable_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-discrete-implies-topological-manifold» (X : Type _) [TopologicalSpace X] [Countable X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Manifold false X :=
  TopologyByExample.LocalModels.discrete_manifold

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-endomorphisms-implies-pseudocompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    TopologyByExample.PseudocompactSpace X :=
  TopologyByExample.CountableEndomorphisms.pseudocompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-extent-van-douwen-d-space-implies-lindelof» (X : Type _) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    LindelofSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k5_1 _ _ h1 h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-first-countable-implies-second-countable» (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] [TopologyByExample.ScottTopologySpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.CountableScott.locallyCompactSpace_of_firstCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-cardinality-less-than-c» (X : Type _) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
  TopologyByExample.countable_cardinalityLessThanContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-countable-dimensional» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableDimensionalSpace X :=
  TopologyByExample.countableDimensionalSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-lindelof» (X : Type _) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-locally-countable» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.LocallyCountableSpace X :=
  TopologyByExample.LocallyCountableSpace.of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-omega-rothberger» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k3_1 _ _ inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-separable» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [Countable X] :
    SigmaCompactSpace X :=
  TopologyByExample.sigmaCompactSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.countable_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-infinite-implies-countably-infinite» (X : Type _) [TopologicalSpace X] [Countable X] (h2 : ¬(Finite X)) :
    Cardinal.mk X = Cardinal.aleph0 :=
  TopologyByExample.cardinalityAleph0_of_countable_not_finite h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X : Type _) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] :
    SecondCountableTopology X :=
  TopologyByExample.secondCountableTopology_of_countable_of_locallyCompact_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-locally-compact-t2-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_countable_of_locallyCompact_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-not-discrete-not-cdh» (X : Type _) [TopologicalSpace X] [Countable X] (h2 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
  TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-b-space» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.BSpace (ℕ → X)) → (TopologyByExample.BSpace X)) ∧ ((TopologyByExample.BSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.BSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.BSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.BSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.bSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-baire-reflection» (X : Type _) [TopologicalSpace X] :
    ((BaireSpace (ℕ → X)) → (BaireSpace X)) :=
  fun _ ↦ TopologyByExample.Factors.Power.baire

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-c-space» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.CSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.CSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.CSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.cSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (ℕ → X)) ↔ (CompactSpace X) :=
  TopologyByExample.compactSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-compact-open-basis» (X : Type _) [TopologicalSpace X] :
    ((PrespectralSpace (ℕ → X)) → (PrespectralSpace X)) ∧ ((PrespectralSpace (ℕ → X)) → (CompactSpace X)) ∧ ((PrespectralSpace X) → (CompactSpace X) → (PrespectralSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.prespectralSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-completely-metrizable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-core-compact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CoreCompactSpace (ℕ → X)) → (TopologyByExample.CoreCompactSpace X)) ∧ ((TopologyByExample.CoreCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CoreCompactSpace X) → (CompactSpace X) → (TopologyByExample.CoreCompactSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.coreCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-d-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.DSpace (ℕ → X)) ↔ (TopologyByExample.DSpace X) :=
  TopologyByExample.dSpace_countablePower_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.firstCountableTopology_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-indiscrete» (X : Type _) [TopologicalSpace X] :
    ((IndiscreteTopology X) → (IndiscreteTopology (ℕ → X))) ∧ ((TopologyByExample.PSpace (ℕ → X)) → (IndiscreteTopology X)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → X)) → (IndiscreteTopology X)) :=
  ⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-kc-space» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace (ℕ → X)) → (TopologyByExample.KCSquare X)) ∧ ((TopologyByExample.KCSquare X) → (TopologyByExample.KCSpace (ℕ → X))) :=
  ⟨TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.1, TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-kc-space-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace (ℕ → X)) → (TopologyByExample.KCSpace X)) :=
  fun _ ↦ TopologyByExample.Factors.Power.kc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((LocallyCompactSpace (ℕ → X)) → (LocallyCompactSpace X)) ∧ ((LocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((LocallyCompactSpace X) → (CompactSpace X) → (LocallyCompactSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (ℕ → X)) → (LocallyPathConnectedSpace X)) ∧ ((LocallyPathConnectedSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((LocallyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-not-cds-of-not-td» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet (ℕ → X)) → (TotallyDisconnectedSpace X)) ∧ ((TopologyByExample.EmbeddableInRealLine (ℕ → X)) → (TotallyDisconnectedSpace X)) :=
  ⟨fun h ↦ Classical.byContradiction fun hntd ↦ TopologyByExample.PolishSpaces.piNat_not_hasCountableDispersionSet_of_not_totallyDisconnected hntd h, fun h ↦ Classical.byContradiction fun hntd ↦ TopologyByExample.PolishSpaces.piNat_not_embeddableInRealLine_of_not_totallyDisconnected hntd h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-regular» (X : Type _) [TopologicalSpace X] :
    (RegularSpace (ℕ → X)) ↔ (RegularSpace X) :=
  TopologyByExample.regularSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-scott» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (FirstCountableTopology X) → (TopologyByExample.CSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ScottTopologySpace (ℕ → X))) :=
  ⟨TopologyByExample.scott_of_countablePower, TopologyByExample.ultraconnected_of_scott_countablePower, TopologyByExample.scott_countablePower_of_firstCountable_cSpace⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.secondCountableTopology_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-sigma-compact» (X : Type _) [TopologicalSpace X] :
    ((SigmaCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (SigmaCompactSpace (ℕ → X))) :=
  ⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-sober» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (ℕ → X)) ↔ (TopologyByExample.SoberSpace X) :=
  TopologyByExample.soberSpace_countablePower_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t-d» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.TDSpace (ℕ → X)) → (T1Space X)) ∧ ((T1Space X) → (TopologyByExample.TDSpace (ℕ → X))) :=
  ⟨TopologyByExample.tdSpace_countablePower_iff.mp, TopologyByExample.tdSpace_countablePower_iff.mpr⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (ℕ → X)) ↔ (T0Space X) :=
  TopologyByExample.t0Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (ℕ → X)) ↔ (T1Space X) :=
  TopologyByExample.t1Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t2» (X : Type _) [TopologicalSpace X] :
    (T2Space (ℕ → X)) ↔ (T2Space X) :=
  TopologyByExample.t2Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-well-filtered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (ℕ → X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
  TopologyByExample.wellFilteredSpace_countablePower_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X) :=
  TopologyByExample.zeroDimensionalSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-scott-implies-sequential» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.ScottTopologySpace X] :
    SequentialSpace X :=
  TopologyByExample.ScottCompleteLattice.sequential_of_countable_scott

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-strongly-choquet-t1-implies-scattered» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.StronglyChoquetSpace X] [T1Space X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.StronglyChoquetSpace.scattered_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-implies-gdelta-diagonal» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] :
    IsGδ (Set.diagonal X) :=
  TopologyByExample.gdeltaDiagonal_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-implies-metacompact» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.MetacompactSpace X :=
  TopologyByExample.metacompactSpace_of_countable_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] [NormalSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-second-category-implies-isolated-point» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) :
    TopologyByExample.HasIsolatedPoint X :=
  TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-unique-sequential-limits-implies-well-filtered» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.wellFilteredSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    PrespectralSpace X :=
  TopologyByExample.prespectralSpace_of_countable_of_wellFiltered_of_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.OpenProblemTheorems.firstCountableTopology_of_countable_wellFiltered_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-zero-dimensional-implies-ultranormal» (X : Type _) [TopologicalSpace X] [Countable X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T786 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-implies-pseudocompact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-regular-gdelta-points-implies-first-countable» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
  TopologyByExample.firstCountable_of_countablyCompact_of_gdeltaPoints h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-regular-implies-baire» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-infinite-kc-space-implies-not-weakly-contractible» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) [TopologyByExample.KCSpace X] :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.T135 _ _ h1 inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-paracompact-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-d-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.DSpace X :=
  TopologyByExample.CutPointSpace.dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-not-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    ¬(CompactSpace X) :=
  TopologyByExample.CutPointSpace.not_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-not-hyperconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    ¬(PreirreducibleSpace X) :=
  TopologyByExample.CutPointSpace.not_preirreducible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-t-d» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.TDSpace X :=
  TopologyByExample.CutPointSpace.td

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    T0Space X :=
  TopologyByExample.ForbiddenTriples.t0Space_of_cutPointSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.CWComplexes.cw_compact_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-compact-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CWComplexes.cw_compact_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
  TopologyByExample.CWComplexes.cw_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-omega-rothberger-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T246 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.d-space-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.DSpace X] :
    T0Space X :=
  TopologyByExample.t0Space_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-compact-implies-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] :
    Finite X :=
  finite_of_compact_of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [Finite X] :
    TopologyByExample.HasCofiniteTopology X :=
  TopologyByExample.HasCofiniteTopology.of_finite_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-completely-metrizable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
  TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-door» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
  TopologyByExample.DoorSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
  TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-fully-t4» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FullyT4Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.discrete_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-locally-connected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    LocallyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-locally-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
  TopologyByExample.LocallyFiniteSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-locally-n-euclidean» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Fixed false X :=
  TopologyByExample.LocalModels.discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-metrizable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-scattered» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-strongly-2-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-toronto» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
  TopologyByExample.TorontoSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-van-douwen-d-space» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.VanDouwenDSpace (X) :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-indiscrete-implies-subsingleton» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] :
    Subsingleton X :=
  subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dispersion-point-implies-biconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.door-implies-coherent» (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.DoorSpace.coherent

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.door-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.DoorSpace.wellFiltered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.eberlein-compact-implies-corson-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
  TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.eberlein-compact-lc-implies-locally-arc-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T307 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    SecondCountableTopology X :=
  TopologyByExample.embeddableInRealLine_secondCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeds-in-w-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
  TopologyByExample.EmbedsInWGroup.completelyRegular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-cantor-bendixson-rank-implies-scattered» (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-alexandrov» (X : Type _) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
  Finite.toAlexandrovDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-anticompact» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.AnticompactSpace.of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-baire» (X : Type _) [TopologicalSpace X] [Finite X] :
    BaireSpace X :=
  TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-compact» (X : Type _) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
  Finite.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.finite_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-countable» (X : Type _) [TopologicalSpace X] [Finite X] :
    Countable X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-countable-endomorphisms» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
  TopologyByExample.countableEndomorphisms_of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-noetherian» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologicalSpace.NoetherianSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [Finite X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-scott» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.ScottTopologySpace X :=
  TopologyByExample.finite_scottTopologySpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-second-countable» (X : Type _) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-well-filtered» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.finite_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-t0-implies-scattered» (X : Type _) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-t0-implies-sober» (X : Type _) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.soberSpace_of_finite_of_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.CoherentFirstLocal.locallyCompactSpace_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-implies-countable-pi-character» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.CountablePiCharacter X :=
  TopologyByExample.CountablePiCharacter.of_first

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-locally-connected-t1-biconnected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [LocallyConnectedSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_firstCountable_locallyConnected_t1_biconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-regular-k-menger-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [RegularSpace X] (h3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.ForbiddenTriples.weaklyLocallyCompact_of_kMenger _ h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
  TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
  TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-well-filtered-implies-quasi-sober» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WellFilteredSpace X] :
    QuasiSober X :=
  TopologyByExample.OpenProblems.Solutions.TbeOp4890.quasiSober_of_firstCountable_of_wellFiltered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X : Type _) [TopologicalSpace X] [T0Space X] [FirstCountableTopology X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.OpenProblemTheorems.soberSpace_of_firstCountable_of_wellFiltered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
  TopologyByExample.PolishSpaces.fixedPointProperty_preconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
  TopologyByExample.fixedPointProperty_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fully-t4-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.FullyT4Space.countablyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fully-t4-t1-implies-fully-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
  TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.functionally-hausdorff-implies-urysohn» (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.gdelta-diagonal-ultraparacompact-implies-kc-space» (X : Type _) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.KCSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T279 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-cofinite-topology-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
  TopologyByExample.HasCofiniteTopology.t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-dispersion-point-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.hasDispersionPoint_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-focal-point-implies-markov-rothberger» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
  TopologyByExample.HasFocalPoint.markovRothberger

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-generic-point-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    PreirreducibleSpace X :=
  TopologyByExample.HasGenericPoint.hyperconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-generic-point-implies-strongly-choquet» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologyByExample.StronglyChoquetSpace X :=
  TopologyByExample.StronglyChoquetSpace.generic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
  TopologyByExample.PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X : Type _) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
  TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
  TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-c-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-ultraconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-lindelof-implies-lindelof» (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-paracompact-implies-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] :
    CompletelyNormalSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-hfpp-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    T0Space X :=
  TopologyByExample.HomeoGroups.t0_of_homogeneous_hfpp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [SigmaCompactSpace X] [T2Space X] [BaireSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.PolishSpaces.homogeneous_sigmaCompact_t2_baire_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
  TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-locally-relatively-compact-implies-compact» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-second-category-implies-baire» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬ IsMeagre (Set.univ : Set X)) :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_preirreducible_not_meagre h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_hyperconnected_t1_sober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-t2-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T2Space X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-compact» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_indiscreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-noetherian» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
  TopologyByExample.indiscrete_noetherianSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-path-connected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-second-countable» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KOmega true X :=
  TopologyByExample.CompactTests.omega_strong h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.k-omega-3-space-sequentially-compact-implies-core-compact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [SeqCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T560 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.k1-space-anticompact-t1-implies-discrete» (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    DiscreteTopology X :=
  TopologyByExample.CompactTests.anticompact_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] [PrespectralSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_kcSpace_of_prespectral

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-coherent» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.coherentSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
  TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.wellFilteredSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lc-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    LocallyPathConnectedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_2 _ _ h1 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lc-totally-disconnected-implies-proximal» (X : Type _) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.ProximalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T636 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lc-zero-dimensional-implies-locally-pseudometrizable» (X : Type _) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T296 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-implies-countable-extent» (X : Type _) [TopologicalSpace X] [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.countableExtent_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-implies-weakly-lindelof» (X : Type _) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
  TopologyByExample.WeaklyLindelofSpace.of_lindelof

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
  TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-ccc-implies-first-countable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-connected-implies-locally-connected» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-completely-normal» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
  by obtain ⟨o, h⟩ := h1; exact @OrderTopology.completelyNormalSpace X o _ h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-t2» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
  TopologyByExample.t2Space_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-compact-implies-core-compact» (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
  TopologyByExample.coreCompactSpace_of_locallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-compact-well-filtered-implies-baire» (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] [TopologyByExample.WellFilteredSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_locallyCompact_of_wellFiltered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
  TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyCompactSpace X :=
  by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    AlexandrovDiscrete X :=
  TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ExtremallyDisconnected X :=
  TopologyByExample.LocalBaseBounds.extremallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
  TopologyByExample.LocalBaseBounds.sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-countable-t1-implies-gdelta-points» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  TopologyByExample.gdeltaPoints_of_locallyCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-finite-implies-quasi-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    QuasiSober X :=
  TopologyByExample.LocallyFiniteSpace.quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-half-line-implies-locally-compact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    LocallyCompactSpace X :=
  TopologyByExample.LocalModels.half_compact h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-hausdorff-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    T1Space X :=
  TopologyByExample.LocallyHausdorffSpace.t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-metrizable-implies-locally-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
  TopologyByExample.LocallyMetrizableSpace.locally_hausdorff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-n-euclidean-scattered-implies-b-space» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.BSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T481 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-one-euclidean-implies-locally-connected» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_charts h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-one-euclidean-implies-locally-half-line» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
  TopologyByExample.halfLineCharts_of_line h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-path-connected-implies-locally-connected» (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-path-connected-implies-open-path-components» (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
  TopologyByExample.LocalHomotopy.paths_of_local

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-pseudometrizable-implies-quasi-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    QuasiSober X :=
  TopologyByExample.LocallyPseudoMetrizableSpace.quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metacompact-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-regular» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-t2» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-connected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.NoetherianValues.stronglyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-has-countable-dispersion-set-implies-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    Countable X :=
  TopologyByExample.HasCountableDispersionSet.countable_of_noetherianSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-basically-disconnected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
  TopologyByExample.basicallyDisconnected_noetherian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-ccc» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.SizeTwoGapResolutions.countableChainCondition_of_noetherian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-coherent» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.coherentSpace_of_noetherianSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-compact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    CompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-compact-open-basis» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    PrespectralSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.compactOpen_of_noetherian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-kc-implies-finite» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.KCSpace X] :
    Finite X :=
  TopologyByExample.finite_of_noetherian_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-quasi-sober-implies-separable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [QuasiSober X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.noetherian_quasiSober_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-scattered-implies-finite» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.ScatteredSpace X] :
    Finite X :=
  TopologyByExample.NoetherianValues.finite_of_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-second-countable-t0-implies-countable» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologicalSpace.NoetherianSpace X] [SecondCountableTopology X] :
    Countable X :=
  TopologyByExample.countable_of_noetherian_of_secondCountable_of_t0

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-unique-sequential-limits-implies-finite» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    Finite X :=
  TopologyByExample.NoetherianValues.finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-well-filtered-implies-quasi-sober» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.WellFilteredSpace X] :
    QuasiSober X :=
  TopologyByExample.noetherian_wellFiltered_quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasDispersionPoint X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.LocalHomotopy.noEulerZero_of_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-paracompact-implies-fully-t4» (X : Type _) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
  TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.omega-rothberger-implies-omega-menger» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
  TopologyByExample.CoverGames.Wins.finite h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.omega-rothberger-topological-manifold-implies-scott» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.ScottTopologySpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T608 _ _ h1 hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-baire» (X : Type _) [TopologicalSpace X] :
    ((BaireSpace X) → (BaireSpace (OnePoint X))) :=
  TopologyByExample.onePoint_baireSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (OnePoint X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-completely-regular-iff» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyRegularSpace (OnePoint X))) :=
  ⟨fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.completelyRegularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-core-compact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CoreCompactSpace (OnePoint X)) → (TopologyByExample.CoreCompactSpace X)) ∧ ((CompactSpace X) → (TopologyByExample.CoreCompactSpace X) → (TopologyByExample.CoreCompactSpace (OnePoint X))) ∧ ((TopologyByExample.KCSpace X) → (TopologyByExample.CoreCompactSpace X) → (TopologyByExample.CoreCompactSpace (OnePoint X))) :=
  ⟨TopologyByExample.coreCompactSpace_of_onePoint, fun _ _ ↦ TopologyByExample.coreCompactSpace_onePoint_of_compact, fun _ _ ↦ TopologyByExample.coreCompactSpace_onePoint_of_kc⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (OnePoint X)) ↔ (Countable X) :=
  TopologyByExample.countable_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable-chain-condition» (X : Type _) [TopologicalSpace X] :
    (∀ S : Set (Set (OnePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  TopologyByExample.ccc_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X : Type _) [TopologicalSpace X] :
    ((Countable X) → (DiscreteTopology X) → (∃ o : LinearOrder (OnePoint X), @OrderTopology (OnePoint X) _ o.toPreorder)) :=
  fun _ _ ↦ TopologyByExample.CompactHausdorff.onePoint_countable_discrete_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-domain-transfers» (X : Type _) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.SoberSpace (OnePoint X))) ∧ ((T2Space X) → (TopologyByExample.WellFilteredSpace (OnePoint X))) ∧ ((T2Space X) → (TopologyByExample.CoherentSpace (OnePoint X))) ∧ ((T2Space X) → (FirstCountableTopology X) → (TopologyByExample.KCSpace (OnePoint X))) ∧ ((LocallyCompactSpace (OnePoint X)) → (LocallyCompactSpace X)) ∧ ((BaireSpace (OnePoint X)) → (BaireSpace X)) :=
  ⟨fun h ↦ @TopologyByExample.OnePoint.soberSpace_of_t2 X _ h, fun h ↦ @TopologyByExample.OnePoint.wellFilteredSpace_of_t2 X _ h, fun h ↦ @TopologyByExample.OnePoint.coherentSpace_of_t2 X _ h, fun h₁ h₂ ↦ @TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable X _ h₁ h₂, fun h ↦ @TopologyByExample.OnePoint.locallyCompactSpace_of_onePoint X _ h, fun h ↦ @TopologyByExample.OnePoint.baireSpace_of_onePoint X _ h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (OnePoint X)) ↔ (Finite X) :=
  TopologyByExample.OnePoint.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] :
    ((T2Space X) → (WeaklyLocallyCompactSpace X) → (TopologyByExample.HereditarilyParacompactSpace X) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint X))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (OnePoint X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
  ⟨fun _ _ _ ↦ TopologyByExample.CompactHausdorff.onePoint_hereditarilyParacompact_of_locallyCompact_t2, fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_hereditarilyParacompact_reflection⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint X))) :=
  fun h ↦ @TopologyByExample.uniqueSequentialLimitsSpace_onePoint_of_kcSpace X _ h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-locally-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (OnePoint X)) → (LocallyConnectedSpace X)) :=
  fun _ ↦ TopologyByExample.locallyConnectedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (OnePoint X)) → (LocallyPathConnectedSpace X)) :=
  fun _ ↦ TopologyByExample.locallyPathConnectedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-noetherian-reflects» (X : Type _) [TopologicalSpace X] :
    ((TopologicalSpace.NoetherianSpace (OnePoint X)) → (TopologicalSpace.NoetherianSpace X)) :=
  TopologyByExample.onePoint_noetherianSpace_reflects

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-discrete» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology (OnePoint X)) → (CompactSpace X)) :=
  fun h ↦ by_contra fun hc ↦ TopologyByExample.not_discreteTopology_onePoint_of_not_compactSpace hc h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-first-countable» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (FirstCountableTopology (OnePoint X)) → (LindelofSpace X)) :=
  fun _ hfc ↦ by_contra fun hnl ↦ TopologyByExample.CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnl hfc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-ordinal-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.OrdinalTopologySpace (OnePoint X) :=
  TopologyByExample.OrdinalTopologySpace.onePoint inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-polish-clauses» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.NowhereLocallyCompactSpace (OnePoint X)) → False) ∧ ((TopologyByExample.HasCountableDispersionSet X) → (TopologyByExample.HasCountableDispersionSet (OnePoint X))) ∧ ((TopologyByExample.CountableDimensionalSpace X) → (TopologyByExample.CountableDimensionalSpace (OnePoint X))) ∧ ((DiscreteTopology X) → (Countable X) → (TopologyByExample.EmbeddableInRealLine (OnePoint X))) :=
  ⟨TopologyByExample.PolishSpaces.onePoint_not_nowhereLocallyCompact, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_hasCountableDispersionSet, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_countableDimensional, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.onePoint_embeddableInRealLine_of_discrete_countable⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-regular-iff» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (RegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (RegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (RegularSpace (OnePoint X))) :=
  ⟨fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.regularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (OnePoint X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.scatteredSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-second-countable» (X : Type _) [TopologicalSpace X] :
    ((SecondCountableTopology (OnePoint X)) → (SecondCountableTopology X)) :=
  fun _ ↦ TopologyByExample.secondCountableTopology_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (OnePoint X)) ↔ (T0Space X) :=
  TopologyByExample.t0Space_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (OnePoint X)) ↔ (T1Space X) :=
  TopologyByExample.t1Space_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t2» (X : Type _) [TopologicalSpace X] :
    ((T2Space (OnePoint X)) → (T2Space X)) ∧ ((T2Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T2Space (OnePoint X))) :=
  ⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-totally-path-disconnected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  TopologyByExample.CoreOnePointTransfers.totallyPathDisconnectedSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    ((ZeroDimensionalSpace (OnePoint X)) → (ZeroDimensionalSpace X)) :=
  fun _ ↦ TopologyByExample.zeroDimensionalSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((ZeroDimensionalSpace X) → (WeaklyLocallyCompactSpace X) → (ZeroDimensionalSpace (OnePoint X))) :=
  fun _ _ ↦ TopologyByExample.zeroDimensionalSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-alexandrov» (X : Type _) [TopologicalSpace X] :
    (AlexandrovDiscrete (TopologyByExample.OpenExtension X)) ↔ (AlexandrovDiscrete X) :=
  TopologyByExample.OpenExtension.alexandrovDiscrete_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-b-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.BSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.BSpace X) :=
  TopologyByExample.OpenExtension.bSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-baire» (X : Type _) [TopologicalSpace X] :
    (BaireSpace (TopologyByExample.OpenExtension X)) ↔ (BaireSpace X) :=
  TopologyByExample.OpenExtension.baireSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-c-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CSpace X) :=
  TopologyByExample.OpenExtension.cSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-cardinality-at-most-2-to-c» (X : Type _) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.OpenExtension X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
  TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_openExtension_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-coherent» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CoherentSpace X) :=
  TopologyByExample.OpenExtension.coherentSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.instCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-compact-open-basis» (X : Type _) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.OpenExtension X)) ↔ (PrespectralSpace X) :=
  TopologyByExample.OpenExtension.prespectralSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-connected» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-contractible» (X : Type _) [TopologicalSpace X] :
    ((ContractibleSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.GapTransfers.contractibleSpace_openExtension

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-core-compact» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
  TopologyByExample.OpenExtension.coreCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (TopologyByExample.OpenExtension X)) ↔ (Countable X) :=
  TopologyByExample.OpenExtension.countable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-countable-dimensional» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
  TopologyByExample.OpenExtension.countableDimensional_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-countably-compact» (X : Type _) [TopologicalSpace X] :
    ((CountablyCompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-d-space» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.DSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.DSpace X) :=
  TopologyByExample.OpenExtension.dSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-dispersion-point» (X : Type _) [TopologicalSpace X] :
    ((TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X)) → (TotallyDisconnectedSpace X)) :=
  ⟨TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr, TopologyByExample.OpenExtension.hasDispersionPoint_iff.mp⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.OpenExtension X)) ↔ (Finite X) :=
  TopologyByExample.OpenExtension.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.OpenExtension X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.OpenExtension.firstCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-has-focal-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasFocalPoint (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.hasFocalPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.OpenExtension X)) ↔ (HereditarilyLindelofSpace X) :=
  TopologyByExample.OpenExtension.lindelof_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-lindelof» (X : Type _) [TopologicalSpace X] :
    ((LindelofSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-arc-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X))) ∧ ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) ∧ ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X))) :=
  ⟨fun hX hA ↦ TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mpr ⟨hX, hA⟩,
 fun h ↦ (TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mp h).1,
 fun h ↦ (TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-compact» (X : Type _) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyCompactSpace X) :=
  TopologyByExample.OpenExtension.locallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-connected» (X : Type _) [TopologicalSpace X] :
    (LocallyConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyConnectedSpace X) :=
  TopologyByExample.OpenExtension.locallyConnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    (LocallyPathConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyPathConnectedSpace X) :=
  TopologyByExample.OpenExtension.locallyPathConnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-noetherian» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
  TopologyByExample.OpenExtension.noetherianSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-kc-space» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.KCSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-t1» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-t2» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_totallyPathDisconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-zero-dimensional» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.OpenExtension.scatteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-scott» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.ScottTopologySpace X) :=
  TopologyByExample.OpenExtension.scottTopologySpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.OpenExtension X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.OpenExtension.secondCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.OpenExtension.separableSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.OpenExtension X)) → (SecondCountableTopology X)) ∧ ((SecondCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.OpenExtension X))) :=
  ⟨TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff.1, TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-small-cardinalities» (X : Type _) [TopologicalSpace X] :
    ((Subsingleton X) ∨ (3 ≤ Cardinal.mk (TopologyByExample.OpenExtension X))) ∧ ((4 ≤ Cardinal.mk (TopologyByExample.OpenExtension X)) → (3 ≤ Cardinal.mk X)) ∧ ((3 ≤ Cardinal.mk X) → (4 ≤ Cardinal.mk (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.SmallCardinalities.extension (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-sober» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.SoberSpace X) :=
  TopologyByExample.OpenExtension.soberSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-t-d» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.TDSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.TDSpace X) :=
  TopologyByExample.OpenExtension.tdSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.OpenExtension X)) ↔ (T0Space X) :=
  TopologyByExample.OpenExtension.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-ultraconnected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.instUltraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-well-filtered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
  TopologyByExample.OpenExtension.wellFilteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_3 _ _ h1 inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-path-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    DiscreteTopology X :=
  Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a2_1 _ _ h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-separated-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T215 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-sets-meet-locally-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ordinal-space-implies-compact-open-basis» (X : Type _) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    PrespectralSpace X :=
  TopologyByExample.OrdinalTopologySpace.compactOpenBasis

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ordinal-space-implies-countable-extent» (X : Type _) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.OrdinalTopologySpace.countableExtent

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-core-compact-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.CoreCompactPSpace.locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-first-countable-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [FirstCountableTopology X] [T1Space X] :
    DiscreteTopology X :=
  TopologyByExample.PSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-lindelof-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    RegularSpace X :=
  TopologyByExample.PSpace.regularSpace_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-t1-implies-anticompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.anticompactSpace_of_pSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-hyperconnected-implies-compact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [PreirreducibleSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_paracompact_hyperconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-implies-metacompact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
  by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_pathPreconnected_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-completely-normal» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-r0» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
  TopologyByExample.r0Space_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-alexandrov» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (AlexandrovDiscrete (X × Y)) ↔ (AlexandrovDiscrete X) ∧ (AlexandrovDiscrete Y) :=
  TopologyByExample.alexandrovDiscrete_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-alexandrov.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [AlexandrovDiscrete X] [AlexandrovDiscrete Y] :
    AlexandrovDiscrete (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-b-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.BSpace (X × Y)) ↔ (TopologyByExample.BSpace X) ∧ (TopologyByExample.BSpace Y) :=
  TopologyByExample.bSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-b-space.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.BSpace X] [TopologyByExample.BSpace Y] :
    TopologyByExample.BSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-baire-transfers» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((BaireSpace (X × Y)) → (BaireSpace X)) ∧ ((BaireSpace (X × Y)) → (BaireSpace Y)) ∧ ((BaireSpace X) → (Finite Y) → (BaireSpace (X × Y))) ∧ ((Finite X) → (BaireSpace Y) → (BaireSpace (X × Y))) ∧ ((BaireSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.WellFilteredSpace Y) → (BaireSpace (X × Y))) :=
  ⟨fun h ↦ @TopologyByExample.baireSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.baireSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_left X Y _ _ h₁ h₂, fun h₁ h₂ h₃ ↦ @TopologyByExample.baireSpace_prod_of_locallyCompact_wellFiltered X Y _ _ h₁ h₂ h₃⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-c-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.CSpace (X × Y)) ↔ (TopologyByExample.CSpace X) ∧ (TopologyByExample.CSpace Y) :=
  TopologyByExample.cSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-c-space.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CSpace X] [TopologyByExample.CSpace Y] :
    TopologyByExample.CSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-coherent-transfers» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CoherentSpace (X × Y)) → (TopologyByExample.CoherentSpace X)) ∧ ((TopologyByExample.CoherentSpace (X × Y)) → (TopologyByExample.CoherentSpace Y)) ∧ ((TopologyByExample.CoherentSpace X) → (Finite Y) → (TopologyByExample.CoherentSpace (X × Y))) ∧ ((Finite X) → (TopologyByExample.CoherentSpace Y) → (TopologyByExample.CoherentSpace (X × Y))) :=
  ⟨fun h ↦ @TopologyByExample.coherentSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.coherentSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.coherentSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.coherentSpace_prod_of_finite_left X Y _ _ h₁ h₂⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [CompactSpace Y] :
    CompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact-open-basis» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PrespectralSpace (X × Y)) ↔ (PrespectralSpace X) ∧ (PrespectralSpace Y) :=
  TopologyByExample.prespectralSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact-open-basis.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [PrespectralSpace X] [PrespectralSpace Y] :
    PrespectralSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-core-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.CoreCompactSpace (X × Y)) ↔ (TopologyByExample.CoreCompactSpace X) ∧ (TopologyByExample.CoreCompactSpace Y) :=
  TopologyByExample.coreCompactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-core-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.CoreCompactSpace Y] :
    TopologyByExample.CoreCompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Countable (X × Y)) ↔ (Countable X) ∧ (Countable Y) :=
  TopologyByExample.countable_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Countable X] [Countable Y] :
    Countable (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable-dimensional-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CountableDimensionalSpace (X × Y)) → (TopologyByExample.CountableDimensionalSpace X)) ∧ ((TopologyByExample.CountableDimensionalSpace (X × Y)) → (TopologyByExample.CountableDimensionalSpace Y)) :=
  ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_right hY h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-d-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.DSpace (X × Y)) ↔ (TopologyByExample.DSpace X) ∧ (TopologyByExample.DSpace Y) :=
  TopologyByExample.dSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-d-space.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.DSpace X] [TopologyByExample.DSpace Y] :
    TopologyByExample.DSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Finite (X × Y)) ↔ (Finite X) ∧ (Finite Y) :=
  TopologyByExample.finite_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Finite X] [Finite Y] :
    Finite (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology X)) :=
  fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology Y)) :=
  fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-hereditarily-lindelof-reflection» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((HereditarilyLindelofSpace (X × Y)) → (HereditarilyLindelofSpace X)) ∧ ((HereditarilyLindelofSpace (X × Y)) → (HereditarilyLindelofSpace Y)) :=
  ⟨fun _ ↦ (TopologyByExample.Factors.Product.lindelof (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.lindelof (X := X) (Y := Y)).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-kc-space-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.KCSpace (X × Y)) → (TopologyByExample.KCSpace X)) ∧ ((TopologyByExample.KCSpace (X × Y)) → (TopologyByExample.KCSpace Y)) :=
  ⟨fun h ↦ @TopologyByExample.kcSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.kcSpace_of_prod_right X Y _ _ _ h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-compact-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((LocallyCompactSpace (X × Y)) → (LocallyCompactSpace X)) ∧ ((LocallyCompactSpace (X × Y)) → (LocallyCompactSpace Y)) :=
  ⟨fun h ↦ (TopologyByExample.locallyCompactSpace_prod_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_prod_iff.1 h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyConnectedSpace (X × Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
  TopologyByExample.locallyConnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyPathConnectedSpace (X × Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) :=
  TopologyByExample.locallyPathConnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-path-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyPathConnectedSpace X] [LocallyPathConnectedSpace Y] :
    LocallyPathConnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-noetherian» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.NoetherianSpace (X × Y)) ↔ (TopologicalSpace.NoetherianSpace X) ∧ (TopologicalSpace.NoetherianSpace Y) :=
  TopologyByExample.noetherianSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-noetherian.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.NoetherianSpace X] [TopologicalSpace.NoetherianSpace Y] :
    TopologicalSpace.NoetherianSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
  TopologyByExample.regularSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-regular.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace X] [RegularSpace Y] :
    RegularSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-scott-core-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.ScottTopologySpace X) → (TopologyByExample.ScottTopologySpace Y) → (TopologyByExample.CoreCompactSpace X) → (TopologyByExample.ScottTopologySpace (X × Y))) ∧ ((TopologyByExample.ScottTopologySpace X) → (TopologyByExample.ScottTopologySpace Y) → (TopologyByExample.CoreCompactSpace Y) → (TopologyByExample.ScottTopologySpace (X × Y))) :=
  ⟨fun h k l ↦ @TopologyByExample.scott_prod_of_coreCompact_left X Y _ _ h k l, fun h k l ↦ @TopologyByExample.scott_prod_of_coreCompact_right X Y _ _ h k l⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-scott-transfers» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.ScottTopologySpace (X × Y)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (X × Y)) → (TopologyByExample.ScottTopologySpace Y)) ∧ ((TopologyByExample.ScottTopologySpace X) → (Finite Y) → (TopologyByExample.ScottTopologySpace (X × Y))) ∧ ((Finite X) → (TopologyByExample.ScottTopologySpace Y) → (TopologyByExample.ScottTopologySpace (X × Y))) :=
  ⟨fun h ↦ @TopologyByExample.scottTopologySpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.scottTopologySpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.scottTopologySpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.scottTopologySpace_prod_of_finite_left X Y _ _ h₁ h₂⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y] :
    SecondCountableTopology (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-second-countable-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((SecondCountableTopology (X × Y)) → (SecondCountableTopology X)) :=
  fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-second-countable-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((SecondCountableTopology (X × Y)) → (SecondCountableTopology Y)) :=
  fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sober» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.SoberSpace (X × Y)) ↔ (TopologyByExample.SoberSpace X) ∧ (TopologyByExample.SoberSpace Y) :=
  TopologyByExample.soberSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sober.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SoberSpace X] [TopologyByExample.SoberSpace Y] :
    TopologyByExample.SoberSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t-d» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.TDSpace (X × Y)) ↔ (TopologyByExample.TDSpace X) ∧ (TopologyByExample.TDSpace Y) :=
  TopologyByExample.tdSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t-d.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.TDSpace X] [TopologyByExample.TDSpace Y] :
    TopologyByExample.TDSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t0» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T0Space (X × Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
  TopologyByExample.t0Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t0.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T0Space X] [T0Space Y] :
    T0Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
  TopologyByExample.t1Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t1.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y] :
    T1Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t2.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] :
    T2Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-well-filtered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.WellFilteredSpace Y] :
    TopologyByExample.WellFilteredSpace (X × Y) :=
  TopologyByExample.wellFilteredSpace_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-well-filtered-transfers» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.WellFilteredSpace (X × Y)) → (TopologyByExample.WellFilteredSpace X)) ∧ ((TopologyByExample.WellFilteredSpace (X × Y)) → (TopologyByExample.WellFilteredSpace Y)) ∧ ((TopologyByExample.WellFilteredSpace X) → (Finite Y) → (TopologyByExample.WellFilteredSpace (X × Y))) ∧ ((Finite X) → (TopologyByExample.WellFilteredSpace Y) → (TopologyByExample.WellFilteredSpace (X × Y))) :=
  ⟨fun h ↦ @TopologyByExample.wellFilteredSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.wellFilteredSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.wellFilteredSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.wellFilteredSpace_prod_of_finite_left X Y _ _ h₁ h₂⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
  TopologyByExample.zeroDimensionalSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-zero-dimensional.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.proximal-separable-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  TopologyByExample.ProximalSpace.second_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.quasi-sober-implies-well-filtered» (X : Type _) [TopologicalSpace X] [QuasiSober X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.SatF.wellFilteredSpace_of_quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.quasi-sober-t0-implies-sober» (X : Type _) [TopologicalSpace X] [QuasiSober X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.sober_of_quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.r0-t0-implies-t1» (X : Type _) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.realcompact-pseudocompact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
  TopologyByExample.RealcompactSpace.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-coherent» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-r0» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
  TopologyByExample.r0Space_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-semiregular» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-well-filtered» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.regular_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-baire» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-implies-baire» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-implies-t-d» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.TDSpace X :=
  TopologyByExample.ScatteredGaps.td

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-no-isolated-implies-not-contractible» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(ContractibleSpace X) :=
  TopologyByExample.PolishSpaces.scattered_no_isolated_not_contractible h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
  TopologyByExample.PolishSpaces.scattered_no_isolated_not_hasDispersionPoint h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-second-countable-implies-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
  TopologyByExample.PolishSpaces.scattered_secondCountable_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t0-implies-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.soberSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t1-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scott-implies-basically-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
  TopologyByExample.SatF.basicallyDisconnected_of_scott

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scott-implies-k1-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    CompactlyCoherentSpace X :=
  TopologyByExample.SatM.compactlyCoherentSpace_of_scott

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scott-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.ScottTopologySpace.locallyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-countable-pi-weight» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountablePiWeight X :=
  TopologyByExample.CountablePiWeight.of_second

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-first-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-hereditarily-separable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
  TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-lindelof» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-separable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-locally-compact-scott-d-space-implies-sober» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [LocallyCompactSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.SecondScott.soberSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-cdh-implies-t0» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    T0Space X :=
  TopologyByExample.separable_cdh_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_separableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-metrizable-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
  TopologyByExample.SequentiallyDiscreteSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
  TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-kc-implies-metacompact» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.MetacompactSpace X :=
  TopologyByExample.SizeThreeGapResolutions.metacompactSpace_of_sigmaCompact_kc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-t2-implies-metacompact» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [T2Space X] :
    TopologyByExample.MetacompactSpace X :=
  TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-locally-finite-base-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.smyth-powerdomain-coherent» (X : Type _) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain X))) :=
  TopologyByExample.SmythPowerdomain.coherentSpace_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.smyth-powerdomain-scott» (X : Type _) [TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace X) → (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain X))) :=
  TopologyByExample.SmythPowerdomain.scottTopologySpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.smyth-powerdomain-second-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    SecondCountableTopology (TopologyByExample.SmythPowerdomain X) :=
  TopologyByExample.SmythPowerdomain.secondCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.smyth-powerdomain-sober» (X : Type _) [TopologicalSpace X] :
    ((T2Space X) → (RegularSpace X) → (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain X))) :=
  TopologyByExample.SmythPowerdomain.soberSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.smyth-powerdomain-t0» (X : Type _) [TopologicalSpace X] :
    ((T0Space (TopologyByExample.SmythPowerdomain X))) :=
  TopologyByExample.SmythPowerdomain.t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.smyth-powerdomain-ultraconnected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.SmythPowerdomain X))) :=
  TopologyByExample.SmythPowerdomain.ultraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-core-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.locallyCompactSpace_of_sober_of_coreCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-hyperconnected-implies-baire» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] :
    BaireSpace X :=
  TopologyByExample.SpecializationContractions.sober_hyperconnected_baire

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-hyperconnected-nonempty-implies-contractible» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] [Nonempty X] :
    ContractibleSpace X :=
  TopologyByExample.SpecializationContractions.sober_hyperconnected_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-implies-quasi-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.wellFilteredSpace_of_soberSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.T719 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T724 _ _ inferInstance hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [CompletelyRegularSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-implies-pseudocompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-topological-manifold-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    Subsingleton X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T362 _ _ inferInstance hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-kc-implies-kc-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kc_of_stronglyKC

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.submetrizable-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.submetrizable-implies-strongly-kc» (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.StronglyKCSpace X :=
  TopologyByExample.stronglyKC_of_submetrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-biconnected» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-discrete» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-finite» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    Finite X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-alexandrov» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (AlexandrovDiscrete (X ⊕ Y)) ↔ (AlexandrovDiscrete X) ∧ (AlexandrovDiscrete Y) :=
  TopologyByExample.alexandrovDiscrete_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-b-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.BSpace (X ⊕ Y)) ↔ (TopologyByExample.BSpace X) ∧ (TopologyByExample.BSpace Y) :=
  TopologyByExample.bSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-baire» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (BaireSpace (X ⊕ Y)) ↔ (BaireSpace X) ∧ (BaireSpace Y) :=
  TopologyByExample.baireSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-c-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CSpace (X ⊕ Y)) ↔ (TopologyByExample.CSpace X) ∧ (TopologyByExample.CSpace Y) :=
  TopologyByExample.cSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-coherent» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CoherentSpace (X ⊕ Y)) ↔ (TopologyByExample.CoherentSpace X) ∧ (TopologyByExample.CoherentSpace Y) :=
  TopologyByExample.coherentSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompactSpace (X ⊕ Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-compact-open-basis» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (PrespectralSpace (X ⊕ Y)) ↔ (PrespectralSpace X) ∧ (PrespectralSpace Y) :=
  TopologyByExample.prespectralSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-core-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CoreCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CoreCompactSpace X) ∧ (TopologyByExample.CoreCompactSpace Y) :=
  TopologyByExample.coreCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (Countable (X ⊕ Y)) ↔ (Countable X) ∧ (Countable Y) :=
  TopologyByExample.countable_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountableDimensionalSpace (X ⊕ Y)) ↔ (TopologyByExample.CountableDimensionalSpace X) ∧ (TopologyByExample.CountableDimensionalSpace Y) :=
  TopologyByExample.PolishSpaces.sum_countableDimensional_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-d-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.DSpace (X ⊕ Y)) ↔ (TopologyByExample.DSpace X) ∧ (TopologyByExample.DSpace Y) :=
  TopologyByExample.dSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-finite» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (Finite (X ⊕ Y)) ↔ (Finite X) ∧ (Finite Y) :=
  TopologyByExample.CompactHausdorff.sum_finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (FirstCountableTopology (X ⊕ Y)) ↔ (FirstCountableTopology X) ∧ (FirstCountableTopology Y) :=
  TopologyByExample.firstCountableTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-hereditarily-lindelof» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (HereditarilyLindelofSpace (X ⊕ Y)) ↔ (HereditarilyLindelofSpace X) ∧ (HereditarilyLindelofSpace Y) :=
  TopologyByExample.hereditarilyLindelofSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-kc-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.KCSpace (X ⊕ Y)) ↔ (TopologyByExample.KCSpace X) ∧ (TopologyByExample.KCSpace Y) :=
  TopologyByExample.kcSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyCompactSpace (X ⊕ Y)) ↔ (LocallyCompactSpace X) ∧ (LocallyCompactSpace Y) :=
  TopologyByExample.locallyCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyConnectedSpace (X ⊕ Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
  TopologyByExample.locallyConnectedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyPathConnectedSpace (X ⊕ Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) :=
  TopologyByExample.locallyPathConnectedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-noetherian» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.NoetherianSpace (X ⊕ Y)) ↔ (TopologicalSpace.NoetherianSpace X) ∧ (TopologicalSpace.NoetherianSpace Y) :=
  TopologyByExample.noetherianSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-scattered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.ScatteredSpace (X ⊕ Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
  TopologyByExample.scatteredSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-scott» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.ScottTopologySpace (X ⊕ Y)) ↔ (TopologyByExample.ScottTopologySpace X) ∧ (TopologyByExample.ScottTopologySpace Y) :=
  TopologyByExample.scottTopologySpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SecondCountableTopology (X ⊕ Y)) ↔ (SecondCountableTopology X) ∧ (SecondCountableTopology Y) :=
  TopologyByExample.secondCountableTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-sober» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SoberSpace (X ⊕ Y)) ↔ (TopologyByExample.SoberSpace X) ∧ (TopologyByExample.SoberSpace Y) :=
  TopologyByExample.soberSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t-d» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.TDSpace (X ⊕ Y)) ↔ (TopologyByExample.TDSpace X) ∧ (TopologyByExample.TDSpace Y) :=
  TopologyByExample.tdSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t0» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T0Space (X ⊕ Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
  TopologyByExample.t0Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T1Space (X ⊕ Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
  TopologyByExample.t1Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T2Space (X ⊕ Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-well-filtered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.WellFilteredSpace (X ⊕ Y)) ↔ (TopologyByExample.WellFilteredSpace X) ∧ (TopologyByExample.WellFilteredSpace Y) :=
  TopologyByExample.wellFilteredSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (ZeroDimensionalSpace (X ⊕ Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
  TopologyByExample.zeroDimensionalSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.symmetrizable-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    T1Space X :=
  TopologyByExample.Develop.t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t-d-c-space-implies-alexandrov» (X : Type _) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.CSpace X] :
    AlexandrovDiscrete X :=
  TopologyByExample.alexandrovDiscrete_of_tdSpace_of_cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t-d-scott-implies-alexandrov» (X : Type _) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.ScottTopologySpace X] :
    AlexandrovDiscrete X :=
  TopologyByExample.alexandrovDiscrete_of_tdSpace_of_scott

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X : Type _) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] [SecondCountableTopology X] :
    Countable X :=
  TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    Countable X :=
  TopologyByExample.countable_of_countableDimensional_hereditarilyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.CountableDimensionalSpace X] [TopologicalSpace.NoetherianSpace X] :
    Countable X :=
  TopologyByExample.countable_of_countableDimensional_noetherian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-has-dispersion-point-implies-sober» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.t0_hasDispersionPoint_soberSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-not-has-nontrivial-convergent-sequence-implies-d-space» (X : Type _) [TopologicalSpace X] [T0Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.DSpace X :=
  TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-regular-implies-urysohn» (X : Type _) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
  TopologyByExample.t25Space_of_t0Space_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-d-space» (X : Type _) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
  TopologyByExample.dSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-r0» (X : Type _) [TopologicalSpace X] [T1Space X] :
    R0Space X :=
  TopologyByExample.r0Space_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-t-d» (X : Type _) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.TDSpace X :=
  TopologyByExample.tdSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-t0» (X : Type _) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
  TopologyByExample.countablyCompactSpace_of_limitPointCompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-markov-rothberger-implies-countable» (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [T2Space X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-closed-retracts» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
  TopologyByExample.closedRetracts_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-k1-hausdorff» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
  TopologyByExample.CompactTests.t2_k1h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-kc» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-kc-square» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSquare X :=
  TopologyByExample.kcSquare_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-sober» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.soberSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-t1» (X : Type _) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-weakly-locally-compact-implies-regular» (X : Type _) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.TotallyPathDisconnectedSpace.subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-homogeneous-compact-open-homeo-group-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CompactOpenHomeoGroup X] :
    LocallyCompactSpace X :=
  TopologyByExample.HomeoGroups.locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-t2» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-urysohn» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T25Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] [TopologyByExample.DSpace X] :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-metacompact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.MetacompactSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_ultraconnectedSpace_of_metacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-r0-implies-indiscrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultranormal-implies-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    NormalSpace X :=
  TopologyByExample.normal_of_ultranormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultranormal-implies-strongly-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
  TopologyByExample.strong_of_ultranormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.unique-sequential-limits-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T1Space X :=
  TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.unique-sequential-limits-locally-path-connected-implies-locally-arc-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
  TopologyByExample.locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.unique-sequential-limits-path-connected-implies-arc-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
  TopologyByExample.injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.urysohn-implies-t2» (X : Type _) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-baire» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    BaireSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T232 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T276 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-weakly-lindelof» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T214 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-kc-implies-locally-relatively-compact» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
  TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
  TopologyByExample.CompactTests.weak_sigma_hemi

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.soberSpace_of_wellFiltered_of_coreCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.well-filtered-locally-compact-t0-implies-sober» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.soberSpace_of_wellFiltered_of_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.well-filtered-t0-implies-d-space» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.DSpace X :=
  TopologyByExample.dSpace_of_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-completely-regular» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-countable-dimensional» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
  TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
  TopologyByExample.ultra_of_zero_lindelof

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [LocallyCompactSpace X] :
    PrespectralSpace X :=
  TopologyByExample.prespectralSpace_of_zeroDimensional_of_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
  inferInstance

end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
