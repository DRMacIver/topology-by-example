/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.StandardLongLex
public import TopologyByExample.Cardinals.StandardMoreOrdinals
public import TopologyByExample.Cardinals.StandardOrdinalFan
public import TopologyByExample.Cardinals.StandardSimpleProducts
public import TopologyByExample.Cardinals.StandardStoneCofinality
public import TopologyByExample.Cardinals.StandardStoneHorizontal
public import TopologyByExample.Cardinals.StandardStoneUnbounded
public import TopologyByExample.Cardinals.StandardStoneUniform
public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.ForbiddenTriples.GamesExamples
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BabelCube
public import TopologyByExample.Spaces.BabelCubeFull
public import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.ChenCore
public import TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.Spaces.ChenScott
public import TopologyByExample.Spaces.ChenTopology
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CorkscrewDispersionTreeTwoLimitRudin
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.DeletedTychonoffCorkscrew
public import TopologyByExample.Spaces.DiamondScatteredInterval
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportFilters
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FivePresentation
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.IncidenceCycles
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.InfiniteRealProjectiveSpace
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.KannanBranches
public import TopologyByExample.Spaces.LargeBlockTrees
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LevelledHullCodedCylinder
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OrbitPairs
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.Presentation.Relations
public import TopologyByExample.Spaces.RadialCubes
public import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeRefinement
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScaleDcpo
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SplitOriginHewittBernsteinTPD
public import TopologyByExample.Spaces.StarHomotopy
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanMillPolBaire.Basic
public import TopologyByExample.Spaces.VaughanLocalCountability
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.AffineRotations
public import TopologyByExample.Theorems.Consolidated.CantorOrbit
public import TopologyByExample.Theorems.Consolidated.Dimension
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
public import TopologyByExample.Theorems.Consolidated.FreeGroups
public import TopologyByExample.Theorems.Consolidated.HomogeneousED
public import TopologyByExample.Theorems.Consolidated.OcaTrivial
public import TopologyByExample.Theorems.Consolidated.OkunevProduct
public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
public import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
public import TopologyByExample.Theorems.Consolidated.TbeOp0172
public import TopologyByExample.Theorems.Consolidated.TbeOp0221
public import TopologyByExample.Theorems.Consolidated.TbeOp0322
public import TopologyByExample.Theorems.Consolidated.TbeOp0838
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
public import TopologyByExample.Theorems.Consolidated.TbeOp1003
public import TopologyByExample.Theorems.Consolidated.TbeOp3236
public import TopologyByExample.Theorems.Consolidated.TbeOp3311
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.Consolidated.TbeOp4204
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
public import TopologyByExample.Theorems.Consolidated.WijsmanBaire
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableComplementExtensionBiconnected
public import TopologyByExample.Theorems.CountableComplementMetacompact
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DimensionOrigins
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMoreLocal
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreThin
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.OrdinalClosure
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.ParaIsolated
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.ReciprocalSubsets
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.ResidualContinuumCardinalities
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.ScottPairs
public import TopologyByExample.Theorems.SeparatedActions
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpaceProperties.SorgenfreyPowerBaire
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTightness
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechHomeoFixed
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TightMore
public import TopologyByExample.Theorems.TowerCardinalityCases
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightExamples
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 12)

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand: change the
content and regenerate. The Python tests fail if this file is out of date.

Every theorem and every asserted property value of a space whose verification status in
`content/` is `lean` is stated here from the content (the property expressions of
`content/properties/`, instantiated at the space's Lean type or at the operator's Lean
construction) and proved by the declaration the content names, or by instance search. The
Mathlib declarations the content cites are checked for kind and module. If the content and the
Lean drift apart, `lake build` fails.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped.
set_option linter.style.longLine false
-- The conditions on a family's parameters are bound by name (`h_<condition>`), so that proofs can
-- refer to them, whether or not a given proof does.
set_option linter.unusedVariables false
-- This validation-only module intentionally exports no named declarations.
set_option linter.privateModule false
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

universe u v

open Set Filter Topology Cardinal

namespace TopologyByExample.Generated.ContentCheck.Spaces12

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- alexandroff-duplicate-indiscrete-reals
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤)) := inferInstance
-- alexandroff-duplicate-indiscrete-reals: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤))) :=
    TopologyByExample.AlexandroffDuplicate.not_firstCountableTopology_indiscreteReal
-- Condition nonempty of alexandroff-duplicate-indiscrete-reals
example : Nonempty (TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of alexandroff-duplicate-indiscrete-reals
example : Nontrivial (TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- babel-cube-indiscrete
noncomputable example : TopologicalSpace (TopologyByExample.BabelCube × (ℕ → WithTopology Bool ⊤)) := inferInstance
-- babel-cube-indiscrete: coherent = true
example : TopologyByExample.CoherentSpace (TopologyByExample.BabelCube × (ℕ → WithTopology Bool ⊤)) :=
    TopologyByExample.FullBabelCube.coherentSpace_prod
-- Result babel-cube-indiscrete/all-finite-spaces: The product of all finite spaces
noncomputable example := @TopologyByExample.FullBabelCube.nonempty_homeomorph_prod
assert_standard_axioms TopologyByExample.FullBabelCube.nonempty_homeomorph_prod
-- bernstein-niemytzki-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space := inferInstance
-- bernstein-niemytzki-corkscrew: connected = true
example : PreconnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.preconnectedSpace
-- bernstein-niemytzki-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.countablyMetacompactSpace
-- bernstein-niemytzki-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.not_countablyParacompactSpace
-- bernstein-niemytzki-corkscrew: first-countable = true
example : FirstCountableTopology TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.firstCountableTopology
-- bernstein-niemytzki-corkscrew: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.not_functionallyHausdorffSpace
-- bernstein-niemytzki-corkscrew: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.not_hasCountableDispersionSet
-- bernstein-niemytzki-corkscrew: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.locallyPathConnectedSpace
-- bernstein-niemytzki-corkscrew: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.not_pseudocompactSpace
-- bernstein-niemytzki-corkscrew: regular = true
example : RegularSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    inferInstance
-- bernstein-niemytzki-corkscrew: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.secondCategory
-- bernstein-niemytzki-corkscrew: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.separableSpace
-- bernstein-niemytzki-corkscrew: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.not_stronglyConnectedSpace
-- bernstein-niemytzki-corkscrew: t2 = true
example : T2Space TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    inferInstance
-- Result bernstein-niemytzki-corkscrew/ideal-values: Continuous functions at the ends
noncomputable example := @TopologyByExample.BernsteinNiemytzkiCorkscrew.ideal_values_eq
assert_standard_axioms TopologyByExample.BernsteinNiemytzkiCorkscrew.ideal_values_eq
-- Condition nonempty of bernstein-niemytzki-corkscrew
example : Nonempty TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of bernstein-niemytzki-corkscrew
example : Nontrivial TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    inferInstance
-- bing-h-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.BingHBernsteinSpace := inferInstance
-- bing-h-bernstein-space: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.BingHBernsteinSpace ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_cardinality_atMost
-- bing-h-bernstein-space: connected = true
example : PreconnectedSpace TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.preconnectedSpace
-- bing-h-bernstein-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BingHBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_countableChainCondition
-- bing-h-bernstein-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.BingSupport.bernstein_not_tight
-- bing-h-bernstein-space: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_fullyT4Space
-- bing-h-bernstein-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_hasCountableDispersionSet
-- bing-h-bernstein-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
-- bing-h-bernstein-space: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_metacompactSpace
-- bing-h-bernstein-space: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
-- bing-h-bernstein-space: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
-- bing-h-bernstein-space: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.BingSupport.bernstein_not_radial
-- bing-h-bernstein-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BingHBernsteinSpace)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_secondCategory
-- bing-h-bernstein-space: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_sequentiallyDiscreteSpace
-- bing-h-bernstein-space: t2 = true
example : T2Space TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.t2Space
-- bing-h-bernstein-space: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
-- Condition nonempty of bing-h-bernstein-space
example : Nonempty TopologyByExample.BingHBernsteinSpace :=
    inferInstance
-- Condition nontrivial of bing-h-bernstein-space
example : Nontrivial TopologyByExample.BingHBernsteinSpace :=
    inferInstance
-- bridge-tree-deleted-corkscrew-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh := inferInstance
-- bridge-tree-deleted-corkscrew-balogh: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.biconnectedSpace
-- bridge-tree-deleted-corkscrew-balogh: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.treeCard
-- bridge-tree-deleted-corkscrew-balogh: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-deleted-corkscrew-balogh: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_completelyRegularSpace
-- bridge-tree-deleted-corkscrew-balogh: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-deleted-corkscrew-balogh: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_tightness
-- bridge-tree-deleted-corkscrew-balogh: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_countablyMetacompactSpace
-- bridge-tree-deleted-corkscrew-balogh: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.functionallyHausdorffSpace
-- bridge-tree-deleted-corkscrew-balogh: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.dispersion
-- bridge-tree-deleted-corkscrew-balogh: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_hasDispersionPoint
-- bridge-tree-deleted-corkscrew-balogh: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-deleted-corkscrew-balogh: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.homeomorphismFixedPointProperty
-- bridge-tree-deleted-corkscrew-balogh: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_pseudocompactSpace
-- bridge-tree-deleted-corkscrew-balogh: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-deleted-corkscrew-balogh: regular = true
example : RegularSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.regularSpace
-- bridge-tree-deleted-corkscrew-balogh: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-deleted-corkscrew-balogh: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_sequentiallyDiscreteSpace
-- bridge-tree-deleted-corkscrew-balogh: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.t2Space
-- Condition nonempty of bridge-tree-deleted-corkscrew-balogh
example : Nonempty TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    inferInstance
-- Condition nontrivial of bridge-tree-deleted-corkscrew-balogh
example : Nontrivial TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    inferInstance
-- bridge-tree-plank
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.Plank := inferInstance
-- bridge-tree-plank: baire = false
example : ¬(BaireSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_baireSpace
-- bridge-tree-plank: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.biconnectedSpace
-- bridge-tree-plank: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.Plank = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.Plank.treeCard
-- bridge-tree-plank: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.Plank, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-plank: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_completelyNormalSpace
-- bridge-tree-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.Plank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-plank: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_tightness
-- bridge-tree-plank: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.countablyMetacompactSpace
-- bridge-tree-plank: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_firstCountableTopology
-- bridge-tree-plank: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-plank: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_hasDispersionPoint
-- bridge-tree-plank: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-plank: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-plank: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_homogeneousSpace
-- bridge-tree-plank: lindelof = false
example : ¬(LindelofSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_lindelofSpace
-- bridge-tree-plank: normal = true
example : NormalSpace TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.normalSpace
-- bridge-tree-plank: paracompact = true
example : ParacompactSpace TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.paracompactSpace
-- bridge-tree-plank: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-plank: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.Plank)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-plank: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_separableSpace
-- bridge-tree-plank: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_sequentiallyDiscreteSpace
-- bridge-tree-plank: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.t2Space
-- Condition nonempty of bridge-tree-plank
example : Nonempty TopologyByExample.BridgeProfiles.Plank :=
    inferInstance
-- Condition nontrivial of bridge-tree-plank
example : Nontrivial TopologyByExample.BridgeProfiles.Plank :=
    inferInstance
-- cantor-two-origins
noncomputable example : TopologicalSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
-- cantor-two-origins: c-space = false
example : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_cSpace
-- cantor-two-origins: cardinality-c = true
example : Cardinal.mk TopologyByExample.CantorTwoOriginsSpace = Cardinal.continuum :=
    TopologyByExample.cantorTwoOriginsSpace_cardinality_c
-- cantor-two-origins: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
-- cantor-two-origins: compact-open-basis = true
example : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: compact = true
example : CompactSpace TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.CantorTwoOriginsSpace :=
    TopologyByExample.CantorTwoOriginsSpace.countableDimensional
-- cantor-two-origins: countable = false
example : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_countable
-- cantor-two-origins: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.CantorTwoOriginsSpace :=
    TopologyByExample.CantorTwoOriginsSpace.dimAtMostOne
-- cantor-two-origins: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.cantorTwoOriginsSpace_not_extremallyDisconnected
-- cantor-two-origins: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
-- cantor-two-origins: scott = false
example : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
-- cantor-two-origins: second-countable = true
example : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.cantorTwoOriginsSpace_not_semiregularSpace
-- cantor-two-origins: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: t1 = true
example : T1Space TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.CantorTwoOriginsSpace :=
    TopologyByExample.cantorTwoOriginsSpace_totallyDisconnectedSpace
-- cantor-two-origins: zero-dimensional = false
example : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
-- Condition nonempty of cantor-two-origins
example : Nonempty TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- chen-dcpo
noncomputable example : TopologicalSpace TopologyByExample.ChenDcpo := inferInstance
-- chen-dcpo: baire = false
example : ¬(BaireSpace TopologyByExample.ChenDcpo) :=
    TopologyByExample.ChenDcpo.not_baireSpace
-- chen-dcpo: cardinality-c = true
example : Cardinal.mk TopologyByExample.ChenDcpo = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.chenDcpo_card_eq
-- chen-dcpo: compact = true
example : CompactSpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.ChenDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.chenDcpo_not_completelyNormalSpace
-- chen-dcpo: core-compact = true
example : TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: d-space = true
example : TopologyByExample.DSpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ChenDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.chenDcpo_not_hasCountableDispersionSet
-- chen-dcpo: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: second-countable = true
example : SecondCountableTopology TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.ChenDcpo) :=
    TopologyByExample.ChenDcpo.not_soberSpace
-- chen-dcpo: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo :=
    TopologyByExample.ChenDcpo.ultraconnectedSpace
-- Condition nonempty of chen-dcpo
example : Nonempty TopologyByExample.ChenDcpo :=
    inferInstance
-- circle-cross-real-projective-plane-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTubeP := inferInstance
-- circle-cross-real-projective-plane-paired-cylinders: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.abelian
-- circle-cross-real-projective-plane-paired-cylinders: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.asph
-- circle-cross-real-projective-plane-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.compact
-- circle-cross-real-projective-plane-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.connected
-- circle-cross-real-projective-plane-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.cw
-- circle-cross-real-projective-plane-paired-cylinders: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.euler
-- circle-cross-real-projective-plane-paired-cylinders: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.finite
-- circle-cross-real-projective-plane-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.orbits
-- circle-cross-real-projective-plane-paired-cylinders: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.hspace
-- circle-cross-real-projective-plane-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.hfpp
-- circle-cross-real-projective-plane-paired-cylinders: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.torsion
-- Condition nonempty of circle-cross-real-projective-plane-paired-cylinders
example : Nonempty TopologyByExample.Wild.PTubeP :=
    inferInstance
-- circle-cross-tailed-figure-eight
noncomputable example : TopologicalSpace (Circle × TopologyByExample.TailedFigureEight) := inferInstance
-- circle-cross-tailed-figure-eight: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.TailedFigureEight)) :=
    TopologyByExample.TailedFigureEight.circle_not_dimAtMostOne
