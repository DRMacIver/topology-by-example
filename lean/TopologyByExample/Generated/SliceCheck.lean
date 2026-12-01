/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.S2
public import TopologyByExample.Slices.S6
public import TopologyByExample.Slices.S3
public import TopologyByExample.Slices.S5
public import TopologyByExample.Slices.S1
public import TopologyByExample.Slices.S4
public import TopologyByExample.Slices.S2.Complete
public import TopologyByExample.Slices.S6.Complete
public import TopologyByExample.Slices.S3.Complete
public import TopologyByExample.Slices.S3.Conditional
public import TopologyByExample.Slices.S5.Complete
public import TopologyByExample.Slices.S5.Conditional
public import TopologyByExample.Slices.S1.Complete
public import TopologyByExample.Slices.S4.Complete
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.ArithmeticProgression
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BingBasicProperties
public import TopologyByExample.Spaces.BingCardinality
public import TopologyByExample.Spaces.BingCoverObstructions
public import TopologyByExample.Spaces.BingCylinders
public import TopologyByExample.Spaces.BingExampleG
public import TopologyByExample.Spaces.BingExtremal
public import TopologyByExample.Spaces.BingFinalProperties
public import TopologyByExample.Spaces.BingPositiveCovers
public import TopologyByExample.Spaces.BingSeparation
public import TopologyByExample.Spaces.BoxRealBaire
public import TopologyByExample.Spaces.BoxRealClosedMap
public import TopologyByExample.Spaces.BoxRealEventualBoxes
public import TopologyByExample.Spaces.BoxRealFibres
public import TopologyByExample.Spaces.BoxRealGroup
public import TopologyByExample.Spaces.BoxRealNabla
public import TopologyByExample.Spaces.BoxRealNablaCH
public import TopologyByExample.Spaces.BoxRealObstructions
public import TopologyByExample.Spaces.BoxRealParacompact
public import TopologyByExample.Spaces.BoxRealPerfectNormal
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.BoxRealProperties
public import TopologyByExample.Spaces.BoxRealSplit
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.ClosureComplementChart
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Spaces.ClosureComplementComplement
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.ClosureComplementSubsets
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.ComplementClosureIntervals
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.DeletedDiscs
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DeletedTychonoffCorkscrew
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DieudonnePlank
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.DuncanCategory
public import TopologyByExample.Spaces.DuncanFiniteChanges
public import TopologyByExample.Spaces.DuncanInsertions
public import TopologyByExample.Spaces.DuncanProperties
public import TopologyByExample.Spaces.DuncanSourceMetric
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DuncanSparse
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosBoundaryStep
public import TopologyByExample.Spaces.ErdosCardinality
public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosDimension
public import TopologyByExample.Spaces.ErdosMonotone
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosNormTopology
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosProperties
public import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.ErdosSquare
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FourteenRealSubsets
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPoint
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.Gustin
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HartModifiedCocountable
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.HartModifiedSubspaces
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittBands
public import TopologyByExample.Spaces.HewittBiconnected
public import TopologyByExample.Spaces.HewittCompactSets
public import TopologyByExample.Spaces.HewittCondensedCorkscrew
public import TopologyByExample.Spaces.HewittNeighbourhoods
public import TopologyByExample.Spaces.HewittOpenSets
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.HyperbolicRegion
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.IrrationalSlope
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LambdaCompactHulls
public import TopologyByExample.Spaces.LambdaCompactification
public import TopologyByExample.Spaces.LambdaConnectedIntervals
public import TopologyByExample.Spaces.LambdaConnectedness
public import TopologyByExample.Spaces.LambdaCovering
public import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Spaces.LambdaLocalConnectedness
public import TopologyByExample.Spaces.LambdaMetacompactness
public import TopologyByExample.Spaces.LambdaNaturalGDelta
public import TopologyByExample.Spaces.LambdaNaturalHull
public import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LambdaRemainderDensity
public import TopologyByExample.Spaces.LambdaRemainderDiagonal
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LeftRayOmegaPlusOne
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.MinimalHausdorffIdentification
public import TopologyByExample.Spaces.MisraAllPairs
public import TopologyByExample.Spaces.MisraAttachment
public import TopologyByExample.Spaces.MisraAttachmentTopology
public import TopologyByExample.Spaces.MisraCardinality
public import TopologyByExample.Spaces.MisraCountableParacompactness
public import TopologyByExample.Spaces.MisraE0
public import TopologyByExample.Spaces.MisraEnumeratedLimit
public import TopologyByExample.Spaces.MisraInvariantNeighbourhoods
public import TopologyByExample.Spaces.MisraLimitCardinality
public import TopologyByExample.Spaces.MisraLimitClosedStages
public import TopologyByExample.Spaces.MisraLimitColour
public import TopologyByExample.Spaces.MisraLimitEnumeration
public import TopologyByExample.Spaces.MisraLimitLocalConnectedness
public import TopologyByExample.Spaces.MisraLimitMetacompactness
public import TopologyByExample.Spaces.MisraLimitProperties
public import TopologyByExample.Spaces.MisraLimitRegularOpen
public import TopologyByExample.Spaces.MisraLimitTopology
public import TopologyByExample.Spaces.MisraPointFinite
public import TopologyByExample.Spaces.MisraProperties
public import TopologyByExample.Spaces.MisraSparseCardinality
public import TopologyByExample.Spaces.MisraSparseCategory
public import TopologyByExample.Spaces.MisraSparseDisconnectedness
public import TopologyByExample.Spaces.MisraSparseLimit
public import TopologyByExample.Spaces.MisraSparseLocalConnectedness
public import TopologyByExample.Spaces.MisraSparseMaps
public import TopologyByExample.Spaces.MisraSparseMetacompactness
public import TopologyByExample.Spaces.MisraSparseRefinements
public import TopologyByExample.Spaces.MisraSparseRegularOpen
public import TopologyByExample.Spaces.MisraSparseStageDisconnectedness
public import TopologyByExample.Spaces.MisraSparseStageMaps
public import TopologyByExample.Spaces.MisraSparseTopology
public import TopologyByExample.Spaces.MisraSparseUnbounded
public import TopologyByExample.Spaces.MisraSubspace
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.MysiorPlaneCovering
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.NestedAngles
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NestedIntervalContinuum
public import TopologyByExample.Spaces.NestedRectangles
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.NonUrysohn
public import TopologyByExample.Spaces.NonUrysohnMinimal
public import TopologyByExample.Spaces.NovakAccumulation
public import TopologyByExample.Spaces.NovakCompactSets
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakInvolution
public import TopologyByExample.Spaces.NovakNormalCH
public import TopologyByExample.Spaces.NovakNormalReduction
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakScattered
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakSquare
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.OpenLongRaySigmaBasis
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.PsiPseudocompact
public import TopologyByExample.Spaces.PsiSpace
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RealRaySums
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.ScottArensSquare
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SimplifiedArensSquare
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SpecialLuzinSpace
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.StrongParallelLine
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasCorkscrew
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Spaces.WheelDetachedSpokes
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
public import TopologyByExample.Theorems.AlexandroffMetacompact
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlmostDisjointFamily
public import TopologyByExample.Theorems.AlternatingReciprocals
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcSubspaceTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.ArithmeticProgressionBiconnected
public import TopologyByExample.Theorems.BernsteinMeagreReservoir
public import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedProducts
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BoundedMetrics
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.ButterflyNonextension
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.ChainFullNormality
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClosedCountablyCompactCover
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.ClosureComplementWords
public import TopologyByExample.Theorems.ClosuresMeet
public import TopologyByExample.Theorems.CocountablePointMetacompact
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollapseQuotient
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactAvoidance
public import TopologyByExample.Theorems.CompactComplementLocalArcs
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import TopologyByExample.Theorems.CompressedRealMetric
public import TopologyByExample.Theorems.ConnectedCardinality
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ContinuousMapSecondCountable
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableClosedMetacompactCover
public import TopologyByExample.Theorems.CountableComplementExtensionBiconnected
public import TopologyByExample.Theorems.CountableComplementMetacompact
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableExtentCover
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CountableExtentRemainders
public import TopologyByExample.Theorems.CountableExtentSum
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.CountableRemainderMetacompact
public import TopologyByExample.Theorems.CountableShrinkingRefinement
public import TopologyByExample.Theorems.CountableT1Metacompact
public import TopologyByExample.Theorems.CountablyCompactFullNormality
public import TopologyByExample.Theorems.CountablyCompactRegular
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.DeletedAlmostDiscreteMetacompact
public import TopologyByExample.Theorems.DeletedDiameterMetacompact
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DeletedProduct
public import TopologyByExample.Theorems.DeletedRadiusMetacompact
public import TopologyByExample.Theorems.DeletedTychonoffCountablyMetacompact
public import TopologyByExample.Theorems.DeletedTychonoffMetacompact
public import TopologyByExample.Theorems.DenseCompleteGDelta
public import TopologyByExample.Theorems.DenseGeneralPosition
public import TopologyByExample.Theorems.DensePointMetacompact
public import TopologyByExample.Theorems.DenseTraceBiconnected
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteExtentExamples
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionCriteria
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleJonesMetacompact
public import TopologyByExample.Theorems.DoubleJonesProperties
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs
public import TopologyByExample.Theorems.DoubledCircleArcs
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.EarringArcs
public import TopologyByExample.Theorems.EllentuckMetacompact
public import TopologyByExample.Theorems.EllentuckVanDouwen
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtremallyDisconnectedDense
public import TopologyByExample.Theorems.FanCardinality
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FiniteSupportKernel
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FrechetProductMetric
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HyperconnectedMetacompact
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InterlockingMetacompact
public import TopologyByExample.Theorems.IrrationalSlopeBiconnected
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.KatetovMetacompact
public import TopologyByExample.Theorems.LexicographicSum
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocallyCompactCompression
public import TopologyByExample.Theorems.LocallyCompactRemainderMetacompact
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.LuzinCH
public import TopologyByExample.Theorems.LuzinIntegerPower
public import TopologyByExample.Theorems.LuzinSets
public import TopologyByExample.Theorems.LuzinSpecial
public import TopologyByExample.Theorems.ManifoldArcs
public import TopologyByExample.Theorems.ManyOriginsCardinality
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOpenExtensionMetacompact
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.MichaelProductDiscreteGraph
public import TopologyByExample.Theorems.MichaelProductMetacompact
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.MysiorMetacompact
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
public import TopologyByExample.Theorems.NovakDisjointSupports
public import TopologyByExample.Theorems.NovakRecursion
public import TopologyByExample.Theorems.NovakUltrafilterEmbedding
public import TopologyByExample.Theorems.NyikosPower
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointCompactification
public import TopologyByExample.Theorems.OnePointCompletelyNormal
public import TopologyByExample.Theorems.OnePointDispersion
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenFamilyMetacompact
public import TopologyByExample.Theorems.OpenLongRayMetacompact
public import TopologyByExample.Theorems.OpenPartCompactMetacompact
public import TopologyByExample.Theorems.OpenPartMetacompact
public import TopologyByExample.Theorems.OpenRefinementMetacompact
public import TopologyByExample.Theorems.OrdConnectedCofinal
public import TopologyByExample.Theorems.OrderEndpoints
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.OrderJumps
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.OriginsMetacompact
public import TopologyByExample.Theorems.OverlappingIntervalArcs
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ParticularPointTopologies
public import TopologyByExample.Theorems.PartitionTopology
public import TopologyByExample.Theorems.PerfectMetacompact
public import TopologyByExample.Theorems.PerfectSecondCountableProduct
public import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
public import TopologyByExample.Theorems.PlaneBaire
public import TopologyByExample.Theorems.PlaneClosedCover
public import TopologyByExample.Theorems.PlaneRectangle
public import TopologyByExample.Theorems.PlaneSeparation
public import TopologyByExample.Theorems.PlankDiscreteEdges
public import TopologyByExample.Theorems.PlankNotNormal
public import TopologyByExample.Theorems.PointedIrrationalMetacompact
public import TopologyByExample.Theorems.PositiveExtentExamples
public import TopologyByExample.Theorems.PrimeIdealBiconnected
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.PseudocompactProduct
public import TopologyByExample.Theorems.RadialCountablyMetacompact
public import TopologyByExample.Theorems.RadialMetricArcs
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.RealLineBiconnectedObstruction
public import TopologyByExample.Theorems.RealRayArcs
public import TopologyByExample.Theorems.RealStoneCechSequences
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.ReciprocalSubsets
public import TopologyByExample.Theorems.RectangleIVT
public import TopologyByExample.Theorems.RegularSigmaBasis
public import TopologyByExample.Theorems.ResidualContinuumCardinalities
public import TopologyByExample.Theorems.RetractMetacompactness
public import TopologyByExample.Theorems.RightOrderLeftRay
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SecondCountable
public import TopologyByExample.Theorems.SeparatedRealSubsets
public import TopologyByExample.Theorems.SeparatedSets
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.Theorems.SigmaBasisProduct
public import TopologyByExample.Theorems.SigmaCompactMetacompact
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SimplifiedArensArcs
public import TopologyByExample.Theorems.SineCurveArcs
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SorgenfreyPerfectPlane
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
public import TopologyByExample.Theorems.SquareConeArcs
public import TopologyByExample.Theorems.StoneCechButterflyCH
public import TopologyByExample.Theorems.StoneCechButterflyRecursion
public import TopologyByExample.Theorems.StoneCechButterflyStep
public import TopologyByExample.Theorems.StoneCechClosedCopies
public import TopologyByExample.Theorems.StoneCechRemainder
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SumLocalArcs
public import TopologyByExample.Theorems.TangentDiscArcs
public import TopologyByExample.Theorems.ThomasMetacompact
public import TopologyByExample.Theorems.TowerCardinalityCases
public import TopologyByExample.Theorems.Towers
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.TwoOmegaSum
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UpperMetacompactness
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
public import TopologyByExample.Theorems.WellOrder
public import TopologyByExample.Theorems.WithTopology

/-!
# Machine check of the slices against the canonical content

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand: change the
content (or the hand-written slice module) and regenerate. The Python tests fail if this file
is out of date.

For every slice of `content/slices/` with a hand-written module `TopologyByExample.Slices.<Id>`,
this file checks that the module's data agrees with the content: the properties, in slice order,
with the content's Lean expressions; the Horn clauses (single implications and chains of
implications), in the priority order of the content's algorithm (fewest literals, then key); the
base rows, in the order of `base_spaces`, as derived by the content tooling; and the top space. It
then checks, by kernel evaluation, that the Lean algorithm `SliceData.solve` returns exactly the
result of the Python implementation (`topology_by_example.slices.decide`) on every row. For a
study with open rows (rows an open problem asks about, which the algorithm sets aside), it checks
the module's `openRows` against the content's and compares `SliceData.solveExcept` with the
Python result through a compact table of outcome codes. If the slice's `lean` field names
theorems for the algorithm, it checks that the correctness theorem has the statement of
correctness on every row (for some base library in `Type`), that the completeness theorem states,
in every universe, that a row (other than an open one) is realised iff it is consistent, and that
both use only the standard axioms. If the content, the Python and the Lean drift apart,
`lake build` fails.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped, and the per-row tables are long.
set_option linter.style.longLine false
set_option linter.longDeclaration false

@[expose] public section

universe u

open TopologyByExample.Slices

namespace TopologyByExample.Generated.SliceCheck

/-! ## Slice `compactness`: Compactness and its variants -/

section S2

/-! ### Properties, in slice order -/

-- 0: compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S2.prop 0).Holds X ↔ CompactSpace X := Iff.rfl
-- 1: sigma-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S2.prop 1).Holds X ↔ SigmaCompactSpace X := Iff.rfl
-- 2: lindelof
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S2.prop 2).Holds X ↔ LindelofSpace X := Iff.rfl
-- 3: countably-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S2.prop 3).Holds X ↔ CountablyCompactSpace X := Iff.rfl
-- 4: sequentially-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S2.prop 4).Holds X ↔ SeqCompactSpace X := Iff.rfl
-- 5: weakly-locally-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S2.prop 5).Holds X ↔ WeaklyLocallyCompactSpace X := Iff.rfl
-- 6: t2
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S2.prop 6).Holds X ↔ T2Space X := Iff.rfl

/-! ### Clauses, in priority order -/

example : TopologyByExample.Slices.S2.data.clauses = [
    ⟨[0], some 3⟩, -- 0: compact-implies-countably-compact
    ⟨[0], some 1⟩, -- 1: compact-implies-sigma-compact
    ⟨[0], some 5⟩, -- 2: compact-implies-weakly-locally-compact
    ⟨[4], some 3⟩, -- 3: sequentially-compact-implies-countably-compact
    ⟨[1], some 2⟩, -- 4: sigma-compact-implies-lindelof
    ⟨[2, 3], some 0⟩, -- 5: lindelof-countably-compact-implies-compact
    ⟨[2, 5], some 1⟩ -- 6: lindelof-weakly-locally-compact-implies-sigma-compact
    ] := by decide

/-! ### Base rows, in the order of `base_spaces` -/

-- 0: one-point-space (1111111)
example : (TopologyByExample.Slices.S2.data.baseRow 0).toList = [true, true, true, true, true, true, true] := by decide
-- 1: sierpinski-space (1111110)
example : (TopologyByExample.Slices.S2.data.baseRow 1).toList = [true, true, true, true, true, true, false] := by decide
-- 2: sorgenfrey-line (0010001)
example : (TopologyByExample.Slices.S2.data.baseRow 2).toList = [false, false, true, false, false, false, true] := by decide
-- 3: rationals (0110001)
example : (TopologyByExample.Slices.S2.data.baseRow 3).toList = [false, true, true, false, false, false, true] := by decide
-- 4: omega-one-power (0001101)
example : (TopologyByExample.Slices.S2.data.baseRow 4).toList = [false, false, false, true, true, false, true] := by decide
-- 5: discrete-naturals (0110011)
example : (TopologyByExample.Slices.S2.data.baseRow 5).toList = [false, true, true, false, false, true, true] := by decide
-- 6: stone-cech-naturals (1111011)
example : (TopologyByExample.Slices.S2.data.baseRow 6).toList = [true, true, true, true, false, true, true] := by decide
-- 7: omega-one (0001111)
example : (TopologyByExample.Slices.S2.data.baseRow 7).toList = [false, false, false, true, true, true, true] := by decide
-- top space: one-point-space
example : TopologyByExample.Slices.S2.data.top = 0 := rfl

/-! ### The Python algorithm's result on every row -/

/-- The result of the Python `decide` on every row of `compactness`, in Python's row order. -/
def s2Table : List (Row 7 × Outcome 7 8) := [
    (![false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7))), -- 0000000: witness
    (![true, false, false, false, false, false, false], .refuted ⟨[0], some 3⟩), -- 1000000: refuted by compact-implies-countably-compact
    (![false, true, false, false, false, false, false], .refuted ⟨[1], some 2⟩), -- 0100000: refuted by sigma-compact-implies-lindelof
    (![true, true, false, false, false, false, false], .refuted ⟨[0], some 3⟩), -- 1100000: refuted by compact-implies-countably-compact
    (![false, false, true, false, false, false, false], .witness (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 5)) (.base 6))), -- 0010000: witness
    (![true, false, true, false, false, false, false], .refuted ⟨[0], some 3⟩), -- 1010000: refuted by compact-implies-countably-compact
    (![false, true, true, false, false, false, false], .witness (.node (.node (.node (.base 1) (.base 3)) (.base 5)) (.base 6))), -- 0110000: witness
    (![true, true, true, false, false, false, false], .refuted ⟨[0], some 3⟩), -- 1110000: refuted by compact-implies-countably-compact
    (![false, false, false, true, false, false, false], .witness (.node (.node (.node (.base 1) (.base 4)) (.base 6)) (.base 7))), -- 0001000: witness
    (![true, false, false, true, false, false, false], .refuted ⟨[0], some 1⟩), -- 1001000: refuted by compact-implies-sigma-compact
    (![false, true, false, true, false, false, false], .refuted ⟨[1], some 2⟩), -- 0101000: refuted by sigma-compact-implies-lindelof
    (![true, true, false, true, false, false, false], .refuted ⟨[0], some 5⟩), -- 1101000: refuted by compact-implies-weakly-locally-compact
    (![false, false, true, true, false, false, false], .refuted ⟨[2, 3], some 0⟩), -- 0011000: refuted by lindelof-countably-compact-implies-compact
    (![true, false, true, true, false, false, false], .refuted ⟨[0], some 1⟩), -- 1011000: refuted by compact-implies-sigma-compact
    (![false, true, true, true, false, false, false], .refuted ⟨[2, 3], some 0⟩), -- 0111000: refuted by lindelof-countably-compact-implies-compact
    (![true, true, true, true, false, false, false], .refuted ⟨[0], some 5⟩), -- 1111000: refuted by compact-implies-weakly-locally-compact
    (![false, false, false, false, true, false, false], .refuted ⟨[4], some 3⟩), -- 0000100: refuted by sequentially-compact-implies-countably-compact
    (![true, false, false, false, true, false, false], .refuted ⟨[0], some 3⟩), -- 1000100: refuted by compact-implies-countably-compact
    (![false, true, false, false, true, false, false], .refuted ⟨[4], some 3⟩), -- 0100100: refuted by sequentially-compact-implies-countably-compact
    (![true, true, false, false, true, false, false], .refuted ⟨[0], some 3⟩), -- 1100100: refuted by compact-implies-countably-compact
    (![false, false, true, false, true, false, false], .refuted ⟨[4], some 3⟩), -- 0010100: refuted by sequentially-compact-implies-countably-compact
    (![true, false, true, false, true, false, false], .refuted ⟨[0], some 3⟩), -- 1010100: refuted by compact-implies-countably-compact
    (![false, true, true, false, true, false, false], .refuted ⟨[4], some 3⟩), -- 0110100: refuted by sequentially-compact-implies-countably-compact
    (![true, true, true, false, true, false, false], .refuted ⟨[0], some 3⟩), -- 1110100: refuted by compact-implies-countably-compact
    (![false, false, false, true, true, false, false], .witness (.node (.node (.base 1) (.base 4)) (.base 7))), -- 0001100: witness
    (![true, false, false, true, true, false, false], .refuted ⟨[0], some 1⟩), -- 1001100: refuted by compact-implies-sigma-compact
    (![false, true, false, true, true, false, false], .refuted ⟨[1], some 2⟩), -- 0101100: refuted by sigma-compact-implies-lindelof
    (![true, true, false, true, true, false, false], .refuted ⟨[0], some 5⟩), -- 1101100: refuted by compact-implies-weakly-locally-compact
    (![false, false, true, true, true, false, false], .refuted ⟨[2, 3], some 0⟩), -- 0011100: refuted by lindelof-countably-compact-implies-compact
    (![true, false, true, true, true, false, false], .refuted ⟨[0], some 1⟩), -- 1011100: refuted by compact-implies-sigma-compact
    (![false, true, true, true, true, false, false], .refuted ⟨[2, 3], some 0⟩), -- 0111100: refuted by lindelof-countably-compact-implies-compact
    (![true, true, true, true, true, false, false], .refuted ⟨[0], some 5⟩), -- 1111100: refuted by compact-implies-weakly-locally-compact
    (![false, false, false, false, false, true, false], .witness (.node (.node (.node (.base 1) (.base 5)) (.base 6)) (.base 7))), -- 0000010: witness
    (![true, false, false, false, false, true, false], .refuted ⟨[0], some 3⟩), -- 1000010: refuted by compact-implies-countably-compact
    (![false, true, false, false, false, true, false], .refuted ⟨[1], some 2⟩), -- 0100010: refuted by sigma-compact-implies-lindelof
    (![true, true, false, false, false, true, false], .refuted ⟨[0], some 3⟩), -- 1100010: refuted by compact-implies-countably-compact
    (![false, false, true, false, false, true, false], .refuted ⟨[2, 5], some 1⟩), -- 0010010: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    (![true, false, true, false, false, true, false], .refuted ⟨[0], some 3⟩), -- 1010010: refuted by compact-implies-countably-compact
    (![false, true, true, false, false, true, false], .witness (.node (.node (.base 1) (.base 5)) (.base 6))), -- 0110010: witness
    (![true, true, true, false, false, true, false], .refuted ⟨[0], some 3⟩), -- 1110010: refuted by compact-implies-countably-compact
    (![false, false, false, true, false, true, false], .witness (.node (.node (.base 1) (.base 6)) (.base 7))), -- 0001010: witness
    (![true, false, false, true, false, true, false], .refuted ⟨[0], some 1⟩), -- 1001010: refuted by compact-implies-sigma-compact
    (![false, true, false, true, false, true, false], .refuted ⟨[1], some 2⟩), -- 0101010: refuted by sigma-compact-implies-lindelof
    (![true, true, false, true, false, true, false], .refuted ⟨[1], some 2⟩), -- 1101010: refuted by sigma-compact-implies-lindelof
    (![false, false, true, true, false, true, false], .refuted ⟨[2, 3], some 0⟩), -- 0011010: refuted by lindelof-countably-compact-implies-compact
    (![true, false, true, true, false, true, false], .refuted ⟨[0], some 1⟩), -- 1011010: refuted by compact-implies-sigma-compact
    (![false, true, true, true, false, true, false], .refuted ⟨[2, 3], some 0⟩), -- 0111010: refuted by lindelof-countably-compact-implies-compact
    (![true, true, true, true, false, true, false], .witness (.node (.base 1) (.base 6))), -- 1111010: witness
    (![false, false, false, false, true, true, false], .refuted ⟨[4], some 3⟩), -- 0000110: refuted by sequentially-compact-implies-countably-compact
    (![true, false, false, false, true, true, false], .refuted ⟨[0], some 3⟩), -- 1000110: refuted by compact-implies-countably-compact
    (![false, true, false, false, true, true, false], .refuted ⟨[4], some 3⟩), -- 0100110: refuted by sequentially-compact-implies-countably-compact
    (![true, true, false, false, true, true, false], .refuted ⟨[0], some 3⟩), -- 1100110: refuted by compact-implies-countably-compact
    (![false, false, true, false, true, true, false], .refuted ⟨[4], some 3⟩), -- 0010110: refuted by sequentially-compact-implies-countably-compact
    (![true, false, true, false, true, true, false], .refuted ⟨[0], some 3⟩), -- 1010110: refuted by compact-implies-countably-compact
    (![false, true, true, false, true, true, false], .refuted ⟨[4], some 3⟩), -- 0110110: refuted by sequentially-compact-implies-countably-compact
    (![true, true, true, false, true, true, false], .refuted ⟨[0], some 3⟩), -- 1110110: refuted by compact-implies-countably-compact
    (![false, false, false, true, true, true, false], .witness (.node (.base 1) (.base 7))), -- 0001110: witness
    (![true, false, false, true, true, true, false], .refuted ⟨[0], some 1⟩), -- 1001110: refuted by compact-implies-sigma-compact
    (![false, true, false, true, true, true, false], .refuted ⟨[1], some 2⟩), -- 0101110: refuted by sigma-compact-implies-lindelof
    (![true, true, false, true, true, true, false], .refuted ⟨[1], some 2⟩), -- 1101110: refuted by sigma-compact-implies-lindelof
    (![false, false, true, true, true, true, false], .refuted ⟨[2, 3], some 0⟩), -- 0011110: refuted by lindelof-countably-compact-implies-compact
    (![true, false, true, true, true, true, false], .refuted ⟨[0], some 1⟩), -- 1011110: refuted by compact-implies-sigma-compact
    (![false, true, true, true, true, true, false], .refuted ⟨[2, 3], some 0⟩), -- 0111110: refuted by lindelof-countably-compact-implies-compact
    (![true, true, true, true, true, true, false], .witness (.base 1)), -- 1111110: witness
    (![false, false, false, false, false, false, true], .witness (.node (.node (.node (.node (.node (.base 2) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7))), -- 0000001: witness
    (![true, false, false, false, false, false, true], .refuted ⟨[0], some 3⟩), -- 1000001: refuted by compact-implies-countably-compact
    (![false, true, false, false, false, false, true], .refuted ⟨[1], some 2⟩), -- 0100001: refuted by sigma-compact-implies-lindelof
    (![true, true, false, false, false, false, true], .refuted ⟨[0], some 3⟩), -- 1100001: refuted by compact-implies-countably-compact
    (![false, false, true, false, false, false, true], .witness (.node (.node (.node (.base 2) (.base 3)) (.base 5)) (.base 6))), -- 0010001: witness
    (![true, false, true, false, false, false, true], .refuted ⟨[0], some 3⟩), -- 1010001: refuted by compact-implies-countably-compact
    (![false, true, true, false, false, false, true], .witness (.node (.node (.base 3) (.base 5)) (.base 6))), -- 0110001: witness
    (![true, true, true, false, false, false, true], .refuted ⟨[0], some 3⟩), -- 1110001: refuted by compact-implies-countably-compact
    (![false, false, false, true, false, false, true], .witness (.node (.node (.base 4) (.base 6)) (.base 7))), -- 0001001: witness
    (![true, false, false, true, false, false, true], .refuted ⟨[0], some 1⟩), -- 1001001: refuted by compact-implies-sigma-compact
    (![false, true, false, true, false, false, true], .refuted ⟨[1], some 2⟩), -- 0101001: refuted by sigma-compact-implies-lindelof
    (![true, true, false, true, false, false, true], .refuted ⟨[0], some 5⟩), -- 1101001: refuted by compact-implies-weakly-locally-compact
    (![false, false, true, true, false, false, true], .refuted ⟨[2, 3], some 0⟩), -- 0011001: refuted by lindelof-countably-compact-implies-compact
    (![true, false, true, true, false, false, true], .refuted ⟨[0], some 1⟩), -- 1011001: refuted by compact-implies-sigma-compact
    (![false, true, true, true, false, false, true], .refuted ⟨[2, 3], some 0⟩), -- 0111001: refuted by lindelof-countably-compact-implies-compact
    (![true, true, true, true, false, false, true], .refuted ⟨[0], some 5⟩), -- 1111001: refuted by compact-implies-weakly-locally-compact
    (![false, false, false, false, true, false, true], .refuted ⟨[4], some 3⟩), -- 0000101: refuted by sequentially-compact-implies-countably-compact
    (![true, false, false, false, true, false, true], .refuted ⟨[0], some 3⟩), -- 1000101: refuted by compact-implies-countably-compact
    (![false, true, false, false, true, false, true], .refuted ⟨[4], some 3⟩), -- 0100101: refuted by sequentially-compact-implies-countably-compact
    (![true, true, false, false, true, false, true], .refuted ⟨[0], some 3⟩), -- 1100101: refuted by compact-implies-countably-compact
    (![false, false, true, false, true, false, true], .refuted ⟨[4], some 3⟩), -- 0010101: refuted by sequentially-compact-implies-countably-compact
    (![true, false, true, false, true, false, true], .refuted ⟨[0], some 3⟩), -- 1010101: refuted by compact-implies-countably-compact
    (![false, true, true, false, true, false, true], .refuted ⟨[4], some 3⟩), -- 0110101: refuted by sequentially-compact-implies-countably-compact
    (![true, true, true, false, true, false, true], .refuted ⟨[0], some 3⟩), -- 1110101: refuted by compact-implies-countably-compact
    (![false, false, false, true, true, false, true], .witness (.node (.base 4) (.base 7))), -- 0001101: witness
    (![true, false, false, true, true, false, true], .refuted ⟨[0], some 1⟩), -- 1001101: refuted by compact-implies-sigma-compact
    (![false, true, false, true, true, false, true], .refuted ⟨[1], some 2⟩), -- 0101101: refuted by sigma-compact-implies-lindelof
    (![true, true, false, true, true, false, true], .refuted ⟨[0], some 5⟩), -- 1101101: refuted by compact-implies-weakly-locally-compact
    (![false, false, true, true, true, false, true], .refuted ⟨[2, 3], some 0⟩), -- 0011101: refuted by lindelof-countably-compact-implies-compact
    (![true, false, true, true, true, false, true], .refuted ⟨[0], some 1⟩), -- 1011101: refuted by compact-implies-sigma-compact
    (![false, true, true, true, true, false, true], .refuted ⟨[2, 3], some 0⟩), -- 0111101: refuted by lindelof-countably-compact-implies-compact
    (![true, true, true, true, true, false, true], .refuted ⟨[0], some 5⟩), -- 1111101: refuted by compact-implies-weakly-locally-compact
    (![false, false, false, false, false, true, true], .witness (.node (.node (.base 5) (.base 6)) (.base 7))), -- 0000011: witness
    (![true, false, false, false, false, true, true], .refuted ⟨[0], some 3⟩), -- 1000011: refuted by compact-implies-countably-compact
    (![false, true, false, false, false, true, true], .refuted ⟨[1], some 2⟩), -- 0100011: refuted by sigma-compact-implies-lindelof
    (![true, true, false, false, false, true, true], .refuted ⟨[0], some 3⟩), -- 1100011: refuted by compact-implies-countably-compact
    (![false, false, true, false, false, true, true], .refuted ⟨[2, 5], some 1⟩), -- 0010011: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    (![true, false, true, false, false, true, true], .refuted ⟨[0], some 3⟩), -- 1010011: refuted by compact-implies-countably-compact
    (![false, true, true, false, false, true, true], .witness (.node (.base 5) (.base 6))), -- 0110011: witness
    (![true, true, true, false, false, true, true], .refuted ⟨[0], some 3⟩), -- 1110011: refuted by compact-implies-countably-compact
    (![false, false, false, true, false, true, true], .witness (.node (.base 6) (.base 7))), -- 0001011: witness
    (![true, false, false, true, false, true, true], .refuted ⟨[0], some 1⟩), -- 1001011: refuted by compact-implies-sigma-compact
    (![false, true, false, true, false, true, true], .refuted ⟨[1], some 2⟩), -- 0101011: refuted by sigma-compact-implies-lindelof
    (![true, true, false, true, false, true, true], .refuted ⟨[1], some 2⟩), -- 1101011: refuted by sigma-compact-implies-lindelof
    (![false, false, true, true, false, true, true], .refuted ⟨[2, 3], some 0⟩), -- 0011011: refuted by lindelof-countably-compact-implies-compact
    (![true, false, true, true, false, true, true], .refuted ⟨[0], some 1⟩), -- 1011011: refuted by compact-implies-sigma-compact
    (![false, true, true, true, false, true, true], .refuted ⟨[2, 3], some 0⟩), -- 0111011: refuted by lindelof-countably-compact-implies-compact
    (![true, true, true, true, false, true, true], .witness (.base 6)), -- 1111011: witness
    (![false, false, false, false, true, true, true], .refuted ⟨[4], some 3⟩), -- 0000111: refuted by sequentially-compact-implies-countably-compact
    (![true, false, false, false, true, true, true], .refuted ⟨[0], some 3⟩), -- 1000111: refuted by compact-implies-countably-compact
    (![false, true, false, false, true, true, true], .refuted ⟨[4], some 3⟩), -- 0100111: refuted by sequentially-compact-implies-countably-compact
    (![true, true, false, false, true, true, true], .refuted ⟨[0], some 3⟩), -- 1100111: refuted by compact-implies-countably-compact
    (![false, false, true, false, true, true, true], .refuted ⟨[4], some 3⟩), -- 0010111: refuted by sequentially-compact-implies-countably-compact
    (![true, false, true, false, true, true, true], .refuted ⟨[0], some 3⟩), -- 1010111: refuted by compact-implies-countably-compact
    (![false, true, true, false, true, true, true], .refuted ⟨[4], some 3⟩), -- 0110111: refuted by sequentially-compact-implies-countably-compact
    (![true, true, true, false, true, true, true], .refuted ⟨[0], some 3⟩), -- 1110111: refuted by compact-implies-countably-compact
    (![false, false, false, true, true, true, true], .witness (.base 7)), -- 0001111: witness
    (![true, false, false, true, true, true, true], .refuted ⟨[0], some 1⟩), -- 1001111: refuted by compact-implies-sigma-compact
    (![false, true, false, true, true, true, true], .refuted ⟨[1], some 2⟩), -- 0101111: refuted by sigma-compact-implies-lindelof
    (![true, true, false, true, true, true, true], .refuted ⟨[1], some 2⟩), -- 1101111: refuted by sigma-compact-implies-lindelof
    (![false, false, true, true, true, true, true], .refuted ⟨[2, 3], some 0⟩), -- 0011111: refuted by lindelof-countably-compact-implies-compact
    (![true, false, true, true, true, true, true], .refuted ⟨[0], some 1⟩), -- 1011111: refuted by compact-implies-sigma-compact
    (![false, true, true, true, true, true, true], .refuted ⟨[2, 3], some 0⟩), -- 0111111: refuted by lindelof-countably-compact-implies-compact
    (![true, true, true, true, true, true, true], .witness (.base 0)) -- 1111111: witness
    ]

-- The table lists every row exactly once, in the order of `Row.all`.
example : s2Table.map (·.1.toList) = (Row.all 7).map Row.toList := by
  decide +kernel
-- The Lean algorithm agrees with the Python one on every row.
example : s2Table.all (fun e ↦ TopologyByExample.Slices.S2.data.solve e.1 == e.2) = true := by
  decide +kernel

/-! ### The algorithm's correctness and completeness theorems -/

-- correctness: TopologyByExample.Slices.S2.solve_correct_library
example : ∃ B : Fin 8 → TopCat.{0}, ∀ r : Row 7,
    (TopologyByExample.Slices.S2.data.solve r).Correct TopologyByExample.Slices.S2.data TopologyByExample.Slices.S2.prop B r :=
  ⟨_, fun r ↦ TopologyByExample.Slices.S2.solve_correct_library r⟩
-- completeness, in every universe: TopologyByExample.Slices.S2.exists_topCat_realises_iff_consistent
example : ∀ r : Row 7, (∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S2.prop X r) ↔ TopologyByExample.Slices.S2.data.Consistent r :=
  fun r ↦ TopologyByExample.Slices.S2.exists_topCat_realises_iff_consistent r
/-- info: 'TopologyByExample.Slices.S2.solve_correct_library' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S2.solve_correct_library
/-- info: 'TopologyByExample.Slices.S2.exists_topCat_realises_iff_consistent' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S2.exists_topCat_realises_iff_consistent
-- the number of realised rows: TopologyByExample.Slices.S2.ncard_setOf_realisable
example : {r : Row 7 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S2.prop X r}.ncard = 22 :=
  TopologyByExample.Slices.S2.ncard_setOf_realisable
/-- info: 'TopologyByExample.Slices.S2.ncard_setOf_realisable' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S2.ncard_setOf_realisable

end S2

/-! ## Slice `connectedness`: Connectedness and disconnectedness -/

section S6

/-! ### Properties, in slice order -/

-- 0: connected
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 0).Holds X ↔ PreconnectedSpace X := Iff.rfl
-- 1: path-connected
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 1).Holds X ↔ TopologyByExample.PathPreconnectedSpace X := Iff.rfl
-- 2: locally-connected
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 2).Holds X ↔ LocallyConnectedSpace X := Iff.rfl
-- 3: locally-path-connected
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 3).Holds X ↔ LocallyPathConnectedSpace X := Iff.rfl
-- 4: totally-disconnected
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 4).Holds X ↔ TotallyDisconnectedSpace X := Iff.rfl
-- 5: totally-separated
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 5).Holds X ↔ TotallySeparatedSpace X := Iff.rfl
-- 6: zero-dimensional
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 6).Holds X ↔ ZeroDimensionalSpace X := Iff.rfl
-- 7: t0
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 7).Holds X ↔ T0Space X := Iff.rfl
-- 8: t1
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 8).Holds X ↔ T1Space X := Iff.rfl
-- 9: t2
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S6.prop 9).Holds X ↔ T2Space X := Iff.rfl