-- circle-cross-tailed-figure-eight: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.TailedFigureEight) :=
    TopologyByExample.TailedFigureEight.circle_eulerCharacteristicZero
-- circle-cross-tailed-figure-eight: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.TailedFigureEight)) :=
    TopologyByExample.TailedFigureEight.circle_not_homogeneous
-- circle-cross-tailed-figure-eight: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.TailedFigureEight) :=
    TopologyByExample.TailedFigureEight.circle_torsionFreeHomology
-- circle-cross-tailed-figure-eight: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.TailedFigureEight)) :=
    TopologyByExample.TailedFigureEight.circle_not_trivialFirstHomology
-- circle-cross-three-sphere-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTube3 := inferInstance
-- circle-cross-three-sphere-paired-cylinders: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube3) :=
    TopologyByExample.Wild.PTube3.asph
-- circle-cross-three-sphere-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.compact
-- circle-cross-three-sphere-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.connected
-- circle-cross-three-sphere-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.cw
-- circle-cross-three-sphere-paired-cylinders: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.euler
-- circle-cross-three-sphere-paired-cylinders: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube3) :=
    TopologyByExample.Wild.PTube3.finite
-- circle-cross-three-sphere-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube3) :=
    TopologyByExample.Wild.PTube3.orbits
-- circle-cross-three-sphere-paired-cylinders: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.hspace
-- circle-cross-three-sphere-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube3) :=
    TopologyByExample.Wild.PTube3.hfpp
-- circle-cross-three-sphere-paired-cylinders: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.torsion
-- circle-cross-three-sphere-paired-cylinders: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.hom
-- Condition nonempty of circle-cross-three-sphere-paired-cylinders
example : Nonempty TopologyByExample.Wild.PTube3 :=
    inferInstance
-- closed-square
noncomputable example : TopologicalSpace (unitInterval × unitInterval) := inferInstance
-- closed-square: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
-- closed-square: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace (unitInterval × unitInterval) :=
    TopologyByExample.unitInterval_sq_finitelyManyOrbits
-- closed-square: fixed-point-property = true
example : TopologyByExample.FixedPointProperty (unitInterval × unitInterval) :=
    TopologyByExample.unitInterval_sq_fixedPointProperty
-- closed-square: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval)) :=
    TopologyByExample.unitInterval_sq_not_homogeneous
-- cocountable-copies-five-sheet-presentation
noncomputable example : TopologicalSpace (TopologyByExample.CocountableCopies (TopologyByExample.Presentation.Five.Space)) := inferInstance
-- Condition nonempty of cocountable-copies-five-sheet-presentation
example : Nonempty (TopologyByExample.CocountableCopies (TopologyByExample.Presentation.Five.Space)) :=
    TopologyByExample.FivePresentation.copies_nonempty
-- coded-cylinder-space
noncomputable example : TopologicalSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
-- coded-cylinder-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.MediumCluster10.codedCylinderSpace_not_biconnectedSpace
-- coded-cylinder-space: connected = true
example : PreconnectedSpace TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: core-compact = true
example : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: countable = true
example : Countable TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.MediumCluster10.codedCylinderSpace_not_countablyParacompactSpace
-- coded-cylinder-space: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.CodedCylinderSpace.not_preirreducibleSpace
-- coded-cylinder-space: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.CodedCylinderSpace.not_nowhereLocallyCompactSpace
-- coded-cylinder-space: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.CodedCylinderSpace.not_paracompactSpace
-- coded-cylinder-space: second-countable = true
example : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.MediumCluster10.codedCylinderSpace_not_semiregularSpace
-- coded-cylinder-space: t1 = true
example : T1Space TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
-- Result coded-cylinder-space/deep-words: Neighbourhoods along a path
noncomputable example := @TopologyByExample.CodedCylinderSpace.deep_in_nhds
assert_standard_axioms TopologyByExample.CodedCylinderSpace.deep_in_nhds
-- Result coded-cylinder-space/noncompact-intersection: A noncompact intersection of compact sets
noncomputable example := @TopologyByExample.CodedCylinderSpace.noncompact_intersection
assert_standard_axioms TopologyByExample.CodedCylinderSpace.noncompact_intersection
-- Condition nonempty of coded-cylinder-space
example : Nonempty TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- Condition nontrivial of coded-cylinder-space
example : Nontrivial TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- compact-uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.CompactUniformUltrafilterOmegaOne := inferInstance
-- compact-uniform-ultrafilter-omega1: baire = false
example : ¬(BaireSpace TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_baireSpace
-- compact-uniform-ultrafilter-omega1: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
-- compact-uniform-ultrafilter-omega1: compact = true
example : CompactSpace TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.compactSpace
-- compact-uniform-ultrafilter-omega1: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- compact-uniform-ultrafilter-omega1: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_hasDispersionPoint
-- compact-uniform-ultrafilter-omega1: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_homogeneousSpace
-- compact-uniform-ultrafilter-omega1: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.locallyConnectedSpace
-- compact-uniform-ultrafilter-omega1: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_separableSpace
-- compact-uniform-ultrafilter-omega1: t1 = true
example : T1Space TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.t1Space
-- compact-uniform-ultrafilter-omega1: t2 = false
example : ¬(T2Space TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_t2Space
-- compact-uniform-ultrafilter-omega1: gdelta-points = false
example : ¬(∀ x : TopologyByExample.CompactUniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.CompactUniformUltrafilterOmegaOne)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.compactUniform_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- compact-uniform-ultrafilter-omega1: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.compactUniform_spread))
-- compact-uniform-ultrafilter-omega1: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.compactUniform_tightness))
-- compact-uniform-ultrafilter-omega1: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.CompactUniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.compactUniform_size
-- compact-uniform-ultrafilter-omega1: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.compactUniform_piCharacter))
-- Condition nonempty of compact-uniform-ultrafilter-omega1
example : Nonempty TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    inferInstance
-- Condition nontrivial of compact-uniform-ultrafilter-omega1
example : Nontrivial TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.nontrivial
-- concentric-circles
noncomputable example : TopologicalSpace TopologyByExample.ConcentricCircles := inferInstance
-- concentric-circles: cardinality-c = true
example : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.concentricCircles
-- concentric-circles: compact = true
example : CompactSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.compactSpace
-- concentric-circles: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.completelyNormalSpace
-- concentric-circles: connected = false
example : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_preconnectedSpace
-- concentric-circles: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConcentricCircles.not_countableChainCondition
-- concentric-circles: eberlein-compact = true
example : TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.CompactHausdorff.concentricCircles_eberleinCompact
-- concentric-circles: first-countable = true
example : FirstCountableTopology TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.firstCountableTopology
-- concentric-circles: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.ConcentricCircles :=
    TopologyByExample.IsolatedMore.circles
-- concentric-circles: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.CompactHausdorff.concentricCircles_hereditarilyParacompact
-- concentric-circles: linearly-orderable = false
example : ¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.concentricCircles_not_linearlyOrderable
-- concentric-circles: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
-- concentric-circles: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.LocalMore.concentric
-- concentric-circles: semilocally-simply-connected = true
example : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.ConcentricCircles) :=
    TopologyByExample.HomotopyMore.concentric
-- concentric-circles: t2 = true
example : T2Space TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.t2Space
-- concentric-circles: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
-- Result concentric-circles/neighbourhoods: Neighbourhoods
noncomputable example := @TopologyByExample.AlexandroffDuplicate.isOpen_singleton_outer_and_mem_nhds_inner_iff
assert_standard_axioms TopologyByExample.AlexandroffDuplicate.isOpen_singleton_outer_and_mem_nhds_inner_iff
-- Result concentric-circles/inner-circle: The inner circle
noncomputable example := @TopologyByExample.AlexandroffDuplicate.continuous_inner
assert_standard_axioms TopologyByExample.AlexandroffDuplicate.continuous_inner
-- Condition nonempty of concentric-circles
example : Nonempty TopologyByExample.ConcentricCircles :=
    inferInstance