/-! ### Clauses, in priority order -/

example : TopologyByExample.Slices.S6.data.clauses = [
    ⟨[3], some 2⟩, -- 0: locally-path-connected-implies-locally-connected
    ⟨[1], some 0⟩, -- 1: path-connected-implies-connected
    ⟨[8], some 7⟩, -- 2: t1-implies-t0
    ⟨[9], some 8⟩, -- 3: t2-implies-t1
    ⟨[4], some 8⟩, -- 4: totally-disconnected-implies-t1
    ⟨[5], some 9⟩, -- 5: totally-separated-implies-t2
    ⟨[5], some 4⟩, -- 6: totally-separated-implies-totally-disconnected
    ⟨[0, 3], some 1⟩, -- 7: connected-locally-path-connected-implies-path-connected
    ⟨[0, 4], some 2⟩, -- 8: connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    ⟨[0, 6], some 3⟩, -- 9: connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    ⟨[2, 4], some 6⟩, -- 10: locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    ⟨[2, 6], some 3⟩, -- 11: locally-connected-zero-dimensional-implies-locally-path-connected
    ⟨[6, 7], some 5⟩ -- 12: zero-dimensional-t0-implies-totally-separated
    ] := by decide

/-! ### Base rows, in the order of `base_spaces` -/

-- 0: one-point-space (1111111111)
example : (TopologyByExample.Slices.S6.data.baseRow 0).toList = [true, true, true, true, true, true, true, true, true, true] := by decide
-- 1: discrete-naturals (0011111111)
example : (TopologyByExample.Slices.S6.data.baseRow 1).toList = [false, false, true, true, true, true, true, true, true, true] := by decide
-- 2: rationals (0000111111)
example : (TopologyByExample.Slices.S6.data.baseRow 2).toList = [false, false, false, false, true, true, true, true, true, true] := by decide
-- 3: mysior-space (0000110111)
example : (TopologyByExample.Slices.S6.data.baseRow 3).toList = [false, false, false, false, true, true, false, true, true, true] := by decide
-- 4: non-urysohn-space (0000100111)
example : (TopologyByExample.Slices.S6.data.baseRow 4).toList = [false, false, false, false, true, false, false, true, true, true] := by decide
-- 5: two-limit-sequence (0000100110)
example : (TopologyByExample.Slices.S6.data.baseRow 5).toList = [false, false, false, false, true, false, false, true, true, false] := by decide
-- 6: lexicographic-square (1010000111)
example : (TopologyByExample.Slices.S6.data.baseRow 6).toList = [true, false, true, false, false, false, false, true, true, true] := by decide
-- 7: comb-space (1100000111)
example : (TopologyByExample.Slices.S6.data.baseRow 7).toList = [true, true, false, false, false, false, false, true, true, true] := by decide
-- 8: cone-lexicographic-square (1110000111)
example : (TopologyByExample.Slices.S6.data.baseRow 8).toList = [true, true, true, false, false, false, false, true, true, true] := by decide
-- 9: sierpinski-space (1111000100)
example : (TopologyByExample.Slices.S6.data.baseRow 9).toList = [true, true, true, true, false, false, false, true, false, false] := by decide
-- 10: cofinite-reals (1111000110)
example : (TopologyByExample.Slices.S6.data.baseRow 10).toList = [true, true, true, true, false, false, false, true, true, false] := by decide
-- 11: unit-interval (1111000111)
example : (TopologyByExample.Slices.S6.data.baseRow 11).toList = [true, true, true, true, false, false, false, true, true, true] := by decide
-- 12: indiscrete-pair (1111001000)
example : (TopologyByExample.Slices.S6.data.baseRow 12).toList = [true, true, true, true, false, false, true, false, false, false] := by decide
-- top space: one-point-space
example : TopologyByExample.Slices.S6.data.top = 0 := rfl

/-! ### The Python algorithm's result on every row -/