-- corkscrew-dispersion-tree-two-limit-rudin
noncomputable example : TopologicalSpace TopologyByExample.S1ClusterCT1NonT2NonCM := inferInstance
-- corkscrew-dispersion-tree-two-limit-rudin: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.S1ClusterCT1NonT2NonCM < Cardinal.continuum) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_cardinality_lt_continuum
-- corkscrew-dispersion-tree-two-limit-rudin: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_coherentSpace
-- corkscrew-dispersion-tree-two-limit-rudin: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.S1ClusterCT1NonT2NonCM), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_ccc
-- corkscrew-dispersion-tree-two-limit-rudin: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_countablyTightSpace
-- corkscrew-dispersion-tree-two-limit-rudin: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.not_countablyMetacompactSpace
-- corkscrew-dispersion-tree-two-limit-rudin: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCT1NonT2NonCM :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.hasDispersionPoint
-- corkscrew-dispersion-tree-two-limit-rudin: lindelof = false
example : ¬(LindelofSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_lindelofSpace
-- corkscrew-dispersion-tree-two-limit-rudin: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCT1NonT2NonCM :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.stronglyConnectedSpace
-- corkscrew-dispersion-tree-two-limit-rudin: subsingleton = false
example : ¬(Subsingleton TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.not_subsingleton
-- corkscrew-dispersion-tree-two-limit-rudin: t1 = true
example : T1Space TopologyByExample.S1ClusterCT1NonT2NonCM :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.t1Space
-- corkscrew-dispersion-tree-two-limit-rudin: t2 = false
example : ¬(T2Space TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.not_t2Space
-- corkscrew-dispersion-tree-two-limit-rudin: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.EmbeddedDoubleLimits.corkscrew
-- corkscrew-dispersion-tree-two-limit-rudin: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_weaklyLocallyCompactSpace
-- Condition nonempty of corkscrew-dispersion-tree-two-limit-rudin
example : Nonempty TopologyByExample.S1ClusterCT1NonT2NonCM :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-two-limit-rudin
example : Nontrivial TopologyByExample.S1ClusterCT1NonT2NonCM :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.nontrivial
-- countable-complement-extension
noncomputable example : TopologicalSpace TopologyByExample.CountableComplementExtension := inferInstance
-- countable-complement-extension: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.anticompactSpace
-- countable-complement-extension: baire = true
example : BaireSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.baireSpace
-- countable-complement-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_biconnected
-- countable-complement-extension: cardinality-c = true
example : Cardinal.mk TopologyByExample.CountableComplementExtension = Cardinal.continuum :=
    Cardinal.mk_real
-- countable-complement-extension: connected = true
example : PreconnectedSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.preconnectedSpace
-- countable-complement-extension: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.CountableComplementExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.CountableComplementExtension.countableChainCondition
-- countable-complement-extension: countable-sets-closed = true
example : TopologyByExample.CountableSetsClosed TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.countableSetsClosed
-- countable-complement-extension: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.TailCleanupMainClosures.countableComplementExtension_not_countablyTightSpace
-- countable-complement-extension: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_countablyMetacompactSpace
-- countable-complement-extension: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableComplementExtension :=
    TopologyByExample.TailCleanupMainClosures.countableComplementExtension_hasCountableDispersionSet
-- countable-complement-extension: lindelof = true
example : LindelofSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.lindelofSpace
-- countable-complement-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_locallyConnectedSpace
-- countable-complement-extension: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_pseudocompactSpace
-- countable-complement-extension: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_semiregularSpace
-- countable-complement-extension: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_separableSpace
-- countable-complement-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.submetrizableSpace
-- countable-complement-extension: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.weightAtMostContinuum
-- Result countable-complement-extension/open-sets: The open sets are the sets $U \setminus C$
noncomputable example := @TopologyByExample.CountableComplementExtension.isOpen_iff
assert_standard_axioms TopologyByExample.CountableComplementExtension.isOpen_iff
-- Result countable-complement-extension/meagre-sets: The meagre sets are the Euclidean meagre sets
noncomputable example := @TopologyByExample.CountableComplementExtension.isMeagre_iff
assert_standard_axioms TopologyByExample.CountableComplementExtension.isMeagre_iff
-- Condition nonempty of countable-complement-extension
example : Nonempty TopologyByExample.CountableComplementExtension :=
    inferInstance
-- countable-power-sorgenfrey-line
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
-- countable-power-sorgenfrey-line: baire = true
example : BaireSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SpaceProperties.SorgenfreyPowerBaire.baireSpace
-- countable-power-sorgenfrey-line: closed-discrete-continuum = true
example : ∃ s : Set (ℕ → TopologyByExample.SorgenfreyLine), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SorgenfreyLine.closedDiscrete_countablePower
-- countable-power-sorgenfrey-line: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.OpenProblemSpaceProperties.countablePower_sorgenfreyLine_not_countablyParacompact
-- countable-power-sorgenfrey-line: gdelta-space = true
example : TopologyByExample.GDeltaSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.gdeltaSpace_countable
-- Condition nonempty of countable-power-sorgenfrey-line
example : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) :=
    inferInstance
-- deleted-tychonoff-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.DeletedTychonoffCorkscrew.Space := inferInstance
-- deleted-tychonoff-corkscrew: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space = Cardinal.aleph 1 :=
    TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- deleted-tychonoff-corkscrew: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- deleted-tychonoff-corkscrew: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Case 1 of deleted-tychonoff-corkscrew/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Case 2 of deleted-tychonoff-corkscrew/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Case 1 of deleted-tychonoff-corkscrew/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Case 2 of deleted-tychonoff-corkscrew/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- deleted-tychonoff-corkscrew: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_completelyRegularSpace
-- deleted-tychonoff-corkscrew: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DeletedTychonoffCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_countableChainCondition
-- deleted-tychonoff-corkscrew: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.BouquetClassical.deleted_cork_dim
-- deleted-tychonoff-corkscrew: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.deletedTychonoffCorkscrew_not_countablyTightSpace
-- deleted-tychonoff-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.DeletedTychonoffCorkscrew.countablyMetacompactSpace
-- deleted-tychonoff-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_countablyParacompactSpace
-- deleted-tychonoff-corkscrew: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_firstCountableTopology
-- deleted-tychonoff-corkscrew: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_metacompactSpace
-- deleted-tychonoff-corkscrew: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_pseudocompactSpace
-- deleted-tychonoff-corkscrew: regular = true
example : RegularSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    inferInstance
-- deleted-tychonoff-corkscrew: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.DeletedTychonoffCorkscrew.scatteredSpace
-- deleted-tychonoff-corkscrew: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.deletedTychonoffCorkscrew_not_sequentiallyDiscreteSpace
-- deleted-tychonoff-corkscrew: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_stronglyKC
-- deleted-tychonoff-corkscrew: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.DeletedTychonoffCorkscrew.totallySeparatedSpace
-- deleted-tychonoff-corkscrew: well-based = true
example : TopologyByExample.RadialMore.WellBased TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.RadialMore.deletedCork
-- Result deleted-tychonoff-corkscrew/closed-plank: The closed plank quadrants
noncomputable example := @TopologyByExample.DeletedTychonoffCorkscrew.closedEmbedding_chart
assert_standard_axioms TopologyByExample.DeletedTychonoffCorkscrew.closedEmbedding_chart
-- Result deleted-tychonoff-corkscrew/compact-neighbourhoods: Compact neighbourhoods of ordinary points
noncomputable example := @TopologyByExample.DeletedTychonoffCorkscrew.exists_compact_mem_nhds_chart
assert_standard_axioms TopologyByExample.DeletedTychonoffCorkscrew.exists_compact_mem_nhds_chart
-- Result deleted-tychonoff-corkscrew/cardinality: Cardinality
noncomputable example := @TopologyByExample.DeletedTychonoffCorkscrew.cardinality
assert_standard_axioms TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Condition nonempty of deleted-tychonoff-corkscrew
example : Nonempty TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of deleted-tychonoff-corkscrew
example : Nontrivial TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    inferInstance
-- diamond-scattered-interval-quotient
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) := inferInstance
-- diamond-scattered-interval-quotient: perfectly-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-quotient: scattered = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-quotient: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    TopologyByExample.MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_separableSpace required_pos_diamond
-- diamond-scattered-interval-quotient: sequentially-compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    TopologyByExample.MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace required_pos_diamond
-- diamond-scattered-interval-quotient: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-quotient: totally-separated = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-quotient: zero-dimensional = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond)) :=
    TopologyByExample.Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace required_pos_diamond
-- Condition nonempty of diamond-scattered-interval-quotient
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of diamond-scattered-interval-quotient
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- dispersion-cantor-chain
noncomputable example : TopologicalSpace TopologyByExample.DispersionCantorChain := inferInstance
-- dispersion-cantor-chain: cardinality-c = true
example : Cardinal.mk TopologyByExample.DispersionCantorChain = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.dispersionCantor_card
-- dispersion-cantor-chain: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.not_coherentSpace
-- dispersion-cantor-chain: compact = false
example : ¬(CompactSpace TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.DispersionCantorChain.not_compactSpace
-- dispersion-cantor-chain: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.not_firstCountableTopology
-- dispersion-cantor-chain: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.frechetUrysohnSpace
-- dispersion-cantor-chain: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain :=
    TopologyByExample.DispersionCantorChain.hasDispersionPoint
-- dispersion-cantor-chain: locally-compact = true
example : LocallyCompactSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.locallyCompactSpace
-- dispersion-cantor-chain: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.locallyRelativelyCompactSpace
-- dispersion-cantor-chain: paracompact = true
example : ParacompactSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.DispersionCantorChain.paracompactSpace
-- dispersion-cantor-chain: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.secondCategory
-- dispersion-cantor-chain: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.not_semiregularSpace
-- dispersion-cantor-chain: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.separableSpace
-- dispersion-cantor-chain: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
-- dispersion-cantor-chain: t1 = true
example : T1Space TopologyByExample.DispersionCantorChain :=
    TopologyByExample.DispersionCantorChain.t1Space
-- dispersion-cantor-chain: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.MultipleLimits.dispersion
-- Condition nonempty of dispersion-cantor-chain
example : Nonempty TopologyByExample.DispersionCantorChain :=
    inferInstance
-- Condition nontrivial of dispersion-cantor-chain
example : Nontrivial TopologyByExample.DispersionCantorChain :=
    inferInstance
-- double-pointed-cocountable
noncomputable example : TopologicalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
-- double-pointed-cocountable: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.CocountableReal.double_anticompact
-- double-pointed-cocountable: hereditarily-lindelof = true
example : HereditarilyLindelofSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.CoverMore.doubled
-- double-pointed-cocountable: p-space = true
example : TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.CocountableReal.double_p_space
-- double-pointed-cocountable: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
    TopologyByExample.CocountableTopology.double_not_pseudonormal
-- double-pointed-cocountable: radial = true
example : TopologyByExample.RadialSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.CocountableReal.double_radial
-- double-pointed-cocountable: semilocally-simply-connected = true
example : TopologyByExample.LocalHomotopy.SemiSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
    TopologyByExample.HomotopyMore.cocountable
-- double-pointed-cocountable: sigma-relatively-compact = false
example : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
    TopologyByExample.CoverGames.not_sigma_double
-- efimov-non-tight-ord-ad-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-ad-cone: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.compactSpace
-- efimov-non-tight-ord-ad-cone: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_completelyNormalSpace
-- efimov-non-tight-ord-ad-cone: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.preconnectedSpace
-- efimov-non-tight-ord-ad-cone: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_containsBetaNat
-- efimov-non-tight-ord-ad-cone: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_ccc
-- efimov-non-tight-ord-ad-cone: countable-tightness = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_countablyTightSpace
-- efimov-non-tight-ord-ad-cone: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster6MainClosures.efimovNonTightOrdADCone_not_hasCountableDispersionSet required_pos_diamond
-- efimov-non-tight-ord-ad-cone: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-ad-cone: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.t2Space
-- efimov-non-tight-ord-ad-cone: weight-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_weightAtMostContinuum
-- Condition nonempty of efimov-non-tight-ord-ad-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.nonempty
-- Condition nontrivial of efimov-non-tight-ord-ad-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.nontrivial
-- fedorchuk-partial-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) := inferInstance
-- fedorchuk-partial-duplicate: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukPartialDuplicate.not_cardinalityAtMostContinuum
-- fedorchuk-partial-duplicate: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.compactSpace
-- fedorchuk-partial-duplicate: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.completelyNormalSpace
-- fedorchuk-partial-duplicate: connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukPartialDuplicate.not_preconnectedSpace
-- fedorchuk-partial-duplicate: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukPartialDuplicate.not_ccc
-- fedorchuk-partial-duplicate: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.countablyTightSpace
-- fedorchuk-partial-duplicate: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukPartialDuplicate.not_hasNontrivialConvergentSequence
-- fedorchuk-partial-duplicate: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.t2Space
-- fedorchuk-partial-duplicate: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.weightAtMostContinuum
-- fedorchuk-partial-duplicate: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.zeroDimensionalSpace
-- Condition nonempty of fedorchuk-partial-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of fedorchuk-partial-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    inferInstance
-- fedorchuk-stalk-dup-full
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) := inferInstance
-- fedorchuk-stalk-dup-full: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.compactSpace
-- fedorchuk-stalk-dup-full: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.completelyNormalSpace
-- fedorchuk-stalk-dup-full: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.preconnectedSpace
-- fedorchuk-stalk-dup-full: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukStalkDupFull.not_containsBetaNat
-- fedorchuk-stalk-dup-full: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukStalkDupFull.not_ccc
-- fedorchuk-stalk-dup-full: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.countablyTightSpace
-- fedorchuk-stalk-dup-full: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster6MainClosures.fedorchukStalkDupFull_not_hasCountableDispersionSet required_pos_diamond
-- fedorchuk-stalk-dup-full: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukStalkDupFull.not_hasNontrivialConvergentSequence
-- fedorchuk-stalk-dup-full: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.t2Space
-- fedorchuk-stalk-dup-full: weight-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukStalkDupFull.not_weightAtMostContinuum
-- Condition nonempty of fedorchuk-stalk-dup-full
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.nonempty
-- Condition nontrivial of fedorchuk-stalk-dup-full
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.nontrivial
-- figure-eight
noncomputable example : TopologicalSpace TopologyByExample.FigureEight := inferInstance
-- figure-eight: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_abelianFundamentalGroupSpace
-- figure-eight: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.asphericalSpace
-- figure-eight: compact = true
example : CompactSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.compactSpace
-- figure-eight: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.cwComplexSpace
-- figure-eight: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.dimAtMostOneSpace
-- figure-eight: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_eulerCharacteristicZeroSpace
-- figure-eight: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_finiteFundamentalGroupSpace
-- figure-eight: finitely-generated-fundamental-group = true
example : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.finitelyGeneratedFundamentalGroupSpace
-- figure-eight: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.finitelyGeneratedHomologySpace
-- figure-eight: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.finitelyManyOrbitsSpace
-- figure-eight: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_fixedPointProperty
-- figure-eight: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.FigureEight :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.figureEight_hasCountableDispersionSet
-- figure-eight: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.homeomorphismFixedPointProperty
-- figure-eight: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_homogeneousSpace
-- figure-eight: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.FigureEight :=
    inferInstance
-- figure-eight: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_rationallyAcyclicSpace
-- figure-eight: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.torsionFreeFundamentalGroupSpace
-- figure-eight: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.torsionFreeHomologySpace
-- figure-eight: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_trivialFirstHomologySpace
-- Condition nonempty of figure-eight
example : Nonempty TopologyByExample.FigureEight :=
    inferInstance
-- finite-block-partition
noncomputable example : TopologicalSpace (TopologyByExample.OrbitArray.Point false) := inferInstance
-- finite-block-partition: countable = true
example : Countable (TopologyByExample.OrbitArray.Point false) :=
    inferInstance
-- finite-block-partition: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OrbitArray.Point false)) :=
    TopologyByExample.OrbitArray.infinite_orbits
-- finite-block-partition: partition-topology = true
example : TopologyByExample.PartitionTopologySpace (TopologyByExample.OrbitArray.Point false) :=
    TopologyByExample.OrbitArray.partition
-- Condition nonempty of finite-block-partition
example : Nonempty (TopologyByExample.OrbitArray.Point false) :=
    inferInstance
-- Condition nontrivial of finite-block-partition
example : Nontrivial (TopologyByExample.OrbitArray.Point false) :=
    inferInstance
-- finite-support-extension-crowded-ultrafilter
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportExtension.CrowdedFilter := inferInstance
-- finite-support-extension-crowded-ultrafilter: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    TopologyByExample.FiniteSupportExtension.CrowdedFilter.anticompactSpace
-- finite-support-extension-crowded-ultrafilter: baire = false
example : ¬(BaireSpace TopologyByExample.FiniteSupportExtension.CrowdedFilter) :=
    TopologyByExample.FiniteSupportExtension.CrowdedFilter.not_baireSpace
-- finite-support-extension-crowded-ultrafilter: countable = true
example : Countable TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    inferInstance
-- finite-support-extension-crowded-ultrafilter: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    inferInstance
-- Condition nonempty of finite-support-extension-crowded-ultrafilter
example : Nonempty TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    inferInstance
-- Condition nontrivial of finite-support-extension-crowded-ultrafilter
example : Nontrivial TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    ⟨⟨TopologyByExample.FiniteSupportExtension.vertex ∅, TopologyByExample.FiniteSupportExtension.vertex {(TopologyByExample.UltrafilterTopology.equivNat _).symm 0}, by simp⟩⟩
-- franklin-rajagopalan-space
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalan := inferInstance
-- franklin-rajagopalan-space: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum :=
    TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
-- Case 1 of franklin-rajagopalan-space/cardinality-c: tower-number-continuum → cardinality-c = true
example : (TopologyByExample.towerNumber = Cardinal.continuum) → (Cardinal.mk TopologyByExample.FranklinRajagopalan = Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.continuum TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Case 2 of franklin-rajagopalan-space/cardinality-c: ~tower-number-continuum → cardinality-c = false
example : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalan = Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_continuum TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Case 1 of franklin-rajagopalan-space/cardinality-less-than-c: tower-number-continuum → cardinality-less-than-c = false
example : (TopologyByExample.towerNumber = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Case 2 of franklin-rajagopalan-space/cardinality-less-than-c: ~tower-number-continuum → cardinality-less-than-c = true
example : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.less TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- franklin-rajagopalan-space: compact = false
example : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.not_compactSpace
-- Case 1 of franklin-rajagopalan-space/countable-tightness: tower-number-aleph-one → countable-tightness = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_countablyTightSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/countable-tightness: ~tower-number-aleph-one → countable-tightness = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-space/first-countable: tower-number-aleph-one → first-countable = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (FirstCountableTopology TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/first-countable: ~tower-number-aleph-one → first-countable = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(FirstCountableTopology TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-space/frechet-urysohn: tower-number-aleph-one → frechet-urysohn = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_frechetUrysohnSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/frechet-urysohn: ~tower-number-aleph-one → frechet-urysohn = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_frechetUrysohnSpace_of_towerNumber_ne
-- franklin-rajagopalan-space: hereditarily-separable = false
example : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
-- franklin-rajagopalan-space: normal = true
example : NormalSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instNormalSpace
-- franklin-rajagopalan-space: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
-- franklin-rajagopalan-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instScatteredSpace
-- franklin-rajagopalan-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instSeparableSpace
-- Case 1 of franklin-rajagopalan-space/sequential: tower-number-aleph-one → sequential = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (SequentialSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_sequentialSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/sequential: ~tower-number-aleph-one → sequential = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(SequentialSpace TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_sequentialSpace_of_towerNumber_ne
-- franklin-rajagopalan-space: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
-- franklin-rajagopalan-space: t2 = true
example : T2Space TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instT2Space
-- franklin-rajagopalan-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
-- franklin-rajagopalan-space: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
-- franklin-rajagopalan-space: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.franklinRajagopalan_weightAtMostContinuum
-- Result franklin-rajagopalan-space/naturals-open-dense-discrete: The natural numbers are open, dense and discrete
noncomputable example := @TopologyByExample.FranklinRajagopalan.isOpen_dense_isDiscrete_range_nat
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isOpen_dense_isDiscrete_range_nat
-- Result franklin-rajagopalan-space/basic-sets-compact-clopen: The basic sets are compact, open and closed
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_and_isClopen_basic
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_and_isClopen_basic
-- Result franklin-rajagopalan-space/locally-compact: Locally compact
noncomputable example := @TopologyByExample.FranklinRajagopalan.instLocallyCompactSpace
assert_standard_axioms TopologyByExample.FranklinRajagopalan.instLocallyCompactSpace
-- Result franklin-rajagopalan-space/indices-closed-copy-of-ordinal: The indices form a closed copy of the ordinal
noncomputable example := @TopologyByExample.FranklinRajagopalan.isClosedEmbedding_index
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isClosedEmbedding_index
-- Result franklin-rajagopalan-space/countable-sets-of-indices-compact-closure: Countable sets of indices have compact closure
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_closure_image_index
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_closure_image_index
-- Result franklin-rajagopalan-space/closed-sets-bounded-indices-compact: Closed sets with bounded indices are compact
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_of_isClosed_of_forall_le
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_of_isClosed_of_forall_le
-- Result franklin-rajagopalan-space/disjoint-closed-sets-one-bounded: Of two disjoint closed sets, one has bounded indices
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_forall_le_of_disjoint
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_forall_le_of_disjoint
-- Result franklin-rajagopalan-space/successor-indices-discrete: The successor indices form a discrete subspace
noncomputable example := @TopologyByExample.FranklinRajagopalan.discreteTopology_range_index_succ
assert_standard_axioms TopologyByExample.FranklinRajagopalan.discreteTopology_range_index_succ
-- Result franklin-rajagopalan-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
assert_standard_axioms TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Result franklin-rajagopalan-space/complete-normality-bound: If the space is completely normal, then $2^{\mathfrak{t}} \le \mathfrak{c}$
noncomputable example := @TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
assert_standard_axioms TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
-- Result franklin-rajagopalan-space/compact-sets-bounded-indices: Compact sets have bounded indices
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact
-- Result franklin-rajagopalan-space/coordinates-avoiding-compact-set: Coordinates outside a compact set lie in one basic set
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_isCompact_forall_exists_mem_basic
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_isCompact_forall_exists_mem_basic
-- Condition nonempty of franklin-rajagopalan-space
example : Nonempty TopologyByExample.FranklinRajagopalan :=
    inferInstance
-- Condition nontrivial of franklin-rajagopalan-space
example : Nontrivial TopologyByExample.FranklinRajagopalan :=
    by nontrivial_of_literal TopologyByExample.FranklinRajagopalan.not_compactSpace
-- gruenhage-nyikos-non-zd
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) := inferInstance
-- gruenhage-nyikos-non-zd: cardinality-at-most-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) ≤ Cardinal.continuum :=
    TopologyByExample.GruenhageNyikosNonZd.cardinalityAtMostContinuum
-- gruenhage-nyikos-non-zd: compact = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instCompactSpace
-- gruenhage-nyikos-non-zd: completely-normal = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instCompletelyNormalSpace
-- gruenhage-nyikos-non-zd: connected = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(PreconnectedSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosNonZd.not_preconnectedSpace
-- gruenhage-nyikos-non-zd: first-countable = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : FirstCountableTopology (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instFirstCountableTopology
-- gruenhage-nyikos-non-zd: hereditarily-paracompact = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosNonZd.not_hereditarilyParacompactSpace
-- gruenhage-nyikos-non-zd: hereditarily-separable = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosNonZd.not_hereditarilySeparableSpace
-- gruenhage-nyikos-non-zd: separable = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instSeparableSpace
-- gruenhage-nyikos-non-zd: t2 = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instT2Space
-- gruenhage-nyikos-non-zd: zero-dimensional = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(ZeroDimensionalSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosNonZd.not_zeroDimensionalSpace
-- Condition nonempty of gruenhage-nyikos-non-zd
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.nonempty
-- Condition nontrivial of gruenhage-nyikos-non-zd
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.nontrivial
-- homogeneous-star-extension
noncomputable example : TopologicalSpace TopologyByExample.RigidStarTree.Example.Space := inferInstance
-- homogeneous-star-extension: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RigidStarTree.Example.Space) :=
    TopologyByExample.RigidStarTree.Example.not_abelian
-- homogeneous-star-extension: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RigidStarTree.Example.Space) :=
    TopologyByExample.RigidStarTree.Example.not_aspherical
-- homogeneous-star-extension: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.RigidStarTree.Example.Space :=
    TopologyByExample.RigidStarTree.Example.beta
-- homogeneous-star-extension: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.RigidStarTree.Example.Space) :=
    TopologyByExample.RigidStarTree.Example.not_fg
-- homogeneous-star-extension: semilocally-simply-connected = false
example : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.RigidStarTree.Example.Space)) :=
    TopologyByExample.RigidStarTree.Example.not_semiSimple
-- homogeneous-star-extension: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RigidStarTree.Example.Space) :=
    TopologyByExample.RigidStarTree.Example.not_tf
-- homogeneous-star-extension: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RigidStarTree.Example.Space) :=
    TopologyByExample.RigidStarTree.Example.not_torsionFreeHomology
-- homogeneous-star-extension: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RigidStarTree.Example.Space) :=
    TopologyByExample.RigidStarTree.Example.not_trivialFirstHomology
-- homogeneous-star-extension: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidStarTree.Example.Space :=
    TopologyByExample.RigidStarTree.Example.unique
-- Condition nonempty of homogeneous-star-extension
example : Nonempty TopologyByExample.RigidStarTree.Example.Space :=
    inferInstance
-- Condition nontrivial of homogeneous-star-extension
example : Nontrivial TopologyByExample.RigidStarTree.Example.Space :=
    inferInstance
-- incidence-cycles
noncomputable example : TopologicalSpace TopologyByExample.IncidenceCycles.Space := inferInstance
-- incidence-cycles: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.IncidenceCycles.Space :=
    TopologyByExample.IncidenceCycles.countableMaps
-- incidence-cycles: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.IncidenceCycles.Space :=
    TopologyByExample.IncidenceCycles.noetherian
-- incidence-cycles: t1 = false
example : ¬(T1Space TopologyByExample.IncidenceCycles.Space) :=
    TopologyByExample.IncidenceCycles.not_t1
-- incidence-cycles: well-filtered = false
example : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.IncidenceCycles.Space) :=
    TopologyByExample.IncidenceCycles.not_wellFiltered
-- Result incidence-cycles/infinite-image: Infinite-image maps on the incidence space
noncomputable example := @TopologyByExample.IncidenceCycles.infinite_image
assert_standard_axioms TopologyByExample.IncidenceCycles.infinite_image
-- Result incidence-cycles/infinite-fibre: A self-map with an infinite fibre is almost constant
noncomputable example := @TopologyByExample.IncidenceCycles.almost_constant
assert_standard_axioms TopologyByExample.IncidenceCycles.almost_constant
-- Condition nonempty of incidence-cycles
example : Nonempty TopologyByExample.IncidenceCycles.Space :=
    inferInstance