/-- The result of the Python `decide` on every row of `connectedness`, in Python's row order. -/
def s6Table : List (Row 10 × Outcome 10 13) := [
    (![false, false, false, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7)) (.base 8)) (.base 9)) (.base 10)) (.base 11)) (.base 12))), -- 0000000000: witness
    (![true, false, false, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.node (.base 6) (.base 7)) (.base 8)) (.base 9)) (.base 10)) (.base 11)) (.base 12))), -- 1000000000: witness
    (![false, true, false, false, false, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0100000000: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.base 7) (.base 8)) (.base 9)) (.base 10)) (.base 11)) (.base 12))), -- 1100000000: witness
    (![false, false, true, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.node (.base 1) (.base 6)) (.base 8)) (.base 9)) (.base 10)) (.base 11)) (.base 12))), -- 0010000000: witness
    (![true, false, true, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.base 6) (.base 8)) (.base 9)) (.base 10)) (.base 11)) (.base 12))), -- 1010000000: witness
    (![false, true, true, false, false, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0110000000: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.base 8) (.base 9)) (.base 10)) (.base 11)) (.base 12))), -- 1110000000: witness
    (![false, false, false, true, false, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 0001000000: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 1001000000: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 0101000000: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 1101000000: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.base 1) (.base 9)) (.base 10)) (.base 11)) (.base 12))), -- 0011000000: witness
    (![true, false, true, true, false, false, false, false, false, false], .refuted ⟨[0, 3], some 1⟩), -- 1011000000: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, false, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0111000000: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, false, false, false, false], .witness (.node (.node (.node (.base 9) (.base 10)) (.base 11)) (.base 12))), -- 1111000000: witness
    (![false, false, false, false, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 0000100000: refuted by totally-disconnected-implies-t1
    (![true, false, false, false, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1000100000: refuted by totally-disconnected-implies-t1
    (![false, true, false, false, true, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0100100000: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1100100000: refuted by totally-disconnected-implies-t1
    (![false, false, true, false, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 0010100000: refuted by totally-disconnected-implies-t1
    (![true, false, true, false, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1010100000: refuted by totally-disconnected-implies-t1
    (![false, true, true, false, true, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0110100000: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1110100000: refuted by totally-disconnected-implies-t1
    (![false, false, false, true, true, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 0001100000: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 1001100000: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 0101100000: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 1101100000: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 0011100000: refuted by totally-disconnected-implies-t1
    (![true, false, true, true, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1011100000: refuted by totally-disconnected-implies-t1
    (![false, true, true, true, true, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0111100000: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1111100000: refuted by totally-disconnected-implies-t1
    (![false, false, false, false, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 0000010000: refuted by totally-separated-implies-t2
    (![true, false, false, false, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 1000010000: refuted by totally-separated-implies-t2
    (![false, true, false, false, false, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0100010000: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 1100010000: refuted by totally-separated-implies-t2
    (![false, false, true, false, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 0010010000: refuted by totally-separated-implies-t2
    (![true, false, true, false, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 1010010000: refuted by totally-separated-implies-t2
    (![false, true, true, false, false, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0110010000: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 1110010000: refuted by totally-separated-implies-t2
    (![false, false, false, true, false, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 0001010000: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 1001010000: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 0101010000: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 1101010000: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 0011010000: refuted by totally-separated-implies-t2
    (![true, false, true, true, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 1011010000: refuted by totally-separated-implies-t2
    (![false, true, true, true, false, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0111010000: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, false, false, false, false], .refuted ⟨[5], some 9⟩), -- 1111010000: refuted by totally-separated-implies-t2
    (![false, false, false, false, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 0000110000: refuted by totally-disconnected-implies-t1
    (![true, false, false, false, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1000110000: refuted by totally-disconnected-implies-t1
    (![false, true, false, false, true, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0100110000: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1100110000: refuted by totally-disconnected-implies-t1
    (![false, false, true, false, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 0010110000: refuted by totally-disconnected-implies-t1
    (![true, false, true, false, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1010110000: refuted by totally-disconnected-implies-t1
    (![false, true, true, false, true, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0110110000: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1110110000: refuted by totally-disconnected-implies-t1
    (![false, false, false, true, true, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 0001110000: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 1001110000: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 0101110000: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 1101110000: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 0011110000: refuted by totally-disconnected-implies-t1
    (![true, false, true, true, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1011110000: refuted by totally-disconnected-implies-t1
    (![false, true, true, true, true, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 0111110000: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, false, false, false, false], .refuted ⟨[4], some 8⟩), -- 1111110000: refuted by totally-disconnected-implies-t1
    (![false, false, false, false, false, false, true, false, false, false], .witness (.node (.node (.base 1) (.base 2)) (.base 12))), -- 0000001000: witness
    (![true, false, false, false, false, false, true, false, false, false], .refuted ⟨[0, 6], some 3⟩), -- 1000001000: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, false, false, false, false, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0100001000: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, true, false, false, false], .refuted ⟨[0, 6], some 3⟩), -- 1100001000: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, true, false, false, false, true, false, false, false], .refuted ⟨[2, 6], some 3⟩), -- 0010001000: refuted by locally-connected-zero-dimensional-implies-locally-path-connected
    (![true, false, true, false, false, false, true, false, false, false], .refuted ⟨[0, 6], some 3⟩), -- 1010001000: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, true, false, false, false, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0110001000: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, true, false, false, false], .refuted ⟨[0, 6], some 3⟩), -- 1110001000: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, false, true, false, false, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 0001001000: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 1001001000: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 0101001000: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 1101001000: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, true, false, false, false], .witness (.node (.base 1) (.base 12))), -- 0011001000: witness
    (![true, false, true, true, false, false, true, false, false, false], .refuted ⟨[0, 3], some 1⟩), -- 1011001000: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, false, false, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0111001000: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, true, false, false, false], .witness (.base 12)), -- 1111001000: witness
    (![false, false, false, false, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 0000101000: refuted by totally-disconnected-implies-t1
    (![true, false, false, false, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1000101000: refuted by totally-disconnected-implies-t1
    (![false, true, false, false, true, false, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0100101000: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1100101000: refuted by totally-disconnected-implies-t1
    (![false, false, true, false, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 0010101000: refuted by totally-disconnected-implies-t1
    (![true, false, true, false, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1010101000: refuted by totally-disconnected-implies-t1
    (![false, true, true, false, true, false, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0110101000: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1110101000: refuted by totally-disconnected-implies-t1
    (![false, false, false, true, true, false, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 0001101000: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 1001101000: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 0101101000: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 1101101000: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 0011101000: refuted by totally-disconnected-implies-t1
    (![true, false, true, true, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1011101000: refuted by totally-disconnected-implies-t1
    (![false, true, true, true, true, false, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0111101000: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1111101000: refuted by totally-disconnected-implies-t1
    (![false, false, false, false, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 0000011000: refuted by totally-separated-implies-t2
    (![true, false, false, false, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 1000011000: refuted by totally-separated-implies-t2
    (![false, true, false, false, false, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0100011000: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 1100011000: refuted by totally-separated-implies-t2
    (![false, false, true, false, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 0010011000: refuted by totally-separated-implies-t2
    (![true, false, true, false, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 1010011000: refuted by totally-separated-implies-t2
    (![false, true, true, false, false, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0110011000: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 1110011000: refuted by totally-separated-implies-t2
    (![false, false, false, true, false, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 0001011000: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 1001011000: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 0101011000: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 1101011000: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 0011011000: refuted by totally-separated-implies-t2
    (![true, false, true, true, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 1011011000: refuted by totally-separated-implies-t2
    (![false, true, true, true, false, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0111011000: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, true, false, false, false], .refuted ⟨[5], some 9⟩), -- 1111011000: refuted by totally-separated-implies-t2
    (![false, false, false, false, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 0000111000: refuted by totally-disconnected-implies-t1
    (![true, false, false, false, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1000111000: refuted by totally-disconnected-implies-t1
    (![false, true, false, false, true, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0100111000: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1100111000: refuted by totally-disconnected-implies-t1
    (![false, false, true, false, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 0010111000: refuted by totally-disconnected-implies-t1
    (![true, false, true, false, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1010111000: refuted by totally-disconnected-implies-t1
    (![false, true, true, false, true, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0110111000: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1110111000: refuted by totally-disconnected-implies-t1
    (![false, false, false, true, true, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 0001111000: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 1001111000: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 0101111000: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 1101111000: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 0011111000: refuted by totally-disconnected-implies-t1
    (![true, false, true, true, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1011111000: refuted by totally-disconnected-implies-t1
    (![false, true, true, true, true, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 0111111000: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, true, false, false, false], .refuted ⟨[4], some 8⟩), -- 1111111000: refuted by totally-disconnected-implies-t1
    (![false, false, false, false, false, false, false, true, false, false], .witness (.node (.node (.node (.node (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7)) (.base 8)) (.base 9)) (.base 10)) (.base 11))), -- 0000000100: witness
    (![true, false, false, false, false, false, false, true, false, false], .witness (.node (.node (.node (.node (.node (.base 6) (.base 7)) (.base 8)) (.base 9)) (.base 10)) (.base 11))), -- 1000000100: witness
    (![false, true, false, false, false, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0100000100: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, false, true, false, false], .witness (.node (.node (.node (.node (.base 7) (.base 8)) (.base 9)) (.base 10)) (.base 11))), -- 1100000100: witness
    (![false, false, true, false, false, false, false, true, false, false], .witness (.node (.node (.node (.node (.node (.base 1) (.base 6)) (.base 8)) (.base 9)) (.base 10)) (.base 11))), -- 0010000100: witness
    (![true, false, true, false, false, false, false, true, false, false], .witness (.node (.node (.node (.node (.base 6) (.base 8)) (.base 9)) (.base 10)) (.base 11))), -- 1010000100: witness
    (![false, true, true, false, false, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0110000100: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, false, true, false, false], .witness (.node (.node (.node (.base 8) (.base 9)) (.base 10)) (.base 11))), -- 1110000100: witness
    (![false, false, false, true, false, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 0001000100: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 1001000100: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 0101000100: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 1101000100: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, false, true, false, false], .witness (.node (.node (.node (.base 1) (.base 9)) (.base 10)) (.base 11))), -- 0011000100: witness
    (![true, false, true, true, false, false, false, true, false, false], .refuted ⟨[0, 3], some 1⟩), -- 1011000100: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, false, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0111000100: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, false, true, false, false], .witness (.node (.node (.base 9) (.base 10)) (.base 11))), -- 1111000100: witness
    (![false, false, false, false, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 0000100100: refuted by totally-disconnected-implies-t1
    (![true, false, false, false, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1000100100: refuted by totally-disconnected-implies-t1
    (![false, true, false, false, true, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0100100100: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1100100100: refuted by totally-disconnected-implies-t1
    (![false, false, true, false, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 0010100100: refuted by totally-disconnected-implies-t1
    (![true, false, true, false, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1010100100: refuted by totally-disconnected-implies-t1
    (![false, true, true, false, true, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0110100100: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1110100100: refuted by totally-disconnected-implies-t1
    (![false, false, false, true, true, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 0001100100: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 1001100100: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 0101100100: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 1101100100: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 0011100100: refuted by totally-disconnected-implies-t1
    (![true, false, true, true, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1011100100: refuted by totally-disconnected-implies-t1
    (![false, true, true, true, true, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0111100100: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1111100100: refuted by totally-disconnected-implies-t1
    (![false, false, false, false, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 0000010100: refuted by totally-separated-implies-t2
    (![true, false, false, false, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 1000010100: refuted by totally-separated-implies-t2
    (![false, true, false, false, false, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0100010100: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 1100010100: refuted by totally-separated-implies-t2
    (![false, false, true, false, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 0010010100: refuted by totally-separated-implies-t2
    (![true, false, true, false, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 1010010100: refuted by totally-separated-implies-t2
    (![false, true, true, false, false, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0110010100: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 1110010100: refuted by totally-separated-implies-t2
    (![false, false, false, true, false, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 0001010100: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 1001010100: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 0101010100: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 1101010100: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 0011010100: refuted by totally-separated-implies-t2
    (![true, false, true, true, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 1011010100: refuted by totally-separated-implies-t2
    (![false, true, true, true, false, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0111010100: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, false, true, false, false], .refuted ⟨[5], some 9⟩), -- 1111010100: refuted by totally-separated-implies-t2
    (![false, false, false, false, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 0000110100: refuted by totally-disconnected-implies-t1
    (![true, false, false, false, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1000110100: refuted by totally-disconnected-implies-t1
    (![false, true, false, false, true, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0100110100: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1100110100: refuted by totally-disconnected-implies-t1
    (![false, false, true, false, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 0010110100: refuted by totally-disconnected-implies-t1
    (![true, false, true, false, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1010110100: refuted by totally-disconnected-implies-t1
    (![false, true, true, false, true, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0110110100: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1110110100: refuted by totally-disconnected-implies-t1
    (![false, false, false, true, true, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 0001110100: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 1001110100: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 0101110100: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 1101110100: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 0011110100: refuted by totally-disconnected-implies-t1
    (![true, false, true, true, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1011110100: refuted by totally-disconnected-implies-t1
    (![false, true, true, true, true, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 0111110100: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, false, true, false, false], .refuted ⟨[4], some 8⟩), -- 1111110100: refuted by totally-disconnected-implies-t1
    (![false, false, false, false, false, false, true, true, false, false], .refuted ⟨[6, 7], some 5⟩), -- 0000001100: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, false, false, false, false, true, true, false, false], .refuted ⟨[0, 6], some 3⟩), -- 1000001100: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, false, false, false, false, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0100001100: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, true, true, false, false], .refuted ⟨[0, 6], some 3⟩), -- 1100001100: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, true, false, false, false, true, true, false, false], .refuted ⟨[2, 6], some 3⟩), -- 0010001100: refuted by locally-connected-zero-dimensional-implies-locally-path-connected
    (![true, false, true, false, false, false, true, true, false, false], .refuted ⟨[0, 6], some 3⟩), -- 1010001100: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, true, false, false, false, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0110001100: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, true, true, false, false], .refuted ⟨[0, 6], some 3⟩), -- 1110001100: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, false, true, false, false, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 0001001100: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 1001001100: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 0101001100: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 1101001100: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, true, true, false, false], .refuted ⟨[6, 7], some 5⟩), -- 0011001100: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, true, true, false, false, true, true, false, false], .refuted ⟨[0, 3], some 1⟩), -- 1011001100: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, false, false, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0111001100: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, true, true, false, false], .refuted ⟨[6, 7], some 5⟩), -- 1111001100: refuted by zero-dimensional-t0-implies-totally-separated
    (![false, false, false, false, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 0000101100: refuted by totally-disconnected-implies-t1
    (![true, false, false, false, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1000101100: refuted by totally-disconnected-implies-t1
    (![false, true, false, false, true, false, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0100101100: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1100101100: refuted by totally-disconnected-implies-t1
    (![false, false, true, false, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 0010101100: refuted by totally-disconnected-implies-t1
    (![true, false, true, false, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1010101100: refuted by totally-disconnected-implies-t1
    (![false, true, true, false, true, false, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0110101100: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1110101100: refuted by totally-disconnected-implies-t1
    (![false, false, false, true, true, false, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 0001101100: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 1001101100: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 0101101100: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 1101101100: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 0011101100: refuted by totally-disconnected-implies-t1
    (![true, false, true, true, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1011101100: refuted by totally-disconnected-implies-t1
    (![false, true, true, true, true, false, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0111101100: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1111101100: refuted by totally-disconnected-implies-t1
    (![false, false, false, false, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 0000011100: refuted by totally-separated-implies-t2
    (![true, false, false, false, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 1000011100: refuted by totally-separated-implies-t2
    (![false, true, false, false, false, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0100011100: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 1100011100: refuted by totally-separated-implies-t2
    (![false, false, true, false, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 0010011100: refuted by totally-separated-implies-t2
    (![true, false, true, false, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 1010011100: refuted by totally-separated-implies-t2
    (![false, true, true, false, false, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0110011100: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 1110011100: refuted by totally-separated-implies-t2
    (![false, false, false, true, false, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 0001011100: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 1001011100: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 0101011100: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 1101011100: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 0011011100: refuted by totally-separated-implies-t2
    (![true, false, true, true, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 1011011100: refuted by totally-separated-implies-t2
    (![false, true, true, true, false, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0111011100: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, true, true, false, false], .refuted ⟨[5], some 9⟩), -- 1111011100: refuted by totally-separated-implies-t2
    (![false, false, false, false, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 0000111100: refuted by totally-disconnected-implies-t1
    (![true, false, false, false, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1000111100: refuted by totally-disconnected-implies-t1
    (![false, true, false, false, true, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0100111100: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1100111100: refuted by totally-disconnected-implies-t1
    (![false, false, true, false, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 0010111100: refuted by totally-disconnected-implies-t1
    (![true, false, true, false, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1010111100: refuted by totally-disconnected-implies-t1
    (![false, true, true, false, true, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0110111100: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1110111100: refuted by totally-disconnected-implies-t1
    (![false, false, false, true, true, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 0001111100: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 1001111100: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 0101111100: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 1101111100: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 0011111100: refuted by totally-disconnected-implies-t1
    (![true, false, true, true, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1011111100: refuted by totally-disconnected-implies-t1
    (![false, true, true, true, true, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 0111111100: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, true, true, false, false], .refuted ⟨[4], some 8⟩), -- 1111111100: refuted by totally-disconnected-implies-t1
    (![false, false, false, false, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0000000010: refuted by t1-implies-t0
    (![true, false, false, false, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1000000010: refuted by t1-implies-t0
    (![false, true, false, false, false, false, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0100000010: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1100000010: refuted by t1-implies-t0
    (![false, false, true, false, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0010000010: refuted by t1-implies-t0
    (![true, false, true, false, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1010000010: refuted by t1-implies-t0
    (![false, true, true, false, false, false, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0110000010: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1110000010: refuted by t1-implies-t0
    (![false, false, false, true, false, false, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 0001000010: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 1001000010: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 0101000010: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 1101000010: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0011000010: refuted by t1-implies-t0
    (![true, false, true, true, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1011000010: refuted by t1-implies-t0
    (![false, true, true, true, false, false, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0111000010: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1111000010: refuted by t1-implies-t0
    (![false, false, false, false, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0000100010: refuted by t1-implies-t0
    (![true, false, false, false, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1000100010: refuted by t1-implies-t0
    (![false, true, false, false, true, false, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0100100010: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1100100010: refuted by t1-implies-t0
    (![false, false, true, false, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0010100010: refuted by t1-implies-t0
    (![true, false, true, false, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1010100010: refuted by t1-implies-t0
    (![false, true, true, false, true, false, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0110100010: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1110100010: refuted by t1-implies-t0
    (![false, false, false, true, true, false, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 0001100010: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 1001100010: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 0101100010: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 1101100010: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0011100010: refuted by t1-implies-t0
    (![true, false, true, true, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1011100010: refuted by t1-implies-t0
    (![false, true, true, true, true, false, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0111100010: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1111100010: refuted by t1-implies-t0
    (![false, false, false, false, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0000010010: refuted by t1-implies-t0
    (![true, false, false, false, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1000010010: refuted by t1-implies-t0
    (![false, true, false, false, false, true, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0100010010: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1100010010: refuted by t1-implies-t0
    (![false, false, true, false, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0010010010: refuted by t1-implies-t0
    (![true, false, true, false, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1010010010: refuted by t1-implies-t0
    (![false, true, true, false, false, true, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0110010010: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1110010010: refuted by t1-implies-t0
    (![false, false, false, true, false, true, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 0001010010: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 1001010010: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 0101010010: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 1101010010: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0011010010: refuted by t1-implies-t0
    (![true, false, true, true, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1011010010: refuted by t1-implies-t0
    (![false, true, true, true, false, true, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0111010010: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1111010010: refuted by t1-implies-t0
    (![false, false, false, false, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0000110010: refuted by t1-implies-t0
    (![true, false, false, false, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1000110010: refuted by t1-implies-t0
    (![false, true, false, false, true, true, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0100110010: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1100110010: refuted by t1-implies-t0
    (![false, false, true, false, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0010110010: refuted by t1-implies-t0
    (![true, false, true, false, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1010110010: refuted by t1-implies-t0
    (![false, true, true, false, true, true, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0110110010: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1110110010: refuted by t1-implies-t0
    (![false, false, false, true, true, true, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 0001110010: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 1001110010: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 0101110010: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, false, false, true, false], .refuted ⟨[3], some 2⟩), -- 1101110010: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 0011110010: refuted by t1-implies-t0
    (![true, false, true, true, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1011110010: refuted by t1-implies-t0
    (![false, true, true, true, true, true, false, false, true, false], .refuted ⟨[1], some 0⟩), -- 0111110010: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, false, false, true, false], .refuted ⟨[8], some 7⟩), -- 1111110010: refuted by t1-implies-t0
    (![false, false, false, false, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0000001010: refuted by t1-implies-t0
    (![true, false, false, false, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1000001010: refuted by t1-implies-t0
    (![false, true, false, false, false, false, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0100001010: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1100001010: refuted by t1-implies-t0
    (![false, false, true, false, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0010001010: refuted by t1-implies-t0
    (![true, false, true, false, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1010001010: refuted by t1-implies-t0
    (![false, true, true, false, false, false, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0110001010: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1110001010: refuted by t1-implies-t0
    (![false, false, false, true, false, false, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 0001001010: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 1001001010: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 0101001010: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 1101001010: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0011001010: refuted by t1-implies-t0
    (![true, false, true, true, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1011001010: refuted by t1-implies-t0
    (![false, true, true, true, false, false, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0111001010: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1111001010: refuted by t1-implies-t0
    (![false, false, false, false, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0000101010: refuted by t1-implies-t0
    (![true, false, false, false, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1000101010: refuted by t1-implies-t0
    (![false, true, false, false, true, false, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0100101010: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1100101010: refuted by t1-implies-t0
    (![false, false, true, false, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0010101010: refuted by t1-implies-t0
    (![true, false, true, false, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1010101010: refuted by t1-implies-t0
    (![false, true, true, false, true, false, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0110101010: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1110101010: refuted by t1-implies-t0
    (![false, false, false, true, true, false, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 0001101010: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 1001101010: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 0101101010: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 1101101010: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0011101010: refuted by t1-implies-t0
    (![true, false, true, true, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1011101010: refuted by t1-implies-t0
    (![false, true, true, true, true, false, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0111101010: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1111101010: refuted by t1-implies-t0
    (![false, false, false, false, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0000011010: refuted by t1-implies-t0
    (![true, false, false, false, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1000011010: refuted by t1-implies-t0
    (![false, true, false, false, false, true, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0100011010: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1100011010: refuted by t1-implies-t0
    (![false, false, true, false, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0010011010: refuted by t1-implies-t0
    (![true, false, true, false, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1010011010: refuted by t1-implies-t0
    (![false, true, true, false, false, true, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0110011010: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1110011010: refuted by t1-implies-t0
    (![false, false, false, true, false, true, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 0001011010: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 1001011010: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 0101011010: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 1101011010: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0011011010: refuted by t1-implies-t0
    (![true, false, true, true, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1011011010: refuted by t1-implies-t0
    (![false, true, true, true, false, true, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0111011010: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1111011010: refuted by t1-implies-t0
    (![false, false, false, false, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0000111010: refuted by t1-implies-t0
    (![true, false, false, false, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1000111010: refuted by t1-implies-t0
    (![false, true, false, false, true, true, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0100111010: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1100111010: refuted by t1-implies-t0
    (![false, false, true, false, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0010111010: refuted by t1-implies-t0
    (![true, false, true, false, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1010111010: refuted by t1-implies-t0
    (![false, true, true, false, true, true, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0110111010: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1110111010: refuted by t1-implies-t0
    (![false, false, false, true, true, true, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 0001111010: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 1001111010: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 0101111010: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, true, false, true, false], .refuted ⟨[3], some 2⟩), -- 1101111010: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 0011111010: refuted by t1-implies-t0
    (![true, false, true, true, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1011111010: refuted by t1-implies-t0
    (![false, true, true, true, true, true, true, false, true, false], .refuted ⟨[1], some 0⟩), -- 0111111010: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, true, false, true, false], .refuted ⟨[8], some 7⟩), -- 1111111010: refuted by t1-implies-t0
    (![false, false, false, false, false, false, false, true, true, false], .witness (.node (.node (.node (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7)) (.base 8)) (.base 10)) (.base 11))), -- 0000000110: witness
    (![true, false, false, false, false, false, false, true, true, false], .witness (.node (.node (.node (.node (.base 6) (.base 7)) (.base 8)) (.base 10)) (.base 11))), -- 1000000110: witness
    (![false, true, false, false, false, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0100000110: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, false, true, true, false], .witness (.node (.node (.node (.base 7) (.base 8)) (.base 10)) (.base 11))), -- 1100000110: witness
    (![false, false, true, false, false, false, false, true, true, false], .witness (.node (.node (.node (.node (.base 1) (.base 6)) (.base 8)) (.base 10)) (.base 11))), -- 0010000110: witness
    (![true, false, true, false, false, false, false, true, true, false], .witness (.node (.node (.node (.base 6) (.base 8)) (.base 10)) (.base 11))), -- 1010000110: witness
    (![false, true, true, false, false, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0110000110: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, false, true, true, false], .witness (.node (.node (.base 8) (.base 10)) (.base 11))), -- 1110000110: witness
    (![false, false, false, true, false, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 0001000110: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 1001000110: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 0101000110: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 1101000110: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, false, true, true, false], .witness (.node (.node (.base 1) (.base 10)) (.base 11))), -- 0011000110: witness
    (![true, false, true, true, false, false, false, true, true, false], .refuted ⟨[0, 3], some 1⟩), -- 1011000110: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, false, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0111000110: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, false, true, true, false], .witness (.node (.base 10) (.base 11))), -- 1111000110: witness
    (![false, false, false, false, true, false, false, true, true, false], .witness (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5))), -- 0000100110: witness
    (![true, false, false, false, true, false, false, true, true, false], .refuted ⟨[0, 4], some 2⟩), -- 1000100110: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, true, false, false, true, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0100100110: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, false, true, true, false], .refuted ⟨[0, 4], some 2⟩), -- 1100100110: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, false, true, false, true, false, false, true, true, false], .refuted ⟨[2, 4], some 6⟩), -- 0010100110: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![true, false, true, false, true, false, false, true, true, false], .refuted ⟨[2, 4], some 6⟩), -- 1010100110: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, true, true, false, true, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0110100110: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, false, true, true, false], .refuted ⟨[2, 4], some 6⟩), -- 1110100110: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, false, false, true, true, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 0001100110: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 1001100110: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 0101100110: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 1101100110: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, false, true, true, false], .refuted ⟨[2, 4], some 6⟩), -- 0011100110: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![true, false, true, true, true, false, false, true, true, false], .refuted ⟨[0, 3], some 1⟩), -- 1011100110: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, true, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0111100110: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, false, true, true, false], .refuted ⟨[2, 4], some 6⟩), -- 1111100110: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, false, false, false, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 0000010110: refuted by totally-separated-implies-t2
    (![true, false, false, false, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1000010110: refuted by totally-separated-implies-t2
    (![false, true, false, false, false, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0100010110: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1100010110: refuted by totally-separated-implies-t2
    (![false, false, true, false, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 0010010110: refuted by totally-separated-implies-t2
    (![true, false, true, false, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1010010110: refuted by totally-separated-implies-t2
    (![false, true, true, false, false, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0110010110: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1110010110: refuted by totally-separated-implies-t2
    (![false, false, false, true, false, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 0001010110: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 1001010110: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 0101010110: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 1101010110: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 0011010110: refuted by totally-separated-implies-t2
    (![true, false, true, true, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1011010110: refuted by totally-separated-implies-t2
    (![false, true, true, true, false, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0111010110: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1111010110: refuted by totally-separated-implies-t2
    (![false, false, false, false, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 0000110110: refuted by totally-separated-implies-t2
    (![true, false, false, false, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1000110110: refuted by totally-separated-implies-t2
    (![false, true, false, false, true, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0100110110: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1100110110: refuted by totally-separated-implies-t2
    (![false, false, true, false, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 0010110110: refuted by totally-separated-implies-t2
    (![true, false, true, false, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1010110110: refuted by totally-separated-implies-t2
    (![false, true, true, false, true, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0110110110: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1110110110: refuted by totally-separated-implies-t2
    (![false, false, false, true, true, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 0001110110: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 1001110110: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 0101110110: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 1101110110: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 0011110110: refuted by totally-separated-implies-t2
    (![true, false, true, true, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1011110110: refuted by totally-separated-implies-t2
    (![false, true, true, true, true, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 0111110110: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, false, true, true, false], .refuted ⟨[5], some 9⟩), -- 1111110110: refuted by totally-separated-implies-t2
    (![false, false, false, false, false, false, true, true, true, false], .refuted ⟨[6, 7], some 5⟩), -- 0000001110: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, false, false, false, false, true, true, true, false], .refuted ⟨[0, 6], some 3⟩), -- 1000001110: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, false, false, false, false, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0100001110: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, true, true, true, false], .refuted ⟨[0, 6], some 3⟩), -- 1100001110: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, true, false, false, false, true, true, true, false], .refuted ⟨[2, 6], some 3⟩), -- 0010001110: refuted by locally-connected-zero-dimensional-implies-locally-path-connected
    (![true, false, true, false, false, false, true, true, true, false], .refuted ⟨[0, 6], some 3⟩), -- 1010001110: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, true, false, false, false, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0110001110: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, true, true, true, false], .refuted ⟨[0, 6], some 3⟩), -- 1110001110: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, false, true, false, false, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 0001001110: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 1001001110: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 0101001110: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 1101001110: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, true, true, true, false], .refuted ⟨[6, 7], some 5⟩), -- 0011001110: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, true, true, false, false, true, true, true, false], .refuted ⟨[0, 3], some 1⟩), -- 1011001110: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, false, false, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0111001110: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, true, true, true, false], .refuted ⟨[6, 7], some 5⟩), -- 1111001110: refuted by zero-dimensional-t0-implies-totally-separated
    (![false, false, false, false, true, false, true, true, true, false], .refuted ⟨[6, 7], some 5⟩), -- 0000101110: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, false, false, true, false, true, true, true, false], .refuted ⟨[0, 4], some 2⟩), -- 1000101110: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, true, false, false, true, false, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0100101110: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, true, true, true, false], .refuted ⟨[0, 4], some 2⟩), -- 1100101110: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, false, true, false, true, false, true, true, true, false], .refuted ⟨[2, 6], some 3⟩), -- 0010101110: refuted by locally-connected-zero-dimensional-implies-locally-path-connected
    (![true, false, true, false, true, false, true, true, true, false], .refuted ⟨[0, 6], some 3⟩), -- 1010101110: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, true, false, true, false, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0110101110: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, true, true, true, false], .refuted ⟨[0, 6], some 3⟩), -- 1110101110: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, false, true, true, false, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 0001101110: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 1001101110: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 0101101110: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 1101101110: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, true, true, true, false], .refuted ⟨[6, 7], some 5⟩), -- 0011101110: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, true, true, true, false, true, true, true, false], .refuted ⟨[0, 3], some 1⟩), -- 1011101110: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, true, false, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0111101110: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, true, true, true, false], .refuted ⟨[6, 7], some 5⟩), -- 1111101110: refuted by zero-dimensional-t0-implies-totally-separated
    (![false, false, false, false, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 0000011110: refuted by totally-separated-implies-t2
    (![true, false, false, false, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1000011110: refuted by totally-separated-implies-t2
    (![false, true, false, false, false, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0100011110: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1100011110: refuted by totally-separated-implies-t2
    (![false, false, true, false, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 0010011110: refuted by totally-separated-implies-t2
    (![true, false, true, false, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1010011110: refuted by totally-separated-implies-t2
    (![false, true, true, false, false, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0110011110: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1110011110: refuted by totally-separated-implies-t2
    (![false, false, false, true, false, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 0001011110: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 1001011110: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 0101011110: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 1101011110: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 0011011110: refuted by totally-separated-implies-t2
    (![true, false, true, true, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1011011110: refuted by totally-separated-implies-t2
    (![false, true, true, true, false, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0111011110: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1111011110: refuted by totally-separated-implies-t2
    (![false, false, false, false, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 0000111110: refuted by totally-separated-implies-t2
    (![true, false, false, false, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1000111110: refuted by totally-separated-implies-t2
    (![false, true, false, false, true, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0100111110: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1100111110: refuted by totally-separated-implies-t2
    (![false, false, true, false, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 0010111110: refuted by totally-separated-implies-t2
    (![true, false, true, false, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1010111110: refuted by totally-separated-implies-t2
    (![false, true, true, false, true, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0110111110: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1110111110: refuted by totally-separated-implies-t2
    (![false, false, false, true, true, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 0001111110: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 1001111110: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 0101111110: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 1101111110: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 0011111110: refuted by totally-separated-implies-t2
    (![true, false, true, true, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1011111110: refuted by totally-separated-implies-t2
    (![false, true, true, true, true, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 0111111110: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, true, true, true, false], .refuted ⟨[5], some 9⟩), -- 1111111110: refuted by totally-separated-implies-t2
    (![false, false, false, false, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0000000001: refuted by t2-implies-t1
    (![true, false, false, false, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1000000001: refuted by t2-implies-t1
    (![false, true, false, false, false, false, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0100000001: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1100000001: refuted by t2-implies-t1
    (![false, false, true, false, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0010000001: refuted by t2-implies-t1
    (![true, false, true, false, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1010000001: refuted by t2-implies-t1
    (![false, true, true, false, false, false, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0110000001: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1110000001: refuted by t2-implies-t1
    (![false, false, false, true, false, false, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 0001000001: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 1001000001: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 0101000001: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 1101000001: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0011000001: refuted by t2-implies-t1
    (![true, false, true, true, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1011000001: refuted by t2-implies-t1
    (![false, true, true, true, false, false, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0111000001: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1111000001: refuted by t2-implies-t1
    (![false, false, false, false, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0000100001: refuted by t2-implies-t1
    (![true, false, false, false, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1000100001: refuted by t2-implies-t1
    (![false, true, false, false, true, false, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0100100001: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1100100001: refuted by t2-implies-t1
    (![false, false, true, false, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0010100001: refuted by t2-implies-t1
    (![true, false, true, false, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1010100001: refuted by t2-implies-t1
    (![false, true, true, false, true, false, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0110100001: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1110100001: refuted by t2-implies-t1
    (![false, false, false, true, true, false, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 0001100001: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 1001100001: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 0101100001: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 1101100001: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0011100001: refuted by t2-implies-t1
    (![true, false, true, true, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1011100001: refuted by t2-implies-t1
    (![false, true, true, true, true, false, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0111100001: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1111100001: refuted by t2-implies-t1
    (![false, false, false, false, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0000010001: refuted by t2-implies-t1
    (![true, false, false, false, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1000010001: refuted by t2-implies-t1
    (![false, true, false, false, false, true, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0100010001: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1100010001: refuted by t2-implies-t1
    (![false, false, true, false, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0010010001: refuted by t2-implies-t1
    (![true, false, true, false, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1010010001: refuted by t2-implies-t1
    (![false, true, true, false, false, true, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0110010001: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1110010001: refuted by t2-implies-t1
    (![false, false, false, true, false, true, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 0001010001: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 1001010001: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 0101010001: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 1101010001: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0011010001: refuted by t2-implies-t1
    (![true, false, true, true, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1011010001: refuted by t2-implies-t1
    (![false, true, true, true, false, true, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0111010001: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1111010001: refuted by t2-implies-t1
    (![false, false, false, false, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0000110001: refuted by t2-implies-t1
    (![true, false, false, false, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1000110001: refuted by t2-implies-t1
    (![false, true, false, false, true, true, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0100110001: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1100110001: refuted by t2-implies-t1
    (![false, false, true, false, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0010110001: refuted by t2-implies-t1
    (![true, false, true, false, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1010110001: refuted by t2-implies-t1
    (![false, true, true, false, true, true, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0110110001: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1110110001: refuted by t2-implies-t1
    (![false, false, false, true, true, true, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 0001110001: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 1001110001: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 0101110001: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, false, false, false, true], .refuted ⟨[3], some 2⟩), -- 1101110001: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 0011110001: refuted by t2-implies-t1
    (![true, false, true, true, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1011110001: refuted by t2-implies-t1
    (![false, true, true, true, true, true, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 0111110001: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, false, false, false, true], .refuted ⟨[9], some 8⟩), -- 1111110001: refuted by t2-implies-t1
    (![false, false, false, false, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0000001001: refuted by t2-implies-t1
    (![true, false, false, false, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1000001001: refuted by t2-implies-t1
    (![false, true, false, false, false, false, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0100001001: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1100001001: refuted by t2-implies-t1
    (![false, false, true, false, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0010001001: refuted by t2-implies-t1
    (![true, false, true, false, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1010001001: refuted by t2-implies-t1
    (![false, true, true, false, false, false, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0110001001: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1110001001: refuted by t2-implies-t1
    (![false, false, false, true, false, false, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 0001001001: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 1001001001: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 0101001001: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 1101001001: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0011001001: refuted by t2-implies-t1
    (![true, false, true, true, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1011001001: refuted by t2-implies-t1
    (![false, true, true, true, false, false, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0111001001: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1111001001: refuted by t2-implies-t1
    (![false, false, false, false, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0000101001: refuted by t2-implies-t1
    (![true, false, false, false, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1000101001: refuted by t2-implies-t1
    (![false, true, false, false, true, false, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0100101001: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1100101001: refuted by t2-implies-t1
    (![false, false, true, false, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0010101001: refuted by t2-implies-t1
    (![true, false, true, false, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1010101001: refuted by t2-implies-t1
    (![false, true, true, false, true, false, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0110101001: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1110101001: refuted by t2-implies-t1
    (![false, false, false, true, true, false, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 0001101001: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 1001101001: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 0101101001: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 1101101001: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0011101001: refuted by t2-implies-t1
    (![true, false, true, true, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1011101001: refuted by t2-implies-t1
    (![false, true, true, true, true, false, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0111101001: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1111101001: refuted by t2-implies-t1
    (![false, false, false, false, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0000011001: refuted by t2-implies-t1
    (![true, false, false, false, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1000011001: refuted by t2-implies-t1
    (![false, true, false, false, false, true, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0100011001: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1100011001: refuted by t2-implies-t1
    (![false, false, true, false, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0010011001: refuted by t2-implies-t1
    (![true, false, true, false, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1010011001: refuted by t2-implies-t1
    (![false, true, true, false, false, true, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0110011001: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1110011001: refuted by t2-implies-t1
    (![false, false, false, true, false, true, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 0001011001: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 1001011001: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 0101011001: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 1101011001: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0011011001: refuted by t2-implies-t1
    (![true, false, true, true, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1011011001: refuted by t2-implies-t1
    (![false, true, true, true, false, true, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0111011001: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1111011001: refuted by t2-implies-t1
    (![false, false, false, false, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0000111001: refuted by t2-implies-t1
    (![true, false, false, false, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1000111001: refuted by t2-implies-t1
    (![false, true, false, false, true, true, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0100111001: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1100111001: refuted by t2-implies-t1
    (![false, false, true, false, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0010111001: refuted by t2-implies-t1
    (![true, false, true, false, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1010111001: refuted by t2-implies-t1
    (![false, true, true, false, true, true, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0110111001: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1110111001: refuted by t2-implies-t1
    (![false, false, false, true, true, true, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 0001111001: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 1001111001: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 0101111001: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, true, false, false, true], .refuted ⟨[3], some 2⟩), -- 1101111001: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 0011111001: refuted by t2-implies-t1
    (![true, false, true, true, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1011111001: refuted by t2-implies-t1
    (![false, true, true, true, true, true, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 0111111001: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, true, false, false, true], .refuted ⟨[9], some 8⟩), -- 1111111001: refuted by t2-implies-t1
    (![false, false, false, false, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0000000101: refuted by t2-implies-t1
    (![true, false, false, false, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1000000101: refuted by t2-implies-t1
    (![false, true, false, false, false, false, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0100000101: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1100000101: refuted by t2-implies-t1
    (![false, false, true, false, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0010000101: refuted by t2-implies-t1
    (![true, false, true, false, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1010000101: refuted by t2-implies-t1
    (![false, true, true, false, false, false, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0110000101: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1110000101: refuted by t2-implies-t1
    (![false, false, false, true, false, false, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 0001000101: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 1001000101: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 0101000101: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 1101000101: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0011000101: refuted by t2-implies-t1
    (![true, false, true, true, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1011000101: refuted by t2-implies-t1
    (![false, true, true, true, false, false, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0111000101: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1111000101: refuted by t2-implies-t1
    (![false, false, false, false, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0000100101: refuted by t2-implies-t1
    (![true, false, false, false, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1000100101: refuted by t2-implies-t1
    (![false, true, false, false, true, false, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0100100101: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1100100101: refuted by t2-implies-t1
    (![false, false, true, false, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0010100101: refuted by t2-implies-t1
    (![true, false, true, false, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1010100101: refuted by t2-implies-t1
    (![false, true, true, false, true, false, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0110100101: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1110100101: refuted by t2-implies-t1
    (![false, false, false, true, true, false, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 0001100101: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 1001100101: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 0101100101: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 1101100101: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0011100101: refuted by t2-implies-t1
    (![true, false, true, true, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1011100101: refuted by t2-implies-t1
    (![false, true, true, true, true, false, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0111100101: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1111100101: refuted by t2-implies-t1
    (![false, false, false, false, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0000010101: refuted by t2-implies-t1
    (![true, false, false, false, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1000010101: refuted by t2-implies-t1
    (![false, true, false, false, false, true, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0100010101: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1100010101: refuted by t2-implies-t1
    (![false, false, true, false, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0010010101: refuted by t2-implies-t1
    (![true, false, true, false, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1010010101: refuted by t2-implies-t1
    (![false, true, true, false, false, true, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0110010101: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1110010101: refuted by t2-implies-t1
    (![false, false, false, true, false, true, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 0001010101: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 1001010101: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 0101010101: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 1101010101: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0011010101: refuted by t2-implies-t1
    (![true, false, true, true, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1011010101: refuted by t2-implies-t1
    (![false, true, true, true, false, true, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0111010101: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1111010101: refuted by t2-implies-t1
    (![false, false, false, false, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0000110101: refuted by t2-implies-t1
    (![true, false, false, false, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1000110101: refuted by t2-implies-t1
    (![false, true, false, false, true, true, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0100110101: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1100110101: refuted by t2-implies-t1
    (![false, false, true, false, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0010110101: refuted by t2-implies-t1
    (![true, false, true, false, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1010110101: refuted by t2-implies-t1
    (![false, true, true, false, true, true, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0110110101: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1110110101: refuted by t2-implies-t1
    (![false, false, false, true, true, true, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 0001110101: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 1001110101: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 0101110101: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, false, true, false, true], .refuted ⟨[3], some 2⟩), -- 1101110101: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 0011110101: refuted by t2-implies-t1
    (![true, false, true, true, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1011110101: refuted by t2-implies-t1
    (![false, true, true, true, true, true, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 0111110101: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, false, true, false, true], .refuted ⟨[9], some 8⟩), -- 1111110101: refuted by t2-implies-t1
    (![false, false, false, false, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0000001101: refuted by t2-implies-t1
    (![true, false, false, false, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1000001101: refuted by t2-implies-t1
    (![false, true, false, false, false, false, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0100001101: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1100001101: refuted by t2-implies-t1
    (![false, false, true, false, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0010001101: refuted by t2-implies-t1
    (![true, false, true, false, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1010001101: refuted by t2-implies-t1
    (![false, true, true, false, false, false, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0110001101: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1110001101: refuted by t2-implies-t1
    (![false, false, false, true, false, false, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 0001001101: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 1001001101: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 0101001101: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 1101001101: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0011001101: refuted by t2-implies-t1
    (![true, false, true, true, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1011001101: refuted by t2-implies-t1
    (![false, true, true, true, false, false, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0111001101: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1111001101: refuted by t2-implies-t1
    (![false, false, false, false, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0000101101: refuted by t2-implies-t1
    (![true, false, false, false, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1000101101: refuted by t2-implies-t1
    (![false, true, false, false, true, false, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0100101101: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1100101101: refuted by t2-implies-t1
    (![false, false, true, false, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0010101101: refuted by t2-implies-t1
    (![true, false, true, false, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1010101101: refuted by t2-implies-t1
    (![false, true, true, false, true, false, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0110101101: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1110101101: refuted by t2-implies-t1
    (![false, false, false, true, true, false, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 0001101101: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 1001101101: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 0101101101: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 1101101101: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0011101101: refuted by t2-implies-t1
    (![true, false, true, true, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1011101101: refuted by t2-implies-t1
    (![false, true, true, true, true, false, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0111101101: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1111101101: refuted by t2-implies-t1
    (![false, false, false, false, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0000011101: refuted by t2-implies-t1
    (![true, false, false, false, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1000011101: refuted by t2-implies-t1
    (![false, true, false, false, false, true, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0100011101: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1100011101: refuted by t2-implies-t1
    (![false, false, true, false, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0010011101: refuted by t2-implies-t1
    (![true, false, true, false, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1010011101: refuted by t2-implies-t1
    (![false, true, true, false, false, true, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0110011101: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1110011101: refuted by t2-implies-t1
    (![false, false, false, true, false, true, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 0001011101: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 1001011101: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 0101011101: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 1101011101: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0011011101: refuted by t2-implies-t1
    (![true, false, true, true, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1011011101: refuted by t2-implies-t1
    (![false, true, true, true, false, true, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0111011101: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1111011101: refuted by t2-implies-t1
    (![false, false, false, false, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0000111101: refuted by t2-implies-t1
    (![true, false, false, false, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1000111101: refuted by t2-implies-t1
    (![false, true, false, false, true, true, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0100111101: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1100111101: refuted by t2-implies-t1
    (![false, false, true, false, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0010111101: refuted by t2-implies-t1
    (![true, false, true, false, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1010111101: refuted by t2-implies-t1
    (![false, true, true, false, true, true, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0110111101: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1110111101: refuted by t2-implies-t1
    (![false, false, false, true, true, true, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 0001111101: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 1001111101: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 0101111101: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, true, true, false, true], .refuted ⟨[3], some 2⟩), -- 1101111101: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 0011111101: refuted by t2-implies-t1
    (![true, false, true, true, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1011111101: refuted by t2-implies-t1
    (![false, true, true, true, true, true, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 0111111101: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, true, true, false, true], .refuted ⟨[9], some 8⟩), -- 1111111101: refuted by t2-implies-t1
    (![false, false, false, false, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0000000011: refuted by t1-implies-t0
    (![true, false, false, false, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1000000011: refuted by t1-implies-t0
    (![false, true, false, false, false, false, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0100000011: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1100000011: refuted by t1-implies-t0
    (![false, false, true, false, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0010000011: refuted by t1-implies-t0
    (![true, false, true, false, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1010000011: refuted by t1-implies-t0
    (![false, true, true, false, false, false, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0110000011: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1110000011: refuted by t1-implies-t0
    (![false, false, false, true, false, false, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 0001000011: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 1001000011: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 0101000011: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 1101000011: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0011000011: refuted by t1-implies-t0
    (![true, false, true, true, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1011000011: refuted by t1-implies-t0
    (![false, true, true, true, false, false, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0111000011: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1111000011: refuted by t1-implies-t0
    (![false, false, false, false, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0000100011: refuted by t1-implies-t0
    (![true, false, false, false, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1000100011: refuted by t1-implies-t0
    (![false, true, false, false, true, false, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0100100011: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1100100011: refuted by t1-implies-t0
    (![false, false, true, false, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0010100011: refuted by t1-implies-t0
    (![true, false, true, false, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1010100011: refuted by t1-implies-t0
    (![false, true, true, false, true, false, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0110100011: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1110100011: refuted by t1-implies-t0
    (![false, false, false, true, true, false, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 0001100011: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 1001100011: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 0101100011: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 1101100011: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0011100011: refuted by t1-implies-t0
    (![true, false, true, true, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1011100011: refuted by t1-implies-t0
    (![false, true, true, true, true, false, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0111100011: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1111100011: refuted by t1-implies-t0
    (![false, false, false, false, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0000010011: refuted by t1-implies-t0
    (![true, false, false, false, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1000010011: refuted by t1-implies-t0
    (![false, true, false, false, false, true, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0100010011: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1100010011: refuted by t1-implies-t0
    (![false, false, true, false, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0010010011: refuted by t1-implies-t0
    (![true, false, true, false, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1010010011: refuted by t1-implies-t0
    (![false, true, true, false, false, true, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0110010011: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1110010011: refuted by t1-implies-t0
    (![false, false, false, true, false, true, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 0001010011: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 1001010011: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 0101010011: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 1101010011: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0011010011: refuted by t1-implies-t0
    (![true, false, true, true, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1011010011: refuted by t1-implies-t0
    (![false, true, true, true, false, true, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0111010011: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1111010011: refuted by t1-implies-t0
    (![false, false, false, false, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0000110011: refuted by t1-implies-t0
    (![true, false, false, false, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1000110011: refuted by t1-implies-t0
    (![false, true, false, false, true, true, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0100110011: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1100110011: refuted by t1-implies-t0
    (![false, false, true, false, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0010110011: refuted by t1-implies-t0
    (![true, false, true, false, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1010110011: refuted by t1-implies-t0
    (![false, true, true, false, true, true, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0110110011: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1110110011: refuted by t1-implies-t0
    (![false, false, false, true, true, true, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 0001110011: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 1001110011: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 0101110011: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, false, false, true, true], .refuted ⟨[3], some 2⟩), -- 1101110011: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 0011110011: refuted by t1-implies-t0
    (![true, false, true, true, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1011110011: refuted by t1-implies-t0
    (![false, true, true, true, true, true, false, false, true, true], .refuted ⟨[1], some 0⟩), -- 0111110011: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, false, false, true, true], .refuted ⟨[8], some 7⟩), -- 1111110011: refuted by t1-implies-t0
    (![false, false, false, false, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0000001011: refuted by t1-implies-t0
    (![true, false, false, false, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1000001011: refuted by t1-implies-t0
    (![false, true, false, false, false, false, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0100001011: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1100001011: refuted by t1-implies-t0
    (![false, false, true, false, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0010001011: refuted by t1-implies-t0
    (![true, false, true, false, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1010001011: refuted by t1-implies-t0
    (![false, true, true, false, false, false, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0110001011: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1110001011: refuted by t1-implies-t0
    (![false, false, false, true, false, false, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 0001001011: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 1001001011: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 0101001011: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 1101001011: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0011001011: refuted by t1-implies-t0
    (![true, false, true, true, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1011001011: refuted by t1-implies-t0
    (![false, true, true, true, false, false, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0111001011: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1111001011: refuted by t1-implies-t0
    (![false, false, false, false, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0000101011: refuted by t1-implies-t0
    (![true, false, false, false, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1000101011: refuted by t1-implies-t0
    (![false, true, false, false, true, false, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0100101011: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1100101011: refuted by t1-implies-t0
    (![false, false, true, false, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0010101011: refuted by t1-implies-t0
    (![true, false, true, false, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1010101011: refuted by t1-implies-t0
    (![false, true, true, false, true, false, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0110101011: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1110101011: refuted by t1-implies-t0
    (![false, false, false, true, true, false, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 0001101011: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 1001101011: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 0101101011: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 1101101011: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0011101011: refuted by t1-implies-t0
    (![true, false, true, true, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1011101011: refuted by t1-implies-t0
    (![false, true, true, true, true, false, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0111101011: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1111101011: refuted by t1-implies-t0
    (![false, false, false, false, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0000011011: refuted by t1-implies-t0
    (![true, false, false, false, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1000011011: refuted by t1-implies-t0
    (![false, true, false, false, false, true, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0100011011: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1100011011: refuted by t1-implies-t0
    (![false, false, true, false, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0010011011: refuted by t1-implies-t0
    (![true, false, true, false, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1010011011: refuted by t1-implies-t0
    (![false, true, true, false, false, true, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0110011011: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1110011011: refuted by t1-implies-t0
    (![false, false, false, true, false, true, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 0001011011: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 1001011011: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 0101011011: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 1101011011: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0011011011: refuted by t1-implies-t0
    (![true, false, true, true, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1011011011: refuted by t1-implies-t0
    (![false, true, true, true, false, true, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0111011011: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1111011011: refuted by t1-implies-t0
    (![false, false, false, false, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0000111011: refuted by t1-implies-t0
    (![true, false, false, false, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1000111011: refuted by t1-implies-t0
    (![false, true, false, false, true, true, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0100111011: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1100111011: refuted by t1-implies-t0
    (![false, false, true, false, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0010111011: refuted by t1-implies-t0
    (![true, false, true, false, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1010111011: refuted by t1-implies-t0
    (![false, true, true, false, true, true, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0110111011: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1110111011: refuted by t1-implies-t0
    (![false, false, false, true, true, true, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 0001111011: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 1001111011: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 0101111011: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, true, false, true, true], .refuted ⟨[3], some 2⟩), -- 1101111011: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 0011111011: refuted by t1-implies-t0
    (![true, false, true, true, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1011111011: refuted by t1-implies-t0
    (![false, true, true, true, true, true, true, false, true, true], .refuted ⟨[1], some 0⟩), -- 0111111011: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, true, false, true, true], .refuted ⟨[8], some 7⟩), -- 1111111011: refuted by t1-implies-t0
    (![false, false, false, false, false, false, false, true, true, true], .witness (.node (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 6)) (.base 7)) (.base 8)) (.base 11))), -- 0000000111: witness
    (![true, false, false, false, false, false, false, true, true, true], .witness (.node (.node (.node (.base 6) (.base 7)) (.base 8)) (.base 11))), -- 1000000111: witness
    (![false, true, false, false, false, false, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0100000111: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, false, true, true, true], .witness (.node (.node (.base 7) (.base 8)) (.base 11))), -- 1100000111: witness
    (![false, false, true, false, false, false, false, true, true, true], .witness (.node (.node (.node (.base 1) (.base 6)) (.base 8)) (.base 11))), -- 0010000111: witness
    (![true, false, true, false, false, false, false, true, true, true], .witness (.node (.node (.base 6) (.base 8)) (.base 11))), -- 1010000111: witness
    (![false, true, true, false, false, false, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0110000111: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, false, true, true, true], .witness (.node (.base 8) (.base 11))), -- 1110000111: witness
    (![false, false, false, true, false, false, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 0001000111: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 1001000111: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 0101000111: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 1101000111: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, false, true, true, true], .witness (.node (.base 1) (.base 11))), -- 0011000111: witness
    (![true, false, true, true, false, false, false, true, true, true], .refuted ⟨[0, 3], some 1⟩), -- 1011000111: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, false, false, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0111000111: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, false, true, true, true], .witness (.base 11)), -- 1111000111: witness
    (![false, false, false, false, true, false, false, true, true, true], .witness (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4))), -- 0000100111: witness
    (![true, false, false, false, true, false, false, true, true, true], .refuted ⟨[0, 4], some 2⟩), -- 1000100111: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, true, false, false, true, false, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0100100111: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, false, true, true, true], .refuted ⟨[0, 4], some 2⟩), -- 1100100111: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, false, true, false, true, false, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 0010100111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![true, false, true, false, true, false, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 1010100111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, true, true, false, true, false, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0110100111: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 1110100111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, false, false, true, true, false, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 0001100111: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 1001100111: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 0101100111: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 1101100111: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 0011100111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![true, false, true, true, true, false, false, true, true, true], .refuted ⟨[0, 3], some 1⟩), -- 1011100111: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, true, false, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0111100111: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 1111100111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, false, false, false, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 0000010111: refuted by totally-separated-implies-totally-disconnected
    (![true, false, false, false, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 1000010111: refuted by totally-separated-implies-totally-disconnected
    (![false, true, false, false, false, true, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0100010111: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 1100010111: refuted by totally-separated-implies-totally-disconnected
    (![false, false, true, false, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 0010010111: refuted by totally-separated-implies-totally-disconnected
    (![true, false, true, false, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 1010010111: refuted by totally-separated-implies-totally-disconnected
    (![false, true, true, false, false, true, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0110010111: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 1110010111: refuted by totally-separated-implies-totally-disconnected
    (![false, false, false, true, false, true, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 0001010111: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 1001010111: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 0101010111: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 1101010111: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 0011010111: refuted by totally-separated-implies-totally-disconnected
    (![true, false, true, true, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 1011010111: refuted by totally-separated-implies-totally-disconnected
    (![false, true, true, true, false, true, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0111010111: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, false, true, true, true], .refuted ⟨[5], some 4⟩), -- 1111010111: refuted by totally-separated-implies-totally-disconnected
    (![false, false, false, false, true, true, false, true, true, true], .witness (.node (.node (.base 1) (.base 2)) (.base 3))), -- 0000110111: witness
    (![true, false, false, false, true, true, false, true, true, true], .refuted ⟨[0, 4], some 2⟩), -- 1000110111: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, true, false, false, true, true, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0100110111: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, false, true, true, true], .refuted ⟨[0, 4], some 2⟩), -- 1100110111: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, false, true, false, true, true, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 0010110111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![true, false, true, false, true, true, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 1010110111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, true, true, false, true, true, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0110110111: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 1110110111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, false, false, true, true, true, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 0001110111: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 1001110111: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 0101110111: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, false, true, true, true], .refuted ⟨[3], some 2⟩), -- 1101110111: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 0011110111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![true, false, true, true, true, true, false, true, true, true], .refuted ⟨[0, 3], some 1⟩), -- 1011110111: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, true, true, false, true, true, true], .refuted ⟨[1], some 0⟩), -- 0111110111: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, false, true, true, true], .refuted ⟨[2, 4], some 6⟩), -- 1111110111: refuted by locally-connected-totally-disconnected-implies-discrete--discrete-implies-zero-dimensional
    (![false, false, false, false, false, false, true, true, true, true], .refuted ⟨[6, 7], some 5⟩), -- 0000001111: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, false, false, false, false, true, true, true, true], .refuted ⟨[0, 6], some 3⟩), -- 1000001111: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, false, false, false, false, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0100001111: refuted by path-connected-implies-connected
    (![true, true, false, false, false, false, true, true, true, true], .refuted ⟨[0, 6], some 3⟩), -- 1100001111: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, true, false, false, false, true, true, true, true], .refuted ⟨[2, 6], some 3⟩), -- 0010001111: refuted by locally-connected-zero-dimensional-implies-locally-path-connected
    (![true, false, true, false, false, false, true, true, true, true], .refuted ⟨[0, 6], some 3⟩), -- 1010001111: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, true, false, false, false, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0110001111: refuted by path-connected-implies-connected
    (![true, true, true, false, false, false, true, true, true, true], .refuted ⟨[0, 6], some 3⟩), -- 1110001111: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, false, true, false, false, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 0001001111: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, false, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 1001001111: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, false, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 0101001111: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, false, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 1101001111: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, false, true, true, true, true], .refuted ⟨[6, 7], some 5⟩), -- 0011001111: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, true, true, false, false, true, true, true, true], .refuted ⟨[0, 3], some 1⟩), -- 1011001111: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, false, false, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0111001111: refuted by path-connected-implies-connected
    (![true, true, true, true, false, false, true, true, true, true], .refuted ⟨[6, 7], some 5⟩), -- 1111001111: refuted by zero-dimensional-t0-implies-totally-separated
    (![false, false, false, false, true, false, true, true, true, true], .refuted ⟨[6, 7], some 5⟩), -- 0000101111: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, false, false, true, false, true, true, true, true], .refuted ⟨[0, 4], some 2⟩), -- 1000101111: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, true, false, false, true, false, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0100101111: refuted by path-connected-implies-connected
    (![true, true, false, false, true, false, true, true, true, true], .refuted ⟨[0, 4], some 2⟩), -- 1100101111: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, false, true, false, true, false, true, true, true, true], .refuted ⟨[2, 6], some 3⟩), -- 0010101111: refuted by locally-connected-zero-dimensional-implies-locally-path-connected
    (![true, false, true, false, true, false, true, true, true, true], .refuted ⟨[0, 6], some 3⟩), -- 1010101111: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, true, false, true, false, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0110101111: refuted by path-connected-implies-connected
    (![true, true, true, false, true, false, true, true, true, true], .refuted ⟨[0, 6], some 3⟩), -- 1110101111: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, false, true, true, false, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 0001101111: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, false, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 1001101111: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, false, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 0101101111: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, false, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 1101101111: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, false, true, true, true, true], .refuted ⟨[6, 7], some 5⟩), -- 0011101111: refuted by zero-dimensional-t0-implies-totally-separated
    (![true, false, true, true, true, false, true, true, true, true], .refuted ⟨[0, 3], some 1⟩), -- 1011101111: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, true, false, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0111101111: refuted by path-connected-implies-connected
    (![true, true, true, true, true, false, true, true, true, true], .refuted ⟨[6, 7], some 5⟩), -- 1111101111: refuted by zero-dimensional-t0-implies-totally-separated
    (![false, false, false, false, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 0000011111: refuted by totally-separated-implies-totally-disconnected
    (![true, false, false, false, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 1000011111: refuted by totally-separated-implies-totally-disconnected
    (![false, true, false, false, false, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0100011111: refuted by path-connected-implies-connected
    (![true, true, false, false, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 1100011111: refuted by totally-separated-implies-totally-disconnected
    (![false, false, true, false, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 0010011111: refuted by totally-separated-implies-totally-disconnected
    (![true, false, true, false, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 1010011111: refuted by totally-separated-implies-totally-disconnected
    (![false, true, true, false, false, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0110011111: refuted by path-connected-implies-connected
    (![true, true, true, false, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 1110011111: refuted by totally-separated-implies-totally-disconnected
    (![false, false, false, true, false, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 0001011111: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, false, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 1001011111: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, false, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 0101011111: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, false, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 1101011111: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 0011011111: refuted by totally-separated-implies-totally-disconnected
    (![true, false, true, true, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 1011011111: refuted by totally-separated-implies-totally-disconnected
    (![false, true, true, true, false, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0111011111: refuted by path-connected-implies-connected
    (![true, true, true, true, false, true, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 1111011111: refuted by totally-separated-implies-totally-disconnected
    (![false, false, false, false, true, true, true, true, true, true], .witness (.node (.base 1) (.base 2))), -- 0000111111: witness
    (![true, false, false, false, true, true, true, true, true, true], .refuted ⟨[0, 4], some 2⟩), -- 1000111111: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, true, false, false, true, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0100111111: refuted by path-connected-implies-connected
    (![true, true, false, false, true, true, true, true, true, true], .refuted ⟨[0, 4], some 2⟩), -- 1100111111: refuted by connected-totally-disconnected-implies-discrete--discrete-implies-locally-connected
    (![false, false, true, false, true, true, true, true, true, true], .refuted ⟨[2, 6], some 3⟩), -- 0010111111: refuted by locally-connected-zero-dimensional-implies-locally-path-connected
    (![true, false, true, false, true, true, true, true, true, true], .refuted ⟨[0, 6], some 3⟩), -- 1010111111: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, true, true, false, true, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0110111111: refuted by path-connected-implies-connected
    (![true, true, true, false, true, true, true, true, true, true], .refuted ⟨[0, 6], some 3⟩), -- 1110111111: refuted by connected-zero-dimensional-implies-indiscrete--indiscrete-implies-locally-path-connected
    (![false, false, false, true, true, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 0001111111: refuted by locally-path-connected-implies-locally-connected
    (![true, false, false, true, true, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 1001111111: refuted by locally-path-connected-implies-locally-connected
    (![false, true, false, true, true, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 0101111111: refuted by locally-path-connected-implies-locally-connected
    (![true, true, false, true, true, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 1101111111: refuted by locally-path-connected-implies-locally-connected
    (![false, false, true, true, true, true, true, true, true, true], .witness (.base 1)), -- 0011111111: witness
    (![true, false, true, true, true, true, true, true, true, true], .refuted ⟨[0, 3], some 1⟩), -- 1011111111: refuted by connected-locally-path-connected-implies-path-connected
    (![false, true, true, true, true, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 0111111111: refuted by path-connected-implies-connected
    (![true, true, true, true, true, true, true, true, true, true], .witness (.base 0)) -- 1111111111: witness
    ]

-- The table lists every row exactly once, in the order of `Row.all`.
example : s6Table.map (·.1.toList) = (Row.all 10).map Row.toList := by
  decide +kernel
-- The Lean algorithm agrees with the Python one on every row.
example : s6Table.all (fun e ↦ TopologyByExample.Slices.S6.data.solve e.1 == e.2) = true := by
  decide +kernel

/-! ### The algorithm's correctness and completeness theorems -/

-- correctness: TopologyByExample.Slices.S6.solve_correct_library
example : ∃ B : Fin 13 → TopCat.{0}, ∀ r : Row 10,
    (TopologyByExample.Slices.S6.data.solve r).CorrectBy .prod TopologyByExample.Slices.S6.data TopologyByExample.Slices.S6.prop B r :=
  ⟨_, fun r ↦ TopologyByExample.Slices.S6.solve_correct_library r⟩
-- completeness, in every universe: TopologyByExample.Slices.S6.exists_topCat_realises_iff_consistent
example : ∀ r : Row 10, (∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S6.prop X r) ↔ TopologyByExample.Slices.S6.data.Consistent r :=
  fun r ↦ TopologyByExample.Slices.S6.exists_topCat_realises_iff_consistent r
/-- info: 'TopologyByExample.Slices.S6.solve_correct_library' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S6.solve_correct_library
/-- info: 'TopologyByExample.Slices.S6.exists_topCat_realises_iff_consistent' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S6.exists_topCat_realises_iff_consistent
-- the number of realised rows: TopologyByExample.Slices.S6.ncard_setOf_realisable
example : {r : Row 10 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S6.prop X r}.ncard = 41 :=
  TopologyByExample.Slices.S6.ncard_setOf_realisable
/-- info: 'TopologyByExample.Slices.S6.ncard_setOf_realisable' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S6.ncard_setOf_realisable

end S6

/-! ## Slice `countability-and-compactness`: Countability, metrizability and compactness -/

section S3

/-! ### Properties, in slice order -/

-- 0: first-countable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 0).Holds X ↔ FirstCountableTopology X := Iff.rfl
-- 1: second-countable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 1).Holds X ↔ SecondCountableTopology X := Iff.rfl
-- 2: separable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 2).Holds X ↔ TopologicalSpace.SeparableSpace X := Iff.rfl
-- 3: lindelof
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 3).Holds X ↔ LindelofSpace X := Iff.rfl
-- 4: metrizable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 4).Holds X ↔ TopologicalSpace.MetrizableSpace X := Iff.rfl
-- 5: t2
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 5).Holds X ↔ T2Space X := Iff.rfl
-- 6: compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 6).Holds X ↔ CompactSpace X := Iff.rfl
-- 7: sigma-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 7).Holds X ↔ SigmaCompactSpace X := Iff.rfl
-- 8: countably-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 8).Holds X ↔ CountablyCompactSpace X := Iff.rfl
-- 9: sequentially-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 9).Holds X ↔ SeqCompactSpace X := Iff.rfl
-- 10: weakly-locally-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S3.prop 10).Holds X ↔ WeaklyLocallyCompactSpace X := Iff.rfl

/-! ### Clauses, in priority order -/

example : TopologyByExample.Slices.S3.data.clauses = [
    ⟨[6], some 8⟩, -- 0: compact-implies-countably-compact
    ⟨[6], some 7⟩, -- 1: compact-implies-sigma-compact
    ⟨[6], some 10⟩, -- 2: compact-implies-weakly-locally-compact
    ⟨[4], some 0⟩, -- 3: metrizable-implies-first-countable
    ⟨[4], some 5⟩, -- 4: metrizable-implies-t2
    ⟨[1], some 0⟩, -- 5: second-countable-implies-first-countable
    ⟨[1], some 3⟩, -- 6: second-countable-implies-lindelof
    ⟨[1], some 2⟩, -- 7: second-countable-implies-separable
    ⟨[9], some 8⟩, -- 8: sequentially-compact-implies-countably-compact
    ⟨[7], some 3⟩, -- 9: sigma-compact-implies-lindelof
    ⟨[0, 8], some 9⟩, -- 10: first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    ⟨[3, 8], some 6⟩, -- 11: lindelof-countably-compact-implies-compact
    ⟨[4, 3], some 2⟩, -- 12: lindelof-metrizable-implies-separable
    ⟨[3, 10], some 7⟩, -- 13: lindelof-weakly-locally-compact-implies-sigma-compact
    ⟨[4, 9], some 6⟩, -- 14: metrizable-sequentially-compact-implies-compact
    ⟨[4, 2], some 1⟩, -- 15: separable-metrizable-implies-second-countable
    ⟨[5, 10, 1], some 4⟩ -- 16: t2-weakly-locally-compact-implies-regular--regular-t2-second-countable-implies-metrizable
    ] := by decide

/-! ### Base rows, in the order of `base_spaces` -/

-- 0: one-point-space (11111111111)
example : (TopologyByExample.Slices.S3.data.baseRow 0).toList = [true, true, true, true, true, true, true, true, true, true, true] := by decide
-- 1: sierpinski-space (11110011111)
example : (TopologyByExample.Slices.S3.data.baseRow 1).toList = [true, true, true, true, false, false, true, true, true, true, true] := by decide
-- 2: discrete-reals (10001100001)
example : (TopologyByExample.Slices.S3.data.baseRow 2).toList = [true, false, false, false, true, true, false, false, false, false, true] := by decide
-- 3: k-topology (11110101000)
example : (TopologyByExample.Slices.S3.data.baseRow 3).toList = [true, true, true, true, false, true, false, true, false, false, false] := by decide
-- 4: lexicographic-square (10010111111)
example : (TopologyByExample.Slices.S3.data.baseRow 4).toList = [true, false, false, true, false, true, true, true, true, true, true] := by decide
-- 5: rationals (11111101000)
example : (TopologyByExample.Slices.S3.data.baseRow 5).toList = [true, true, true, true, true, true, false, true, false, false, false] := by decide
-- 6: omega-one-power (10000100110)
example : (TopologyByExample.Slices.S3.data.baseRow 6).toList = [true, false, false, false, false, true, false, false, true, true, false] := by decide
-- 7: discrete-naturals (11111101001)
example : (TopologyByExample.Slices.S3.data.baseRow 7).toList = [true, true, true, true, true, true, false, true, false, false, true] := by decide
-- 8: stone-cech-naturals (00110111101)
example : (TopologyByExample.Slices.S3.data.baseRow 8).toList = [false, false, true, true, false, true, true, true, true, false, true] := by decide
-- 9: omega-one (10000100111)
example : (TopologyByExample.Slices.S3.data.baseRow 9).toList = [true, false, false, false, false, true, false, false, true, true, true] := by decide
-- 10: baire-space (11111100000)
example : (TopologyByExample.Slices.S3.data.baseRow 10).toList = [true, true, true, true, true, true, false, false, false, false, false] := by decide
-- 11: double-arrow (10110111111)
example : (TopologyByExample.Slices.S3.data.baseRow 11).toList = [true, false, true, true, false, true, true, true, true, true, true] := by decide
-- 12: rational-sequence-topology (10100100001)
example : (TopologyByExample.Slices.S3.data.baseRow 12).toList = [true, false, true, false, false, true, false, false, false, false, true] := by decide
-- 13: rational-sequence-compactification (00110111111)
example : (TopologyByExample.Slices.S3.data.baseRow 13).toList = [false, false, true, true, false, true, true, true, true, true, true] := by decide
-- 14: omega-one-closed-extension (10100000111)
example : (TopologyByExample.Slices.S3.data.baseRow 14).toList = [true, false, true, false, false, false, false, false, true, true, true] := by decide
-- 15: omega-one-power-closed-extension (10100000110)
example : (TopologyByExample.Slices.S3.data.baseRow 15).toList = [true, false, true, false, false, false, false, false, true, true, false] := by decide
-- 16: franklin-rajagopalan-plus-compactification (00100100111)
example : (TopologyByExample.Slices.S3.data.baseRow 16).toList = [false, false, true, false, false, true, false, false, true, true, true] := by decide
-- 17: franklin-rajagopalan-power-plus-compactification (00100100110)
example : (TopologyByExample.Slices.S3.data.baseRow 17).toList = [false, false, true, false, false, true, false, false, true, true, false] := by decide
-- top space: one-point-space
example : TopologyByExample.Slices.S3.data.top = 0 := rfl

/-! ### The open rows: those an open problem asks about, set aside -/

-- The module's open rows are the content's, in the order of `Row.all`:
-- 10100100110 (problem nyikos-problem-1)
-- 10100100111 (problem nyikos-problem-1)
example : TopologyByExample.Slices.S3.openRows.map Row.toList = [
    [true, false, true, false, false, true, false, false, true, true, false],
    [true, false, true, false, false, true, false, false, true, true, true]
    ] := by decide

/-! ### The Python algorithm's result on every row -/

/-- The result of the Python `decide` on every row of `countability-and-compactness`, in the order of `Row.all`: the
index of the refuting clause, the base spaces of the witness from left to right, or `open`. -/
def s3Table : List OutcomeCode := [
    .witness [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17], -- 00000000000: witness
    .witness [1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 14, 15], -- 10000000000: witness
    .refuted 5, -- 01000000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000000000: refuted by second-countable-implies-lindelof
    .witness [1, 3, 5, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17], -- 00100000000: witness
    .witness [1, 3, 5, 7, 10, 11, 12, 14, 15], -- 10100000000: witness
    .refuted 5, -- 01100000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100000000: refuted by second-countable-implies-lindelof
    .witness [1, 3, 4, 5, 7, 8, 10, 11, 13], -- 00010000000: witness
    .witness [1, 3, 4, 5, 7, 10, 11], -- 10010000000: witness
    .refuted 5, -- 01010000000: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010000000: refuted by second-countable-implies-separable
    .witness [1, 3, 5, 7, 8, 10, 11, 13], -- 00110000000: witness
    .witness [1, 3, 5, 7, 10, 11], -- 10110000000: witness
    .refuted 5, -- 01110000000: refuted by second-countable-implies-first-countable
    .witness [1, 3, 5, 7, 10], -- 11110000000: witness
    .refuted 3, -- 00001000000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001000000: refuted by metrizable-implies-t2
    .refuted 3, -- 01001000000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001000000: refuted by metrizable-implies-t2
    .refuted 3, -- 00101000000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101000000: refuted by metrizable-implies-t2
    .refuted 3, -- 01101000000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101000000: refuted by metrizable-implies-t2
    .refuted 3, -- 00011000000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011000000: refuted by metrizable-implies-t2
    .refuted 3, -- 01011000000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011000000: refuted by metrizable-implies-t2
    .refuted 3, -- 00111000000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111000000: refuted by metrizable-implies-t2
    .refuted 3, -- 01111000000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111000000: refuted by metrizable-implies-t2
    .witness [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 16, 17], -- 00000100000: witness
    .witness [2, 3, 4, 5, 6, 7, 9, 10, 11, 12], -- 10000100000: witness
    .refuted 5, -- 01000100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000100000: refuted by second-countable-implies-lindelof
    .witness [3, 5, 7, 8, 10, 11, 12, 13, 16, 17], -- 00100100000: witness
    .witness [3, 5, 7, 10, 11, 12], -- 10100100000: witness
    .refuted 5, -- 01100100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100100000: refuted by second-countable-implies-lindelof
    .witness [3, 4, 5, 7, 8, 10, 11, 13], -- 00010100000: witness
    .witness [3, 4, 5, 7, 10, 11], -- 10010100000: witness
    .refuted 5, -- 01010100000: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010100000: refuted by second-countable-implies-separable
    .witness [3, 5, 7, 8, 10, 11, 13], -- 00110100000: witness
    .witness [3, 5, 7, 10, 11], -- 10110100000: witness
    .refuted 5, -- 01110100000: refuted by second-countable-implies-first-countable
    .witness [3, 5, 7, 10], -- 11110100000: witness
    .refuted 3, -- 00001100000: refuted by metrizable-implies-first-countable
    .witness [2, 5, 7, 10], -- 10001100000: witness
    .refuted 3, -- 01001100000: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001100000: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101100000: refuted by metrizable-implies-first-countable
    .refuted 15, -- 10101100000: refuted by separable-metrizable-implies-second-countable
    .refuted 3, -- 01101100000: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101100000: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011100000: refuted by metrizable-implies-first-countable
    .refuted 12, -- 10011100000: refuted by lindelof-metrizable-implies-separable
    .refuted 3, -- 01011100000: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011100000: refuted by second-countable-implies-separable
    .refuted 3, -- 00111100000: refuted by metrizable-implies-first-countable
    .refuted 15, -- 10111100000: refuted by separable-metrizable-implies-second-countable
    .refuted 3, -- 01111100000: refuted by metrizable-implies-first-countable
    .witness [5, 7, 10], -- 11111100000: witness
    .refuted 0, -- 00000010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111010000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111110000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111110000: refuted by compact-implies-countably-compact
    .refuted 9, -- 00000001000: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000001000: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000001000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000001000: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100001000: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100001000: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100001000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100001000: refuted by second-countable-implies-lindelof
    .witness [1, 3, 4, 5, 7, 8, 11, 13], -- 00010001000: witness
    .witness [1, 3, 4, 5, 7, 11], -- 10010001000: witness
    .refuted 5, -- 01010001000: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010001000: refuted by second-countable-implies-separable
    .witness [1, 3, 5, 7, 8, 11, 13], -- 00110001000: witness
    .witness [1, 3, 5, 7, 11], -- 10110001000: witness
    .refuted 5, -- 01110001000: refuted by second-countable-implies-first-countable
    .witness [1, 3, 5, 7], -- 11110001000: witness
    .refuted 3, -- 00001001000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001001000: refuted by metrizable-implies-t2
    .refuted 3, -- 01001001000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001001000: refuted by metrizable-implies-t2
    .refuted 3, -- 00101001000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101001000: refuted by metrizable-implies-t2
    .refuted 3, -- 01101001000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101001000: refuted by metrizable-implies-t2
    .refuted 3, -- 00011001000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011001000: refuted by metrizable-implies-t2
    .refuted 3, -- 01011001000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011001000: refuted by metrizable-implies-t2
    .refuted 3, -- 00111001000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111001000: refuted by metrizable-implies-t2
    .refuted 3, -- 01111001000: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111001000: refuted by metrizable-implies-t2
    .refuted 9, -- 00000101000: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000101000: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000101000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000101000: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100101000: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100101000: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100101000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100101000: refuted by second-countable-implies-lindelof
    .witness [3, 4, 5, 7, 8, 11, 13], -- 00010101000: witness
    .witness [3, 4, 5, 7, 11], -- 10010101000: witness
    .refuted 5, -- 01010101000: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010101000: refuted by second-countable-implies-separable
    .witness [3, 5, 7, 8, 11, 13], -- 00110101000: witness
    .witness [3, 5, 7, 11], -- 10110101000: witness
    .refuted 5, -- 01110101000: refuted by second-countable-implies-first-countable
    .witness [3, 5, 7], -- 11110101000: witness
    .refuted 3, -- 00001101000: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10001101000: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01001101000: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001101000: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101101000: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10101101000: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01101101000: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101101000: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011101000: refuted by metrizable-implies-first-countable
    .refuted 12, -- 10011101000: refuted by lindelof-metrizable-implies-separable
    .refuted 3, -- 01011101000: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011101000: refuted by second-countable-implies-separable
    .refuted 3, -- 00111101000: refuted by metrizable-implies-first-countable
    .refuted 15, -- 10111101000: refuted by separable-metrizable-implies-second-countable
    .refuted 3, -- 01111101000: refuted by metrizable-implies-first-countable
    .witness [5, 7], -- 11111101000: witness
    .refuted 0, -- 00000011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111111000: refuted by compact-implies-countably-compact
    .witness [1, 4, 6, 8, 9, 11, 13, 14, 15, 16, 17], -- 00000000100: witness
    .refuted 10, -- 10000000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01000000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000000100: refuted by second-countable-implies-lindelof
    .witness [1, 8, 11, 13, 14, 15, 16, 17], -- 00100000100: witness
    .refuted 10, -- 10100000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01100000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100000100: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010000100: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10010000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010000100: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010000100: refuted by second-countable-implies-separable
    .refuted 11, -- 00110000100: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10110000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110000100: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001000100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001000100: refuted by metrizable-implies-t2
    .refuted 3, -- 01001000100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001000100: refuted by metrizable-implies-t2
    .refuted 3, -- 00101000100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101000100: refuted by metrizable-implies-t2
    .refuted 3, -- 01101000100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101000100: refuted by metrizable-implies-t2
    .refuted 3, -- 00011000100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011000100: refuted by metrizable-implies-t2
    .refuted 3, -- 01011000100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011000100: refuted by metrizable-implies-t2
    .refuted 3, -- 00111000100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111000100: refuted by metrizable-implies-t2
    .refuted 3, -- 01111000100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111000100: refuted by metrizable-implies-t2
    .witness [4, 6, 8, 9, 11, 13, 16, 17], -- 00000100100: witness
    .refuted 10, -- 10000100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01000100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000100100: refuted by second-countable-implies-lindelof
    .witness [8, 11, 13, 16, 17], -- 00100100100: witness
    .refuted 10, -- 10100100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01100100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100100100: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010100100: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10010100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010100100: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010100100: refuted by second-countable-implies-separable
    .refuted 11, -- 00110100100: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10110100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110100100: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001100100: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10001100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01001100100: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001100100: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101100100: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10101100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01101100100: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101100100: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011100100: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10011100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01011100100: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011100100: refuted by second-countable-implies-separable
    .refuted 3, -- 00111100100: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10111100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01111100100: refuted by metrizable-implies-first-countable
    .refuted 10, -- 11111100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 1, -- 00000010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10000010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01000010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11000010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00100010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10100010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01100010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11100010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00010010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10010010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01010010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11010010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00110010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10110010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01110010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11110010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00001010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10001010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01001010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11001010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00101010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10101010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01101010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11101010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00011010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10011010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01011010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11011010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00111010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10111010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01111010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11111010100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00000110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10000110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01000110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11000110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00100110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10100110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01100110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11100110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00010110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10010110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01010110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11010110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00110110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10110110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01110110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11110110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00001110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10001110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01001110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11001110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00101110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10101110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01101110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11101110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00011110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10011110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01011110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11011110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00111110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10111110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01111110100: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11111110100: refuted by compact-implies-sigma-compact
    .refuted 9, -- 00000001100: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000001100: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000001100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000001100: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100001100: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100001100: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100001100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100001100: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010001100: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10010001100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010001100: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010001100: refuted by second-countable-implies-separable
    .refuted 11, -- 00110001100: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10110001100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110001100: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110001100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001001100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001001100: refuted by metrizable-implies-t2
    .refuted 3, -- 01001001100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001001100: refuted by metrizable-implies-t2
    .refuted 3, -- 00101001100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101001100: refuted by metrizable-implies-t2
    .refuted 3, -- 01101001100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101001100: refuted by metrizable-implies-t2
    .refuted 3, -- 00011001100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011001100: refuted by metrizable-implies-t2
    .refuted 3, -- 01011001100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011001100: refuted by metrizable-implies-t2
    .refuted 3, -- 00111001100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111001100: refuted by metrizable-implies-t2
    .refuted 3, -- 01111001100: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111001100: refuted by metrizable-implies-t2
    .refuted 9, -- 00000101100: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000101100: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000101100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000101100: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100101100: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100101100: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100101100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100101100: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010101100: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10010101100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010101100: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010101100: refuted by second-countable-implies-separable
    .refuted 11, -- 00110101100: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10110101100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110101100: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110101100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001101100: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10001101100: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01001101100: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001101100: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101101100: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10101101100: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01101101100: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101101100: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011101100: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10011101100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01011101100: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011101100: refuted by second-countable-implies-separable
    .refuted 3, -- 00111101100: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10111101100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01111101100: refuted by metrizable-implies-first-countable
    .refuted 10, -- 11111101100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 2, -- 00000011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10000011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01000011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11000011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00100011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10100011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01100011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11100011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00010011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10010011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01010011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11010011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00110011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10110011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01110011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11110011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00001011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10001011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01001011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11001011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00101011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10101011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01101011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11101011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00011011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10011011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01011011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11011011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00111011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10111011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01111011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11111011100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00000111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10000111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01000111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11000111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00100111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10100111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01100111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11100111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00010111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10010111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01010111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11010111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00110111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10110111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01110111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11110111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00001111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10001111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01001111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11001111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00101111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10101111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01101111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11101111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00011111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10011111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01011111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11011111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00111111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10111111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01111111100: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11111111100: refuted by compact-implies-weakly-locally-compact
    .refuted 8, -- 00000000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10000000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01000000010: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000000010: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00100000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10100000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01100000010: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100000010: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00010000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10010000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01010000010: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010000010: refuted by second-countable-implies-separable
    .refuted 8, -- 00110000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10110000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01110000010: refuted by second-countable-implies-first-countable
    .refuted 8, -- 11110000010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 00001000010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001000010: refuted by metrizable-implies-t2
    .refuted 3, -- 01001000010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001000010: refuted by metrizable-implies-t2
    .refuted 3, -- 00101000010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101000010: refuted by metrizable-implies-t2
    .refuted 3, -- 01101000010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101000010: refuted by metrizable-implies-t2
    .refuted 3, -- 00011000010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011000010: refuted by metrizable-implies-t2
    .refuted 3, -- 01011000010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011000010: refuted by metrizable-implies-t2
    .refuted 3, -- 00111000010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111000010: refuted by metrizable-implies-t2
    .refuted 3, -- 01111000010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111000010: refuted by metrizable-implies-t2
    .refuted 8, -- 00000100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10000100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01000100010: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000100010: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00100100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10100100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01100100010: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100100010: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00010100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10010100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01010100010: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010100010: refuted by second-countable-implies-separable
    .refuted 8, -- 00110100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10110100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01110100010: refuted by second-countable-implies-first-countable
    .refuted 8, -- 11110100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 00001100010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10001100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01001100010: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001100010: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101100010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10101100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01101100010: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101100010: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011100010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10011100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01011100010: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011100010: refuted by second-countable-implies-separable
    .refuted 3, -- 00111100010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10111100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01111100010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 11111100010: refuted by sequentially-compact-implies-countably-compact
    .refuted 0, -- 00000010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111010010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111110010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111110010: refuted by compact-implies-countably-compact
    .refuted 8, -- 00000001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10000001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01000001010: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000001010: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00100001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10100001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01100001010: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100001010: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00010001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10010001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01010001010: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010001010: refuted by second-countable-implies-separable
    .refuted 8, -- 00110001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10110001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01110001010: refuted by second-countable-implies-first-countable
    .refuted 8, -- 11110001010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 00001001010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001001010: refuted by metrizable-implies-t2
    .refuted 3, -- 01001001010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001001010: refuted by metrizable-implies-t2
    .refuted 3, -- 00101001010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101001010: refuted by metrizable-implies-t2
    .refuted 3, -- 01101001010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101001010: refuted by metrizable-implies-t2
    .refuted 3, -- 00011001010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011001010: refuted by metrizable-implies-t2
    .refuted 3, -- 01011001010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011001010: refuted by metrizable-implies-t2
    .refuted 3, -- 00111001010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111001010: refuted by metrizable-implies-t2
    .refuted 3, -- 01111001010: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111001010: refuted by metrizable-implies-t2
    .refuted 8, -- 00000101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10000101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01000101010: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000101010: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00100101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10100101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01100101010: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100101010: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00010101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10010101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01010101010: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010101010: refuted by second-countable-implies-separable
    .refuted 8, -- 00110101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10110101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01110101010: refuted by second-countable-implies-first-countable
    .refuted 8, -- 11110101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 00001101010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10001101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01001101010: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001101010: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101101010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10101101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01101101010: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101101010: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011101010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10011101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01011101010: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011101010: refuted by second-countable-implies-separable
    .refuted 3, -- 00111101010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10111101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01111101010: refuted by metrizable-implies-first-countable
    .refuted 8, -- 11111101010: refuted by sequentially-compact-implies-countably-compact
    .refuted 0, -- 00000011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111111010: refuted by compact-implies-countably-compact
    .witness [1, 4, 6, 9, 11, 13, 14, 15, 16, 17], -- 00000000110: witness
    .witness [1, 4, 6, 9, 11, 14, 15], -- 10000000110: witness
    .refuted 5, -- 01000000110: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000000110: refuted by second-countable-implies-lindelof
    .witness [1, 11, 13, 14, 15, 16, 17], -- 00100000110: witness
    .witness [1, 11, 14, 15], -- 10100000110: witness
    .refuted 5, -- 01100000110: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100000110: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010000110: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10010000110: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01010000110: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010000110: refuted by second-countable-implies-separable
    .refuted 11, -- 00110000110: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10110000110: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01110000110: refuted by second-countable-implies-first-countable
    .refuted 11, -- 11110000110: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 00001000110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001000110: refuted by metrizable-implies-t2
    .refuted 3, -- 01001000110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001000110: refuted by metrizable-implies-t2
    .refuted 3, -- 00101000110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101000110: refuted by metrizable-implies-t2
    .refuted 3, -- 01101000110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101000110: refuted by metrizable-implies-t2
    .refuted 3, -- 00011000110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011000110: refuted by metrizable-implies-t2
    .refuted 3, -- 01011000110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011000110: refuted by metrizable-implies-t2
    .refuted 3, -- 00111000110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111000110: refuted by metrizable-implies-t2
    .refuted 3, -- 01111000110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111000110: refuted by metrizable-implies-t2
    .witness [4, 6, 9, 11, 13, 16, 17], -- 00000100110: witness
    .witness [4, 6, 9, 11], -- 10000100110: witness
    .refuted 5, -- 01000100110: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000100110: refuted by second-countable-implies-lindelof
    .witness [11, 13, 16, 17], -- 00100100110: witness
    .open, -- 10100100110: open (nyikos-problem-1)
    .refuted 5, -- 01100100110: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100100110: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010100110: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10010100110: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01010100110: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010100110: refuted by second-countable-implies-separable
    .refuted 11, -- 00110100110: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10110100110: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01110100110: refuted by second-countable-implies-first-countable
    .refuted 11, -- 11110100110: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 00001100110: refuted by metrizable-implies-first-countable
    .refuted 14, -- 10001100110: refuted by metrizable-sequentially-compact-implies-compact
    .refuted 3, -- 01001100110: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001100110: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101100110: refuted by metrizable-implies-first-countable
    .refuted 14, -- 10101100110: refuted by metrizable-sequentially-compact-implies-compact
    .refuted 3, -- 01101100110: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101100110: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011100110: refuted by metrizable-implies-first-countable
    .refuted 11, -- 10011100110: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 01011100110: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011100110: refuted by second-countable-implies-separable
    .refuted 3, -- 00111100110: refuted by metrizable-implies-first-countable
    .refuted 11, -- 10111100110: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 01111100110: refuted by metrizable-implies-first-countable
    .refuted 11, -- 11111100110: refuted by lindelof-countably-compact-implies-compact
    .refuted 1, -- 00000010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10000010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01000010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11000010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00100010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10100010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01100010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11100010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00010010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10010010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01010010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11010010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00110010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10110010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01110010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11110010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00001010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10001010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01001010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11001010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00101010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10101010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01101010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11101010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00011010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10011010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01011010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11011010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00111010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10111010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01111010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11111010110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00000110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10000110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01000110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11000110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00100110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10100110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01100110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11100110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00010110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10010110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01010110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11010110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00110110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10110110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01110110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11110110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00001110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10001110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01001110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11001110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00101110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10101110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01101110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11101110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00011110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10011110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01011110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11011110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00111110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10111110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01111110110: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11111110110: refuted by compact-implies-sigma-compact
    .refuted 9, -- 00000001110: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000001110: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000001110: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000001110: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100001110: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100001110: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100001110: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100001110: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010001110: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10010001110: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01010001110: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010001110: refuted by second-countable-implies-separable
    .refuted 11, -- 00110001110: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10110001110: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01110001110: refuted by second-countable-implies-first-countable
    .refuted 11, -- 11110001110: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 00001001110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001001110: refuted by metrizable-implies-t2
    .refuted 3, -- 01001001110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001001110: refuted by metrizable-implies-t2
    .refuted 3, -- 00101001110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101001110: refuted by metrizable-implies-t2
    .refuted 3, -- 01101001110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101001110: refuted by metrizable-implies-t2
    .refuted 3, -- 00011001110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011001110: refuted by metrizable-implies-t2
    .refuted 3, -- 01011001110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011001110: refuted by metrizable-implies-t2
    .refuted 3, -- 00111001110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111001110: refuted by metrizable-implies-t2
    .refuted 3, -- 01111001110: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111001110: refuted by metrizable-implies-t2
    .refuted 9, -- 00000101110: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000101110: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000101110: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000101110: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100101110: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100101110: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100101110: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100101110: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010101110: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10010101110: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01010101110: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010101110: refuted by second-countable-implies-separable
    .refuted 11, -- 00110101110: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10110101110: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01110101110: refuted by second-countable-implies-first-countable
    .refuted 11, -- 11110101110: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 00001101110: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10001101110: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01001101110: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001101110: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101101110: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10101101110: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01101101110: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101101110: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011101110: refuted by metrizable-implies-first-countable
    .refuted 11, -- 10011101110: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 01011101110: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011101110: refuted by second-countable-implies-separable
    .refuted 3, -- 00111101110: refuted by metrizable-implies-first-countable
    .refuted 11, -- 10111101110: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 01111101110: refuted by metrizable-implies-first-countable
    .refuted 11, -- 11111101110: refuted by lindelof-countably-compact-implies-compact
    .refuted 2, -- 00000011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10000011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01000011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11000011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00100011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10100011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01100011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11100011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00010011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10010011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01010011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11010011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00110011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10110011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01110011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11110011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00001011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10001011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01001011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11001011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00101011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10101011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01101011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11101011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00011011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10011011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01011011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11011011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00111011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10111011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01111011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11111011110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00000111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10000111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01000111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11000111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00100111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10100111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01100111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11100111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00010111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10010111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01010111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11010111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00110111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10110111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01110111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11110111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00001111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10001111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01001111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11001111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00101111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10101111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01101111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11101111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00011111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10011111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01011111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11011111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 00111111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 10111111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 01111111110: refuted by compact-implies-weakly-locally-compact
    .refuted 2, -- 11111111110: refuted by compact-implies-weakly-locally-compact
    .witness [1, 2, 4, 7, 8, 9, 11, 12, 13, 14, 16], -- 00000000001: witness
    .witness [1, 2, 4, 7, 9, 11, 12, 14], -- 10000000001: witness
    .refuted 5, -- 01000000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000000001: refuted by second-countable-implies-lindelof
    .witness [1, 7, 8, 11, 12, 13, 14, 16], -- 00100000001: witness
    .witness [1, 7, 11, 12, 14], -- 10100000001: witness
    .refuted 5, -- 01100000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100000001: refuted by second-countable-implies-lindelof
    .refuted 13, -- 00010000001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 13, -- 10010000001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 5, -- 01010000001: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010000001: refuted by second-countable-implies-separable
    .refuted 13, -- 00110000001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 13, -- 10110000001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 5, -- 01110000001: refuted by second-countable-implies-first-countable
    .refuted 13, -- 11110000001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 3, -- 00001000001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001000001: refuted by metrizable-implies-t2
    .refuted 3, -- 01001000001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001000001: refuted by metrizable-implies-t2
    .refuted 3, -- 00101000001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101000001: refuted by metrizable-implies-t2
    .refuted 3, -- 01101000001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101000001: refuted by metrizable-implies-t2
    .refuted 3, -- 00011000001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011000001: refuted by metrizable-implies-t2
    .refuted 3, -- 01011000001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011000001: refuted by metrizable-implies-t2
    .refuted 3, -- 00111000001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111000001: refuted by metrizable-implies-t2
    .refuted 3, -- 01111000001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111000001: refuted by metrizable-implies-t2
    .witness [2, 4, 7, 8, 9, 11, 12, 13, 16], -- 00000100001: witness
    .witness [2, 4, 7, 9, 11, 12], -- 10000100001: witness
    .refuted 5, -- 01000100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000100001: refuted by second-countable-implies-lindelof
    .witness [7, 8, 11, 12, 13, 16], -- 00100100001: witness
    .witness [7, 11, 12], -- 10100100001: witness
    .refuted 5, -- 01100100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100100001: refuted by second-countable-implies-lindelof
    .refuted 13, -- 00010100001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 13, -- 10010100001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 5, -- 01010100001: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010100001: refuted by second-countable-implies-separable
    .refuted 13, -- 00110100001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 13, -- 10110100001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 5, -- 01110100001: refuted by second-countable-implies-first-countable
    .refuted 13, -- 11110100001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 3, -- 00001100001: refuted by metrizable-implies-first-countable
    .witness [2, 7], -- 10001100001: witness
    .refuted 3, -- 01001100001: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001100001: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101100001: refuted by metrizable-implies-first-countable
    .refuted 15, -- 10101100001: refuted by separable-metrizable-implies-second-countable
    .refuted 3, -- 01101100001: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101100001: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011100001: refuted by metrizable-implies-first-countable
    .refuted 12, -- 10011100001: refuted by lindelof-metrizable-implies-separable
    .refuted 3, -- 01011100001: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011100001: refuted by second-countable-implies-separable
    .refuted 3, -- 00111100001: refuted by metrizable-implies-first-countable
    .refuted 13, -- 10111100001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 3, -- 01111100001: refuted by metrizable-implies-first-countable
    .refuted 13, -- 11111100001: refuted by lindelof-weakly-locally-compact-implies-sigma-compact
    .refuted 0, -- 00000010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111010001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111110001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111110001: refuted by compact-implies-countably-compact
    .refuted 9, -- 00000001001: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000001001: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000001001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000001001: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100001001: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100001001: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100001001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100001001: refuted by second-countable-implies-lindelof
    .witness [1, 4, 7, 8, 11, 13], -- 00010001001: witness
    .witness [1, 4, 7, 11], -- 10010001001: witness
    .refuted 5, -- 01010001001: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010001001: refuted by second-countable-implies-separable
    .witness [1, 7, 8, 11, 13], -- 00110001001: witness
    .witness [1, 7, 11], -- 10110001001: witness
    .refuted 5, -- 01110001001: refuted by second-countable-implies-first-countable
    .witness [1, 7], -- 11110001001: witness
    .refuted 3, -- 00001001001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001001001: refuted by metrizable-implies-t2
    .refuted 3, -- 01001001001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001001001: refuted by metrizable-implies-t2
    .refuted 3, -- 00101001001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101001001: refuted by metrizable-implies-t2
    .refuted 3, -- 01101001001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101001001: refuted by metrizable-implies-t2
    .refuted 3, -- 00011001001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011001001: refuted by metrizable-implies-t2
    .refuted 3, -- 01011001001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011001001: refuted by metrizable-implies-t2
    .refuted 3, -- 00111001001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111001001: refuted by metrizable-implies-t2
    .refuted 3, -- 01111001001: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111001001: refuted by metrizable-implies-t2
    .refuted 9, -- 00000101001: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000101001: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000101001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000101001: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100101001: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100101001: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100101001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100101001: refuted by second-countable-implies-lindelof
    .witness [4, 7, 8, 11, 13], -- 00010101001: witness
    .witness [4, 7, 11], -- 10010101001: witness
    .refuted 5, -- 01010101001: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010101001: refuted by second-countable-implies-separable
    .witness [7, 8, 11, 13], -- 00110101001: witness
    .witness [7, 11], -- 10110101001: witness
    .refuted 5, -- 01110101001: refuted by second-countable-implies-first-countable
    .refuted 16, -- 11110101001: refuted by t2-weakly-locally-compact-implies-regular--regular-t2-second-countable-implies-metrizable
    .refuted 3, -- 00001101001: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10001101001: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01001101001: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001101001: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101101001: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10101101001: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01101101001: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101101001: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011101001: refuted by metrizable-implies-first-countable
    .refuted 12, -- 10011101001: refuted by lindelof-metrizable-implies-separable
    .refuted 3, -- 01011101001: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011101001: refuted by second-countable-implies-separable
    .refuted 3, -- 00111101001: refuted by metrizable-implies-first-countable
    .refuted 15, -- 10111101001: refuted by separable-metrizable-implies-second-countable
    .refuted 3, -- 01111101001: refuted by metrizable-implies-first-countable
    .witness [7], -- 11111101001: witness
    .refuted 0, -- 00000011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111111001: refuted by compact-implies-countably-compact
    .witness [1, 4, 8, 9, 11, 13, 14, 16], -- 00000000101: witness
    .refuted 10, -- 10000000101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01000000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000000101: refuted by second-countable-implies-lindelof
    .witness [1, 8, 11, 13, 14, 16], -- 00100000101: witness
    .refuted 10, -- 10100000101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01100000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100000101: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010000101: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10010000101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010000101: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010000101: refuted by second-countable-implies-separable
    .refuted 11, -- 00110000101: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10110000101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110000101: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110000101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001000101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001000101: refuted by metrizable-implies-t2
    .refuted 3, -- 01001000101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001000101: refuted by metrizable-implies-t2
    .refuted 3, -- 00101000101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101000101: refuted by metrizable-implies-t2
    .refuted 3, -- 01101000101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101000101: refuted by metrizable-implies-t2
    .refuted 3, -- 00011000101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011000101: refuted by metrizable-implies-t2
    .refuted 3, -- 01011000101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011000101: refuted by metrizable-implies-t2
    .refuted 3, -- 00111000101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111000101: refuted by metrizable-implies-t2
    .refuted 3, -- 01111000101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111000101: refuted by metrizable-implies-t2
    .witness [4, 8, 9, 11, 13, 16], -- 00000100101: witness
    .refuted 10, -- 10000100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01000100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000100101: refuted by second-countable-implies-lindelof
    .witness [8, 11, 13, 16], -- 00100100101: witness
    .refuted 10, -- 10100100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01100100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100100101: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010100101: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10010100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010100101: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010100101: refuted by second-countable-implies-separable
    .refuted 11, -- 00110100101: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10110100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110100101: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001100101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10001100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01001100101: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001100101: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101100101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10101100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01101100101: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101100101: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011100101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10011100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01011100101: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011100101: refuted by second-countable-implies-separable
    .refuted 3, -- 00111100101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10111100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01111100101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 11111100101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 1, -- 00000010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10000010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01000010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11000010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00100010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10100010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01100010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11100010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00010010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10010010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01010010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11010010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00110010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10110010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01110010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11110010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00001010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10001010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01001010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11001010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00101010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10101010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01101010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11101010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00011010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10011010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01011010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11011010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00111010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10111010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01111010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11111010101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00000110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10000110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01000110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11000110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00100110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10100110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01100110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11100110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00010110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10010110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01010110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11010110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00110110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10110110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01110110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11110110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00001110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10001110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01001110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11001110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00101110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10101110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01101110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11101110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00011110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10011110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01011110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11011110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00111110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10111110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01111110101: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11111110101: refuted by compact-implies-sigma-compact
    .refuted 9, -- 00000001101: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000001101: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000001101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000001101: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100001101: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100001101: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100001101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100001101: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010001101: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10010001101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010001101: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010001101: refuted by second-countable-implies-separable
    .refuted 11, -- 00110001101: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10110001101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110001101: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110001101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001001101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001001101: refuted by metrizable-implies-t2
    .refuted 3, -- 01001001101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001001101: refuted by metrizable-implies-t2
    .refuted 3, -- 00101001101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101001101: refuted by metrizable-implies-t2
    .refuted 3, -- 01101001101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101001101: refuted by metrizable-implies-t2
    .refuted 3, -- 00011001101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011001101: refuted by metrizable-implies-t2
    .refuted 3, -- 01011001101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011001101: refuted by metrizable-implies-t2
    .refuted 3, -- 00111001101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111001101: refuted by metrizable-implies-t2
    .refuted 3, -- 01111001101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111001101: refuted by metrizable-implies-t2
    .refuted 9, -- 00000101101: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000101101: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000101101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000101101: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100101101: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100101101: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100101101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100101101: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010101101: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10010101101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010101101: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010101101: refuted by second-countable-implies-separable
    .refuted 11, -- 00110101101: refuted by lindelof-countably-compact-implies-compact
    .refuted 10, -- 10110101101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110101101: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110101101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001101101: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10001101101: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01001101101: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001101101: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101101101: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10101101101: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01101101101: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101101101: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011101101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10011101101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01011101101: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011101101: refuted by second-countable-implies-separable
    .refuted 3, -- 00111101101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10111101101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01111101101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 11111101101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 9, -- 00000011101: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000011101: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000011101: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100011101: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100011101: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100011101: refuted by second-countable-implies-lindelof
    .witness [1, 4, 8, 11, 13], -- 00010011101: witness
    .refuted 10, -- 10010011101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010011101: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010011101: refuted by second-countable-implies-separable
    .witness [1, 8, 11, 13], -- 00110011101: witness
    .refuted 10, -- 10110011101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110011101: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110011101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001011101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001011101: refuted by metrizable-implies-t2
    .refuted 3, -- 01001011101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001011101: refuted by metrizable-implies-t2
    .refuted 3, -- 00101011101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101011101: refuted by metrizable-implies-t2
    .refuted 3, -- 01101011101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101011101: refuted by metrizable-implies-t2
    .refuted 3, -- 00011011101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011011101: refuted by metrizable-implies-t2
    .refuted 3, -- 01011011101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011011101: refuted by metrizable-implies-t2
    .refuted 3, -- 00111011101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111011101: refuted by metrizable-implies-t2
    .refuted 3, -- 01111011101: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111011101: refuted by metrizable-implies-t2
    .refuted 9, -- 00000111101: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000111101: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000111101: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100111101: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100111101: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100111101: refuted by second-countable-implies-lindelof
    .witness [4, 8, 11, 13], -- 00010111101: witness
    .refuted 10, -- 10010111101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01010111101: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010111101: refuted by second-countable-implies-separable
    .witness [8, 11, 13], -- 00110111101: witness
    .refuted 10, -- 10110111101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 5, -- 01110111101: refuted by second-countable-implies-first-countable
    .refuted 10, -- 11110111101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 00001111101: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10001111101: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01001111101: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001111101: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101111101: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10101111101: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01101111101: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101111101: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011111101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10011111101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01011111101: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011111101: refuted by second-countable-implies-separable
    .refuted 3, -- 00111111101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 10111111101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 3, -- 01111111101: refuted by metrizable-implies-first-countable
    .refuted 10, -- 11111111101: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 8, -- 00000000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10000000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01000000011: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000000011: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00100000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10100000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01100000011: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100000011: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00010000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10010000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01010000011: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010000011: refuted by second-countable-implies-separable
    .refuted 8, -- 00110000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10110000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01110000011: refuted by second-countable-implies-first-countable
    .refuted 8, -- 11110000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 00001000011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001000011: refuted by metrizable-implies-t2
    .refuted 3, -- 01001000011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001000011: refuted by metrizable-implies-t2
    .refuted 3, -- 00101000011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101000011: refuted by metrizable-implies-t2
    .refuted 3, -- 01101000011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101000011: refuted by metrizable-implies-t2
    .refuted 3, -- 00011000011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011000011: refuted by metrizable-implies-t2
    .refuted 3, -- 01011000011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011000011: refuted by metrizable-implies-t2
    .refuted 3, -- 00111000011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111000011: refuted by metrizable-implies-t2
    .refuted 3, -- 01111000011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111000011: refuted by metrizable-implies-t2
    .refuted 8, -- 00000100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10000100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01000100011: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000100011: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00100100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10100100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01100100011: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100100011: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00010100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10010100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01010100011: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010100011: refuted by second-countable-implies-separable
    .refuted 8, -- 00110100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10110100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01110100011: refuted by second-countable-implies-first-countable
    .refuted 8, -- 11110100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 00001100011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10001100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01001100011: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001100011: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101100011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10101100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01101100011: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101100011: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011100011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10011100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01011100011: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011100011: refuted by second-countable-implies-separable
    .refuted 3, -- 00111100011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10111100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01111100011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 11111100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 0, -- 00000010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111010011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111110011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111110011: refuted by compact-implies-countably-compact
    .refuted 8, -- 00000001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10000001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01000001011: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000001011: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00100001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10100001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01100001011: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100001011: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00010001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10010001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01010001011: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010001011: refuted by second-countable-implies-separable
    .refuted 8, -- 00110001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10110001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01110001011: refuted by second-countable-implies-first-countable
    .refuted 8, -- 11110001011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 00001001011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001001011: refuted by metrizable-implies-t2
    .refuted 3, -- 01001001011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001001011: refuted by metrizable-implies-t2
    .refuted 3, -- 00101001011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101001011: refuted by metrizable-implies-t2
    .refuted 3, -- 01101001011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101001011: refuted by metrizable-implies-t2
    .refuted 3, -- 00011001011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011001011: refuted by metrizable-implies-t2
    .refuted 3, -- 01011001011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011001011: refuted by metrizable-implies-t2
    .refuted 3, -- 00111001011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111001011: refuted by metrizable-implies-t2
    .refuted 3, -- 01111001011: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111001011: refuted by metrizable-implies-t2
    .refuted 8, -- 00000101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10000101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01000101011: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000101011: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00100101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10100101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01100101011: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100101011: refuted by second-countable-implies-lindelof
    .refuted 8, -- 00010101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10010101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01010101011: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010101011: refuted by second-countable-implies-separable
    .refuted 8, -- 00110101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 8, -- 10110101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 5, -- 01110101011: refuted by second-countable-implies-first-countable
    .refuted 8, -- 11110101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 00001101011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10001101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01001101011: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001101011: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101101011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10101101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01101101011: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101101011: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011101011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10011101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01011101011: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011101011: refuted by second-countable-implies-separable
    .refuted 3, -- 00111101011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 10111101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 3, -- 01111101011: refuted by metrizable-implies-first-countable
    .refuted 8, -- 11111101011: refuted by sequentially-compact-implies-countably-compact
    .refuted 0, -- 00000011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111111011: refuted by compact-implies-countably-compact
    .witness [1, 4, 9, 11, 13, 14, 16], -- 00000000111: witness
    .witness [1, 4, 9, 11, 14], -- 10000000111: witness
    .refuted 5, -- 01000000111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000000111: refuted by second-countable-implies-lindelof
    .witness [1, 11, 13, 14, 16], -- 00100000111: witness
    .witness [1, 11, 14], -- 10100000111: witness
    .refuted 5, -- 01100000111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100000111: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010000111: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10010000111: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01010000111: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010000111: refuted by second-countable-implies-separable
    .refuted 11, -- 00110000111: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10110000111: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01110000111: refuted by second-countable-implies-first-countable
    .refuted 11, -- 11110000111: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 00001000111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001000111: refuted by metrizable-implies-t2
    .refuted 3, -- 01001000111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001000111: refuted by metrizable-implies-t2
    .refuted 3, -- 00101000111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101000111: refuted by metrizable-implies-t2
    .refuted 3, -- 01101000111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101000111: refuted by metrizable-implies-t2
    .refuted 3, -- 00011000111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011000111: refuted by metrizable-implies-t2
    .refuted 3, -- 01011000111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011000111: refuted by metrizable-implies-t2
    .refuted 3, -- 00111000111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111000111: refuted by metrizable-implies-t2
    .refuted 3, -- 01111000111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111000111: refuted by metrizable-implies-t2
    .witness [4, 9, 11, 13, 16], -- 00000100111: witness
    .witness [4, 9, 11], -- 10000100111: witness
    .refuted 5, -- 01000100111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000100111: refuted by second-countable-implies-lindelof
    .witness [11, 13, 16], -- 00100100111: witness
    .open, -- 10100100111: open (nyikos-problem-1)
    .refuted 5, -- 01100100111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100100111: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010100111: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10010100111: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01010100111: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010100111: refuted by second-countable-implies-separable
    .refuted 11, -- 00110100111: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10110100111: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01110100111: refuted by second-countable-implies-first-countable
    .refuted 11, -- 11110100111: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 00001100111: refuted by metrizable-implies-first-countable
    .refuted 14, -- 10001100111: refuted by metrizable-sequentially-compact-implies-compact
    .refuted 3, -- 01001100111: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001100111: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101100111: refuted by metrizable-implies-first-countable
    .refuted 14, -- 10101100111: refuted by metrizable-sequentially-compact-implies-compact
    .refuted 3, -- 01101100111: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101100111: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011100111: refuted by metrizable-implies-first-countable
    .refuted 11, -- 10011100111: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 01011100111: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011100111: refuted by second-countable-implies-separable
    .refuted 3, -- 00111100111: refuted by metrizable-implies-first-countable
    .refuted 11, -- 10111100111: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 01111100111: refuted by metrizable-implies-first-countable
    .refuted 11, -- 11111100111: refuted by lindelof-countably-compact-implies-compact
    .refuted 1, -- 00000010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10000010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01000010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11000010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00100010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10100010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01100010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11100010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00010010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10010010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01010010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11010010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00110010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10110010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01110010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11110010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00001010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10001010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01001010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11001010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00101010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10101010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01101010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11101010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00011010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10011010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01011010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11011010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00111010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10111010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01111010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11111010111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00000110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10000110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01000110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11000110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00100110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10100110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01100110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11100110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00010110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10010110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01010110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11010110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00110110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10110110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01110110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11110110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00001110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10001110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01001110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11001110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00101110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10101110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01101110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11101110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00011110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10011110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01011110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11011110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 00111110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 10111110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 01111110111: refuted by compact-implies-sigma-compact
    .refuted 1, -- 11111110111: refuted by compact-implies-sigma-compact
    .refuted 9, -- 00000001111: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000001111: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000001111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000001111: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100001111: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100001111: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100001111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100001111: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010001111: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10010001111: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01010001111: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010001111: refuted by second-countable-implies-separable
    .refuted 11, -- 00110001111: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10110001111: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01110001111: refuted by second-countable-implies-first-countable
    .refuted 11, -- 11110001111: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 00001001111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001001111: refuted by metrizable-implies-t2
    .refuted 3, -- 01001001111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001001111: refuted by metrizable-implies-t2
    .refuted 3, -- 00101001111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101001111: refuted by metrizable-implies-t2
    .refuted 3, -- 01101001111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101001111: refuted by metrizable-implies-t2
    .refuted 3, -- 00011001111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011001111: refuted by metrizable-implies-t2
    .refuted 3, -- 01011001111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011001111: refuted by metrizable-implies-t2
    .refuted 3, -- 00111001111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111001111: refuted by metrizable-implies-t2
    .refuted 3, -- 01111001111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111001111: refuted by metrizable-implies-t2
    .refuted 9, -- 00000101111: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000101111: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000101111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000101111: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100101111: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100101111: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100101111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100101111: refuted by second-countable-implies-lindelof
    .refuted 11, -- 00010101111: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10010101111: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01010101111: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010101111: refuted by second-countable-implies-separable
    .refuted 11, -- 00110101111: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 10110101111: refuted by lindelof-countably-compact-implies-compact
    .refuted 5, -- 01110101111: refuted by second-countable-implies-first-countable
    .refuted 11, -- 11110101111: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 00001101111: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10001101111: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01001101111: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001101111: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101101111: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10101101111: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01101101111: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101101111: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011101111: refuted by metrizable-implies-first-countable
    .refuted 11, -- 10011101111: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 01011101111: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011101111: refuted by second-countable-implies-separable
    .refuted 3, -- 00111101111: refuted by metrizable-implies-first-countable
    .refuted 11, -- 10111101111: refuted by lindelof-countably-compact-implies-compact
    .refuted 3, -- 01111101111: refuted by metrizable-implies-first-countable
    .refuted 11, -- 11111101111: refuted by lindelof-countably-compact-implies-compact
    .refuted 9, -- 00000011111: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000011111: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000011111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000011111: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100011111: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100011111: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100011111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100011111: refuted by second-countable-implies-lindelof
    .witness [1, 4, 11, 13], -- 00010011111: witness
    .witness [1, 4, 11], -- 10010011111: witness
    .refuted 5, -- 01010011111: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010011111: refuted by second-countable-implies-separable
    .witness [1, 11, 13], -- 00110011111: witness
    .witness [1, 11], -- 10110011111: witness
    .refuted 5, -- 01110011111: refuted by second-countable-implies-first-countable
    .witness [1], -- 11110011111: witness
    .refuted 3, -- 00001011111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10001011111: refuted by metrizable-implies-t2
    .refuted 3, -- 01001011111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11001011111: refuted by metrizable-implies-t2
    .refuted 3, -- 00101011111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10101011111: refuted by metrizable-implies-t2
    .refuted 3, -- 01101011111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11101011111: refuted by metrizable-implies-t2
    .refuted 3, -- 00011011111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10011011111: refuted by metrizable-implies-t2
    .refuted 3, -- 01011011111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11011011111: refuted by metrizable-implies-t2
    .refuted 3, -- 00111011111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 10111011111: refuted by metrizable-implies-t2
    .refuted 3, -- 01111011111: refuted by metrizable-implies-first-countable
    .refuted 4, -- 11111011111: refuted by metrizable-implies-t2
    .refuted 9, -- 00000111111: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10000111111: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01000111111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11000111111: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00100111111: refuted by sigma-compact-implies-lindelof
    .refuted 9, -- 10100111111: refuted by sigma-compact-implies-lindelof
    .refuted 5, -- 01100111111: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11100111111: refuted by second-countable-implies-lindelof
    .witness [4, 11, 13], -- 00010111111: witness
    .witness [4, 11], -- 10010111111: witness
    .refuted 5, -- 01010111111: refuted by second-countable-implies-first-countable
    .refuted 7, -- 11010111111: refuted by second-countable-implies-separable
    .witness [11, 13], -- 00110111111: witness
    .witness [11], -- 10110111111: witness
    .refuted 5, -- 01110111111: refuted by second-countable-implies-first-countable
    .refuted 16, -- 11110111111: refuted by t2-weakly-locally-compact-implies-regular--regular-t2-second-countable-implies-metrizable
    .refuted 3, -- 00001111111: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10001111111: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01001111111: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11001111111: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00101111111: refuted by metrizable-implies-first-countable
    .refuted 9, -- 10101111111: refuted by sigma-compact-implies-lindelof
    .refuted 3, -- 01101111111: refuted by metrizable-implies-first-countable
    .refuted 6, -- 11101111111: refuted by second-countable-implies-lindelof
    .refuted 3, -- 00011111111: refuted by metrizable-implies-first-countable
    .refuted 12, -- 10011111111: refuted by lindelof-metrizable-implies-separable
    .refuted 3, -- 01011111111: refuted by metrizable-implies-first-countable
    .refuted 7, -- 11011111111: refuted by second-countable-implies-separable
    .refuted 3, -- 00111111111: refuted by metrizable-implies-first-countable
    .refuted 15, -- 10111111111: refuted by separable-metrizable-implies-second-countable
    .refuted 3, -- 01111111111: refuted by metrizable-implies-first-countable
    .witness [0] -- 11111111111: witness
    ]

-- The Lean algorithm, with the open rows set aside, agrees with the Python one on every row
-- (`Row.all` lists the rows in Python's order, as the table of a study without open rows checks).
example : (Row.all 11).map (fun r ↦ (TopologyByExample.Slices.S3.data.solveExcept TopologyByExample.Slices.S3.openRows r).code TopologyByExample.Slices.S3.data) =
    s3Table := by
  decide +kernel

/-! ### The algorithm's correctness and completeness theorems -/

-- correctness: TopologyByExample.Slices.S3.solve_correct_library
example : ∃ B : Fin 18 → TopCat.{0}, ∀ r : Row 11,
    (TopologyByExample.Slices.S3.data.solveExcept TopologyByExample.Slices.S3.openRows r).Correct TopologyByExample.Slices.S3.data TopologyByExample.Slices.S3.openRows TopologyByExample.Slices.S3.prop B r :=
  ⟨_, fun r ↦ TopologyByExample.Slices.S3.solve_correct_library (r := r)⟩
-- completeness outside the open rows, in every universe: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent
example : ∀ r : Row 11, r ∉ TopologyByExample.Slices.S3.openRows →
    ((∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S3.prop X r) ↔ TopologyByExample.Slices.S3.data.Consistent r) :=
  fun r hr ↦ TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent (r := r) hr
/-- info: 'TopologyByExample.Slices.S3.solve_correct_library' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.solve_correct_library
/-- info: 'TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent
-- the number of realised rows: TopologyByExample.Slices.S3.ncard_setOf_realisable_mem_library
example : {r : Row 11 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S3.prop X r}.ncard ∈ Set.Icc 86 88 :=
  TopologyByExample.Slices.S3.ncard_setOf_realisable_mem_library
/-- info: 'TopologyByExample.Slices.S3.ncard_setOf_realisable_mem_library' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.ncard_setOf_realisable_mem_library

/-! ### Results assuming axioms beyond ZFC -/

-- completeness assuming tower-number-aleph-one: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → ∀ r : Row 11,
    ((∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S3.prop X r) ↔ TopologyByExample.Slices.S3.data.Consistent r) :=
  fun h₁ r ↦ TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber h₁ (r := r)
/-- info: 'TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber
-- the count assuming tower-number-aleph-one: TopologyByExample.Slices.S3.ncard_setOf_realisable_of_towerNumber
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → {r : Row 11 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S3.prop X r}.ncard = 88 :=
  fun h₁ ↦ TopologyByExample.Slices.S3.ncard_setOf_realisable_of_towerNumber h₁
/-- info: 'TopologyByExample.Slices.S3.ncard_setOf_realisable_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.ncard_setOf_realisable_of_towerNumber
-- completeness assuming ch: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_ch
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → ∀ r : Row 11,
    ((∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S3.prop X r) ↔ TopologyByExample.Slices.S3.data.Consistent r) :=
  fun h₁ r ↦ TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_ch h₁ (r := r)
/-- info: 'TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_ch
-- the count assuming ch: TopologyByExample.Slices.S3.ncard_setOf_realisable_of_ch
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → {r : Row 11 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S3.prop X r}.ncard = 88 :=
  fun h₁ ↦ TopologyByExample.Slices.S3.ncard_setOf_realisable_of_ch h₁
/-- info: 'TopologyByExample.Slices.S3.ncard_setOf_realisable_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.ncard_setOf_realisable_of_ch

end S3

/-! ## Slice `metrizability-normality-compactness`: Metrizability, normality and compactness -/

section S5

/-! ### Properties, in slice order -/

-- 0: t2
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 0).Holds X ↔ T2Space X := Iff.rfl
-- 1: regular
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 1).Holds X ↔ RegularSpace X := Iff.rfl
-- 2: normal
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 2).Holds X ↔ NormalSpace X := Iff.rfl
-- 3: first-countable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 3).Holds X ↔ FirstCountableTopology X := Iff.rfl
-- 4: second-countable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 4).Holds X ↔ SecondCountableTopology X := Iff.rfl
-- 5: separable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 5).Holds X ↔ TopologicalSpace.SeparableSpace X := Iff.rfl
-- 6: lindelof
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 6).Holds X ↔ LindelofSpace X := Iff.rfl
-- 7: compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 7).Holds X ↔ CompactSpace X := Iff.rfl
-- 8: countably-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 8).Holds X ↔ CountablyCompactSpace X := Iff.rfl
-- 9: metrizable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 9).Holds X ↔ TopologicalSpace.MetrizableSpace X := Iff.rfl
-- 10: sequentially-compact
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S5.prop 10).Holds X ↔ SeqCompactSpace X := Iff.rfl

/-! ### Clauses, in priority order -/

example : TopologyByExample.Slices.S5.data.clauses = [
    ⟨[7], some 8⟩, -- 0: compact-implies-countably-compact
    ⟨[7], some 6⟩, -- 1: compact-implies-sigma-compact--sigma-compact-implies-lindelof
    ⟨[9], some 3⟩, -- 2: metrizable-implies-first-countable
    ⟨[9], some 2⟩, -- 3: metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    ⟨[9], some 1⟩, -- 4: metrizable-implies-regular
    ⟨[9], some 0⟩, -- 5: metrizable-implies-t2
    ⟨[4], some 3⟩, -- 6: second-countable-implies-first-countable
    ⟨[4], some 6⟩, -- 7: second-countable-implies-lindelof
    ⟨[4], some 5⟩, -- 8: second-countable-implies-separable
    ⟨[10], some 8⟩, -- 9: sequentially-compact-implies-countably-compact
    ⟨[7, 0], some 2⟩, -- 10: compact-t2-implies-normal
    ⟨[3, 8], some 10⟩, -- 11: first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    ⟨[6, 8], some 7⟩, -- 12: lindelof-countably-compact-implies-compact
    ⟨[9, 6], some 5⟩, -- 13: lindelof-metrizable-implies-separable
    ⟨[9, 10], some 7⟩, -- 14: metrizable-sequentially-compact-implies-compact
    ⟨[1, 6], some 2⟩, -- 15: regular-lindelof-implies-normal
    ⟨[9, 5], some 4⟩, -- 16: separable-metrizable-implies-second-countable
    ⟨[0, 2], some 1⟩, -- 17: t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    ⟨[3, 0, 8], some 1⟩, -- 18: first-countable-t2-countably-compact-implies-regular
    ⟨[1, 0, 4], some 9⟩ -- 19: regular-t2-second-countable-implies-metrizable
    ] := by decide

/-! ### Base rows, in the order of `base_spaces` -/

-- 0: one-point-space (11111111111)
example : (TopologyByExample.Slices.S5.data.baseRow 0).toList = [true, true, true, true, true, true, true, true, true, true, true] := by decide
-- 1: indiscrete-pair (01111111101)
example : (TopologyByExample.Slices.S5.data.baseRow 1).toList = [false, true, true, true, true, true, true, true, true, false, true] := by decide
-- 2: sierpinski-space (00111111101)
example : (TopologyByExample.Slices.S5.data.baseRow 2).toList = [false, false, true, true, true, true, true, true, true, false, true] := by decide
-- 3: cofinite-naturals (00011111101)
example : (TopologyByExample.Slices.S5.data.baseRow 3).toList = [false, false, false, true, true, true, true, true, true, false, true] := by decide
-- 4: double-arrow (11110111101)
example : (TopologyByExample.Slices.S5.data.baseRow 4).toList = [true, true, true, true, false, true, true, true, true, false, true] := by decide
-- 5: rational-sequence-compactification (11100111101)
example : (TopologyByExample.Slices.S5.data.baseRow 5).toList = [true, true, true, false, false, true, true, true, true, false, true] := by decide
-- 6: lexicographic-square (11110011101)
example : (TopologyByExample.Slices.S5.data.baseRow 6).toList = [true, true, true, true, false, false, true, true, true, false, true] := by decide
-- 7: franklin-rajagopalan-plus-compactification (11100100101)
example : (TopologyByExample.Slices.S5.data.baseRow 7).toList = [true, true, true, false, false, true, false, false, true, false, true] := by decide
-- 8: omega-one (11110000101)
example : (TopologyByExample.Slices.S5.data.baseRow 8).toList = [true, true, true, true, false, false, false, false, true, false, true] := by decide
-- 9: baire-space (11111110010)
example : (TopologyByExample.Slices.S5.data.baseRow 9).toList = [true, true, true, true, true, true, true, false, false, true, false] := by decide
-- 10: discrete-reals (11110000010)
example : (TopologyByExample.Slices.S5.data.baseRow 10).toList = [true, true, true, true, false, false, false, false, false, true, false] := by decide
-- 11: stone-cech-naturals (11100111100)
example : (TopologyByExample.Slices.S5.data.baseRow 11).toList = [true, true, true, false, false, true, true, true, true, false, false] := by decide
-- 12: k-topology (10011110000)
example : (TopologyByExample.Slices.S5.data.baseRow 12).toList = [true, false, false, true, true, true, true, false, false, false, false] := by decide
-- 13: rational-sequence-topology (11010100000)
example : (TopologyByExample.Slices.S5.data.baseRow 13).toList = [true, true, false, true, false, true, false, false, false, false, false] := by decide
-- 14: left-ray-omega-one (00110100101)
example : (TopologyByExample.Slices.S5.data.baseRow 14).toList = [false, false, true, true, false, true, false, false, true, false, true] := by decide
-- 15: franklin-rajagopalan-initial-plus-naturals (11110100000)
example : (TopologyByExample.Slices.S5.data.baseRow 15).toList = [true, true, true, true, false, true, false, false, false, false, false] := by decide
-- 16: franklin-rajagopalan-point (10000100101)
example : (TopologyByExample.Slices.S5.data.baseRow 16).toList = [true, false, false, false, false, true, false, false, true, false, true] := by decide
-- 17: franklin-rajagopalan-plank (11000100101)
example : (TopologyByExample.Slices.S5.data.baseRow 17).toList = [true, true, false, false, false, true, false, false, true, false, true] := by decide
-- 18: vaughan-space (11010000101)
example : (TopologyByExample.Slices.S5.data.baseRow 18).toList = [true, true, false, true, false, false, false, false, true, false, true] := by decide
-- top space: one-point-space
example : TopologyByExample.Slices.S5.data.top = 0 := rfl

/-! ### The open rows: those an open problem asks about, set aside -/

-- The module's open rows are the content's, in the order of `Row.all`:
-- 01010100101 (problem separable-countably-compact-non-normal)
-- 11010100101 (problem separable-countably-compact-non-normal)
-- 01110100101 (problem nyikos-problem-1)
-- 11110100101 (problem nyikos-problem-1)
example : TopologyByExample.Slices.S5.openRows.map Row.toList = [
    [false, true, false, true, false, true, false, false, true, false, true],
    [true, true, false, true, false, true, false, false, true, false, true],
    [false, true, true, true, false, true, false, false, true, false, true],
    [true, true, true, true, false, true, false, false, true, false, true]
    ] := by decide

/-! ### The Python algorithm's result on every row -/

/-- The result of the Python `decide` on every row of `metrizability-normality-compactness`, in the order of `Row.all`: the
index of the refuting clause, the base spaces of the witness from left to right, or `open`. -/
def s5Table : List OutcomeCode := [
    .witness [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18], -- 00000000000: witness
    .witness [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18], -- 10000000000: witness
    .witness [1, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 18], -- 01000000000: witness
    .witness [4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 18], -- 11000000000: witness
    .witness [1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 14, 15], -- 00100000000: witness
    .refuted 17, -- 10100000000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 6, 7, 8, 9, 10, 11, 15], -- 01100000000: witness
    .witness [4, 5, 6, 7, 8, 9, 10, 11, 15], -- 11100000000: witness
    .witness [1, 2, 3, 4, 6, 8, 9, 10, 12, 13, 14, 15, 18], -- 00010000000: witness
    .witness [4, 6, 8, 9, 10, 12, 13, 15, 18], -- 10010000000: witness
    .witness [1, 4, 6, 8, 9, 10, 13, 15, 18], -- 01010000000: witness
    .witness [4, 6, 8, 9, 10, 13, 15, 18], -- 11010000000: witness
    .witness [1, 2, 4, 6, 8, 9, 10, 14, 15], -- 00110000000: witness
    .refuted 17, -- 10110000000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 6, 8, 9, 10, 15], -- 01110000000: witness
    .witness [4, 6, 8, 9, 10, 15], -- 11110000000: witness
    .refuted 6, -- 00001000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101000000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101000000: refuted by second-countable-implies-first-countable
    .refuted 7, -- 00011000000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10011000000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01011000000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11011000000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 00111000000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10111000000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01111000000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11111000000: refuted by second-countable-implies-lindelof
    .witness [1, 2, 3, 4, 5, 7, 9, 11, 12, 13, 14, 15, 16, 17], -- 00000100000: witness
    .witness [4, 5, 7, 9, 11, 12, 13, 15, 16, 17], -- 10000100000: witness
    .witness [1, 4, 5, 7, 9, 11, 13, 15, 17], -- 01000100000: witness
    .witness [4, 5, 7, 9, 11, 13, 15, 17], -- 11000100000: witness
    .witness [1, 2, 4, 5, 7, 9, 11, 14, 15], -- 00100100000: witness
    .refuted 17, -- 10100100000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 7, 9, 11, 15], -- 01100100000: witness
    .witness [4, 5, 7, 9, 11, 15], -- 11100100000: witness
    .witness [1, 2, 3, 4, 9, 12, 13, 14, 15], -- 00010100000: witness
    .witness [4, 9, 12, 13, 15], -- 10010100000: witness
    .witness [1, 4, 9, 13, 15], -- 01010100000: witness
    .witness [4, 9, 13, 15], -- 11010100000: witness
    .witness [1, 2, 4, 9, 14, 15], -- 00110100000: witness
    .refuted 17, -- 10110100000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 9, 15], -- 01110100000: witness
    .witness [4, 9, 15], -- 11110100000: witness
    .refuted 6, -- 00001100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101100000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101100000: refuted by second-countable-implies-first-countable
    .refuted 7, -- 00011100000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10011100000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01011100000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11011100000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 00111100000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10111100000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01111100000: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11111100000: refuted by second-countable-implies-lindelof
    .witness [1, 2, 3, 4, 5, 6, 9, 11, 12], -- 00000010000: witness
    .witness [4, 5, 6, 9, 11, 12], -- 10000010000: witness
    .refuted 15, -- 01000010000: refuted by regular-lindelof-implies-normal
    .refuted 15, -- 11000010000: refuted by regular-lindelof-implies-normal
    .witness [1, 2, 4, 5, 6, 9, 11], -- 00100010000: witness
    .refuted 17, -- 10100010000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 6, 9, 11], -- 01100010000: witness
    .witness [4, 5, 6, 9, 11], -- 11100010000: witness
    .witness [1, 2, 3, 4, 6, 9, 12], -- 00010010000: witness
    .witness [4, 6, 9, 12], -- 10010010000: witness
    .refuted 15, -- 01010010000: refuted by regular-lindelof-implies-normal
    .refuted 15, -- 11010010000: refuted by regular-lindelof-implies-normal
    .witness [1, 2, 4, 6, 9], -- 00110010000: witness
    .refuted 17, -- 10110010000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 6, 9], -- 01110010000: witness
    .witness [4, 6, 9], -- 11110010000: witness
    .refuted 6, -- 00001010000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001010000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001010000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001010000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101010000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101010000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101010000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101010000: refuted by second-countable-implies-first-countable
    .refuted 8, -- 00011010000: refuted by second-countable-implies-separable
    .refuted 8, -- 10011010000: refuted by second-countable-implies-separable
    .refuted 8, -- 01011010000: refuted by second-countable-implies-separable
    .refuted 8, -- 11011010000: refuted by second-countable-implies-separable
    .refuted 8, -- 00111010000: refuted by second-countable-implies-separable
    .refuted 8, -- 10111010000: refuted by second-countable-implies-separable
    .refuted 8, -- 01111010000: refuted by second-countable-implies-separable
    .refuted 8, -- 11111010000: refuted by second-countable-implies-separable
    .witness [1, 2, 3, 4, 5, 9, 11, 12], -- 00000110000: witness
    .witness [4, 5, 9, 11, 12], -- 10000110000: witness
    .refuted 15, -- 01000110000: refuted by regular-lindelof-implies-normal
    .refuted 15, -- 11000110000: refuted by regular-lindelof-implies-normal
    .witness [1, 2, 4, 5, 9, 11], -- 00100110000: witness
    .refuted 17, -- 10100110000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 9, 11], -- 01100110000: witness
    .witness [4, 5, 9, 11], -- 11100110000: witness
    .witness [1, 2, 3, 4, 9, 12], -- 00010110000: witness
    .witness [4, 9, 12], -- 10010110000: witness
    .refuted 15, -- 01010110000: refuted by regular-lindelof-implies-normal
    .refuted 15, -- 11010110000: refuted by regular-lindelof-implies-normal
    .witness [1, 2, 4, 9], -- 00110110000: witness
    .refuted 17, -- 10110110000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 9], -- 01110110000: witness
    .witness [4, 9], -- 11110110000: witness
    .refuted 6, -- 00001110000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001110000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001110000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001110000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101110000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101110000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101110000: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101110000: refuted by second-countable-implies-first-countable
    .witness [1, 2, 3, 9, 12], -- 00011110000: witness
    .witness [9, 12], -- 10011110000: witness
    .refuted 15, -- 01011110000: refuted by regular-lindelof-implies-normal
    .refuted 15, -- 11011110000: refuted by regular-lindelof-implies-normal
    .witness [1, 2, 9], -- 00111110000: witness
    .refuted 17, -- 10111110000: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 9], -- 01111110000: witness
    .refuted 19, -- 11111110000: refuted by regular-t2-second-countable-implies-metrizable
    .refuted 0, -- 00000001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111001000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111101000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111011000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111111000: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111111000: refuted by compact-implies-countably-compact
    .witness [1, 2, 3, 4, 5, 6, 7, 8, 11, 14, 16, 17, 18], -- 00000000100: witness
    .witness [4, 5, 6, 7, 8, 11, 16, 17, 18], -- 10000000100: witness
    .witness [1, 4, 5, 6, 7, 8, 11, 17, 18], -- 01000000100: witness
    .witness [4, 5, 6, 7, 8, 11, 17, 18], -- 11000000100: witness
    .witness [1, 2, 4, 5, 6, 7, 8, 11, 14], -- 00100000100: witness
    .refuted 17, -- 10100000100: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 6, 7, 8, 11], -- 01100000100: witness
    .witness [4, 5, 6, 7, 8, 11], -- 11100000100: witness
    .refuted 11, -- 00010000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10010000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01010000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11010000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 00110000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10110000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01110000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11110000100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 6, -- 00001000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101000100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101000100: refuted by second-countable-implies-first-countable
    .refuted 7, -- 00011000100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10011000100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01011000100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11011000100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 00111000100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10111000100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01111000100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11111000100: refuted by second-countable-implies-lindelof
    .witness [1, 2, 3, 4, 5, 7, 11, 14, 16, 17], -- 00000100100: witness
    .witness [4, 5, 7, 11, 16, 17], -- 10000100100: witness
    .witness [1, 4, 5, 7, 11, 17], -- 01000100100: witness
    .witness [4, 5, 7, 11, 17], -- 11000100100: witness
    .witness [1, 2, 4, 5, 7, 11, 14], -- 00100100100: witness
    .refuted 17, -- 10100100100: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 7, 11], -- 01100100100: witness
    .witness [4, 5, 7, 11], -- 11100100100: witness
    .refuted 11, -- 00010100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10010100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01010100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11010100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 00110100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10110100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01110100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11110100100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 6, -- 00001100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101100100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101100100: refuted by second-countable-implies-first-countable
    .refuted 7, -- 00011100100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10011100100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01011100100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11011100100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 00111100100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10111100100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01111100100: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11111100100: refuted by second-countable-implies-lindelof
    .refuted 12, -- 00000010100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10000010100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01000010100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11000010100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00100010100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10100010100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01100010100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11100010100: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 00010010100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10010010100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01010010100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11010010100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 00110010100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10110010100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01110010100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11110010100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 6, -- 00001010100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001010100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001010100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001010100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101010100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101010100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101010100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101010100: refuted by second-countable-implies-first-countable
    .refuted 8, -- 00011010100: refuted by second-countable-implies-separable
    .refuted 8, -- 10011010100: refuted by second-countable-implies-separable
    .refuted 8, -- 01011010100: refuted by second-countable-implies-separable
    .refuted 8, -- 11011010100: refuted by second-countable-implies-separable
    .refuted 8, -- 00111010100: refuted by second-countable-implies-separable
    .refuted 8, -- 10111010100: refuted by second-countable-implies-separable
    .refuted 8, -- 01111010100: refuted by second-countable-implies-separable
    .refuted 8, -- 11111010100: refuted by second-countable-implies-separable
    .refuted 12, -- 00000110100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10000110100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01000110100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11000110100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00100110100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10100110100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01100110100: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11100110100: refuted by lindelof-countably-compact-implies-compact
    .refuted 11, -- 00010110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10010110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01010110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11010110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 00110110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10110110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01110110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11110110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 6, -- 00001110100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001110100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001110100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001110100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101110100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101110100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101110100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101110100: refuted by second-countable-implies-first-countable
    .refuted 11, -- 00011110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10011110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01011110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11011110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 00111110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10111110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01111110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11111110100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 1, -- 00000001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10000001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01000001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11000001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00100001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10100001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01100001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11100001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00010001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10010001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01010001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11010001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00110001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10110001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01110001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11110001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00001001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10001001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01001001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11001001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00101001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10101001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01101001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11101001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00011001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10011001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01011001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11011001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00111001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10111001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01111001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11111001100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00000101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10000101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01000101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11000101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00100101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10100101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01100101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11100101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00010101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10010101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01010101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11010101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00110101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10110101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01110101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11110101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00001101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10001101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01001101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11001101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00101101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10101101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01101101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11101101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00011101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10011101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01011101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11011101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00111101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10111101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01111101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11111101100: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .witness [1, 2, 3, 4, 5, 6, 11], -- 00000011100: witness
    .refuted 10, -- 10000011100: refuted by compact-t2-implies-normal
    .refuted 15, -- 01000011100: refuted by regular-lindelof-implies-normal
    .refuted 10, -- 11000011100: refuted by compact-t2-implies-normal
    .witness [1, 2, 4, 5, 6, 11], -- 00100011100: witness
    .refuted 17, -- 10100011100: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 6, 11], -- 01100011100: witness
    .witness [4, 5, 6, 11], -- 11100011100: witness
    .refuted 11, -- 00010011100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 10, -- 10010011100: refuted by compact-t2-implies-normal
    .refuted 11, -- 01010011100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 10, -- 11010011100: refuted by compact-t2-implies-normal
    .refuted 11, -- 00110011100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10110011100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01110011100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11110011100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 6, -- 00001011100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001011100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001011100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001011100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101011100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101011100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101011100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101011100: refuted by second-countable-implies-first-countable
    .refuted 8, -- 00011011100: refuted by second-countable-implies-separable
    .refuted 8, -- 10011011100: refuted by second-countable-implies-separable
    .refuted 8, -- 01011011100: refuted by second-countable-implies-separable
    .refuted 8, -- 11011011100: refuted by second-countable-implies-separable
    .refuted 8, -- 00111011100: refuted by second-countable-implies-separable
    .refuted 8, -- 10111011100: refuted by second-countable-implies-separable
    .refuted 8, -- 01111011100: refuted by second-countable-implies-separable
    .refuted 8, -- 11111011100: refuted by second-countable-implies-separable
    .witness [1, 2, 3, 4, 5, 11], -- 00000111100: witness
    .refuted 10, -- 10000111100: refuted by compact-t2-implies-normal
    .refuted 15, -- 01000111100: refuted by regular-lindelof-implies-normal
    .refuted 10, -- 11000111100: refuted by compact-t2-implies-normal
    .witness [1, 2, 4, 5, 11], -- 00100111100: witness
    .refuted 17, -- 10100111100: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 11], -- 01100111100: witness
    .witness [4, 5, 11], -- 11100111100: witness
    .refuted 11, -- 00010111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 10, -- 10010111100: refuted by compact-t2-implies-normal
    .refuted 11, -- 01010111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 10, -- 11010111100: refuted by compact-t2-implies-normal
    .refuted 11, -- 00110111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10110111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01110111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11110111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 6, -- 00001111100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001111100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001111100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001111100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101111100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101111100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101111100: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101111100: refuted by second-countable-implies-first-countable
    .refuted 11, -- 00011111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 10, -- 10011111100: refuted by compact-t2-implies-normal
    .refuted 11, -- 01011111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 10, -- 11011111100: refuted by compact-t2-implies-normal
    .refuted 11, -- 00111111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 10111111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 01111111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 11, -- 11111111100: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 2, -- 00000000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100000010: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010000010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010000010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010000010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010000010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110000010: refuted by metrizable-implies-regular
    .refuted 4, -- 10110000010: refuted by metrizable-implies-regular
    .refuted 5, -- 01110000010: refuted by metrizable-implies-t2
    .witness [9, 10], -- 11110000010: witness
    .refuted 2, -- 00001000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101000010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101000010: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011000010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011000010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011000010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011000010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111000010: refuted by metrizable-implies-regular
    .refuted 4, -- 10111000010: refuted by metrizable-implies-regular
    .refuted 5, -- 01111000010: refuted by metrizable-implies-t2
    .refuted 7, -- 11111000010: refuted by second-countable-implies-lindelof
    .refuted 2, -- 00000100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100100010: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010100010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010100010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010100010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010100010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110100010: refuted by metrizable-implies-regular
    .refuted 4, -- 10110100010: refuted by metrizable-implies-regular
    .refuted 5, -- 01110100010: refuted by metrizable-implies-t2
    .refuted 16, -- 11110100010: refuted by separable-metrizable-implies-second-countable
    .refuted 2, -- 00001100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101100010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101100010: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011100010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011100010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011100010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011100010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111100010: refuted by metrizable-implies-regular
    .refuted 4, -- 10111100010: refuted by metrizable-implies-regular
    .refuted 5, -- 01111100010: refuted by metrizable-implies-t2
    .refuted 7, -- 11111100010: refuted by second-countable-implies-lindelof
    .refuted 2, -- 00000010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100010010: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010010010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010010010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010010010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010010010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110010010: refuted by metrizable-implies-regular
    .refuted 4, -- 10110010010: refuted by metrizable-implies-regular
    .refuted 5, -- 01110010010: refuted by metrizable-implies-t2
    .refuted 13, -- 11110010010: refuted by lindelof-metrizable-implies-separable
    .refuted 2, -- 00001010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101010010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101010010: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011010010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011010010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011010010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011010010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111010010: refuted by metrizable-implies-regular
    .refuted 4, -- 10111010010: refuted by metrizable-implies-regular
    .refuted 5, -- 01111010010: refuted by metrizable-implies-t2
    .refuted 8, -- 11111010010: refuted by second-countable-implies-separable
    .refuted 2, -- 00000110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100110010: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010110010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010110010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010110010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010110010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110110010: refuted by metrizable-implies-regular
    .refuted 4, -- 10110110010: refuted by metrizable-implies-regular
    .refuted 5, -- 01110110010: refuted by metrizable-implies-t2
    .refuted 16, -- 11110110010: refuted by separable-metrizable-implies-second-countable
    .refuted 2, -- 00001110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101110010: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101110010: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011110010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011110010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011110010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011110010: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111110010: refuted by metrizable-implies-regular
    .refuted 4, -- 10111110010: refuted by metrizable-implies-regular
    .refuted 5, -- 01111110010: refuted by metrizable-implies-t2
    .witness [9], -- 11111110010: witness
    .refuted 0, -- 00000001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111001010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111101010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111011010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111111010: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111111010: refuted by compact-implies-countably-compact
    .refuted 2, -- 00000000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100000110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010000110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010000110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010000110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010000110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110000110: refuted by metrizable-implies-regular
    .refuted 4, -- 10110000110: refuted by metrizable-implies-regular
    .refuted 5, -- 01110000110: refuted by metrizable-implies-t2
    .refuted 11, -- 11110000110: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 2, -- 00001000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101000110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101000110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011000110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011000110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011000110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011000110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111000110: refuted by metrizable-implies-regular
    .refuted 4, -- 10111000110: refuted by metrizable-implies-regular
    .refuted 5, -- 01111000110: refuted by metrizable-implies-t2
    .refuted 7, -- 11111000110: refuted by second-countable-implies-lindelof
    .refuted 2, -- 00000100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100100110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010100110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010100110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010100110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010100110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110100110: refuted by metrizable-implies-regular
    .refuted 4, -- 10110100110: refuted by metrizable-implies-regular
    .refuted 5, -- 01110100110: refuted by metrizable-implies-t2
    .refuted 11, -- 11110100110: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 2, -- 00001100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101100110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101100110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011100110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011100110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011100110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011100110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111100110: refuted by metrizable-implies-regular
    .refuted 4, -- 10111100110: refuted by metrizable-implies-regular
    .refuted 5, -- 01111100110: refuted by metrizable-implies-t2
    .refuted 7, -- 11111100110: refuted by second-countable-implies-lindelof
    .refuted 2, -- 00000010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100010110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010010110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010010110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010010110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010010110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110010110: refuted by metrizable-implies-regular
    .refuted 4, -- 10110010110: refuted by metrizable-implies-regular
    .refuted 5, -- 01110010110: refuted by metrizable-implies-t2
    .refuted 11, -- 11110010110: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 2, -- 00001010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101010110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101010110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011010110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011010110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011010110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011010110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111010110: refuted by metrizable-implies-regular
    .refuted 4, -- 10111010110: refuted by metrizable-implies-regular
    .refuted 5, -- 01111010110: refuted by metrizable-implies-t2
    .refuted 8, -- 11111010110: refuted by second-countable-implies-separable
    .refuted 2, -- 00000110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100110110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010110110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010110110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010110110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010110110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110110110: refuted by metrizable-implies-regular
    .refuted 4, -- 10110110110: refuted by metrizable-implies-regular
    .refuted 5, -- 01110110110: refuted by metrizable-implies-t2
    .refuted 11, -- 11110110110: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 2, -- 00001110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101110110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101110110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011110110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011110110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011110110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011110110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111110110: refuted by metrizable-implies-regular
    .refuted 4, -- 10111110110: refuted by metrizable-implies-regular
    .refuted 5, -- 01111110110: refuted by metrizable-implies-t2
    .refuted 11, -- 11111110110: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 1, -- 00000001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10000001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01000001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11000001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00100001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10100001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01100001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11100001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00010001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10010001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01010001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11010001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00110001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10110001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01110001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11110001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00001001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10001001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01001001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11001001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00101001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10101001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01101001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11101001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00011001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10011001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01011001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11011001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00111001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10111001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01111001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11111001110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00000101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10000101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01000101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11000101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00100101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10100101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01100101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11100101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00010101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10010101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01010101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11010101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00110101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10110101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01110101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11110101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00001101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10001101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01001101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11001101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00101101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10101101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01101101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11101101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00011101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10011101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01011101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11011101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00111101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10111101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01111101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11111101110: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 2, -- 00000011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100011110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010011110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010011110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010011110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010011110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110011110: refuted by metrizable-implies-regular
    .refuted 4, -- 10110011110: refuted by metrizable-implies-regular
    .refuted 5, -- 01110011110: refuted by metrizable-implies-t2
    .refuted 11, -- 11110011110: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 2, -- 00001011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101011110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101011110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011011110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011011110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011011110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011011110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111011110: refuted by metrizable-implies-regular
    .refuted 4, -- 10111011110: refuted by metrizable-implies-regular
    .refuted 5, -- 01111011110: refuted by metrizable-implies-t2
    .refuted 8, -- 11111011110: refuted by second-countable-implies-separable
    .refuted 2, -- 00000111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100111110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010111110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010111110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010111110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010111110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110111110: refuted by metrizable-implies-regular
    .refuted 4, -- 10110111110: refuted by metrizable-implies-regular
    .refuted 5, -- 01110111110: refuted by metrizable-implies-t2
    .refuted 11, -- 11110111110: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 2, -- 00001111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101111110: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101111110: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011111110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011111110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011111110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011111110: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111111110: refuted by metrizable-implies-regular
    .refuted 4, -- 10111111110: refuted by metrizable-implies-regular
    .refuted 5, -- 01111111110: refuted by metrizable-implies-t2
    .refuted 11, -- 11111111110: refuted by first-countable-implies-frechet-urysohn--frechet-urysohn-implies-sequential--sequential-countably-compact-implies-sequentially-compact
    .refuted 9, -- 00000000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10000000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01000000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11000000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00100000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10100000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01100000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11100000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00010000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10010000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01010000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11010000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00110000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10110000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01110000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11110000001: refuted by sequentially-compact-implies-countably-compact
    .refuted 6, -- 00001000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101000001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101000001: refuted by second-countable-implies-first-countable
    .refuted 7, -- 00011000001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10011000001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01011000001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11011000001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 00111000001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10111000001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01111000001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11111000001: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00000100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10000100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01000100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11000100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00100100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10100100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01100100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11100100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00010100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10010100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01010100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11010100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00110100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10110100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01110100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11110100001: refuted by sequentially-compact-implies-countably-compact
    .refuted 6, -- 00001100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101100001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101100001: refuted by second-countable-implies-first-countable
    .refuted 7, -- 00011100001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10011100001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01011100001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11011100001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 00111100001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10111100001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01111100001: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11111100001: refuted by second-countable-implies-lindelof
    .refuted 9, -- 00000010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10000010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01000010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11000010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00100010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10100010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01100010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11100010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00010010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10010010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01010010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11010010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00110010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10110010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01110010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11110010001: refuted by sequentially-compact-implies-countably-compact
    .refuted 6, -- 00001010001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001010001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001010001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001010001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101010001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101010001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101010001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101010001: refuted by second-countable-implies-first-countable
    .refuted 8, -- 00011010001: refuted by second-countable-implies-separable
    .refuted 8, -- 10011010001: refuted by second-countable-implies-separable
    .refuted 8, -- 01011010001: refuted by second-countable-implies-separable
    .refuted 8, -- 11011010001: refuted by second-countable-implies-separable
    .refuted 8, -- 00111010001: refuted by second-countable-implies-separable
    .refuted 8, -- 10111010001: refuted by second-countable-implies-separable
    .refuted 8, -- 01111010001: refuted by second-countable-implies-separable
    .refuted 8, -- 11111010001: refuted by second-countable-implies-separable
    .refuted 9, -- 00000110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10000110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01000110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11000110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00100110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10100110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01100110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11100110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00010110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10010110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01010110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11010110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00110110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10110110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01110110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11110110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 6, -- 00001110001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001110001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001110001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001110001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101110001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101110001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101110001: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101110001: refuted by second-countable-implies-first-countable
    .refuted 9, -- 00011110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10011110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01011110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11011110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 00111110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 10111110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 01111110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 9, -- 11111110001: refuted by sequentially-compact-implies-countably-compact
    .refuted 0, -- 00000001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111001001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111101001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111011001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111111001: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111111001: refuted by compact-implies-countably-compact
    .witness [1, 2, 3, 4, 5, 6, 7, 8, 14, 16, 17, 18], -- 00000000101: witness
    .witness [4, 5, 6, 7, 8, 16, 17, 18], -- 10000000101: witness
    .witness [1, 4, 5, 6, 7, 8, 17, 18], -- 01000000101: witness
    .witness [4, 5, 6, 7, 8, 17, 18], -- 11000000101: witness
    .witness [1, 2, 4, 5, 6, 7, 8, 14], -- 00100000101: witness
    .refuted 17, -- 10100000101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 6, 7, 8], -- 01100000101: witness
    .witness [4, 5, 6, 7, 8], -- 11100000101: witness
    .witness [1, 2, 3, 4, 6, 8, 14, 18], -- 00010000101: witness
    .refuted 18, -- 10010000101: refuted by first-countable-t2-countably-compact-implies-regular
    .witness [1, 4, 6, 8, 18], -- 01010000101: witness
    .witness [4, 6, 8, 18], -- 11010000101: witness
    .witness [1, 2, 4, 6, 8, 14], -- 00110000101: witness
    .refuted 17, -- 10110000101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 6, 8], -- 01110000101: witness
    .witness [4, 6, 8], -- 11110000101: witness
    .refuted 6, -- 00001000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101000101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101000101: refuted by second-countable-implies-first-countable
    .refuted 7, -- 00011000101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10011000101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01011000101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11011000101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 00111000101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10111000101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01111000101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11111000101: refuted by second-countable-implies-lindelof
    .witness [1, 2, 3, 4, 5, 7, 14, 16, 17], -- 00000100101: witness
    .witness [4, 5, 7, 16, 17], -- 10000100101: witness
    .witness [1, 4, 5, 7, 17], -- 01000100101: witness
    .witness [4, 5, 7, 17], -- 11000100101: witness
    .witness [1, 2, 4, 5, 7, 14], -- 00100100101: witness
    .refuted 17, -- 10100100101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 7], -- 01100100101: witness
    .witness [4, 5, 7], -- 11100100101: witness
    .witness [1, 2, 3, 4, 14], -- 00010100101: witness
    .refuted 18, -- 10010100101: refuted by first-countable-t2-countably-compact-implies-regular
    .open, -- 01010100101: open (separable-countably-compact-non-normal)
    .open, -- 11010100101: open (separable-countably-compact-non-normal)
    .witness [1, 2, 4, 14], -- 00110100101: witness
    .refuted 17, -- 10110100101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .open, -- 01110100101: open (nyikos-problem-1)
    .open, -- 11110100101: open (nyikos-problem-1)
    .refuted 6, -- 00001100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101100101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101100101: refuted by second-countable-implies-first-countable
    .refuted 7, -- 00011100101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10011100101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01011100101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11011100101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 00111100101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 10111100101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 01111100101: refuted by second-countable-implies-lindelof
    .refuted 7, -- 11111100101: refuted by second-countable-implies-lindelof
    .refuted 12, -- 00000010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10000010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01000010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11000010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00100010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10100010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01100010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11100010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00010010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10010010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01010010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11010010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00110010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10110010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01110010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11110010101: refuted by lindelof-countably-compact-implies-compact
    .refuted 6, -- 00001010101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001010101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001010101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001010101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101010101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101010101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101010101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101010101: refuted by second-countable-implies-first-countable
    .refuted 8, -- 00011010101: refuted by second-countable-implies-separable
    .refuted 8, -- 10011010101: refuted by second-countable-implies-separable
    .refuted 8, -- 01011010101: refuted by second-countable-implies-separable
    .refuted 8, -- 11011010101: refuted by second-countable-implies-separable
    .refuted 8, -- 00111010101: refuted by second-countable-implies-separable
    .refuted 8, -- 10111010101: refuted by second-countable-implies-separable
    .refuted 8, -- 01111010101: refuted by second-countable-implies-separable
    .refuted 8, -- 11111010101: refuted by second-countable-implies-separable
    .refuted 12, -- 00000110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10000110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01000110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11000110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00100110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10100110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01100110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11100110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00010110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10010110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01010110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11010110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00110110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10110110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01110110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11110110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 6, -- 00001110101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001110101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001110101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001110101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101110101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101110101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101110101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101110101: refuted by second-countable-implies-first-countable
    .refuted 12, -- 00011110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10011110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01011110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11011110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 00111110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 10111110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 01111110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 12, -- 11111110101: refuted by lindelof-countably-compact-implies-compact
    .refuted 1, -- 00000001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10000001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01000001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11000001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00100001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10100001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01100001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11100001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00010001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10010001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01010001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11010001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00110001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10110001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01110001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11110001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00001001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10001001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01001001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11001001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00101001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10101001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01101001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11101001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00011001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10011001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01011001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11011001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00111001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10111001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01111001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11111001101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00000101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10000101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01000101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11000101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00100101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10100101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01100101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11100101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00010101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10010101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01010101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11010101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00110101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10110101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01110101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11110101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00001101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10001101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01001101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11001101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00101101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10101101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01101101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11101101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00011101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10011101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01011101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11011101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00111101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10111101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01111101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11111101101: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .witness [1, 2, 3, 4, 5, 6], -- 00000011101: witness
    .refuted 10, -- 10000011101: refuted by compact-t2-implies-normal
    .refuted 15, -- 01000011101: refuted by regular-lindelof-implies-normal
    .refuted 10, -- 11000011101: refuted by compact-t2-implies-normal
    .witness [1, 2, 4, 5, 6], -- 00100011101: witness
    .refuted 17, -- 10100011101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5, 6], -- 01100011101: witness
    .witness [4, 5, 6], -- 11100011101: witness
    .witness [1, 2, 3, 4, 6], -- 00010011101: witness
    .refuted 10, -- 10010011101: refuted by compact-t2-implies-normal
    .refuted 15, -- 01010011101: refuted by regular-lindelof-implies-normal
    .refuted 10, -- 11010011101: refuted by compact-t2-implies-normal
    .witness [1, 2, 4, 6], -- 00110011101: witness
    .refuted 17, -- 10110011101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 6], -- 01110011101: witness
    .witness [4, 6], -- 11110011101: witness
    .refuted 6, -- 00001011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101011101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101011101: refuted by second-countable-implies-first-countable
    .refuted 8, -- 00011011101: refuted by second-countable-implies-separable
    .refuted 8, -- 10011011101: refuted by second-countable-implies-separable
    .refuted 8, -- 01011011101: refuted by second-countable-implies-separable
    .refuted 8, -- 11011011101: refuted by second-countable-implies-separable
    .refuted 8, -- 00111011101: refuted by second-countable-implies-separable
    .refuted 8, -- 10111011101: refuted by second-countable-implies-separable
    .refuted 8, -- 01111011101: refuted by second-countable-implies-separable
    .refuted 8, -- 11111011101: refuted by second-countable-implies-separable
    .witness [1, 2, 3, 4, 5], -- 00000111101: witness
    .refuted 10, -- 10000111101: refuted by compact-t2-implies-normal
    .refuted 15, -- 01000111101: refuted by regular-lindelof-implies-normal
    .refuted 10, -- 11000111101: refuted by compact-t2-implies-normal
    .witness [1, 2, 4, 5], -- 00100111101: witness
    .refuted 17, -- 10100111101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4, 5], -- 01100111101: witness
    .witness [4, 5], -- 11100111101: witness
    .witness [1, 2, 3, 4], -- 00010111101: witness
    .refuted 10, -- 10010111101: refuted by compact-t2-implies-normal
    .refuted 15, -- 01010111101: refuted by regular-lindelof-implies-normal
    .refuted 10, -- 11010111101: refuted by compact-t2-implies-normal
    .witness [1, 2, 4], -- 00110111101: witness
    .refuted 17, -- 10110111101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1, 4], -- 01110111101: witness
    .witness [4], -- 11110111101: witness
    .refuted 6, -- 00001111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10001111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01001111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11001111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 00101111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 10101111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 01101111101: refuted by second-countable-implies-first-countable
    .refuted 6, -- 11101111101: refuted by second-countable-implies-first-countable
    .witness [1, 2, 3], -- 00011111101: witness
    .refuted 10, -- 10011111101: refuted by compact-t2-implies-normal
    .refuted 15, -- 01011111101: refuted by regular-lindelof-implies-normal
    .refuted 10, -- 11011111101: refuted by compact-t2-implies-normal
    .witness [1, 2], -- 00111111101: witness
    .refuted 17, -- 10111111101: refuted by t2-implies-t1--t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    .witness [1], -- 01111111101: witness
    .refuted 19, -- 11111111101: refuted by regular-t2-second-countable-implies-metrizable
    .refuted 2, -- 00000000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100000011: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010000011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010000011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010000011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010000011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110000011: refuted by metrizable-implies-regular
    .refuted 4, -- 10110000011: refuted by metrizable-implies-regular
    .refuted 5, -- 01110000011: refuted by metrizable-implies-t2
    .refuted 9, -- 11110000011: refuted by sequentially-compact-implies-countably-compact
    .refuted 2, -- 00001000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101000011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101000011: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011000011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011000011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011000011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011000011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111000011: refuted by metrizable-implies-regular
    .refuted 4, -- 10111000011: refuted by metrizable-implies-regular
    .refuted 5, -- 01111000011: refuted by metrizable-implies-t2
    .refuted 7, -- 11111000011: refuted by second-countable-implies-lindelof
    .refuted 2, -- 00000100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100100011: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010100011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010100011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010100011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010100011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110100011: refuted by metrizable-implies-regular
    .refuted 4, -- 10110100011: refuted by metrizable-implies-regular
    .refuted 5, -- 01110100011: refuted by metrizable-implies-t2
    .refuted 9, -- 11110100011: refuted by sequentially-compact-implies-countably-compact
    .refuted 2, -- 00001100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101100011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101100011: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011100011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011100011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011100011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011100011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111100011: refuted by metrizable-implies-regular
    .refuted 4, -- 10111100011: refuted by metrizable-implies-regular
    .refuted 5, -- 01111100011: refuted by metrizable-implies-t2
    .refuted 7, -- 11111100011: refuted by second-countable-implies-lindelof
    .refuted 2, -- 00000010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100010011: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010010011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010010011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010010011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010010011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110010011: refuted by metrizable-implies-regular
    .refuted 4, -- 10110010011: refuted by metrizable-implies-regular
    .refuted 5, -- 01110010011: refuted by metrizable-implies-t2
    .refuted 9, -- 11110010011: refuted by sequentially-compact-implies-countably-compact
    .refuted 2, -- 00001010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101010011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101010011: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011010011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011010011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011010011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011010011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111010011: refuted by metrizable-implies-regular
    .refuted 4, -- 10111010011: refuted by metrizable-implies-regular
    .refuted 5, -- 01111010011: refuted by metrizable-implies-t2
    .refuted 8, -- 11111010011: refuted by second-countable-implies-separable
    .refuted 2, -- 00000110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100110011: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010110011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010110011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010110011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010110011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110110011: refuted by metrizable-implies-regular
    .refuted 4, -- 10110110011: refuted by metrizable-implies-regular
    .refuted 5, -- 01110110011: refuted by metrizable-implies-t2
    .refuted 9, -- 11110110011: refuted by sequentially-compact-implies-countably-compact
    .refuted 2, -- 00001110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101110011: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101110011: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011110011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011110011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011110011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011110011: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111110011: refuted by metrizable-implies-regular
    .refuted 4, -- 10111110011: refuted by metrizable-implies-regular
    .refuted 5, -- 01111110011: refuted by metrizable-implies-t2
    .refuted 9, -- 11111110011: refuted by sequentially-compact-implies-countably-compact
    .refuted 0, -- 00000001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111001011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111101011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111011011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00000111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10000111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01000111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11000111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00100111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10100111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01100111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11100111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00010111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10010111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01010111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11010111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00110111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10110111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01110111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11110111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00001111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10001111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01001111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11001111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00101111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10101111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01101111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11101111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00011111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10011111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01011111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11011111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 00111111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 10111111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 01111111011: refuted by compact-implies-countably-compact
    .refuted 0, -- 11111111011: refuted by compact-implies-countably-compact
    .refuted 2, -- 00000000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100000111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010000111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010000111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010000111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010000111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110000111: refuted by metrizable-implies-regular
    .refuted 4, -- 10110000111: refuted by metrizable-implies-regular
    .refuted 5, -- 01110000111: refuted by metrizable-implies-t2
    .refuted 14, -- 11110000111: refuted by metrizable-sequentially-compact-implies-compact
    .refuted 2, -- 00001000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101000111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101000111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011000111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011000111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011000111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011000111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111000111: refuted by metrizable-implies-regular
    .refuted 4, -- 10111000111: refuted by metrizable-implies-regular
    .refuted 5, -- 01111000111: refuted by metrizable-implies-t2
    .refuted 7, -- 11111000111: refuted by second-countable-implies-lindelof
    .refuted 2, -- 00000100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100100111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010100111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010100111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010100111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010100111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110100111: refuted by metrizable-implies-regular
    .refuted 4, -- 10110100111: refuted by metrizable-implies-regular
    .refuted 5, -- 01110100111: refuted by metrizable-implies-t2
    .refuted 14, -- 11110100111: refuted by metrizable-sequentially-compact-implies-compact
    .refuted 2, -- 00001100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101100111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101100111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011100111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011100111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011100111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011100111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111100111: refuted by metrizable-implies-regular
    .refuted 4, -- 10111100111: refuted by metrizable-implies-regular
    .refuted 5, -- 01111100111: refuted by metrizable-implies-t2
    .refuted 7, -- 11111100111: refuted by second-countable-implies-lindelof
    .refuted 2, -- 00000010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100010111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010010111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010010111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010010111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010010111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110010111: refuted by metrizable-implies-regular
    .refuted 4, -- 10110010111: refuted by metrizable-implies-regular
    .refuted 5, -- 01110010111: refuted by metrizable-implies-t2
    .refuted 12, -- 11110010111: refuted by lindelof-countably-compact-implies-compact
    .refuted 2, -- 00001010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101010111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101010111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011010111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011010111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011010111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011010111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111010111: refuted by metrizable-implies-regular
    .refuted 4, -- 10111010111: refuted by metrizable-implies-regular
    .refuted 5, -- 01111010111: refuted by metrizable-implies-t2
    .refuted 8, -- 11111010111: refuted by second-countable-implies-separable
    .refuted 2, -- 00000110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100110111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010110111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010110111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010110111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010110111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110110111: refuted by metrizable-implies-regular
    .refuted 4, -- 10110110111: refuted by metrizable-implies-regular
    .refuted 5, -- 01110110111: refuted by metrizable-implies-t2
    .refuted 12, -- 11110110111: refuted by lindelof-countably-compact-implies-compact
    .refuted 2, -- 00001110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101110111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101110111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011110111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011110111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011110111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011110111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111110111: refuted by metrizable-implies-regular
    .refuted 4, -- 10111110111: refuted by metrizable-implies-regular
    .refuted 5, -- 01111110111: refuted by metrizable-implies-t2
    .refuted 12, -- 11111110111: refuted by lindelof-countably-compact-implies-compact
    .refuted 1, -- 00000001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10000001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01000001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11000001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00100001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10100001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01100001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11100001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00010001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10010001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01010001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11010001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00110001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10110001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01110001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11110001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00001001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10001001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01001001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11001001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00101001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10101001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01101001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11101001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00011001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10011001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01011001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11011001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00111001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10111001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01111001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11111001111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00000101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10000101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01000101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11000101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00100101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10100101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01100101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11100101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00010101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10010101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01010101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11010101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00110101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10110101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01110101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11110101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00001101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10001101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01001101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11001101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00101101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10101101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01101101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11101101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00011101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10011101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01011101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11011101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 00111101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 10111101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 01111101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 1, -- 11111101111: refuted by compact-implies-sigma-compact--sigma-compact-implies-lindelof
    .refuted 2, -- 00000011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100011111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010011111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010011111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010011111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010011111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110011111: refuted by metrizable-implies-regular
    .refuted 4, -- 10110011111: refuted by metrizable-implies-regular
    .refuted 5, -- 01110011111: refuted by metrizable-implies-t2
    .refuted 13, -- 11110011111: refuted by lindelof-metrizable-implies-separable
    .refuted 2, -- 00001011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101011111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101011111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011011111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011011111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011011111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011011111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111011111: refuted by metrizable-implies-regular
    .refuted 4, -- 10111011111: refuted by metrizable-implies-regular
    .refuted 5, -- 01111011111: refuted by metrizable-implies-t2
    .refuted 8, -- 11111011111: refuted by second-countable-implies-separable
    .refuted 2, -- 00000111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10000111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01000111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11000111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00100111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10100111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01100111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11100111111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00010111111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10010111111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01010111111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11010111111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00110111111: refuted by metrizable-implies-regular
    .refuted 4, -- 10110111111: refuted by metrizable-implies-regular
    .refuted 5, -- 01110111111: refuted by metrizable-implies-t2
    .refuted 16, -- 11110111111: refuted by separable-metrizable-implies-second-countable
    .refuted 2, -- 00001111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10001111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01001111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11001111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 00101111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 10101111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 01101111111: refuted by metrizable-implies-first-countable
    .refuted 2, -- 11101111111: refuted by metrizable-implies-first-countable
    .refuted 3, -- 00011111111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 10011111111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 01011111111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 3, -- 11011111111: refuted by metrizable-implies-perfectly-normal--perfectly-normal-implies-completely-normal--completely-normal-implies-normal
    .refuted 4, -- 00111111111: refuted by metrizable-implies-regular
    .refuted 4, -- 10111111111: refuted by metrizable-implies-regular
    .refuted 5, -- 01111111111: refuted by metrizable-implies-t2
    .witness [0] -- 11111111111: witness
    ]

-- The Lean algorithm, with the open rows set aside, agrees with the Python one on every row
-- (`Row.all` lists the rows in Python's order, as the table of a study without open rows checks).
example : (Row.all 11).map (fun r ↦ (TopologyByExample.Slices.S5.data.solveExcept TopologyByExample.Slices.S5.openRows r).code TopologyByExample.Slices.S5.data) =
    s5Table := by
  decide +kernel

/-! ### The algorithm's correctness and completeness theorems -/

-- correctness: TopologyByExample.Slices.S5.solve_correct_library
example : ∃ B : Fin 19 → TopCat.{0}, ∀ r : Row 11,
    (TopologyByExample.Slices.S5.data.solveExcept TopologyByExample.Slices.S5.openRows r).Correct TopologyByExample.Slices.S5.data TopologyByExample.Slices.S5.openRows TopologyByExample.Slices.S5.prop B r :=
  ⟨_, fun r ↦ TopologyByExample.Slices.S5.solve_correct_library (r := r)⟩
-- completeness outside the open rows, in every universe: TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent
example : ∀ r : Row 11, r ∉ TopologyByExample.Slices.S5.openRows →
    ((∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S5.prop X r) ↔ TopologyByExample.Slices.S5.data.Consistent r) :=
  fun r hr ↦ TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent (r := r) hr
/-- info: 'TopologyByExample.Slices.S5.solve_correct_library' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.solve_correct_library
/-- info: 'TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent
-- the number of realised rows: TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_library
example : {r : Row 11 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S5.prop X r}.ncard ∈ Set.Icc 118 122 :=
  TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_library
/-- info: 'TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_library' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_library

/-! ### Results assuming axioms beyond ZFC -/

-- completeness assuming tower-number-aleph-one, except on the open rows TopologyByExample.Slices.S5.nonNormalOpenRows: TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_towerNumber
-- The rows it leaves out are the content's open rows with one of its 'except' combinations (in any order):
-- 01010100101
-- 11010100101
example : List.Perm (TopologyByExample.Slices.S5.nonNormalOpenRows.map Row.toList) [
    [false, true, false, true, false, true, false, false, true, false, true],
    [true, true, false, true, false, true, false, false, true, false, true]
    ] := by decide +kernel
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → ∀ r : Row 11, r ∉ TopologyByExample.Slices.S5.nonNormalOpenRows →
    ((∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S5.prop X r) ↔ TopologyByExample.Slices.S5.data.Consistent r) :=
  fun h₁ r hr ↦ TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_towerNumber h₁ (r := r) hr
/-- info: 'TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_towerNumber
-- the count assuming tower-number-aleph-one: TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_of_towerNumber
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → {r : Row 11 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S5.prop X r}.ncard ∈ Set.Icc 120 122 :=
  fun h₁ ↦ TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_of_towerNumber h₁
/-- info: 'TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_of_towerNumber
-- completeness assuming ch, except on the open rows TopologyByExample.Slices.S5.nonNormalOpenRows: TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_ch
-- The rows it leaves out are the content's open rows with one of its 'except' combinations (in any order):
-- 01010100101
-- 11010100101
example : List.Perm (TopologyByExample.Slices.S5.nonNormalOpenRows.map Row.toList) [
    [false, true, false, true, false, true, false, false, true, false, true],
    [true, true, false, true, false, true, false, false, true, false, true]
    ] := by decide +kernel
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → ∀ r : Row 11, r ∉ TopologyByExample.Slices.S5.nonNormalOpenRows →
    ((∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S5.prop X r) ↔ TopologyByExample.Slices.S5.data.Consistent r) :=
  fun h₁ r hr ↦ TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_ch h₁ (r := r) hr
/-- info: 'TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_ch

end S5

/-! ## Slice `s1`: Countability, metrizability and the Hausdorff property -/

section S1

/-! ### Properties, in slice order -/

-- 0: first-countable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S1.prop 0).Holds X ↔ FirstCountableTopology X := Iff.rfl
-- 1: second-countable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S1.prop 1).Holds X ↔ SecondCountableTopology X := Iff.rfl
-- 2: separable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S1.prop 2).Holds X ↔ TopologicalSpace.SeparableSpace X := Iff.rfl
-- 3: lindelof
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S1.prop 3).Holds X ↔ LindelofSpace X := Iff.rfl
-- 4: metrizable
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S1.prop 4).Holds X ↔ TopologicalSpace.MetrizableSpace X := Iff.rfl
-- 5: t2
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S1.prop 5).Holds X ↔ T2Space X := Iff.rfl

/-! ### Clauses, in priority order -/

example : TopologyByExample.Slices.S1.data.clauses = [
    ⟨[4], some 0⟩, -- 0: metrizable-implies-first-countable
    ⟨[4], some 5⟩, -- 1: metrizable-implies-t2
    ⟨[1], some 0⟩, -- 2: second-countable-implies-first-countable
    ⟨[1], some 3⟩, -- 3: second-countable-implies-lindelof
    ⟨[1], some 2⟩, -- 4: second-countable-implies-separable
    ⟨[4, 3], some 2⟩, -- 5: lindelof-metrizable-implies-separable
    ⟨[4, 2], some 1⟩ -- 6: separable-metrizable-implies-second-countable
    ] := by decide

/-! ### Base rows, in the order of `base_spaces` -/

-- 0: one-point-space (111111)
example : (TopologyByExample.Slices.S1.data.baseRow 0).toList = [true, true, true, true, true, true] := by decide
-- 1: sierpinski-space (111100)
example : (TopologyByExample.Slices.S1.data.baseRow 1).toList = [true, true, true, true, false, false] := by decide
-- 2: discrete-reals (100011)
example : (TopologyByExample.Slices.S1.data.baseRow 2).toList = [true, false, false, false, true, true] := by decide
-- 3: k-topology (111101)
example : (TopologyByExample.Slices.S1.data.baseRow 3).toList = [true, true, true, true, false, true] := by decide
-- 4: sorgenfrey-line (101101)
example : (TopologyByExample.Slices.S1.data.baseRow 4).toList = [true, false, true, true, false, true] := by decide
-- 5: sorgenfrey-plane (101001)
example : (TopologyByExample.Slices.S1.data.baseRow 5).toList = [true, false, true, false, false, true] := by decide
-- 6: lexicographic-square (100101)
example : (TopologyByExample.Slices.S1.data.baseRow 6).toList = [true, false, false, true, false, true] := by decide
-- 7: arens-fort-space (001101)
example : (TopologyByExample.Slices.S1.data.baseRow 7).toList = [false, false, true, true, false, true] := by decide
-- top space: one-point-space
example : TopologyByExample.Slices.S1.data.top = 0 := rfl

/-! ### The Python algorithm's result on every row -/

/-- The result of the Python `decide` on every row of `s1`, in Python's row order. -/
def s1Table : List (Row 6 × Outcome 6 8) := [
    (![false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7))), -- 000000: witness
    (![true, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6))), -- 100000: witness
    (![false, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 010000: refuted by second-countable-implies-first-countable
    (![true, true, false, false, false, false], .refuted ⟨[1], some 3⟩), -- 110000: refuted by second-countable-implies-lindelof
    (![false, false, true, false, false, false], .witness (.node (.node (.node (.node (.base 1) (.base 3)) (.base 4)) (.base 5)) (.base 7))), -- 001000: witness
    (![true, false, true, false, false, false], .witness (.node (.node (.node (.base 1) (.base 3)) (.base 4)) (.base 5))), -- 101000: witness
    (![false, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 011000: refuted by second-countable-implies-first-countable
    (![true, true, true, false, false, false], .refuted ⟨[1], some 3⟩), -- 111000: refuted by second-countable-implies-lindelof
    (![false, false, false, true, false, false], .witness (.node (.node (.node (.node (.base 1) (.base 3)) (.base 4)) (.base 6)) (.base 7))), -- 000100: witness
    (![true, false, false, true, false, false], .witness (.node (.node (.node (.base 1) (.base 3)) (.base 4)) (.base 6))), -- 100100: witness
    (![false, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 010100: refuted by second-countable-implies-first-countable
    (![true, true, false, true, false, false], .refuted ⟨[1], some 2⟩), -- 110100: refuted by second-countable-implies-separable
    (![false, false, true, true, false, false], .witness (.node (.node (.node (.base 1) (.base 3)) (.base 4)) (.base 7))), -- 001100: witness
    (![true, false, true, true, false, false], .witness (.node (.node (.base 1) (.base 3)) (.base 4))), -- 101100: witness
    (![false, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 011100: refuted by second-countable-implies-first-countable
    (![true, true, true, true, false, false], .witness (.node (.base 1) (.base 3))), -- 111100: witness
    (![false, false, false, false, true, false], .refuted ⟨[4], some 0⟩), -- 000010: refuted by metrizable-implies-first-countable
    (![true, false, false, false, true, false], .refuted ⟨[4], some 5⟩), -- 100010: refuted by metrizable-implies-t2
    (![false, true, false, false, true, false], .refuted ⟨[4], some 0⟩), -- 010010: refuted by metrizable-implies-first-countable
    (![true, true, false, false, true, false], .refuted ⟨[4], some 5⟩), -- 110010: refuted by metrizable-implies-t2
    (![false, false, true, false, true, false], .refuted ⟨[4], some 0⟩), -- 001010: refuted by metrizable-implies-first-countable
    (![true, false, true, false, true, false], .refuted ⟨[4], some 5⟩), -- 101010: refuted by metrizable-implies-t2
    (![false, true, true, false, true, false], .refuted ⟨[4], some 0⟩), -- 011010: refuted by metrizable-implies-first-countable
    (![true, true, true, false, true, false], .refuted ⟨[4], some 5⟩), -- 111010: refuted by metrizable-implies-t2
    (![false, false, false, true, true, false], .refuted ⟨[4], some 0⟩), -- 000110: refuted by metrizable-implies-first-countable
    (![true, false, false, true, true, false], .refuted ⟨[4], some 5⟩), -- 100110: refuted by metrizable-implies-t2
    (![false, true, false, true, true, false], .refuted ⟨[4], some 0⟩), -- 010110: refuted by metrizable-implies-first-countable
    (![true, true, false, true, true, false], .refuted ⟨[4], some 5⟩), -- 110110: refuted by metrizable-implies-t2
    (![false, false, true, true, true, false], .refuted ⟨[4], some 0⟩), -- 001110: refuted by metrizable-implies-first-countable
    (![true, false, true, true, true, false], .refuted ⟨[4], some 5⟩), -- 101110: refuted by metrizable-implies-t2
    (![false, true, true, true, true, false], .refuted ⟨[4], some 0⟩), -- 011110: refuted by metrizable-implies-first-countable
    (![true, true, true, true, true, false], .refuted ⟨[4], some 5⟩), -- 111110: refuted by metrizable-implies-t2
    (![false, false, false, false, false, true], .witness (.node (.node (.node (.node (.node (.base 2) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7))), -- 000001: witness
    (![true, false, false, false, false, true], .witness (.node (.node (.node (.node (.base 2) (.base 3)) (.base 4)) (.base 5)) (.base 6))), -- 100001: witness
    (![false, true, false, false, false, true], .refuted ⟨[1], some 0⟩), -- 010001: refuted by second-countable-implies-first-countable
    (![true, true, false, false, false, true], .refuted ⟨[1], some 3⟩), -- 110001: refuted by second-countable-implies-lindelof
    (![false, false, true, false, false, true], .witness (.node (.node (.node (.base 3) (.base 4)) (.base 5)) (.base 7))), -- 001001: witness
    (![true, false, true, false, false, true], .witness (.node (.node (.base 3) (.base 4)) (.base 5))), -- 101001: witness
    (![false, true, true, false, false, true], .refuted ⟨[1], some 0⟩), -- 011001: refuted by second-countable-implies-first-countable
    (![true, true, true, false, false, true], .refuted ⟨[1], some 3⟩), -- 111001: refuted by second-countable-implies-lindelof
    (![false, false, false, true, false, true], .witness (.node (.node (.node (.base 3) (.base 4)) (.base 6)) (.base 7))), -- 000101: witness
    (![true, false, false, true, false, true], .witness (.node (.node (.base 3) (.base 4)) (.base 6))), -- 100101: witness
    (![false, true, false, true, false, true], .refuted ⟨[1], some 0⟩), -- 010101: refuted by second-countable-implies-first-countable
    (![true, true, false, true, false, true], .refuted ⟨[1], some 2⟩), -- 110101: refuted by second-countable-implies-separable
    (![false, false, true, true, false, true], .witness (.node (.node (.base 3) (.base 4)) (.base 7))), -- 001101: witness
    (![true, false, true, true, false, true], .witness (.node (.base 3) (.base 4))), -- 101101: witness
    (![false, true, true, true, false, true], .refuted ⟨[1], some 0⟩), -- 011101: refuted by second-countable-implies-first-countable
    (![true, true, true, true, false, true], .witness (.base 3)), -- 111101: witness
    (![false, false, false, false, true, true], .refuted ⟨[4], some 0⟩), -- 000011: refuted by metrizable-implies-first-countable
    (![true, false, false, false, true, true], .witness (.base 2)), -- 100011: witness
    (![false, true, false, false, true, true], .refuted ⟨[4], some 0⟩), -- 010011: refuted by metrizable-implies-first-countable
    (![true, true, false, false, true, true], .refuted ⟨[1], some 3⟩), -- 110011: refuted by second-countable-implies-lindelof
    (![false, false, true, false, true, true], .refuted ⟨[4], some 0⟩), -- 001011: refuted by metrizable-implies-first-countable
    (![true, false, true, false, true, true], .refuted ⟨[4, 2], some 1⟩), -- 101011: refuted by separable-metrizable-implies-second-countable
    (![false, true, true, false, true, true], .refuted ⟨[4], some 0⟩), -- 011011: refuted by metrizable-implies-first-countable
    (![true, true, true, false, true, true], .refuted ⟨[1], some 3⟩), -- 111011: refuted by second-countable-implies-lindelof
    (![false, false, false, true, true, true], .refuted ⟨[4], some 0⟩), -- 000111: refuted by metrizable-implies-first-countable
    (![true, false, false, true, true, true], .refuted ⟨[4, 3], some 2⟩), -- 100111: refuted by lindelof-metrizable-implies-separable
    (![false, true, false, true, true, true], .refuted ⟨[4], some 0⟩), -- 010111: refuted by metrizable-implies-first-countable
    (![true, true, false, true, true, true], .refuted ⟨[1], some 2⟩), -- 110111: refuted by second-countable-implies-separable
    (![false, false, true, true, true, true], .refuted ⟨[4], some 0⟩), -- 001111: refuted by metrizable-implies-first-countable
    (![true, false, true, true, true, true], .refuted ⟨[4, 2], some 1⟩), -- 101111: refuted by separable-metrizable-implies-second-countable
    (![false, true, true, true, true, true], .refuted ⟨[4], some 0⟩), -- 011111: refuted by metrizable-implies-first-countable
    (![true, true, true, true, true, true], .witness (.base 0)) -- 111111: witness
    ]

-- The table lists every row exactly once, in the order of `Row.all`.
example : s1Table.map (·.1.toList) = (Row.all 6).map Row.toList := by
  decide +kernel
-- The Lean algorithm agrees with the Python one on every row.
example : s1Table.all (fun e ↦ TopologyByExample.Slices.S1.data.solve e.1 == e.2) = true := by
  decide +kernel

/-! ### The algorithm's correctness and completeness theorems -/

-- correctness: TopologyByExample.Slices.S1.solve_correct_library
example : ∃ B : Fin 8 → TopCat.{0}, ∀ r : Row 6,
    (TopologyByExample.Slices.S1.data.solve r).Correct TopologyByExample.Slices.S1.data TopologyByExample.Slices.S1.prop B r :=
  ⟨_, fun r ↦ TopologyByExample.Slices.S1.solve_correct_library r⟩
-- completeness, in every universe: TopologyByExample.Slices.S1.exists_topCat_realises_iff_consistent
example : ∀ r : Row 6, (∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S1.prop X r) ↔ TopologyByExample.Slices.S1.data.Consistent r :=
  fun r ↦ TopologyByExample.Slices.S1.exists_topCat_realises_iff_consistent r
/-- info: 'TopologyByExample.Slices.S1.solve_correct_library' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S1.solve_correct_library
/-- info: 'TopologyByExample.Slices.S1.exists_topCat_realises_iff_consistent' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S1.exists_topCat_realises_iff_consistent
-- the number of realised rows: TopologyByExample.Slices.S1.ncard_setOf_realisable
example : {r : Row 6 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S1.prop X r}.ncard = 20 :=
  TopologyByExample.Slices.S1.ncard_setOf_realisable
/-- info: 'TopologyByExample.Slices.S1.ncard_setOf_realisable' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S1.ncard_setOf_realisable

end S1

/-! ## Slice `separation`: Separation axioms -/

section S4

/-! ### Properties, in slice order -/

-- 0: t0
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 0).Holds X ↔ T0Space X := Iff.rfl
-- 1: t1
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 1).Holds X ↔ T1Space X := Iff.rfl
-- 2: t2
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 2).Holds X ↔ T2Space X := Iff.rfl
-- 3: urysohn
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 3).Holds X ↔ T25Space X := Iff.rfl
-- 4: regular
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 4).Holds X ↔ RegularSpace X := Iff.rfl
-- 5: completely-regular
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 5).Holds X ↔ CompletelyRegularSpace X := Iff.rfl
-- 6: normal
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 6).Holds X ↔ NormalSpace X := Iff.rfl
-- 7: completely-normal
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 7).Holds X ↔ CompletelyNormalSpace X := Iff.rfl
-- 8: perfectly-normal
example (X : Type u) [TopologicalSpace X] : (TopologyByExample.Slices.S4.prop 8).Holds X ↔ PerfectlyNormalSpace X := Iff.rfl

/-! ### Clauses, in priority order -/

example : TopologyByExample.Slices.S4.data.clauses = [
    ⟨[7], some 6⟩, -- 0: completely-normal-implies-normal
    ⟨[5], some 4⟩, -- 1: completely-regular-implies-regular
    ⟨[8], some 7⟩, -- 2: perfectly-normal-implies-completely-normal
    ⟨[8], some 5⟩, -- 3: perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    ⟨[1], some 0⟩, -- 4: t1-implies-t0
    ⟨[2], some 1⟩, -- 5: t2-implies-t1
    ⟨[3], some 2⟩, -- 6: urysohn-implies-t2
    ⟨[4, 6], some 5⟩, -- 7: regular-implies-r0--normal-r0-implies-completely-regular
    ⟨[0, 4], some 3⟩, -- 8: t0-regular-implies-urysohn
    ⟨[1, 6], some 4⟩ -- 9: t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    ] := by decide

/-! ### Base rows, in the order of `base_spaces` -/

-- 0: one-point-space (111111111)
example : (TopologyByExample.Slices.S4.data.baseRow 0).toList = [true, true, true, true, true, true, true, true, true] := by decide
-- 1: omega-one (111111110)
example : (TopologyByExample.Slices.S4.data.baseRow 1).toList = [true, true, true, true, true, true, true, true, false] := by decide
-- 2: rational-sequence-compactification (111111100)
example : (TopologyByExample.Slices.S4.data.baseRow 2).toList = [true, true, true, true, true, true, true, false, false] := by decide
-- 3: rational-sequence-topology (111111000)
example : (TopologyByExample.Slices.S4.data.baseRow 3).toList = [true, true, true, true, true, true, false, false, false] := by decide
-- 4: mysior-space (111110000)
example : (TopologyByExample.Slices.S4.data.baseRow 4).toList = [true, true, true, true, true, false, false, false, false] := by decide
-- 5: k-topology (111100000)
example : (TopologyByExample.Slices.S4.data.baseRow 5).toList = [true, true, true, true, false, false, false, false, false] := by decide
-- 6: non-urysohn-space (111000000)
example : (TopologyByExample.Slices.S4.data.baseRow 6).toList = [true, true, true, false, false, false, false, false, false] := by decide
-- 7: cofinite-naturals (110000000)
example : (TopologyByExample.Slices.S4.data.baseRow 7).toList = [true, true, false, false, false, false, false, false, false] := by decide
-- 8: sierpinski-space (100000110)
example : (TopologyByExample.Slices.S4.data.baseRow 8).toList = [true, false, false, false, false, false, true, true, false] := by decide
-- 9: indiscrete-pair (000011111)
example : (TopologyByExample.Slices.S4.data.baseRow 9).toList = [false, false, false, false, true, true, true, true, true] := by decide
-- top space: one-point-space
example : TopologyByExample.Slices.S4.data.top = 0 := rfl

/-! ### The Python algorithm's result on every row -/

/-- The result of the Python `decide` on every row of `separation`, in Python's row order. -/
def s4Table : List (Row 9 × Outcome 9 10) := [
    (![false, false, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7)) (.base 8)) (.base 9))), -- 000000000: witness
    (![true, false, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7)) (.base 8))), -- 100000000: witness
    (![false, true, false, false, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 010000000: refuted by t1-implies-t0
    (![true, true, false, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6)) (.base 7))), -- 110000000: witness
    (![false, false, true, false, false, false, false, false, false], .refuted ⟨[2], some 1⟩), -- 001000000: refuted by t2-implies-t1
    (![true, false, true, false, false, false, false, false, false], .refuted ⟨[2], some 1⟩), -- 101000000: refuted by t2-implies-t1
    (![false, true, true, false, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 011000000: refuted by t1-implies-t0
    (![true, true, true, false, false, false, false, false, false], .witness (.node (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5)) (.base 6))), -- 111000000: witness
    (![false, false, false, true, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 000100000: refuted by urysohn-implies-t2
    (![true, false, false, true, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 100100000: refuted by urysohn-implies-t2
    (![false, true, false, true, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 010100000: refuted by t1-implies-t0
    (![true, true, false, true, false, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 110100000: refuted by urysohn-implies-t2
    (![false, false, true, true, false, false, false, false, false], .refuted ⟨[2], some 1⟩), -- 001100000: refuted by t2-implies-t1
    (![true, false, true, true, false, false, false, false, false], .refuted ⟨[2], some 1⟩), -- 101100000: refuted by t2-implies-t1
    (![false, true, true, true, false, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 011100000: refuted by t1-implies-t0
    (![true, true, true, true, false, false, false, false, false], .witness (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 5))), -- 111100000: witness
    (![false, false, false, false, true, false, false, false, false], .witness (.node (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4)) (.base 9))), -- 000010000: witness
    (![true, false, false, false, true, false, false, false, false], .refuted ⟨[0, 4], some 3⟩), -- 100010000: refuted by t0-regular-implies-urysohn
    (![false, true, false, false, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 010010000: refuted by t1-implies-t0
    (![true, true, false, false, true, false, false, false, false], .refuted ⟨[0, 4], some 3⟩), -- 110010000: refuted by t0-regular-implies-urysohn
    (![false, false, true, false, true, false, false, false, false], .refuted ⟨[2], some 1⟩), -- 001010000: refuted by t2-implies-t1
    (![true, false, true, false, true, false, false, false, false], .refuted ⟨[2], some 1⟩), -- 101010000: refuted by t2-implies-t1
    (![false, true, true, false, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 011010000: refuted by t1-implies-t0
    (![true, true, true, false, true, false, false, false, false], .refuted ⟨[0, 4], some 3⟩), -- 111010000: refuted by t0-regular-implies-urysohn
    (![false, false, false, true, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 000110000: refuted by urysohn-implies-t2
    (![true, false, false, true, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 100110000: refuted by urysohn-implies-t2
    (![false, true, false, true, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 010110000: refuted by t1-implies-t0
    (![true, true, false, true, true, false, false, false, false], .refuted ⟨[3], some 2⟩), -- 110110000: refuted by urysohn-implies-t2
    (![false, false, true, true, true, false, false, false, false], .refuted ⟨[2], some 1⟩), -- 001110000: refuted by t2-implies-t1
    (![true, false, true, true, true, false, false, false, false], .refuted ⟨[2], some 1⟩), -- 101110000: refuted by t2-implies-t1
    (![false, true, true, true, true, false, false, false, false], .refuted ⟨[1], some 0⟩), -- 011110000: refuted by t1-implies-t0
    (![true, true, true, true, true, false, false, false, false], .witness (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 4))), -- 111110000: witness
    (![false, false, false, false, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 000001000: refuted by completely-regular-implies-regular
    (![true, false, false, false, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 100001000: refuted by completely-regular-implies-regular
    (![false, true, false, false, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 010001000: refuted by completely-regular-implies-regular
    (![true, true, false, false, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 110001000: refuted by completely-regular-implies-regular
    (![false, false, true, false, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 001001000: refuted by completely-regular-implies-regular
    (![true, false, true, false, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 101001000: refuted by completely-regular-implies-regular
    (![false, true, true, false, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 011001000: refuted by completely-regular-implies-regular
    (![true, true, true, false, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 111001000: refuted by completely-regular-implies-regular
    (![false, false, false, true, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 000101000: refuted by completely-regular-implies-regular
    (![true, false, false, true, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 100101000: refuted by completely-regular-implies-regular
    (![false, true, false, true, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 010101000: refuted by completely-regular-implies-regular
    (![true, true, false, true, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 110101000: refuted by completely-regular-implies-regular
    (![false, false, true, true, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 001101000: refuted by completely-regular-implies-regular
    (![true, false, true, true, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 101101000: refuted by completely-regular-implies-regular
    (![false, true, true, true, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 011101000: refuted by completely-regular-implies-regular
    (![true, true, true, true, false, true, false, false, false], .refuted ⟨[5], some 4⟩), -- 111101000: refuted by completely-regular-implies-regular
    (![false, false, false, false, true, true, false, false, false], .witness (.node (.node (.node (.base 1) (.base 2)) (.base 3)) (.base 9))), -- 000011000: witness
    (![true, false, false, false, true, true, false, false, false], .refuted ⟨[0, 4], some 3⟩), -- 100011000: refuted by t0-regular-implies-urysohn
    (![false, true, false, false, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 010011000: refuted by t1-implies-t0
    (![true, true, false, false, true, true, false, false, false], .refuted ⟨[0, 4], some 3⟩), -- 110011000: refuted by t0-regular-implies-urysohn
    (![false, false, true, false, true, true, false, false, false], .refuted ⟨[2], some 1⟩), -- 001011000: refuted by t2-implies-t1
    (![true, false, true, false, true, true, false, false, false], .refuted ⟨[2], some 1⟩), -- 101011000: refuted by t2-implies-t1
    (![false, true, true, false, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 011011000: refuted by t1-implies-t0
    (![true, true, true, false, true, true, false, false, false], .refuted ⟨[0, 4], some 3⟩), -- 111011000: refuted by t0-regular-implies-urysohn
    (![false, false, false, true, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 000111000: refuted by urysohn-implies-t2
    (![true, false, false, true, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 100111000: refuted by urysohn-implies-t2
    (![false, true, false, true, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 010111000: refuted by t1-implies-t0
    (![true, true, false, true, true, true, false, false, false], .refuted ⟨[3], some 2⟩), -- 110111000: refuted by urysohn-implies-t2
    (![false, false, true, true, true, true, false, false, false], .refuted ⟨[2], some 1⟩), -- 001111000: refuted by t2-implies-t1
    (![true, false, true, true, true, true, false, false, false], .refuted ⟨[2], some 1⟩), -- 101111000: refuted by t2-implies-t1
    (![false, true, true, true, true, true, false, false, false], .refuted ⟨[1], some 0⟩), -- 011111000: refuted by t1-implies-t0
    (![true, true, true, true, true, true, false, false, false], .witness (.node (.node (.base 1) (.base 2)) (.base 3))), -- 111111000: witness
    (![false, false, false, false, false, false, true, false, false], .witness (.node (.node (.node (.base 1) (.base 2)) (.base 8)) (.base 9))), -- 000000100: witness
    (![true, false, false, false, false, false, true, false, false], .witness (.node (.node (.base 1) (.base 2)) (.base 8))), -- 100000100: witness
    (![false, true, false, false, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 010000100: refuted by t1-implies-t0
    (![true, true, false, false, false, false, true, false, false], .refuted ⟨[1, 6], some 4⟩), -- 110000100: refuted by t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    (![false, false, true, false, false, false, true, false, false], .refuted ⟨[2], some 1⟩), -- 001000100: refuted by t2-implies-t1
    (![true, false, true, false, false, false, true, false, false], .refuted ⟨[2], some 1⟩), -- 101000100: refuted by t2-implies-t1
    (![false, true, true, false, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 011000100: refuted by t1-implies-t0
    (![true, true, true, false, false, false, true, false, false], .refuted ⟨[1, 6], some 4⟩), -- 111000100: refuted by t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    (![false, false, false, true, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 000100100: refuted by urysohn-implies-t2
    (![true, false, false, true, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 100100100: refuted by urysohn-implies-t2
    (![false, true, false, true, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 010100100: refuted by t1-implies-t0
    (![true, true, false, true, false, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 110100100: refuted by urysohn-implies-t2
    (![false, false, true, true, false, false, true, false, false], .refuted ⟨[2], some 1⟩), -- 001100100: refuted by t2-implies-t1
    (![true, false, true, true, false, false, true, false, false], .refuted ⟨[2], some 1⟩), -- 101100100: refuted by t2-implies-t1
    (![false, true, true, true, false, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 011100100: refuted by t1-implies-t0
    (![true, true, true, true, false, false, true, false, false], .refuted ⟨[1, 6], some 4⟩), -- 111100100: refuted by t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    (![false, false, false, false, true, false, true, false, false], .refuted ⟨[4, 6], some 5⟩), -- 000010100: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![true, false, false, false, true, false, true, false, false], .refuted ⟨[4, 6], some 5⟩), -- 100010100: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![false, true, false, false, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 010010100: refuted by t1-implies-t0
    (![true, true, false, false, true, false, true, false, false], .refuted ⟨[4, 6], some 5⟩), -- 110010100: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![false, false, true, false, true, false, true, false, false], .refuted ⟨[2], some 1⟩), -- 001010100: refuted by t2-implies-t1
    (![true, false, true, false, true, false, true, false, false], .refuted ⟨[2], some 1⟩), -- 101010100: refuted by t2-implies-t1
    (![false, true, true, false, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 011010100: refuted by t1-implies-t0
    (![true, true, true, false, true, false, true, false, false], .refuted ⟨[4, 6], some 5⟩), -- 111010100: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![false, false, false, true, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 000110100: refuted by urysohn-implies-t2
    (![true, false, false, true, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 100110100: refuted by urysohn-implies-t2
    (![false, true, false, true, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 010110100: refuted by t1-implies-t0
    (![true, true, false, true, true, false, true, false, false], .refuted ⟨[3], some 2⟩), -- 110110100: refuted by urysohn-implies-t2
    (![false, false, true, true, true, false, true, false, false], .refuted ⟨[2], some 1⟩), -- 001110100: refuted by t2-implies-t1
    (![true, false, true, true, true, false, true, false, false], .refuted ⟨[2], some 1⟩), -- 101110100: refuted by t2-implies-t1
    (![false, true, true, true, true, false, true, false, false], .refuted ⟨[1], some 0⟩), -- 011110100: refuted by t1-implies-t0
    (![true, true, true, true, true, false, true, false, false], .refuted ⟨[4, 6], some 5⟩), -- 111110100: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![false, false, false, false, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 000001100: refuted by completely-regular-implies-regular
    (![true, false, false, false, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 100001100: refuted by completely-regular-implies-regular
    (![false, true, false, false, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 010001100: refuted by completely-regular-implies-regular
    (![true, true, false, false, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 110001100: refuted by completely-regular-implies-regular
    (![false, false, true, false, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 001001100: refuted by completely-regular-implies-regular
    (![true, false, true, false, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 101001100: refuted by completely-regular-implies-regular
    (![false, true, true, false, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 011001100: refuted by completely-regular-implies-regular
    (![true, true, true, false, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 111001100: refuted by completely-regular-implies-regular
    (![false, false, false, true, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 000101100: refuted by completely-regular-implies-regular
    (![true, false, false, true, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 100101100: refuted by completely-regular-implies-regular
    (![false, true, false, true, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 010101100: refuted by completely-regular-implies-regular
    (![true, true, false, true, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 110101100: refuted by completely-regular-implies-regular
    (![false, false, true, true, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 001101100: refuted by completely-regular-implies-regular
    (![true, false, true, true, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 101101100: refuted by completely-regular-implies-regular
    (![false, true, true, true, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 011101100: refuted by completely-regular-implies-regular
    (![true, true, true, true, false, true, true, false, false], .refuted ⟨[5], some 4⟩), -- 111101100: refuted by completely-regular-implies-regular
    (![false, false, false, false, true, true, true, false, false], .witness (.node (.node (.base 1) (.base 2)) (.base 9))), -- 000011100: witness
    (![true, false, false, false, true, true, true, false, false], .refuted ⟨[0, 4], some 3⟩), -- 100011100: refuted by t0-regular-implies-urysohn
    (![false, true, false, false, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 010011100: refuted by t1-implies-t0
    (![true, true, false, false, true, true, true, false, false], .refuted ⟨[0, 4], some 3⟩), -- 110011100: refuted by t0-regular-implies-urysohn
    (![false, false, true, false, true, true, true, false, false], .refuted ⟨[2], some 1⟩), -- 001011100: refuted by t2-implies-t1
    (![true, false, true, false, true, true, true, false, false], .refuted ⟨[2], some 1⟩), -- 101011100: refuted by t2-implies-t1
    (![false, true, true, false, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 011011100: refuted by t1-implies-t0
    (![true, true, true, false, true, true, true, false, false], .refuted ⟨[0, 4], some 3⟩), -- 111011100: refuted by t0-regular-implies-urysohn
    (![false, false, false, true, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 000111100: refuted by urysohn-implies-t2
    (![true, false, false, true, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 100111100: refuted by urysohn-implies-t2
    (![false, true, false, true, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 010111100: refuted by t1-implies-t0
    (![true, true, false, true, true, true, true, false, false], .refuted ⟨[3], some 2⟩), -- 110111100: refuted by urysohn-implies-t2
    (![false, false, true, true, true, true, true, false, false], .refuted ⟨[2], some 1⟩), -- 001111100: refuted by t2-implies-t1
    (![true, false, true, true, true, true, true, false, false], .refuted ⟨[2], some 1⟩), -- 101111100: refuted by t2-implies-t1
    (![false, true, true, true, true, true, true, false, false], .refuted ⟨[1], some 0⟩), -- 011111100: refuted by t1-implies-t0
    (![true, true, true, true, true, true, true, false, false], .witness (.node (.base 1) (.base 2))), -- 111111100: witness
    (![false, false, false, false, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 000000010: refuted by completely-normal-implies-normal
    (![true, false, false, false, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 100000010: refuted by completely-normal-implies-normal
    (![false, true, false, false, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 010000010: refuted by completely-normal-implies-normal
    (![true, true, false, false, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 110000010: refuted by completely-normal-implies-normal
    (![false, false, true, false, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 001000010: refuted by completely-normal-implies-normal
    (![true, false, true, false, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 101000010: refuted by completely-normal-implies-normal
    (![false, true, true, false, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 011000010: refuted by completely-normal-implies-normal
    (![true, true, true, false, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 111000010: refuted by completely-normal-implies-normal
    (![false, false, false, true, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 000100010: refuted by completely-normal-implies-normal
    (![true, false, false, true, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 100100010: refuted by completely-normal-implies-normal
    (![false, true, false, true, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 010100010: refuted by completely-normal-implies-normal
    (![true, true, false, true, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 110100010: refuted by completely-normal-implies-normal
    (![false, false, true, true, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 001100010: refuted by completely-normal-implies-normal
    (![true, false, true, true, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 101100010: refuted by completely-normal-implies-normal
    (![false, true, true, true, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 011100010: refuted by completely-normal-implies-normal
    (![true, true, true, true, false, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 111100010: refuted by completely-normal-implies-normal
    (![false, false, false, false, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 000010010: refuted by completely-normal-implies-normal
    (![true, false, false, false, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 100010010: refuted by completely-normal-implies-normal
    (![false, true, false, false, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 010010010: refuted by completely-normal-implies-normal
    (![true, true, false, false, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 110010010: refuted by completely-normal-implies-normal
    (![false, false, true, false, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 001010010: refuted by completely-normal-implies-normal
    (![true, false, true, false, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 101010010: refuted by completely-normal-implies-normal
    (![false, true, true, false, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 011010010: refuted by completely-normal-implies-normal
    (![true, true, true, false, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 111010010: refuted by completely-normal-implies-normal
    (![false, false, false, true, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 000110010: refuted by completely-normal-implies-normal
    (![true, false, false, true, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 100110010: refuted by completely-normal-implies-normal
    (![false, true, false, true, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 010110010: refuted by completely-normal-implies-normal
    (![true, true, false, true, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 110110010: refuted by completely-normal-implies-normal
    (![false, false, true, true, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 001110010: refuted by completely-normal-implies-normal
    (![true, false, true, true, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 101110010: refuted by completely-normal-implies-normal
    (![false, true, true, true, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 011110010: refuted by completely-normal-implies-normal
    (![true, true, true, true, true, false, false, true, false], .refuted ⟨[7], some 6⟩), -- 111110010: refuted by completely-normal-implies-normal
    (![false, false, false, false, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 000001010: refuted by completely-normal-implies-normal
    (![true, false, false, false, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 100001010: refuted by completely-normal-implies-normal
    (![false, true, false, false, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 010001010: refuted by completely-normal-implies-normal
    (![true, true, false, false, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 110001010: refuted by completely-normal-implies-normal
    (![false, false, true, false, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 001001010: refuted by completely-normal-implies-normal
    (![true, false, true, false, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 101001010: refuted by completely-normal-implies-normal
    (![false, true, true, false, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 011001010: refuted by completely-normal-implies-normal
    (![true, true, true, false, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 111001010: refuted by completely-normal-implies-normal
    (![false, false, false, true, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 000101010: refuted by completely-normal-implies-normal
    (![true, false, false, true, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 100101010: refuted by completely-normal-implies-normal
    (![false, true, false, true, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 010101010: refuted by completely-normal-implies-normal
    (![true, true, false, true, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 110101010: refuted by completely-normal-implies-normal
    (![false, false, true, true, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 001101010: refuted by completely-normal-implies-normal
    (![true, false, true, true, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 101101010: refuted by completely-normal-implies-normal
    (![false, true, true, true, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 011101010: refuted by completely-normal-implies-normal
    (![true, true, true, true, false, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 111101010: refuted by completely-normal-implies-normal
    (![false, false, false, false, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 000011010: refuted by completely-normal-implies-normal
    (![true, false, false, false, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 100011010: refuted by completely-normal-implies-normal
    (![false, true, false, false, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 010011010: refuted by completely-normal-implies-normal
    (![true, true, false, false, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 110011010: refuted by completely-normal-implies-normal
    (![false, false, true, false, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 001011010: refuted by completely-normal-implies-normal
    (![true, false, true, false, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 101011010: refuted by completely-normal-implies-normal
    (![false, true, true, false, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 011011010: refuted by completely-normal-implies-normal
    (![true, true, true, false, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 111011010: refuted by completely-normal-implies-normal
    (![false, false, false, true, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 000111010: refuted by completely-normal-implies-normal
    (![true, false, false, true, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 100111010: refuted by completely-normal-implies-normal
    (![false, true, false, true, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 010111010: refuted by completely-normal-implies-normal
    (![true, true, false, true, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 110111010: refuted by completely-normal-implies-normal
    (![false, false, true, true, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 001111010: refuted by completely-normal-implies-normal
    (![true, false, true, true, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 101111010: refuted by completely-normal-implies-normal
    (![false, true, true, true, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 011111010: refuted by completely-normal-implies-normal
    (![true, true, true, true, true, true, false, true, false], .refuted ⟨[7], some 6⟩), -- 111111010: refuted by completely-normal-implies-normal
    (![false, false, false, false, false, false, true, true, false], .witness (.node (.node (.base 1) (.base 8)) (.base 9))), -- 000000110: witness
    (![true, false, false, false, false, false, true, true, false], .witness (.node (.base 1) (.base 8))), -- 100000110: witness
    (![false, true, false, false, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 010000110: refuted by t1-implies-t0
    (![true, true, false, false, false, false, true, true, false], .refuted ⟨[1, 6], some 4⟩), -- 110000110: refuted by t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    (![false, false, true, false, false, false, true, true, false], .refuted ⟨[2], some 1⟩), -- 001000110: refuted by t2-implies-t1
    (![true, false, true, false, false, false, true, true, false], .refuted ⟨[2], some 1⟩), -- 101000110: refuted by t2-implies-t1
    (![false, true, true, false, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 011000110: refuted by t1-implies-t0
    (![true, true, true, false, false, false, true, true, false], .refuted ⟨[1, 6], some 4⟩), -- 111000110: refuted by t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    (![false, false, false, true, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 000100110: refuted by urysohn-implies-t2
    (![true, false, false, true, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 100100110: refuted by urysohn-implies-t2
    (![false, true, false, true, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 010100110: refuted by t1-implies-t0
    (![true, true, false, true, false, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 110100110: refuted by urysohn-implies-t2
    (![false, false, true, true, false, false, true, true, false], .refuted ⟨[2], some 1⟩), -- 001100110: refuted by t2-implies-t1
    (![true, false, true, true, false, false, true, true, false], .refuted ⟨[2], some 1⟩), -- 101100110: refuted by t2-implies-t1
    (![false, true, true, true, false, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 011100110: refuted by t1-implies-t0
    (![true, true, true, true, false, false, true, true, false], .refuted ⟨[1, 6], some 4⟩), -- 111100110: refuted by t1-implies-r0--normal-r0-implies-completely-regular--completely-regular-implies-regular
    (![false, false, false, false, true, false, true, true, false], .refuted ⟨[4, 6], some 5⟩), -- 000010110: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![true, false, false, false, true, false, true, true, false], .refuted ⟨[4, 6], some 5⟩), -- 100010110: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![false, true, false, false, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 010010110: refuted by t1-implies-t0
    (![true, true, false, false, true, false, true, true, false], .refuted ⟨[4, 6], some 5⟩), -- 110010110: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![false, false, true, false, true, false, true, true, false], .refuted ⟨[2], some 1⟩), -- 001010110: refuted by t2-implies-t1
    (![true, false, true, false, true, false, true, true, false], .refuted ⟨[2], some 1⟩), -- 101010110: refuted by t2-implies-t1
    (![false, true, true, false, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 011010110: refuted by t1-implies-t0
    (![true, true, true, false, true, false, true, true, false], .refuted ⟨[4, 6], some 5⟩), -- 111010110: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![false, false, false, true, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 000110110: refuted by urysohn-implies-t2
    (![true, false, false, true, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 100110110: refuted by urysohn-implies-t2
    (![false, true, false, true, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 010110110: refuted by t1-implies-t0
    (![true, true, false, true, true, false, true, true, false], .refuted ⟨[3], some 2⟩), -- 110110110: refuted by urysohn-implies-t2
    (![false, false, true, true, true, false, true, true, false], .refuted ⟨[2], some 1⟩), -- 001110110: refuted by t2-implies-t1
    (![true, false, true, true, true, false, true, true, false], .refuted ⟨[2], some 1⟩), -- 101110110: refuted by t2-implies-t1
    (![false, true, true, true, true, false, true, true, false], .refuted ⟨[1], some 0⟩), -- 011110110: refuted by t1-implies-t0
    (![true, true, true, true, true, false, true, true, false], .refuted ⟨[4, 6], some 5⟩), -- 111110110: refuted by regular-implies-r0--normal-r0-implies-completely-regular
    (![false, false, false, false, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 000001110: refuted by completely-regular-implies-regular
    (![true, false, false, false, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 100001110: refuted by completely-regular-implies-regular
    (![false, true, false, false, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 010001110: refuted by completely-regular-implies-regular
    (![true, true, false, false, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 110001110: refuted by completely-regular-implies-regular
    (![false, false, true, false, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 001001110: refuted by completely-regular-implies-regular
    (![true, false, true, false, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 101001110: refuted by completely-regular-implies-regular
    (![false, true, true, false, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 011001110: refuted by completely-regular-implies-regular
    (![true, true, true, false, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 111001110: refuted by completely-regular-implies-regular
    (![false, false, false, true, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 000101110: refuted by completely-regular-implies-regular
    (![true, false, false, true, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 100101110: refuted by completely-regular-implies-regular
    (![false, true, false, true, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 010101110: refuted by completely-regular-implies-regular
    (![true, true, false, true, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 110101110: refuted by completely-regular-implies-regular
    (![false, false, true, true, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 001101110: refuted by completely-regular-implies-regular
    (![true, false, true, true, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 101101110: refuted by completely-regular-implies-regular
    (![false, true, true, true, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 011101110: refuted by completely-regular-implies-regular
    (![true, true, true, true, false, true, true, true, false], .refuted ⟨[5], some 4⟩), -- 111101110: refuted by completely-regular-implies-regular
    (![false, false, false, false, true, true, true, true, false], .witness (.node (.base 1) (.base 9))), -- 000011110: witness
    (![true, false, false, false, true, true, true, true, false], .refuted ⟨[0, 4], some 3⟩), -- 100011110: refuted by t0-regular-implies-urysohn
    (![false, true, false, false, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 010011110: refuted by t1-implies-t0
    (![true, true, false, false, true, true, true, true, false], .refuted ⟨[0, 4], some 3⟩), -- 110011110: refuted by t0-regular-implies-urysohn
    (![false, false, true, false, true, true, true, true, false], .refuted ⟨[2], some 1⟩), -- 001011110: refuted by t2-implies-t1
    (![true, false, true, false, true, true, true, true, false], .refuted ⟨[2], some 1⟩), -- 101011110: refuted by t2-implies-t1
    (![false, true, true, false, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 011011110: refuted by t1-implies-t0
    (![true, true, true, false, true, true, true, true, false], .refuted ⟨[0, 4], some 3⟩), -- 111011110: refuted by t0-regular-implies-urysohn
    (![false, false, false, true, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 000111110: refuted by urysohn-implies-t2
    (![true, false, false, true, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 100111110: refuted by urysohn-implies-t2
    (![false, true, false, true, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 010111110: refuted by t1-implies-t0
    (![true, true, false, true, true, true, true, true, false], .refuted ⟨[3], some 2⟩), -- 110111110: refuted by urysohn-implies-t2
    (![false, false, true, true, true, true, true, true, false], .refuted ⟨[2], some 1⟩), -- 001111110: refuted by t2-implies-t1
    (![true, false, true, true, true, true, true, true, false], .refuted ⟨[2], some 1⟩), -- 101111110: refuted by t2-implies-t1
    (![false, true, true, true, true, true, true, true, false], .refuted ⟨[1], some 0⟩), -- 011111110: refuted by t1-implies-t0
    (![true, true, true, true, true, true, true, true, false], .witness (.base 1)), -- 111111110: witness
    (![false, false, false, false, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 000000001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, false, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 100000001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, false, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 010000001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, false, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 110000001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, false, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 001000001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, false, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 101000001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, false, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 011000001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, false, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 111000001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, true, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 000100001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, true, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 100100001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, true, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 010100001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, true, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 110100001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, true, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 001100001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, true, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 101100001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, true, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 011100001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, true, false, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 111100001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, false, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 000010001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, false, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 100010001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, false, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 010010001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, false, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 110010001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, false, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 001010001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, false, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 101010001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, false, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 011010001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, false, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 111010001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, true, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 000110001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, true, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 100110001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, true, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 010110001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, true, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 110110001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, true, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 001110001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, true, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 101110001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, true, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 011110001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, true, true, false, false, false, true], .refuted ⟨[8], some 7⟩), -- 111110001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, false, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 000001001: refuted by completely-regular-implies-regular
    (![true, false, false, false, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 100001001: refuted by completely-regular-implies-regular
    (![false, true, false, false, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 010001001: refuted by completely-regular-implies-regular
    (![true, true, false, false, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 110001001: refuted by completely-regular-implies-regular
    (![false, false, true, false, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 001001001: refuted by completely-regular-implies-regular
    (![true, false, true, false, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 101001001: refuted by completely-regular-implies-regular
    (![false, true, true, false, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 011001001: refuted by completely-regular-implies-regular
    (![true, true, true, false, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 111001001: refuted by completely-regular-implies-regular
    (![false, false, false, true, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 000101001: refuted by completely-regular-implies-regular
    (![true, false, false, true, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 100101001: refuted by completely-regular-implies-regular
    (![false, true, false, true, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 010101001: refuted by completely-regular-implies-regular
    (![true, true, false, true, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 110101001: refuted by completely-regular-implies-regular
    (![false, false, true, true, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 001101001: refuted by completely-regular-implies-regular
    (![true, false, true, true, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 101101001: refuted by completely-regular-implies-regular
    (![false, true, true, true, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 011101001: refuted by completely-regular-implies-regular
    (![true, true, true, true, false, true, false, false, true], .refuted ⟨[5], some 4⟩), -- 111101001: refuted by completely-regular-implies-regular
    (![false, false, false, false, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 000011001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, false, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 100011001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, false, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 010011001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, false, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 110011001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, false, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 001011001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, false, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 101011001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, false, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 011011001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, false, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 111011001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, true, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 000111001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, true, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 100111001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, true, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 010111001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, true, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 110111001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, true, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 001111001: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, true, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 101111001: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, true, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 011111001: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, true, true, true, false, false, true], .refuted ⟨[8], some 7⟩), -- 111111001: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, false, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 000000101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, false, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 100000101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, false, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 010000101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, false, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 110000101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, false, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 001000101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, false, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 101000101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, false, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 011000101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, false, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 111000101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, true, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 000100101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, true, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 100100101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, true, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 010100101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, true, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 110100101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, true, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 001100101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, true, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 101100101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, true, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 011100101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, true, false, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 111100101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, false, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 000010101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, false, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 100010101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, false, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 010010101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, false, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 110010101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, false, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 001010101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, false, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 101010101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, false, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 011010101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, false, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 111010101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, true, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 000110101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, true, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 100110101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, true, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 010110101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, true, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 110110101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, true, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 001110101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, true, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 101110101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, true, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 011110101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, true, true, false, true, false, true], .refuted ⟨[8], some 7⟩), -- 111110101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, false, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 000001101: refuted by completely-regular-implies-regular
    (![true, false, false, false, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 100001101: refuted by completely-regular-implies-regular
    (![false, true, false, false, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 010001101: refuted by completely-regular-implies-regular
    (![true, true, false, false, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 110001101: refuted by completely-regular-implies-regular
    (![false, false, true, false, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 001001101: refuted by completely-regular-implies-regular
    (![true, false, true, false, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 101001101: refuted by completely-regular-implies-regular
    (![false, true, true, false, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 011001101: refuted by completely-regular-implies-regular
    (![true, true, true, false, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 111001101: refuted by completely-regular-implies-regular
    (![false, false, false, true, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 000101101: refuted by completely-regular-implies-regular
    (![true, false, false, true, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 100101101: refuted by completely-regular-implies-regular
    (![false, true, false, true, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 010101101: refuted by completely-regular-implies-regular
    (![true, true, false, true, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 110101101: refuted by completely-regular-implies-regular
    (![false, false, true, true, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 001101101: refuted by completely-regular-implies-regular
    (![true, false, true, true, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 101101101: refuted by completely-regular-implies-regular
    (![false, true, true, true, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 011101101: refuted by completely-regular-implies-regular
    (![true, true, true, true, false, true, true, false, true], .refuted ⟨[5], some 4⟩), -- 111101101: refuted by completely-regular-implies-regular
    (![false, false, false, false, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 000011101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, false, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 100011101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, false, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 010011101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, false, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 110011101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, false, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 001011101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, false, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 101011101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, false, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 011011101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, false, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 111011101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, true, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 000111101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, false, true, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 100111101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, false, true, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 010111101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, false, true, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 110111101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, true, true, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 001111101: refuted by perfectly-normal-implies-completely-normal
    (![true, false, true, true, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 101111101: refuted by perfectly-normal-implies-completely-normal
    (![false, true, true, true, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 011111101: refuted by perfectly-normal-implies-completely-normal
    (![true, true, true, true, true, true, true, false, true], .refuted ⟨[8], some 7⟩), -- 111111101: refuted by perfectly-normal-implies-completely-normal
    (![false, false, false, false, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 000000011: refuted by completely-normal-implies-normal
    (![true, false, false, false, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 100000011: refuted by completely-normal-implies-normal
    (![false, true, false, false, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 010000011: refuted by completely-normal-implies-normal
    (![true, true, false, false, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 110000011: refuted by completely-normal-implies-normal
    (![false, false, true, false, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 001000011: refuted by completely-normal-implies-normal
    (![true, false, true, false, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 101000011: refuted by completely-normal-implies-normal
    (![false, true, true, false, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 011000011: refuted by completely-normal-implies-normal
    (![true, true, true, false, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 111000011: refuted by completely-normal-implies-normal
    (![false, false, false, true, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 000100011: refuted by completely-normal-implies-normal
    (![true, false, false, true, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 100100011: refuted by completely-normal-implies-normal
    (![false, true, false, true, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 010100011: refuted by completely-normal-implies-normal
    (![true, true, false, true, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 110100011: refuted by completely-normal-implies-normal
    (![false, false, true, true, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 001100011: refuted by completely-normal-implies-normal
    (![true, false, true, true, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 101100011: refuted by completely-normal-implies-normal
    (![false, true, true, true, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 011100011: refuted by completely-normal-implies-normal
    (![true, true, true, true, false, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 111100011: refuted by completely-normal-implies-normal
    (![false, false, false, false, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 000010011: refuted by completely-normal-implies-normal
    (![true, false, false, false, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 100010011: refuted by completely-normal-implies-normal
    (![false, true, false, false, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 010010011: refuted by completely-normal-implies-normal
    (![true, true, false, false, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 110010011: refuted by completely-normal-implies-normal
    (![false, false, true, false, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 001010011: refuted by completely-normal-implies-normal
    (![true, false, true, false, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 101010011: refuted by completely-normal-implies-normal
    (![false, true, true, false, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 011010011: refuted by completely-normal-implies-normal
    (![true, true, true, false, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 111010011: refuted by completely-normal-implies-normal
    (![false, false, false, true, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 000110011: refuted by completely-normal-implies-normal
    (![true, false, false, true, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 100110011: refuted by completely-normal-implies-normal
    (![false, true, false, true, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 010110011: refuted by completely-normal-implies-normal
    (![true, true, false, true, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 110110011: refuted by completely-normal-implies-normal
    (![false, false, true, true, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 001110011: refuted by completely-normal-implies-normal
    (![true, false, true, true, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 101110011: refuted by completely-normal-implies-normal
    (![false, true, true, true, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 011110011: refuted by completely-normal-implies-normal
    (![true, true, true, true, true, false, false, true, true], .refuted ⟨[7], some 6⟩), -- 111110011: refuted by completely-normal-implies-normal
    (![false, false, false, false, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 000001011: refuted by completely-normal-implies-normal
    (![true, false, false, false, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 100001011: refuted by completely-normal-implies-normal
    (![false, true, false, false, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 010001011: refuted by completely-normal-implies-normal
    (![true, true, false, false, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 110001011: refuted by completely-normal-implies-normal
    (![false, false, true, false, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 001001011: refuted by completely-normal-implies-normal
    (![true, false, true, false, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 101001011: refuted by completely-normal-implies-normal
    (![false, true, true, false, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 011001011: refuted by completely-normal-implies-normal
    (![true, true, true, false, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 111001011: refuted by completely-normal-implies-normal
    (![false, false, false, true, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 000101011: refuted by completely-normal-implies-normal
    (![true, false, false, true, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 100101011: refuted by completely-normal-implies-normal
    (![false, true, false, true, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 010101011: refuted by completely-normal-implies-normal
    (![true, true, false, true, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 110101011: refuted by completely-normal-implies-normal
    (![false, false, true, true, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 001101011: refuted by completely-normal-implies-normal
    (![true, false, true, true, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 101101011: refuted by completely-normal-implies-normal
    (![false, true, true, true, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 011101011: refuted by completely-normal-implies-normal
    (![true, true, true, true, false, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 111101011: refuted by completely-normal-implies-normal
    (![false, false, false, false, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 000011011: refuted by completely-normal-implies-normal
    (![true, false, false, false, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 100011011: refuted by completely-normal-implies-normal
    (![false, true, false, false, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 010011011: refuted by completely-normal-implies-normal
    (![true, true, false, false, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 110011011: refuted by completely-normal-implies-normal
    (![false, false, true, false, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 001011011: refuted by completely-normal-implies-normal
    (![true, false, true, false, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 101011011: refuted by completely-normal-implies-normal
    (![false, true, true, false, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 011011011: refuted by completely-normal-implies-normal
    (![true, true, true, false, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 111011011: refuted by completely-normal-implies-normal
    (![false, false, false, true, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 000111011: refuted by completely-normal-implies-normal
    (![true, false, false, true, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 100111011: refuted by completely-normal-implies-normal
    (![false, true, false, true, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 010111011: refuted by completely-normal-implies-normal
    (![true, true, false, true, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 110111011: refuted by completely-normal-implies-normal
    (![false, false, true, true, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 001111011: refuted by completely-normal-implies-normal
    (![true, false, true, true, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 101111011: refuted by completely-normal-implies-normal
    (![false, true, true, true, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 011111011: refuted by completely-normal-implies-normal
    (![true, true, true, true, true, true, false, true, true], .refuted ⟨[7], some 6⟩), -- 111111011: refuted by completely-normal-implies-normal
    (![false, false, false, false, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 000000111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, false, false, false, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 100000111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, true, false, false, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 010000111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, true, false, false, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 110000111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, false, true, false, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 001000111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, false, true, false, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 101000111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, true, true, false, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 011000111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, true, true, false, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 111000111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, false, false, true, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 000100111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, false, false, true, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 100100111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, true, false, true, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 010100111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, true, false, true, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 110100111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, false, true, true, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 001100111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, false, true, true, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 101100111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, true, true, true, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 011100111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, true, true, true, false, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 111100111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, false, false, false, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 000010111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, false, false, false, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 100010111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, true, false, false, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 010010111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, true, false, false, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 110010111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, false, true, false, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 001010111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, false, true, false, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 101010111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, true, true, false, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 011010111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, true, true, false, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 111010111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, false, false, true, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 000110111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, false, false, true, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 100110111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, true, false, true, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 010110111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, true, false, true, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 110110111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, false, true, true, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 001110111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, false, true, true, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 101110111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, true, true, true, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 011110111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![true, true, true, true, true, false, true, true, true], .refuted ⟨[8], some 5⟩), -- 111110111: refuted by perfectly-normal-implies-completely-normal--completely-normal-implies-normal--normal-r0-implies-completely-regular--perfectly-normal-implies-r0
    (![false, false, false, false, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 000001111: refuted by completely-regular-implies-regular
    (![true, false, false, false, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 100001111: refuted by completely-regular-implies-regular
    (![false, true, false, false, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 010001111: refuted by completely-regular-implies-regular
    (![true, true, false, false, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 110001111: refuted by completely-regular-implies-regular
    (![false, false, true, false, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 001001111: refuted by completely-regular-implies-regular
    (![true, false, true, false, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 101001111: refuted by completely-regular-implies-regular
    (![false, true, true, false, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 011001111: refuted by completely-regular-implies-regular
    (![true, true, true, false, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 111001111: refuted by completely-regular-implies-regular
    (![false, false, false, true, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 000101111: refuted by completely-regular-implies-regular
    (![true, false, false, true, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 100101111: refuted by completely-regular-implies-regular
    (![false, true, false, true, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 010101111: refuted by completely-regular-implies-regular
    (![true, true, false, true, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 110101111: refuted by completely-regular-implies-regular
    (![false, false, true, true, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 001101111: refuted by completely-regular-implies-regular
    (![true, false, true, true, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 101101111: refuted by completely-regular-implies-regular
    (![false, true, true, true, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 011101111: refuted by completely-regular-implies-regular
    (![true, true, true, true, false, true, true, true, true], .refuted ⟨[5], some 4⟩), -- 111101111: refuted by completely-regular-implies-regular
    (![false, false, false, false, true, true, true, true, true], .witness (.base 9)), -- 000011111: witness
    (![true, false, false, false, true, true, true, true, true], .refuted ⟨[0, 4], some 3⟩), -- 100011111: refuted by t0-regular-implies-urysohn
    (![false, true, false, false, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 010011111: refuted by t1-implies-t0
    (![true, true, false, false, true, true, true, true, true], .refuted ⟨[0, 4], some 3⟩), -- 110011111: refuted by t0-regular-implies-urysohn
    (![false, false, true, false, true, true, true, true, true], .refuted ⟨[2], some 1⟩), -- 001011111: refuted by t2-implies-t1
    (![true, false, true, false, true, true, true, true, true], .refuted ⟨[2], some 1⟩), -- 101011111: refuted by t2-implies-t1
    (![false, true, true, false, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 011011111: refuted by t1-implies-t0
    (![true, true, true, false, true, true, true, true, true], .refuted ⟨[0, 4], some 3⟩), -- 111011111: refuted by t0-regular-implies-urysohn
    (![false, false, false, true, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 000111111: refuted by urysohn-implies-t2
    (![true, false, false, true, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 100111111: refuted by urysohn-implies-t2
    (![false, true, false, true, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 010111111: refuted by t1-implies-t0
    (![true, true, false, true, true, true, true, true, true], .refuted ⟨[3], some 2⟩), -- 110111111: refuted by urysohn-implies-t2
    (![false, false, true, true, true, true, true, true, true], .refuted ⟨[2], some 1⟩), -- 001111111: refuted by t2-implies-t1
    (![true, false, true, true, true, true, true, true, true], .refuted ⟨[2], some 1⟩), -- 101111111: refuted by t2-implies-t1
    (![false, true, true, true, true, true, true, true, true], .refuted ⟨[1], some 0⟩), -- 011111111: refuted by t1-implies-t0
    (![true, true, true, true, true, true, true, true, true], .witness (.base 0)) -- 111111111: witness
    ]

-- The table lists every row exactly once, in the order of `Row.all`.
example : s4Table.map (·.1.toList) = (Row.all 9).map Row.toList := by
  decide +kernel
-- The Lean algorithm agrees with the Python one on every row.
example : s4Table.all (fun e ↦ TopologyByExample.Slices.S4.data.solve e.1 == e.2) = true := by
  decide +kernel

/-! ### The algorithm's correctness and completeness theorems -/

-- correctness: TopologyByExample.Slices.S4.solve_correct_library
example : ∃ B : Fin 10 → TopCat.{0}, ∀ r : Row 9,
    (TopologyByExample.Slices.S4.data.solve r).Correct TopologyByExample.Slices.S4.data TopologyByExample.Slices.S4.prop B r :=
  ⟨_, fun r ↦ TopologyByExample.Slices.S4.solve_correct_library r⟩
-- completeness, in every universe: TopologyByExample.Slices.S4.exists_topCat_realises_iff_consistent
example : ∀ r : Row 9, (∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S4.prop X r) ↔ TopologyByExample.Slices.S4.data.Consistent r :=
  fun r ↦ TopologyByExample.Slices.S4.exists_topCat_realises_iff_consistent r
/-- info: 'TopologyByExample.Slices.S4.solve_correct_library' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S4.solve_correct_library
/-- info: 'TopologyByExample.Slices.S4.exists_topCat_realises_iff_consistent' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S4.exists_topCat_realises_iff_consistent
-- the number of realised rows: TopologyByExample.Slices.S4.ncard_setOf_realisable
example : {r : Row 9 | ∃ X : TopCat.{u}, Realises TopologyByExample.Slices.S4.prop X r}.ncard = 19 :=
  TopologyByExample.Slices.S4.ncard_setOf_realisable
/-- info: 'TopologyByExample.Slices.S4.ncard_setOf_realisable' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S4.ncard_setOf_realisable

end S4

/-! ## Open problems: the Lean results each problem's page relies on exist and use only the standard axioms -/

-- problem ellentuck-countable-metacompactness: TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
noncomputable example := @TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
/-- info: 'TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.instNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalan.instNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalan.instNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.instNormalSpace
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
noncomputable example := @TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
/-- info: 'TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt
/-- info: 'TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum
/-- info: 'TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one
/-- info: 'TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_eq_aleph_one
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.instNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_lt
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_continuum_eq_aleph_one
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_of_completelyNormalSpace
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
noncomputable example := @TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
/-- info: 'TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
-- problem franklin-rajagopalan-complete-normality: TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff
/-- info: 'TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanInitial.completelyNormalSpace_sum_nat_iff
-- problem franklin-rajagopalan-power-normality: TopologyByExample.FranklinRajagopalan.instNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalan.instNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalan.instNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.instNormalSpace
-- problem franklin-rajagopalan-power-normality: TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
noncomputable example := @TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
/-- info: 'TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
-- problem franklin-rajagopalan-power-normality: TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint_iff
noncomputable example := @TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint_iff
/-- info: 'TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint_iff
-- problem novak-normality: TopologyByExample.NovakSpace.not_normalSpace_of_ch
noncomputable example := @TopologyByExample.NovakSpace.not_normalSpace_of_ch
/-- info: 'TopologyByExample.NovakSpace.not_normalSpace_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.NovakSpace.not_normalSpace_of_ch
-- problem nyikos-problem-1: TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
noncomputable example := @TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
/-- info: 'TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
-- problem nyikos-problem-1: TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
/-- info: 'TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
-- problem nyikos-problem-1: TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber
noncomputable example := @TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber
/-- info: 'TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.realises_franklinRajagopalan_rowB_of_towerNumber
-- problem nyikos-problem-1: TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber
noncomputable example := @TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber
/-- info: 'TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber
-- problem nyikos-problem-1: TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB
noncomputable example := @TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB
/-- info: 'TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.exists_realises_rowA_of_rowB
-- problem nyikos-problem-1: TopologyByExample.Slices.S3.exists_realises_open_of_ch
noncomputable example := @TopologyByExample.Slices.S3.exists_realises_open_of_ch
/-- info: 'TopologyByExample.Slices.S3.exists_realises_open_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S3.exists_realises_open_of_ch
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2
noncomputable example := @TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2
/-- info: 'TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_realises_open_iff_nyikos_t2
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.nyikos_separationQuotient
noncomputable example := @TopologyByExample.Slices.S5.nyikos_separationQuotient
/-- info: 'TopologyByExample.Slices.S5.nyikos_separationQuotient' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.nyikos_separationQuotient
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC
noncomputable example := @TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC
/-- info: 'TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowC
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber
noncomputable example := @TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber
/-- info: 'TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.realises_franklinRajagopalan_rowA_of_towerNumber
-- problem nyikos-problem-1: TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber
noncomputable example := @TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber
/-- info: 'TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber
-- problem real-box-covering-properties: TopologyByExample.BoxRealPower.paracompact_of_ch
noncomputable example := @TopologyByExample.BoxRealPower.paracompact_of_ch
/-- info: 'TopologyByExample.BoxRealPower.paracompact_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.BoxRealPower.paracompact_of_ch
-- problem real-box-normality: TopologyByExample.BoxRealPower.paracompact_of_ch
noncomputable example := @TopologyByExample.BoxRealPower.paracompact_of_ch
/-- info: 'TopologyByExample.BoxRealPower.paracompact_of_ch' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.BoxRealPower.paracompact_of_ch
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff
noncomputable example := @TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff
/-- info: 'TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD
noncomputable example := @TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD
/-- info: 'TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.realises_sum_withTopology_bool_top_rowD
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.nyikos_separationQuotient
noncomputable example := @TopologyByExample.Slices.S5.nyikos_separationQuotient
/-- info: 'TopologyByExample.Slices.S5.nyikos_separationQuotient' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.nyikos_separationQuotient
-- problem separable-countably-compact-non-normal: SeparationQuotient.normalSpace_iff
noncomputable example := @SeparationQuotient.normalSpace_iff
/-- info: 'SeparationQuotient.normalSpace_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms SeparationQuotient.normalSpace_iff
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.vaughan_separationQuotient
noncomputable example := @TopologyByExample.Slices.S5.vaughan_separationQuotient
/-- info: 'TopologyByExample.Slices.S5.vaughan_separationQuotient' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.vaughan_separationQuotient
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2
noncomputable example := @TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2
/-- info: 'TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_vaughan_iff_exists_vaughan_t2
-- problem separable-countably-compact-non-normal: TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2
noncomputable example := @TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2
/-- info: 'TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.Slices.S5.exists_realises_nonNormalOpenRows_iff_t2
-- problem separable-countably-compact-non-normal: TopologyByExample.VaughanSpace.not_normalSpace
noncomputable example := @TopologyByExample.VaughanSpace.not_normalSpace
/-- info: 'TopologyByExample.VaughanSpace.not_normalSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VaughanSpace.not_normalSpace
-- problem separable-countably-compact-non-normal: TopologyByExample.VaughanSpace.instFirstCountableTopology
noncomputable example := @TopologyByExample.VaughanSpace.instFirstCountableTopology
/-- info: 'TopologyByExample.VaughanSpace.instFirstCountableTopology' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VaughanSpace.instFirstCountableTopology
-- problem separable-countably-compact-non-normal: TopologyByExample.VaughanSpace.instCountablyCompactSpace
noncomputable example := @TopologyByExample.VaughanSpace.instCountablyCompactSpace
/-- info: 'TopologyByExample.VaughanSpace.instCountablyCompactSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VaughanSpace.instCountablyCompactSpace
-- problem separable-countably-compact-non-normal: TopologyByExample.VaughanSpace.not_separableSpace
noncomputable example := @TopologyByExample.VaughanSpace.not_separableSpace
/-- info: 'TopologyByExample.VaughanSpace.not_separableSpace' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms TopologyByExample.VaughanSpace.not_separableSpace

end TopologyByExample.Generated.SliceCheck