-- Condition nontrivial of incidence-cycles
example : Nontrivial TopologyByExample.IncidenceCycles.Space :=
    inferInstance
-- infinite-real-projective-space
noncomputable example : TopologicalSpace TopologyByExample.InfiniteRealProjectiveSpace := inferInstance
-- infinite-real-projective-space: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.InfiniteRealProjectiveSpace :=
    TopologyByExample.InfiniteRealProjectiveSpace.asphericalSpace
-- infinite-real-projective-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.InfiniteRealProjectiveSpace = Cardinal.continuum :=
    TopologyByExample.InfiniteRealProjectiveSpace.cardinalityContinuum
-- infinite-real-projective-space: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.InfiniteRealProjectiveSpace) :=
    TopologyByExample.InfiniteRealProjectiveSpace.not_finitelyGeneratedHomologySpace
-- infinite-real-projective-space: rationally-acyclic = true
example : TopologyByExample.RationallyAcyclicSpace TopologyByExample.InfiniteRealProjectiveSpace :=
    TopologyByExample.InfiniteRealProjectiveSpace.rationallyAcyclicSpace
-- Condition nonempty of infinite-real-projective-space
example : Nonempty TopologyByExample.InfiniteRealProjectiveSpace :=
    TopologyByExample.InfiniteRealProjectiveSpace.nonempty
-- irrational-coordinate-plane
noncomputable example : TopologicalSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
-- irrational-coordinate-plane: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- irrational-coordinate-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.IrrationalCoordinatePlane = Cardinal.continuum :=
    TopologyByExample.IrrationalCoordinatePlane.cardinalityContinuum
-- irrational-coordinate-plane: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- irrational-coordinate-plane: contractible = false
example : ¬(ContractibleSpace TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_contractible
-- irrational-coordinate-plane: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
-- irrational-coordinate-plane: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
-- irrational-coordinate-plane: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_fixedPointProperty
-- irrational-coordinate-plane: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
-- irrational-coordinate-plane: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- irrational-coordinate-plane: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
-- irrational-coordinate-plane: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
-- irrational-coordinate-plane: second-countable = true
example : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- irrational-coordinate-plane: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
-- irrational-coordinate-plane: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
-- Result irrational-coordinate-plane/compact-interiors: Compact subsets have empty interior
noncomputable example := @TopologyByExample.IrrationalCoordinatePlane.interior_compact_eq_empty
assert_standard_axioms TopologyByExample.IrrationalCoordinatePlane.interior_compact_eq_empty
-- Condition nonempty of irrational-coordinate-plane
example : Nonempty TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- Condition nontrivial of irrational-coordinate-plane
example : Nontrivial TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- ivanov-zd-square
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) := inferInstance
-- ivanov-zd-square: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.IvanovZdSquare.not_cardinalityAtMostContinuum
-- ivanov-zd-square: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.compactSpace
-- ivanov-zd-square: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovZdSquare.not_completelyNormalSpace
-- ivanov-zd-square: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.IvanovZdSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovZdSquare.not_containsBetaNat
-- ivanov-zd-square: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.countablyTightSpace
-- ivanov-zd-square: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.IvanovZdSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovZdSquare.not_hasNontrivialConvergentSequence
-- ivanov-zd-square: hereditarily-separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.hereditarilySeparableSpace
-- ivanov-zd-square: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.separableSpace
-- ivanov-zd-square: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.t2Space
-- ivanov-zd-square: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.weightAtMostContinuum
-- ivanov-zd-square: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.zeroDimensionalSpace
-- Condition nonempty of ivanov-zd-square
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.nonempty
-- Condition nontrivial of ivanov-zd-square
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.nontrivial
-- kannan-branches
noncomputable example : TopologicalSpace TopologyByExample.KannanBranches.Space := inferInstance
-- kannan-branches: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.KannanBranches.Space :=
    inferInstance
-- kannan-branches: countable = true
example : Countable TopologyByExample.KannanBranches.Space :=
    inferInstance
-- kannan-branches: k-lindelof = false
example : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.KannanBranches.Space) :=
    TopologyByExample.KannanBranches.not_kLindelof
-- kannan-branches: t2 = true
example : T2Space TopologyByExample.KannanBranches.Space :=
    inferInstance
-- Result kannan-branches/closed-fan: A closed copy of the branching fan
noncomputable example := @TopologyByExample.KannanBranches.closed_embedding
assert_standard_axioms TopologyByExample.KannanBranches.closed_embedding
-- Result kannan-branches/self-maps: The only continuous self-maps are the identity and constants
noncomputable example := @TopologyByExample.KannanBranches.rigid
assert_standard_axioms TopologyByExample.KannanBranches.rigid
-- Condition nonempty of kannan-branches
example : Nonempty TopologyByExample.KannanBranches.Space :=
    inferInstance
-- Condition nontrivial of kannan-branches
example : Nontrivial TopologyByExample.KannanBranches.Space :=
    inferInstance
-- klein-bottle-cross-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.KleinProducts.Sphere.Stick := inferInstance
-- klein-bottle-cross-sphere-stick: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.nonabelian
-- klein-bottle-cross-sphere-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.asph
-- klein-bottle-cross-sphere-stick: compact = true
example : CompactSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.compact
-- klein-bottle-cross-sphere-stick: connected = true
example : PreconnectedSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.connected
-- klein-bottle-cross-sphere-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.cw
-- klein-bottle-cross-sphere-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.stickEuler
-- klein-bottle-cross-sphere-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.orbits
-- klein-bottle-cross-sphere-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.noFpp
-- klein-bottle-cross-sphere-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.hfpp
-- klein-bottle-cross-sphere-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.nonhomogeneous
-- klein-bottle-cross-sphere-stick: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.torsionFree
-- klein-bottle-cross-sphere-stick: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.stickHomology
-- klein-bottle-cross-sphere-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.stickFirst
-- Condition nonempty of klein-bottle-cross-sphere-stick
example : Nonempty TopologyByExample.KleinProducts.Sphere.Stick :=
    inferInstance
-- large-block-tree-double-power
noncomputable example : TopologicalSpace (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.DoublePower) := inferInstance
-- large-block-tree-double-power: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.DoublePower) ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.LargeBlockTrees.double_power_size
-- large-block-tree-double-power: countable-sets-closed = true
example : TopologyByExample.CountableSetsClosed (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.DoublePower) :=
    TopologyByExample.LargeBlockTrees.countable_closed
-- large-block-tree-double-power: cut-point-space = true
example : TopologyByExample.CutPointSpace (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.DoublePower) :=
    TopologyByExample.LargeBlockTrees.cut
-- large-block-tree-double-power: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.DoublePower) :=
    TopologyByExample.LargeBlockTrees.unique
-- Condition nonempty of large-block-tree-double-power
example : Nonempty (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.DoublePower) :=
    inferInstance
-- Condition nontrivial of large-block-tree-double-power
example : Nontrivial (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.DoublePower) :=
    inferInstance
-- levelled-finite-set-hull-coded-cylinder
noncomputable example : TopologicalSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder := inferInstance
-- levelled-finite-set-hull-coded-cylinder: core-compact = true
example : TopologyByExample.CoreCompactSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder :=
    inferInstance
-- levelled-finite-set-hull-coded-cylinder: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder) :=
    TopologyByExample.SatSQ.LevelledHullCodedCylinder.not_preirreducibleSpace
-- levelled-finite-set-hull-coded-cylinder: t0 = true
example : T0Space TopologyByExample.SatSQ.LevelledHullCodedCylinder :=
    inferInstance
-- levelled-finite-set-hull-coded-cylinder: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder :=
    inferInstance
-- levelled-finite-set-hull-coded-cylinder: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder) :=
    TopologyByExample.SatSQ.LevelledHullCodedCylinder.not_weaklyLocallyCompactSpace
-- Condition nonempty of levelled-finite-set-hull-coded-cylinder
example : Nonempty TopologyByExample.SatSQ.LevelledHullCodedCylinder :=
    inferInstance
-- lexicographic-interval-cantor
noncomputable example : TopologicalSpace TopologyByExample.LexicographicIntervalCantor.Space := inferInstance
-- lexicographic-interval-cantor: cardinality-c = true
example : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.lexicographicIntervalCantor_cardinalityContinuum
-- lexicographic-interval-cantor: compact = true
example : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.compactSpace
-- lexicographic-interval-cantor: connected = false
example : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
    TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
-- lexicographic-interval-cantor: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
-- lexicographic-interval-cantor: first-countable = true
example : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
-- lexicographic-interval-cantor: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
-- lexicographic-interval-cantor: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder :=
    TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
-- lexicographic-interval-cantor: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
    TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
-- lexicographic-interval-cantor: t2 = true
example : T2Space TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.t2Space
-- lexicographic-interval-cantor: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
-- lexicographic-interval-cantor: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
-- Condition nonempty of lexicographic-interval-cantor
example : Nonempty TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.nonempty
-- Condition nontrivial of lexicographic-interval-cantor
example : Nontrivial TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.nontrivial
-- lexicographic-square
noncomputable example : TopologicalSpace TopologyByExample.LexicographicSquare := inferInstance
-- lexicographic-square: cardinality-c = true
example : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
-- lexicographic-square: complete-linearly-orderable = true
example : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare inferInstance o.toLinearOrder.toPartialOrder.toPreorder :=
    TopologyByExample.LexicographicSquare.completeOrderWitness
-- lexicographic-square: connected = true
example : PreconnectedSpace TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
-- lexicographic-square: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LexicographicSquare.not_countableChainCondition
-- lexicographic-square: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.CozeroMore.not_lex_square
-- lexicographic-square: first-countable = true
example : FirstCountableTopology TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instFirstCountableTopology
-- lexicographic-square: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LexicographicSquare) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.lexicographicSquare_not_hasCountableDispersionSet
-- lexicographic-square: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
-- lexicographic-square: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
-- lexicographic-square: proximal = false
example : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.ProximalSpace.not_lex_square
-- lexicographic-square: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
-- Result lexicographic-square/joined-iff-same-first-coordinate: Paths stay in vertical segments
noncomputable example := @TopologyByExample.LexicographicSquare.joined_iff
assert_standard_axioms TopologyByExample.LexicographicSquare.joined_iff
-- Condition nonempty of lexicographic-square
example : Nonempty TopologyByExample.LexicographicSquare :=
    inferInstance
-- lindelof-uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne := inferInstance
-- lindelof-uniform-ultrafilter-omega1: baire = false
example : ¬(BaireSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_baireSpace
-- lindelof-uniform-ultrafilter-omega1: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.biconnectedSpace
-- lindelof-uniform-ultrafilter-omega1: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- lindelof-uniform-ultrafilter-omega1: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_hasDispersionPoint
-- lindelof-uniform-ultrafilter-omega1: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_homogeneousSpace
-- lindelof-uniform-ultrafilter-omega1: lindelof = true
example : LindelofSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.lindelofSpace
-- lindelof-uniform-ultrafilter-omega1: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.locallyConnectedSpace
-- lindelof-uniform-ultrafilter-omega1: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_separableSpace
-- lindelof-uniform-ultrafilter-omega1: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_sigmaCompactSpace
-- lindelof-uniform-ultrafilter-omega1: t1 = true
example : T1Space TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.t1Space
-- lindelof-uniform-ultrafilter-omega1: t2 = false
example : ¬(T2Space TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_t2Space
-- lindelof-uniform-ultrafilter-omega1: gdelta-points = false
example : ¬(∀ x : TopologyByExample.LindelofUniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.LindelofUniformUltrafilterOmegaOne)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofUniform_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- lindelof-uniform-ultrafilter-omega1: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofUniform_spread))
-- lindelof-uniform-ultrafilter-omega1: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofUniform_tightness))
-- lindelof-uniform-ultrafilter-omega1: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.LindelofUniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.lindelofUniform_size
-- lindelof-uniform-ultrafilter-omega1: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.lindelofUniform_piCharacter))
-- Condition nonempty of lindelof-uniform-ultrafilter-omega1
example : Nonempty TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    inferInstance
-- Condition nontrivial of lindelof-uniform-ultrafilter-omega1
example : Nontrivial TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.nontrivial
-- long-lexicographic-product
noncomputable example : TopologicalSpace TopologyByExample.LongLexicographicProduct := inferInstance
-- long-lexicographic-product: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
-- long-lexicographic-product: cardinality-c = true
example : Cardinal.mk TopologyByExample.LongLexicographicProduct = Cardinal.continuum :=
    TopologyByExample.LongLexicographicProduct.cardinality_continuum
-- long-lexicographic-product: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- long-lexicographic-product: connected = true
example : PreconnectedSpace TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- long-lexicographic-product: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LongLexicographicProduct.not_countableChainCondition
-- long-lexicographic-product: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.TailCleanupMainClosures.longLexicographicProduct_not_countablyTightSpace
-- long-lexicographic-product: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
-- long-lexicographic-product: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.TailCleanupMainClosures.longLexicographicProduct_not_hasCountableDispersionSet
-- long-lexicographic-product: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- long-lexicographic-product: normal = false
example : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.LongLexicographicProduct.not_normalSpace
-- long-lexicographic-product: omega-bounded = true
example : ∀ s : Set TopologyByExample.LongLexicographicProduct, s.Countable → IsCompact (closure s) :=
    TopologyByExample.LongLexicographicProduct.omegaBounded
-- long-lexicographic-product: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.LongLexicographicProduct :=
    TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
-- long-lexicographic-product: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- long-lexicographic-product: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct :=
    TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
-- long-lexicographic-product: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.LongLexicographicProduct) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_longLexProduct))
-- Result long-lexicographic-product/conditionally-complete: Bounded sets have least upper bounds
noncomputable example := @TopologyByExample.LongLexicographicRay.exists_isLUB
assert_standard_axioms TopologyByExample.LongLexicographicRay.exists_isLUB
-- Condition nonempty of long-lexicographic-product
example : Nonempty TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- Condition nontrivial of long-lexicographic-product
example : Nontrivial TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- miller-diamond-sum-attachment
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) := inferInstance
-- miller-diamond-sum-attachment: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.biconnectedSpace required_pos_diamond
-- miller-diamond-sum-attachment: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.MainClosures.millerDiamondSum_cardinal_eq required_pos_diamond
-- miller-diamond-sum-attachment: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.completelyNormalSpace required_pos_diamond
-- miller-diamond-sum-attachment: countably-metacompact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.countablyMetacompactSpace required_pos_diamond
-- miller-diamond-sum-attachment: first-countable = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.MainClosures.millerDiamondSum_not_firstCountableTopology required_pos_diamond
-- miller-diamond-sum-attachment: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.MainClosures.millerDiamondSum_hasCountableDispersionSet required_pos_diamond
-- miller-diamond-sum-attachment: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_hasDispersionPoint required_pos_diamond
-- miller-diamond-sum-attachment: paracompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_paracompactSpace required_pos_diamond
-- miller-diamond-sum-attachment: perfectly-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_perfectlyNormalSpace required_pos_diamond
-- miller-diamond-sum-attachment: pseudocompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.MainClosures.millerDiamondSum_not_pseudocompactSpace required_pos_diamond
-- miller-diamond-sum-attachment: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.MainClosures.millerDiamondSum_separableSpace required_pos_diamond
-- miller-diamond-sum-attachment: sequentially-discrete = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.MainClosures.millerDiamondSum_not_sequentiallyDiscreteSpace required_pos_diamond
-- Condition nonempty of miller-diamond-sum-attachment
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.nonempty required_pos_diamond
-- Condition nontrivial of miller-diamond-sum-attachment
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.nontrivial required_pos_diamond
-- nat-top-scott
noncomputable example : TopologicalSpace TopologyByExample.NatTopScottSpace := inferInstance
-- nat-top-scott: b-space = true
example : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.NatTopScottSpace :=
    TopologyByExample.natTopScottSpace_completelyNormalSpace
-- nat-top-scott: countable = true
example : Countable TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: d-space = true
example : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: finite = false
example : ¬(Finite TopologyByExample.NatTopScottSpace) :=
    TopologyByExample.NatTopScottSpace.not_finite
-- nat-top-scott: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.NatTopScottSpace :=
    TopologyByExample.NatTopScottSpace.preirreducibleSpace
-- nat-top-scott: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NatTopScottSpace) :=
    TopologyByExample.natTopScottSpace_not_scatteredSpace
-- nat-top-scott: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) :=
    TopologyByExample.NatTopScottSpace.not_tdSpace
-- nat-top-scott: t0 = true
example : T0Space TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.NatTopScottSpace :=
    TopologyByExample.NatTopScottSpace.ultraconnectedSpace
-- Condition nonempty of nat-top-scott
example : Nonempty TopologyByExample.NatTopScottSpace :=
    inferInstance
-- non-homogeneous-uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne := inferInstance
-- non-homogeneous-uniform-ultrafilter-omega1: baire = false
example : ¬(BaireSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_baireSpace
-- non-homogeneous-uniform-ultrafilter-omega1: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.biconnectedSpace
-- non-homogeneous-uniform-ultrafilter-omega1: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- non-homogeneous-uniform-ultrafilter-omega1: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_hasDispersionPoint
-- non-homogeneous-uniform-ultrafilter-omega1: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_homogeneousSpace
-- non-homogeneous-uniform-ultrafilter-omega1: lindelof = false
example : ¬(LindelofSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_lindelofSpace
-- non-homogeneous-uniform-ultrafilter-omega1: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.locallyConnectedSpace
-- non-homogeneous-uniform-ultrafilter-omega1: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_separableSpace
-- non-homogeneous-uniform-ultrafilter-omega1: t1 = true
example : T1Space TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.t1Space
-- non-homogeneous-uniform-ultrafilter-omega1: t2 = false
example : ¬(T2Space TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_t2Space
-- non-homogeneous-uniform-ultrafilter-omega1: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_extent))
-- non-homogeneous-uniform-ultrafilter-omega1: gdelta-points = false
example : ¬(∀ x : TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- non-homogeneous-uniform-ultrafilter-omega1: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_spread))
-- non-homogeneous-uniform-ultrafilter-omega1: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_tightness))
-- non-homogeneous-uniform-ultrafilter-omega1: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_size
-- non-homogeneous-uniform-ultrafilter-omega1: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_piCharacter))
-- Condition nonempty of non-homogeneous-uniform-ultrafilter-omega1
example : Nonempty TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    inferInstance
-- Condition nontrivial of non-homogeneous-uniform-ultrafilter-omega1
example : Nontrivial TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.nontrivial
-- omega-one-tail-rationals-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailRationalsIndiscrete := inferInstance
-- omega-one-tail-rationals-indiscrete: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_injectivelyPathConnectedSpace
-- omega-one-tail-rationals-indiscrete: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_biconnectedSpace
-- omega-one-tail-rationals-indiscrete: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.card_at_most_2_to_c
-- Case 1 of omega-one-tail-rationals-indiscrete/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-rationals-indiscrete/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.cardinal_aleph_one
-- Case 1 of omega-one-tail-rationals-indiscrete/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-rationals-indiscrete/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.cardinal_aleph_one
-- omega-one-tail-rationals-indiscrete: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.coherent
-- omega-one-tail-rationals-indiscrete: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_compactSpace
-- omega-one-tail-rationals-indiscrete: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.completelyNormalSpace
-- omega-one-tail-rationals-indiscrete: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-rationals-indiscrete: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.countablyCompactSpace
-- omega-one-tail-rationals-indiscrete: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-rationals-indiscrete: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.firstCountable
-- omega-one-tail-rationals-indiscrete: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-rationals-indiscrete: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-rationals-indiscrete: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-rationals-indiscrete: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.not_locallyCompact
-- omega-one-tail-rationals-indiscrete: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_locallyConnectedSpace
-- omega-one-tail-rationals-indiscrete: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-rationals-indiscrete: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailRationalsIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-rationals-indiscrete: regular = false
example : ¬(RegularSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_regularSpace
-- omega-one-tail-rationals-indiscrete: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailRationalsIndiscrete)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.not_secondCategory
-- omega-one-tail-rationals-indiscrete: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-rationals-indiscrete: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.separable
-- omega-one-tail-rationals-indiscrete: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-rationals-indiscrete: t0 = false
example : ¬(T0Space TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_t0Space
-- omega-one-tail-rationals-indiscrete: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.ultraconnectedSpace
-- omega-one-tail-rationals-indiscrete: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-rationals-indiscrete: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-rationals-indiscrete: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-rationals-indiscrete
example : Nonempty TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-rationals-indiscrete
example : Nontrivial TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.nontrivial
-- power-nat-scott
noncomputable example : TopologicalSpace TopologyByExample.PowerNatScottSpace := inferInstance
-- power-nat-scott: b-space = true
example : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: compact = true
example : CompactSpace TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.powerNatScottSpace_not_completelyNormalSpace
-- power-nat-scott: countable = false
example : ¬(Countable TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.PowerNatScottSpace.not_countable
-- power-nat-scott: d-space = true
example : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: fully-t4 = true
example : TopologyByExample.FullyT4Space TopologyByExample.PowerNatScottSpace :=
    TopologyByExample.powerNatScottSpace_fullyT4Space
-- power-nat-scott: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.powerNatScottSpace_not_hasCountableDispersionSet
-- power-nat-scott: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.PowerNatScottSpace :=
    TopologyByExample.PowerNatScottSpace.preirreducibleSpace
-- power-nat-scott: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.PowerNatScottSpace :=
    TopologyByExample.powerNatScottSpace_locallyInjectivelyPathConnectedSpace
-- power-nat-scott: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.PowerNatScottSpace.not_noetherianSpace
-- power-nat-scott: second-countable = true
example : SecondCountableTopology TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.PowerNatScottSpace.not_tdSpace
-- power-nat-scott: t0 = true
example : T0Space TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.PowerNatScottSpace :=
    TopologyByExample.PowerNatScottSpace.ultraconnectedSpace
-- Condition nonempty of power-nat-scott
example : Nonempty TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- rational-intervals-upper-set-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval := inferInstance
-- rational-intervals-upper-set-space: anticompact = false
example : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_anticompactSpace
-- rational-intervals-upper-set-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_biconnectedSpace
-- rational-intervals-upper-set-space: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.coherentSpace
-- rational-intervals-upper-set-space: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.compact_open
-- rational-intervals-upper-set-space: countable = true
example : Countable TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.ExtensionCardinality.rational_intervals
-- rational-intervals-upper-set-space: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_countablyMetacompactSpace
-- rational-intervals-upper-set-space: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.homogeneous
-- rational-intervals-upper-set-space: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.preirreducibleSpace
-- rational-intervals-upper-set-space: limit-point-compact = true
example : ∀ s : Set TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.limitPointCompact
-- rational-intervals-upper-set-space: locally-compact = true
example : LocallyCompactSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.locallyCompactSpace
-- rational-intervals-upper-set-space: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.locallyPathConnectedSpace
-- rational-intervals-upper-set-space: normal = false
example : ¬(NormalSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_normalSpace
-- rational-intervals-upper-set-space: second-countable = true
example : SecondCountableTopology TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.secondCountableTopology
-- rational-intervals-upper-set-space: t0 = true
example : T0Space TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.t0Space
-- rational-intervals-upper-set-space: t1 = false
example : ¬(T1Space TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.nonT1
-- real-projective-plane-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WRP2 := inferInstance
-- real-projective-plane-oscillating-wedge: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.abelian
-- real-projective-plane-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.compact
-- real-projective-plane-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.connected
-- real-projective-plane-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.cw
-- real-projective-plane-oscillating-wedge: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.finite
-- real-projective-plane-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP2) :=
    TopologyByExample.Wild.WRP2.orbits
-- real-projective-plane-oscillating-wedge: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2) :=
    TopologyByExample.Wild.WRP2.hspace
-- real-projective-plane-oscillating-wedge: rationally-acyclic = true
example : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.rat
-- real-projective-plane-oscillating-wedge: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP2) :=
    TopologyByExample.Wild.WRP2.simply
-- Condition nonempty of real-projective-plane-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WRP2 :=
    inferInstance
-- reciprocal-sequence-and-interval
noncomputable example : TopologicalSpace (ℕ ⊕ unitInterval) := inferInstance
-- reciprocal-sequence-and-interval: linearly-orderable = true
example : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
-- Result reciprocal-sequence-and-interval/accumulation: Infinite accumulation without condensation
noncomputable example := @TopologyByExample.BookIllustrations.reciprocal_accumulation
assert_standard_axioms TopologyByExample.BookIllustrations.reciprocal_accumulation
-- Result reciprocal-sequence-and-interval/separated-sum: The reciprocal sequence and distant interval form a topological sum
noncomputable example := @TopologyByExample.ReciprocalSubsets.intervalUnionHomeomorph
assert_standard_axioms TopologyByExample.ReciprocalSubsets.intervalUnionHomeomorph
-- refined-rigid-tree
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeRefinement.X := inferInstance
-- refined-rigid-tree: countable = true
example : Countable TopologyByExample.RigidTreeRefinement.X :=
    TopologyByExample.RigidTreeRefinement.countableX
-- refined-rigid-tree: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.RigidTreeRefinement.X :=
    TopologyByExample.RigidTreeRefinement.extremallyDisconnected
-- refined-rigid-tree: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidTreeRefinement.X) :=
    TopologyByExample.RigidTreeRefinement.not_hasIsolatedPoint
-- refined-rigid-tree: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X :=
    TopologyByExample.RigidTreeRefinement.rigid
-- refined-rigid-tree: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RigidTreeRefinement.X) :=
    TopologyByExample.RigidTreeRefinement.not_semiregular
-- refined-rigid-tree: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X :=
    TopologyByExample.RigidTreeRefinement.totallySeparated
-- Condition nonempty of refined-rigid-tree
example : Nonempty TopologyByExample.RigidTreeRefinement.X :=
    inferInstance
-- Condition nontrivial of refined-rigid-tree
example : Nontrivial TopologyByExample.RigidTreeRefinement.X :=
    inferInstance
-- reverse-nat-extension-omega-one
noncomputable example : TopologicalSpace TopologyByExample.ReverseNatExtensionOmegaOne := inferInstance
-- reverse-nat-extension-omega-one: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.ReverseNatExtensionOmegaOne.not_biconnectedSpace
-- reverse-nat-extension-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.ReverseNatExtensionOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_card_le
-- reverse-nat-extension-omega-one: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_coherentSpace
-- reverse-nat-extension-omega-one: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.completelyNormalSpace
-- reverse-nat-extension-omega-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ReverseNatExtensionOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_ccc
-- reverse-nat-extension-omega-one: countable = false
example : ¬(Countable TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.ExtensionCardinality.reverse_ordinal
-- reverse-nat-extension-omega-one: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.ReverseNatExtensionOmegaOne.not_countablyMetacompactSpace
-- reverse-nat-extension-omega-one: first-countable = true
example : FirstCountableTopology TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_firstCountableTopology
-- reverse-nat-extension-omega-one: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_hasCountableDispersionSet
-- reverse-nat-extension-omega-one: locally-compact = true
example : LocallyCompactSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_locallyCompactSpace
-- reverse-nat-extension-omega-one: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.ReverseNatExtensionOmegaOne.not_locallyConnectedSpace
-- reverse-nat-extension-omega-one: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_locallyRelativelyCompactSpace
-- reverse-nat-extension-omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.scatteredSpace
-- reverse-nat-extension-omega-one: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_semiregularSpace
-- reverse-nat-extension-omega-one: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_sigmaCompactSpace
-- reverse-nat-extension-omega-one: sigma-locally-finite-base = false
example : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_sigmaLocallyFiniteBase
-- reverse-nat-extension-omega-one: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.ultraconnectedSpace
-- reverse-nat-extension-omega-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.ReverseNatExtensionOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_reverseNatOrdinal
-- Condition nonempty of reverse-nat-extension-omega-one
example : Nonempty TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.nonempty
-- Condition nontrivial of reverse-nat-extension-omega-one
example : Nontrivial TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.nontrivial
-- right-order-reals-times-discrete-reals
noncomputable example : TopologicalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) := inferInstance
-- right-order-reals-times-discrete-reals: hereditarily-collectionwise-normal = true
example : TopologyByExample.HereditarilyCollectionwiseNormalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) :=
    TopologyByExample.RightOrderRealsTimesDiscreteReals.hereditaryCollectionwise
-- right-order-reals-times-discrete-reals: limit-point-compact = true
example : ∀ s : Set (Topology.WithUpper ℝ × WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.RightOrderRealsTimesDiscreteReals.limitPointCompact
-- right-order-reals-times-discrete-reals: semilocally-simply-connected = true
example : TopologyByExample.LocalHomotopy.SemiSimple ((Topology.WithUpper ℝ × WithDiscreteTopology ℝ)) :=
    TopologyByExample.HomotopyMore.rightProduct
-- right-order-reals-times-discrete-reals: strongly-collectionwise-normal = true
example : TopologyByExample.StronglyCollectionwiseNormalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) :=
    TopologyByExample.RightOrderRealsTimesDiscreteReals.stronglyCollectionwise
-- right-order-reals-times-discrete-reals: countable-chain-condition = false
example : ¬(∀ S : Set (Set (Topology.WithUpper ℝ × WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_upper_discReal))
-- right-order-reals-times-discrete-reals: lindelof = false
example : ¬(LindelofSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.lindelofDegree_upper_discReal))
-- rudin-dowker-space
noncomputable example : TopologicalSpace TopologyByExample.RudinDowker.Space := inferInstance
-- rudin-dowker-space: below-measurable = true
example : TopologyByExample.BelowMeasurable TopologyByExample.RudinDowker.Space :=
    TopologyByExample.BelowMeasurable.rudin
-- rudin-dowker-space: cardinality-aleph-one = false
example : ¬(Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.aleph 1) :=
    TopologyByExample.CardinalityAlephOne.ne_of_sequences TopologyByExample.RudinDowker.cardinality
-- Case 1 of rudin-dowker-space/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinDowker.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of rudin-dowker-space/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinDowker.Space ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of rudin-dowker-space/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum) :=
    TopologyByExample.RudinDowker.cardinalityContinuum_of_alephOmega_le
-- Case 2 of rudin-dowker-space/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum)) :=
    TopologyByExample.RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le
-- rudin-dowker-space: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.RudinDowker.Space < Cardinal.continuum) :=
    TopologyByExample.RudinDowker.not_cardinality_less_than_continuum
-- rudin-dowker-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_compactOpenHomeoGroup
-- rudin-dowker-space: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_completelyNormalSpace
-- rudin-dowker-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.RudinDowker.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RudinDowker.not_countableChainCondition
-- rudin-dowker-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_countablyTightSpace
-- rudin-dowker-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_countablyParacompactSpace
-- rudin-dowker-space: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_extremallyDisconnected
-- rudin-dowker-space: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinDowker.Space :=
    inferInstance
-- rudin-dowker-space: normal = true
example : NormalSpace TopologyByExample.RudinDowker.Space :=
    inferInstance
-- rudin-dowker-space: p-space = true
example : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space :=
    inferInstance
-- rudin-dowker-space: realcompact = false
example : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
-- rudin-dowker-space: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_scatteredSpace
-- rudin-dowker-space: strongly-collectionwise-normal = true
example : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.RudinDowker.Space :=
    TopologyByExample.RudinDowker.strongCollectionwise
-- rudin-dowker-space: t2 = true
example : T2Space TopologyByExample.RudinDowker.Space :=
    inferInstance
-- Result rudin-dowker-space/cardinal-comparisons: Comparisons with the continuum
noncomputable example := @TopologyByExample.RudinDowker.cardinal_eq_continuum_iff
assert_standard_axioms TopologyByExample.RudinDowker.cardinal_eq_continuum_iff
-- Result rudin-dowker-space/cardinality: Cardinality $\aleph_\omega^{\aleph_0}$
noncomputable example := @TopologyByExample.RudinDowker.cardinality
assert_standard_axioms TopologyByExample.RudinDowker.cardinality
-- Result rudin-dowker-space/closed-tail-obstruction: The decreasing closed-tail obstruction
noncomputable example := @TopologyByExample.RudinDowker.closed_tail_obstruction
assert_standard_axioms TopologyByExample.RudinDowker.closed_tail_obstruction
-- Result rudin-dowker-space/collectionwise-normality: Disjoint neighbourhoods for every discrete family
noncomputable example := @TopologyByExample.RudinDowker.collectionwise_normal
assert_standard_axioms TopologyByExample.RudinDowker.collectionwise_normal
-- Result rudin-dowker-space/cone-separation: Cones avoiding a locally avoidable relation
noncomputable example := @TopologyByExample.RudinDowker.exists_pair_free_cone
assert_standard_axioms TopologyByExample.RudinDowker.exists_pair_free_cone
-- Result rudin-dowker-space/interval-product: The interval product is not normal
noncomputable example := @TopologyByExample.RudinDowker.not_normalSpace_prod_unitInterval
assert_standard_axioms TopologyByExample.RudinDowker.not_normalSpace_prod_unitInterval
-- Result rudin-dowker-space/power-continuum-comparison: Comparison with the power set of the continuum
noncomputable example := @TopologyByExample.RudinDowker.cardinal_le_two_power_continuum_iff
assert_standard_axioms TopologyByExample.RudinDowker.cardinal_le_two_power_continuum_iff
-- Condition nonempty of rudin-dowker-space
example : Nonempty TopologyByExample.RudinDowker.Space :=
    inferInstance
-- Condition nontrivial of rudin-dowker-space
example : Nontrivial TopologyByExample.RudinDowker.Space :=
    inferInstance
-- scale-dcpo
noncomputable example : TopologicalSpace TopologyByExample.ScaleDcpo := inferInstance
-- scale-dcpo: baire = false
example : ¬(BaireSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_baireSpace
-- scale-dcpo: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_coherentSpace
-- scale-dcpo: compact = false
example : ¬(CompactSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_compactSpace
-- scale-dcpo: core-compact = false
example : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_coreCompactSpace
-- scale-dcpo: countable = false
example : ¬(Countable TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_countable
-- scale-dcpo: d-space = true
example : TopologyByExample.DSpace TopologyByExample.ScaleDcpo :=
    inferInstance
-- scale-dcpo: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ScaleDcpo) :=
    TopologyByExample.MediumCluster7MainClosures.ScaleDcpo.not_hasDispersionPoint
-- scale-dcpo: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.ScaleDcpo :=
    inferInstance
-- scale-dcpo: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.ScaleDcpo :=
    inferInstance
-- scale-dcpo: second-countable = true
example : SecondCountableTopology TopologyByExample.ScaleDcpo :=
    inferInstance
-- scale-dcpo: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_soberSpace
-- Condition nonempty of scale-dcpo
example : Nonempty TopologyByExample.ScaleDcpo :=
    inferInstance
-- sierpinski-continuum-power
noncomputable example : TopologicalSpace TopologyByExample.SierpinskiPower.Space := inferInstance
-- sierpinski-continuum-power: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.SierpinskiPower.Space) :=
    TopologyByExample.SierpinskiPower.not_alphaFour
-- sierpinski-continuum-power: b-space = true
example : TopologyByExample.BSpace TopologyByExample.SierpinskiPower.Space :=
    TopologyByExample.SierpinskiPower.bSpace
-- sierpinski-continuum-power: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.SierpinskiPower.Space :=
    TopologyByExample.SierpinskiPower.coherent
-- sierpinski-continuum-power: compact = true
example : CompactSpace TopologyByExample.SierpinskiPower.Space :=
    TopologyByExample.SierpinskiPower.compact
-- sierpinski-continuum-power: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.SierpinskiPower.Space :=
    TopologyByExample.SierpinskiPower.containsBeta
-- sierpinski-continuum-power: d-space = true
example : TopologyByExample.DSpace TopologyByExample.SierpinskiPower.Space :=
    TopologyByExample.SierpinskiPower.dSpace
-- sierpinski-continuum-power: pseudoradial = true
example : TopologyByExample.RadialMore.Pseudo TopologyByExample.SierpinskiPower.Space :=
    TopologyByExample.SierpinskiPower.pseudoradial
-- Condition nonempty of sierpinski-continuum-power
example : Nonempty TopologyByExample.SierpinskiPower.Space :=
    inferInstance
-- Condition nontrivial of sierpinski-continuum-power
example : Nontrivial TopologyByExample.SierpinskiPower.Space :=
    inferInstance
-- sierpinski-space
noncomputable example : TopologicalSpace Prop := inferInstance
-- sierpinski-space: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace Prop :=
    TopologyByExample.sierpinski_almost
-- sierpinski-space: at-least-three-points = false
example : ¬(3 ≤ Cardinal.mk Prop) :=
    TopologyByExample.SmallCardinalities.not_three Cardinal.mk_Prop
-- sierpinski-space: completely-normal = true
example : CompletelyNormalSpace Prop :=
    inferInstance
-- sierpinski-space: finite = true
example : Finite Prop :=
    inferInstance
-- sierpinski-space: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint Prop :=
    TopologyByExample.DispersionExamples.sierpinski_dispersion
-- sierpinski-space: hyperconnected = true
example : PreirreducibleSpace Prop :=
    TopologyByExample.Sierpinski.preirreducibleSpace
-- sierpinski-space: locally-path-connected = true
example : LocallyPathConnectedSpace Prop :=
    TopologyByExample.Sierpinski.locallyPathConnectedSpace
-- sierpinski-space: path-connected = true
example : TopologyByExample.PathPreconnectedSpace Prop :=
    TopologyByExample.Sierpinski.pathPreconnectedSpace
-- sierpinski-space: rigid = true
example : TopologyByExample.RigidSpace Prop :=
    TopologyByExample.HomeoGroups.sierpinski_rigid
-- sierpinski-space: t0 = true
example : T0Space Prop :=
    inferInstance
-- sierpinski-space: t1 = false
example : ¬(T1Space Prop) :=
    TopologyByExample.Sierpinski.not_t1Space
-- sierpinski-space: ultraparacompact = true
example : TopologyByExample.UltraparacompactSpace Prop :=
    TopologyByExample.sierpinski_ultra
-- sierpinski-space: van-douwen-d-space = true
example : TopologyByExample.VanDouwenDSpace (Prop) :=
    TopologyByExample.ForbiddenTriples.sierpinski_d
-- Result sierpinski-space/classifies-open-sets: Continuous maps to Sierpiński space are open sets
noncomputable example := @continuous_Prop
assert_standard_axioms continuous_Prop
-- Condition nonempty of sierpinski-space
example : Nonempty Prop :=
    inferInstance
-- Condition nontrivial of sierpinski-space
example : Nontrivial Prop :=
    inferInstance
-- sphere-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WSphere := inferInstance
-- sphere-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.compact
-- sphere-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.connected
-- sphere-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.cw
-- sphere-oscillating-wedge: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.euler
-- sphere-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.orbits
-- sphere-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.fpp
-- sphere-oscillating-wedge: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.hspace
-- sphere-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.hfpp
-- sphere-oscillating-wedge: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.rat
-- sphere-oscillating-wedge: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.simply
-- sphere-oscillating-wedge: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.hom
-- Condition nonempty of sphere-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WSphere :=
    inferInstance
-- split-origin-hewitt-bernstein-tpd
noncomputable example : TopologicalSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space := inferInstance
-- split-origin-hewitt-bernstein-tpd: cardinality-c = true
example : Cardinal.mk TopologyByExample.SplitOriginHewittBernsteinTPD.Space = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.split
-- split-origin-hewitt-bernstein-tpd: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.SplitOriginHewittBernsteinTPD.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_ccc
-- split-origin-hewitt-bernstein-tpd: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.countablyMetacompactSpace
-- split-origin-hewitt-bernstein-tpd: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_countablyParacompactSpace
-- split-origin-hewitt-bernstein-tpd: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_frechetUrysohnSpace
-- split-origin-hewitt-bernstein-tpd: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_hasCountableDispersionSet
-- split-origin-hewitt-bernstein-tpd: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.locallyConnectedSpace
-- split-origin-hewitt-bernstein-tpd: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_metacompactSpace
-- split-origin-hewitt-bernstein-tpd: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SplitOriginHewittBernsteinTPD.Space)) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_secondCategory
-- split-origin-hewitt-bernstein-tpd: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_semiregularSpace
-- split-origin-hewitt-bernstein-tpd: sequential = true
example : SequentialSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_sequentialSpace
-- split-origin-hewitt-bernstein-tpd: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.stronglyConnectedSpace
-- split-origin-hewitt-bernstein-tpd: t2 = true
example : T2Space TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.t2Space
-- split-origin-hewitt-bernstein-tpd: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.totallyPathDisconnectedSpace
-- split-origin-hewitt-bernstein-tpd: urysohn = false
example : ¬(T25Space TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.not_urysohnSpace
-- Condition nonempty of split-origin-hewitt-bernstein-tpd
example : Nonempty TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    inferInstance
-- Condition nontrivial of split-origin-hewitt-bernstein-tpd
example : Nontrivial TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    inferInstance
-- stationary-graph-single-quotient
noncomputable example : TopologicalSpace TopologyByExample.StationaryGraph.SpaceTS := inferInstance
-- stationary-graph-single-quotient: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.StationaryGraph.SpaceTS = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.StationaryGraphClosures.spaceTS_not_card_c
-- stationary-graph-single-quotient: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StationaryGraph.SpaceTS) :=
    TopologyByExample.StationaryGraph.SpaceTS.not_countablyTightSpace
-- stationary-graph-single-quotient: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: normal = true
example : NormalSpace TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.StationaryGraph.SpaceTS) :=
    TopologyByExample.StationaryGraph.SpaceTS.not_perfectlyNormalSpace
-- stationary-graph-single-quotient: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: t2 = true
example : T2Space TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: zero-dimensional = false
example : ¬(ZeroDimensionalSpace TopologyByExample.StationaryGraph.SpaceTS) :=
    TopologyByExample.StationaryGraph.SpaceTS.not_zeroDimensionalSpace
-- Condition nonempty of stationary-graph-single-quotient
example : Nonempty TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- Condition nontrivial of stationary-graph-single-quotient
example : Nontrivial TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stone-cech-remainder
noncomputable example : TopologicalSpace TopologyByExample.StoneCechRemainder := inferInstance
-- stone-cech-remainder: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.StoneCechRemainder ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.StoneCechRemainder.cardinality_le
-- stone-cech-remainder: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) :=
    TopologyByExample.StoneCechRemainder.not_cardinality_continuum
-- stone-cech-remainder: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) :=
    TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
-- stone-cech-remainder: compact = true
example : CompactSpace TopologyByExample.StoneCechRemainder :=
    inferInstance
-- stone-cech-remainder: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
-- stone-cech-remainder: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.StoneCechRemainder.not_countableChainCondition
-- stone-cech-remainder: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
-- stone-cech-remainder: f-space = true
example : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder :=
    TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
-- stone-cech-remainder: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.HomeoGroups.stoneCechRemainder_not_homeomorphismFixedPointProperty
-- stone-cech-remainder: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.StoneCechRemainder.not_scatteredSpace
-- stone-cech-remainder: sequentially-compact = false
example : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.StoneCechRemainder.not_seqCompactSpace
-- stone-cech-remainder: sequentially-discrete = true
example : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder :=
    inferInstance
-- stone-cech-remainder: t2 = true
example : T2Space TopologyByExample.StoneCechRemainder :=
    inferInstance
-- stone-cech-remainder: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder :=
    TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
-- stone-cech-remainder: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder :=
    inferInstance
-- stone-cech-remainder: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.remainder_tightness))
-- stone-cech-remainder: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.StoneCechRemainder) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_cofContinuum) TopologyByExample.Cardinals.Standard.remainder_piCharacter))
-- stone-cech-remainder: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.StoneCechRemainder = 2 ^ Cardinal.continuum :=
    TopologyByExample.StoneCechRemainder.cardinality
-- Result stone-cech-remainder/cardinality: Cardinality of the remainder
noncomputable example := @TopologyByExample.StoneCechRemainder.cardinality
assert_standard_axioms TopologyByExample.StoneCechRemainder.cardinality
-- Result stone-cech-remainder/clopen-inclusion: Inclusion of basic clopen subsets
noncomputable example := @TopologyByExample.StoneCechRemainder.basic_subset_iff
assert_standard_axioms TopologyByExample.StoneCechRemainder.basic_subset_iff
-- Result stone-cech-remainder/clopen-subsets: Clopen subsets of the remainder
noncomputable example := @TopologyByExample.StoneCechRemainder.exists_basic_eq_of_isClopen
assert_standard_axioms TopologyByExample.StoneCechRemainder.exists_basic_eq_of_isClopen
-- Result stone-cech-remainder/compactification-copy: A closed copy of the compactification
noncomputable example := @TopologyByExample.StoneCechRemainder.isClosedEmbedding_betaEmbedding
assert_standard_axioms TopologyByExample.StoneCechRemainder.isClosedEmbedding_betaEmbedding
-- Condition nonempty of stone-cech-remainder
example : Nonempty TopologyByExample.StoneCechRemainder :=
    inferInstance
-- two-left-ray-omega-one
noncomputable example : TopologicalSpace (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) := inferInstance
-- two-left-ray-omega-one: cardinality-aleph-one = true
example : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_twoLeftRays
-- Condition nonempty of two-left-ray-omega-one
example : Nonempty (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) :=
    inferInstance
-- van-mill-pol-stationary-factor
noncomputable example : TopologicalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) := inferInstance
-- van-mill-pol-stationary-factor: baire = true
example : BaireSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) :=
    TopologyByExample.CoreProductTransfers.vanMillPolStationaryFactor_baire
-- van-mill-pol-stationary-factor: cardinality-c = true
example : Cardinal.mk (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) = Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_cardinality_c
-- van-mill-pol-stationary-factor: completely-metrizable = false
example : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary)) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_not_completelyMetrizable
-- van-mill-pol-stationary-factor: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_not_ccc
-- van-mill-pol-stationary-factor: metrizable = true
example : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_metrizable
-- van-mill-pol-stationary-factor: zero-dimensional = true
example : ZeroDimensionalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_zeroDimensional
-- Condition nonempty of van-mill-pol-stationary-factor
example : Nonempty (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) :=
    TopologyByExample.CoreProductTransfers.vanMillPolStationaryFactor_nonempty
-- vaughan-space
noncomputable example : TopologicalSpace TopologyByExample.VaughanSpace := inferInstance
-- vaughan-space: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.VaughanSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- vaughan-space: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.VaughanSpace ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 1 of vaughan-space/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.VaughanSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 2 of vaughan-space/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.VaughanSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 1 of vaughan-space/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.VaughanSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 2 of vaughan-space/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.VaughanSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- vaughan-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.VaughanSpace.not_countableChainCondition
-- vaughan-space: first-countable = true
example : FirstCountableTopology TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instFirstCountableTopology
-- vaughan-space: normal = false
example : ¬(NormalSpace TopologyByExample.VaughanSpace) :=
    TopologyByExample.VaughanSpace.not_normalSpace
-- vaughan-space: omega-bounded = true
example : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) :=
    fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
-- vaughan-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instScatteredSpace
-- vaughan-space: t0 = true
example : T0Space TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instT0Space
-- vaughan-space: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
-- vaughan-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instZeroDimensionalSpace
-- vaughan-space: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.VaughanSpace = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_vaughan
-- Result vaughan-space/colour-locally-constant: The colouring at $l$ is locally constant
noncomputable example := @TopologyByExample.VaughanSpace.exists_colour_eq
assert_standard_axioms TopologyByExample.VaughanSpace.exists_colour_eq
-- Result vaughan-space/neighbourhood-base: The basic neighbourhoods form a neighbourhood base
noncomputable example := @TopologyByExample.VaughanSpace.hasBasis_nhds
assert_standard_axioms TopologyByExample.VaughanSpace.hasBasis_nhds
-- Result vaughan-space/basic-neighbourhoods-clopen: The basic neighbourhoods are open and closed
noncomputable example := @TopologyByExample.VaughanSpace.isClopen_basic
assert_standard_axioms TopologyByExample.VaughanSpace.isClopen_basic
-- Result vaughan-space/initial-parts-compact: The points of rank at most $\alpha$ form a compact set
noncomputable example := @TopologyByExample.VaughanSpace.isCompact_setOf_rank_le
assert_standard_axioms TopologyByExample.VaughanSpace.isCompact_setOf_rank_le
-- Result vaughan-space/h-and-k-closed: The sets $H$ and $K$ are closed
noncomputable example := @TopologyByExample.VaughanSpace.isClosed_setOf_isExtra
assert_standard_axioms TopologyByExample.VaughanSpace.isClosed_setOf_isExtra
-- Result vaughan-space/open-sets-contain-columns: An open set containing $H$ or $K$ contains uncountably many columns from some height on
noncomputable example := @TopologyByExample.VaughanSpace.exists_not_bddAbove_of_isOpen
assert_standard_axioms TopologyByExample.VaughanSpace.exists_not_bddAbove_of_isOpen
-- Result vaughan-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.vaughan
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Result vaughan-space/countable-compact-neighbourhoods: Countable compact open neighbourhoods
noncomputable example := @TopologyByExample.VaughanSpace.exists_countable_compact_open_nhds
assert_standard_axioms TopologyByExample.VaughanSpace.exists_countable_compact_open_nhds
-- Condition nonempty of vaughan-space
example : Nonempty TopologyByExample.VaughanSpace :=
    ⟨TopologyByExample.VaughanSpace.pt ⊥ 0⟩

end TopologyByExample.Generated.ContentCheck.Spaces12
