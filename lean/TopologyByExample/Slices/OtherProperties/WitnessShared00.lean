/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedIntegerContinuum
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DeletedDiscArcs
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact2 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact3 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic2 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact6 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact7 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact8 : Countable TopologyByExample.Appert := inferInstance
theorem fact9 : Cardinal.mk TopologyByExample.Appert < Cardinal.continuum :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Appert)))
theorem fact10 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic3 _ _ _ _ fact7 fact2 fact4 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact11 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact12 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact13 : NormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact14 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact15 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact16 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic5 _ _ _ _ _ fact13 fact1 fact14 fact15 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact17 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact18 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic2 _ _ _ fact15 fact4 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact19 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact20 : ∀ S : Set (Set TopologyByExample.Appert), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Appert)))
theorem fact21 : LindelofSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact22 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic6 _ _ _ fact21 fact11 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact23 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic7 _ _ _ _ fact8 fact2 fact13 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact24 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact25 : ¬(Finite TopologyByExample.Appert) :=
  propLogic8 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact26 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic9 _ _ _ fact7 fact2 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact27 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic6 _ _ _ fact26 fact4 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact28 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact29 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Appert) :=
  propLogic10 _ _ fact26 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)))
theorem fact30 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact15 fact4 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic8 _ _ fact30 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic8 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact33 : RegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact35 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic8 _ _ fact28 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact36 : ¬(SeqCompactSpace TopologyByExample.Appert) :=
  propLogic12 _ _ _ fact25 fact29 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)) (h2 := h2))
theorem fact37 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogic8 _ _ fact18 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact38 : T0Space TopologyByExample.Appert :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact39 : T25Space TopologyByExample.Appert :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact40 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact41 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact42 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact43 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact44 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact45 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact46 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact47 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic13 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact48 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact49 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact50 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact51 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact52 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact53 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact54 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact55 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact56 : TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact57 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact58 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact59 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact60 : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h96 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact61 : LindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact62 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact50 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact63 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact64 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact41 fact63 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact65 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact40 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact66 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic14 _ _ _ fact58 fact65 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact67 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact68 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact69 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic15 _ _ _ fact68 fact49 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact70 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact71 : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact72 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic16 _ _ _ fact48 fact51 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact73 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact72 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact74 : T25Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact75 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic17 _ _ _ _ fact53 fact59 fact52 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact76 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact77 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact78 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact79 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact80 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact81 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact82 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact83 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact84 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic18 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact85 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact86 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic19 _ _ _ _ fact79 fact81 fact85 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact87 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic11 _ _ _ fact78 fact86 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact88 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact89 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact90 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact91 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact92 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact93 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic8 _ _ fact88 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact94 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact95 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic20 _ _ _ fact79 fact94 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact96 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic21 _ _ _ fact91 fact90 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact97 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic8 _ _ fact84 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact98 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact99 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic22 _ _ _ fact79 fact97 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact100 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact101 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact102 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact103 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact104 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact105 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact106 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact107 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic11 _ _ _ fact103 fact106 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact108 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact109 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact110 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact111 : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact112 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact113 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact114 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact115 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact116 : FrechetUrysohnSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact115 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact117 : TopologyByExample.HasClosedPoint TopologyByExample.CircleTwoOrigins :=
  have _h193 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact118 : LindelofSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact119 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem fact120 : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact121 : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact122 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ fact108 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact123 : TopologicalSpace.SeparableSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact124 : SequentialSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact125 : SeqCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic15 _ _ _ fact124 fact111 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact126 : SigmaCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact127 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact128 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact129 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic11 _ _ _ fact128 fact105 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact130 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic16 _ _ _ fact110 fact113 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact131 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ fact129 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact132 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ fact129 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact133 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ fact106 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact134 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have h227 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h228 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h227
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h228
  have _h226 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h227
    let h_nonempty := h228
    exact (inferInstance))
  propLogic23 _ («conditional_rule.closed-extension-not-arc-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact135 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h232 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h232
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact136 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact135 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact137 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact138 : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact137 («conditional_rule.closed-extension-hereditarily-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact139 : CompletelyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact140 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have h242 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h243 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h242
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h243
  have _h241 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h242
    let h_nonempty := h243
    exact (inferInstance))
  propLogic23 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact141 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact142 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact143 : PreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact144 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact145 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact144 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact146 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact147 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact148 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact149 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact150 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h263 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h264 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h263
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h264
  have _h262 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h263
    let h_nonempty := h264
    exact (inferInstance))
  propLogic9 _ _ _ fact135 fact149 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact151 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact152 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact153 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact154 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact153 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact155 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact156 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact157 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have h280 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h281 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h280
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h281
  have _h279 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h280
    let h_nonempty := h281
    exact (inferInstance))
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact158 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact159 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact160 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact159 («conditional_rule.closed-extension-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact161 : NormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact162 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have h292 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h293 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h292
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h293
  have _h291 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h292
    let h_nonempty := h293
    exact (inferInstance))
  propLogic23 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact163 : ¬(R0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have h297 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h298 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h297
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h298
  have _h296 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h297
    let h_nonempty := h298
    exact (inferInstance))
  propLogic23 _ («conditional_rule.closed-extension-not-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact164 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h303 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h303
  have h304 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h303
    let h_countable_bounded := h304
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact165 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact166 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic26 _ _ fact165 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact167 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact168 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact135 fact159 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact169 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact168 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact170 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact152 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact171 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact149 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact172 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic8 _ _ fact163 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact173 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have h321 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h322 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h321
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h322
  have _h320 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h321
    let h_nonempty := h322
    exact (inferInstance))
  propLogic23 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact174 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have h326 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h327 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h326
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h327
  have _h325 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h326
    let h_nonempty := h327
    exact (inferInstance))
  propLogic23 _ («conditional_rule.closed-extension-not-totally-separated» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact175 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic8 _ _ fact157 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact176 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact177 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact176 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact178 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have h337 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h338 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h337
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h338
  have _h336 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h337
    let h_nonempty := h338
    exact (inferInstance))
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact179 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact180 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h342 : Nonempty TopologyByExample.LongRay := inferInstance
  have _h343 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic27 _ _ _ fact179 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact181 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ fact180 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact182 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact183 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact184 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact185 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic8 _ _ fact184 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact186 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ fact185 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact187 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic14 _ _ _ fact182 fact186 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact188 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h358 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact189 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact190 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact191 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact192 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact193 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ _ fact192 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact194 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact195 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact196 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact197 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic10 _ _ fact196 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact198 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic30 _ _ _ _ fact194 fact195 fact197 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)))
theorem fact199 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h373 : Nonempty TopologyByExample.LongRay := inferInstance
  propLogic31 _ _ fact198 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact200 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ fact199 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact201 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact202 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h381 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h380 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact201 h381
    exact h380
theorem fact203 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact204 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h383 : Nonempty TopologyByExample.LongRay := inferInstance
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact205 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact206 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h388 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact207 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact204 fact206 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact208 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact209 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact210 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact211 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic18 _ _ _ fact210 fact179 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact212 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h398 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic31 _ _ fact211 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact213 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ fact212 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact214 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact215 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact216 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h407 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact217 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact218 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact219 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic8 _ _ fact183 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact220 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ fact219 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact221 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic32 _ _ _ fact218 fact220 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact222 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h419 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact223 : ¬(R0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h422 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-r0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact224 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact225 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ fact224 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact226 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact227 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h430 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic31 _ _ fact226 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact228 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ fact227 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact229 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact230 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact231 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ fact230 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact232 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ fact211 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact233 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h441 : Nonempty TopologyByExample.LongRay := inferInstance
  have _h442 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic27 _ _ _ fact232 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact234 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic28 _ _ fact233 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact235 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact236 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact237 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact238 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ _ fact237 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact239 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact223 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact240 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h456 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact241 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h459 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact242 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact216 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact243 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact244 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact245 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact243 fact244 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact246 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ _ fact245 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact247 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h470 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact248 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact249 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact250 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact249 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact251 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic25 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact252 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact253 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ fact252 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact254 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact253 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact255 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic14 _ _ _ fact251 fact254 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact256 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h486 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact257 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact258 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact259 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic29 _ _ fact258 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact260 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact261 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic33 _ _ _ fact258 fact260 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact262 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact263 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact264 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact263 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact265 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact266 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact267 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h503 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact268 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact269 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact270 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact271 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact272 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic14 _ _ _ fact270 fact271 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact273 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact272 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact274 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic25 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact275 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact276 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h518 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact277 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact278 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic4 _ _ fact251 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact279 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ fact271 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact280 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact279 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact281 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic32 _ _ _ fact278 fact280 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact282 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h530 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact283 : ¬(R0Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h533 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-r0» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact284 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ fact272 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact285 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact284 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact286 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic25 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact287 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact260 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact288 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact248 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact289 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic8 _ _ fact283 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact290 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h548 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact291 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h551 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact292 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic8 _ _ fact276 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact293 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact294 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact293 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact295 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h558 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact296 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact297 : Finite Bool :=
  have h563 : Finite Bool := inferInstance
  let : Finite Bool := h563
  (by
    let X := Bool
    let h_finite := h563
    exact (inferInstance))
theorem fact298 : CompactSpace Bool :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact299 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact296 fact298 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact300 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact301 : RegularSpace unitInterval :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact302 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact303 : CompletelyRegularSpace unitInterval :=
  propLogic13 _ _ _ fact301 fact302 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact304 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact305 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact306 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact307 : CompletelyRegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact303 fact306 («conditional_rule.sum-completely-regular» (X := (unitInterval)) (Y := (Bool)))
theorem fact308 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h580 : Nonempty unitInterval := inferInstance
  have h582 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h582
  have _h581 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h582
    exact (inferInstance))
  propLogic23 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact309 : CountablyCompactSpace unitInterval :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact310 : CountablyCompactSpace Bool :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact311 : CountablyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact309 fact310 («conditional_rule.sum-countably-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact312 : FirstCountableTopology unitInterval :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact313 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact314 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact315 : FirstCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact312 fact314 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact316 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact317 : T0Space Bool :=
  propLogic4 _ _ fact316 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact318 : TopologyByExample.HasClosedPoint Bool :=
  have h605 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h605
  have _h604 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h605
    exact (inferInstance))
  propLogic9 _ _ _ fact298 fact317 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact319 : TopologyByExample.HasClosedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact318 («conditional_rule.sum-has-closed-point» (X := (unitInterval)) (Y := (Bool)))
theorem fact320 : SigmaCompactSpace unitInterval :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact321 : LindelofSpace unitInterval :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (unitInterval)))
theorem fact322 : LindelofSpace Bool :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact323 : LindelofSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact321 fact322 («conditional_rule.sum-lindelof» (X := (unitInterval)) (Y := (Bool)))
theorem fact324 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact325 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact326 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact327 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact328 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact326 fact327 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact329 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact330 : LocallyPathConnectedSpace Bool :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact331 : LocallyPathConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact325 fact330 («conditional_rule.sum-locally-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact332 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact333 : TopologicalSpace.MetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact300 fact332 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (Bool)))
theorem fact334 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact335 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h637 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h636 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact334 h637
    exact h636
theorem fact336 : NormalSpace unitInterval :=
  propLogic4 _ _ fact335 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact337 : TopologyByExample.FullyT4Space Bool :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact338 : NormalSpace Bool :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact339 : NormalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact336 fact338 («conditional_rule.sum-normal» (X := (unitInterval)) (Y := (Bool)))
theorem fact340 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h645 : Nonempty unitInterval := inferInstance
  have h647 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h647
  have _h646 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h647
    exact (inferInstance))
  propLogic23 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact341 : RegularSpace Bool :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact342 : RegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact301 fact341 («conditional_rule.sum-regular» (X := (unitInterval)) (Y := (Bool)))
theorem fact343 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact344 : SecondCountableTopology unitInterval :=
  propLogic9 _ _ _ fact309 fact343 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact345 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact344 fact313 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact346 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
theorem fact347 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact348 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact346 fact347 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact349 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h667 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h666 : SeqCompactSpace unitInterval := propLogic15 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact334 fact309 h667
    exact h666
theorem fact350 : Countable Bool :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact351 : SeqCompactSpace Bool :=
  propLogic36 _ _ _ fact298 fact350 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact352 : SeqCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact349 fact351 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact353 : SigmaCompactSpace Bool :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact354 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact320 fact353 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact355 : T2Space unitInterval :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact356 : T1Space unitInterval :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact357 : T0Space unitInterval :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact358 : T0Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact357 fact317 («conditional_rule.sum-t0» (X := (unitInterval)) (Y := (Bool)))
theorem fact359 : T2Space Bool :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact360 : T1Space Bool :=
  propLogic0 _ _ fact359 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact361 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact356 fact360 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
theorem fact362 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact355 fact359 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
theorem fact363 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact364 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic8 _ _ fact363 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact365 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic37 _ _ _ fact364 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
theorem fact366 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic8 _ _ fact364 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact367 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic37 _ _ _ fact366 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
theorem fact368 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact369 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact370 : T25Space unitInterval :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact371 : T25Space Bool :=
  propLogic15 _ _ _ fact317 fact341 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (Bool)))
theorem fact372 : T25Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact370 fact371 («conditional_rule.sum-urysohn» (X := (unitInterval)) (Y := (Bool)))
theorem fact373 : WeaklyLocallyCompactSpace Bool :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact374 : WeaklyLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic34 _ _ _ fact302 fact373 («conditional_rule.sum-weakly-locally-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact375 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic22 _ _ _ fact357 fact366 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact376 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic37 _ _ _ fact375 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
theorem fact377 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact378 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h723 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h722 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact201 h723
    exact h722
theorem fact379 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic38 _ _ _ _ fact378 fact202 fact243 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact380 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic39 _ _ _ _ fact202 fact243 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact381 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact382 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact383 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic40 _ _ _ fact179 fact382 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact384 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact385 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact384 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact386 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic41 _ _ _ fact203 fact211 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact387 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ fact203 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact388 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  have _h740 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact389 : SigmaCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact390 : LindelofSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact389 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact391 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact392 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h747 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h746 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic15 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact391 fact383 h747
    exact h746
theorem fact393 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact394 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ _ fact383 fact393 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact395 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact396 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic43 _ _ fact395 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact397 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact396 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact398 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic39 _ _ _ _ fact202 fact243 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact399 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic39 _ _ _ _ fact202 fact243 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact400 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic43 _ _ fact226 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact401 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ fact225 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact402 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact403 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic44 _ _ fact402 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
theorem fact404 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ fact235 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact405 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic45 _ _ _ fact202 fact243 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact406 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact407 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact408 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic16 _ _ _ fact382 fact407 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact409 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic43 _ _ fact408 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact410 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ fact408 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact411 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic43 _ _ fact410 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact412 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic46 _ _ _ fact202 fact243 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact413 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact414 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact415 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic16 _ _ _ fact382 fact414 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact416 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic43 _ _ fact415 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact417 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h791 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h791
  (by
    let X := ℕ
    let h_infinite := h791
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact418 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact419 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h797 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h797
  (by
    let X := ℕ
    let h_infinite := h797
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact420 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact421 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h801 : Countable ℕ := inferInstance
  let : Countable ℕ := h801
  have h802 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h802
  (by
    let X := ℕ
    let h_countable := h801
    let h_infinite := h802
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact422 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact421 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact423 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic32 _ _ _ fact420 fact422 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact424 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact425 : ¬(IndiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact426 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact420 fact425 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (CofiniteTopology ℕ)))
theorem fact427 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h811 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h811
  (by
    let X := ℕ
    let h_infinite := h811
    exact (inferInstance))
theorem fact428 : Countable (CofiniteTopology ℕ) :=
  have h813 : Countable ℕ := inferInstance
  let : Countable ℕ := h813
  (by
    let X := ℕ
    let h_countable := h813
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact429 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact430 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h818 : Countable ℕ := inferInstance
  let : Countable ℕ := h818
  (by
    let X := ℕ
    let h_countable := h818
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact431 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact432 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact433 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have h823 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h823
  have _h822 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h823
    exact (inferInstance))
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact434 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact435 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact436 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact427 fact421 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact437 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h832 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h832
  (by
    let X := ℕ
    let h_infinite := h832
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact438 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact437 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact439 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact424 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact440 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact441 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact437 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact442 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic20 _ _ _ fact440 fact441 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact443 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact444 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact445 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact446 : ¬(Subsingleton (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact417 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact447 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic16 _ _ _ fact427 fact446 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℕ)))
theorem fact448 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic36 _ _ _ fact428 fact432 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact449 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact437 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact450 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact451 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ _ fact440 fact449 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℕ)))
theorem fact452 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h859 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h859
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact453 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h861 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h862 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h861
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h862
  have h863 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h861
    let h_uncountable := h862
    exact (inferInstance))
  let : Infinite ℝ := h863
  (by
    let X := ℝ
    let h_continuum := h861
    let h_uncountable := h862
    let h_infinite := h863
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact454 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact455 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h869 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h870 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h869
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h870
  have h871 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h869
    let h_uncountable := h870
    exact (inferInstance))
  let : Infinite ℝ := h871
  (by
    let X := ℝ
    let h_continuum := h869
    let h_uncountable := h870
    let h_infinite := h871
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact456 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact455 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact457 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact458 : R0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact459 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h880 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h881 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h880
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h881
  (by
    let X := ℝ
    let h_continuum := h880
    let h_uncountable := h881
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact460 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact459 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact461 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact462 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ _ fact458 fact461 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact463 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic32 _ _ _ fact456 fact462 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact464 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact465 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact466 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h893 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h894 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h893
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h894
  have h895 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h893
    let h_uncountable := h894
    exact (inferInstance))
  let : Infinite ℝ := h895
  (by
    let X := ℝ
    let h_continuum := h893
    let h_uncountable := h894
    let h_infinite := h895
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact467 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact466 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact468 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic20 _ _ _ fact465 fact467 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact469 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact470 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h900 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h901 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h900
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h901
  have h902 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h900
    let h_uncountable := h901
    exact (inferInstance))
  let : Infinite ℝ := h902
  (by
    let X := ℝ
    let h_continuum := h900
    let h_uncountable := h901
    let h_infinite := h902
    exact (inferInstance))
theorem fact471 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact472 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have h907 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h908 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h907
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h908
  have h909 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h907
    let h_uncountable := h908
    exact (inferInstance))
  let : Infinite ℝ := h909
  have _h906 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h907
    let h_uncountable := h908
    let h_infinite := h909
    exact (inferInstance))
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact473 : SigmaCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact474 : LindelofSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact473 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact475 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h916 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h916
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact476 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact477 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact475 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact478 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact479 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact480 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic16 _ _ _ fact471 fact459 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact481 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact482 : SeqCompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact483 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact453 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact484 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic16 _ _ _ fact470 fact483 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact485 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact466 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact486 : WeaklyLocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact487 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic22 _ _ _ fact465 fact485 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact488 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact489 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact490 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact491 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact490 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact492 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact493 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ fact488 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact494 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic14 _ _ _ fact492 fact493 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact495 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ fact494 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact496 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic32 _ _ _ fact491 fact495 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact497 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact496 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact498 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact499 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact500 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic20 _ _ _ fact491 fact493 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact501 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic2 _ _ _ fact499 fact500 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact502 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic0 _ _ fact491 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact503 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact504 : ¬(Countable TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact505 : ∀ S : Set (Set TopologyByExample.CofiniteRightRayOmegaOnePlusOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact506 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact507 : ¬(DiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic21 _ _ _ fact505 fact504 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (h1 := h1))
theorem fact508 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact509 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact508 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact510 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact511 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  have _h973 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact512 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact513 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact512 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact514 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact515 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic0 _ _ fact514 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact516 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact490 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact517 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic42 _ _ _ fact502 fact494 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact518 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic16 _ _ _ fact490 fact493 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact519 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact520 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic16 _ _ _ fact506 fact510 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact521 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic16 _ _ _ fact490 fact513 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact522 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact523 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic16 _ _ _ fact502 fact507 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact524 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ fact518 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact525 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ fact518 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact526 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact527 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic16 _ _ _ fact502 fact513 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact528 : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
theorem fact529 : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.countable
theorem fact530 : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
theorem fact531 : CountablyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact532 : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) := TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
theorem fact533 : ¬(PerfectlyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic16 _ _ _ fact531 fact532 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact534 : ¬(NormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic47 _ _ _ _ fact529 fact530 fact533 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact535 : ¬(CompletelyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact536 : HereditarilyLindelofSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact537 : ¬(RegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic22 _ _ _ fact536 fact533 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact538 : ¬(CompletelyRegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact537 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact539 : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
theorem fact540 : TotallyDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic36 _ _ _ fact539 fact530 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact541 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ fact532 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact542 : ¬(DiscreteTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact543 : ¬(PreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic2 _ _ _ fact540 fact542 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact544 : ¬(TopologyByExample.SubmetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic22 _ _ _ fact531 fact541 (fun _ _ ↦ «conditional_rule.submetrizable-countably-compact-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact545 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic42 _ _ _ fact529 fact544 (fun _ _ ↦ «conditional_rule.countable-functionally-hausdorff-implies-submetrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact546 : ¬(LocallyConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic11 _ _ _ fact540 fact542 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact547 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic36 _ _ _ fact529 fact530 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact548 : ¬(LocallyPathConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic6 _ _ _ fact547 fact542 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact549 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ fact543 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact550 : ¬(SecondCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ fact532 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact551 : TopologicalSpace.SeparableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact552 : T0Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact553 : WeaklyLocallyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact554 : ¬(T2Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic11 _ _ _ fact553 fact537 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact555 : ¬(TotallySeparatedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ fact545 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact556 : ¬(T25Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ fact554 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact557 : ¬(ZeroDimensionalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ fact538 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact558 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact559 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact558 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact560 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact561 : ¬(CompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1061 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1062 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact560 («conditional_rule.product-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact562 : ¬(CompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact561 («conditional_rule.countable-power-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact563 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact564 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1067 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  propLogic43 _ _ fact563 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact565 : ¬(CompletelyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic31 _ _ fact564 («conditional_rule.countable-power-completely-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact566 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact567 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact568 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic32 _ _ _ fact566 fact567 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact569 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact568 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact570 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact569 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact571 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1078 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1079 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact570 («conditional_rule.product-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact572 : ¬(CompletelyRegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact571 («conditional_rule.countable-power-completely-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact573 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact574 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact575 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact576 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic36 _ _ _ fact574 fact575 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact577 : SeqCompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic13 _ _ _ fact573 fact576 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact578 : SeqCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic24 _ _ fact577 («conditional_rule.countable-power-sequentially-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact579 : CountablyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact578 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact580 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact581 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact582 : PreirreducibleSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic13 _ _ _ fact580 fact581 (fun _ _ ↦ «conditional_rule.product-hyperconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact583 : PreirreducibleSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic24 _ _ fact582 («conditional_rule.countable-power-hyperconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact584 : ExtremallyDisconnected (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact583 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact585 : ¬(LindelofSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1098 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic43 _ _ fact558 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact586 : ¬(LindelofSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic31 _ _ fact585 («conditional_rule.countable-power-lindelof» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact587 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact588 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact587 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact589 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact581 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact590 : LocallyConnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic13 _ _ _ fact588 fact589 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact591 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact592 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact593 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact581 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact594 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact593 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact595 : PreconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic13 _ _ _ fact592 fact594 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact596 : LocallyConnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic49 _ _ _ fact590 fact595 («conditional_rule.countable-power-locally-connected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact597 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact567 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact598 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact597 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact599 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1123 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1124 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact598 («conditional_rule.product-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact600 : ¬(TopologicalSpace.MetrizableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact599 («conditional_rule.countable-power-metrizable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact601 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact602 : NormalSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact603 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact604 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic36 _ _ _ fact602 fact603 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact605 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact606 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic36 _ _ _ fact605 fact593 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact607 : TopologyByExample.UltraconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic13 _ _ _ fact604 fact606 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact608 : TopologyByExample.UltraconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic24 _ _ fact607 («conditional_rule.countable-power-ultraconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact609 : NormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact608 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact610 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact568 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact611 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1145 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic43 _ _ fact610 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact612 : ¬(PerfectlyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic31 _ _ fact611 («conditional_rule.countable-power-perfectly-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact613 : ¬(RegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1150 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1151 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact569 («conditional_rule.product-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact614 : ¬(RegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact613 («conditional_rule.countable-power-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact615 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact558 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact616 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1158 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic43 _ _ fact615 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact617 : ¬(SecondCountableTopology (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact616 («conditional_rule.countable-power-second-countable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact618 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact619 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact575 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact620 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic13 _ _ _ fact618 fact619 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact621 : TopologicalSpace.SeparableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic24 _ _ fact620 («conditional_rule.countable-power-separable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact622 : ¬(SigmaCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic50 _ _ fact561 («conditional_rule.countable-power-sigma-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact623 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact624 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact623 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact625 : T0Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic13 _ _ _ fact566 fact624 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact626 : T0Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic24 _ _ fact625 («conditional_rule.countable-power-t0» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact627 : ¬(T1Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1177 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1178 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact567 («conditional_rule.product-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact628 : ¬(T1Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact627 («conditional_rule.countable-power-t1» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact629 : ¬(T2Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1183 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1184 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact597 («conditional_rule.product-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact630 : ¬(T2Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact629 («conditional_rule.countable-power-t2» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact631 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact567 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact632 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1191 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1192 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact631 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact633 : ¬(TotallyDisconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact632 («conditional_rule.countable-power-totally-disconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact634 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact597 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact635 : ¬(TotallySeparatedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1199 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1200 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact634 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact636 : ¬(TotallySeparatedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact635 («conditional_rule.countable-power-totally-separated» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact637 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact597 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact638 : ¬(T25Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1207 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1208 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact637 («conditional_rule.product-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact639 : ¬(T25Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact638 («conditional_rule.countable-power-urysohn» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact640 : ¬(WeaklyLocallyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic50 _ _ fact561 («conditional_rule.countable-power-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact641 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ _ fact566 fact634 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact642 : ¬(ZeroDimensionalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h1217 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  have _h1218 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic48 _ _ _ fact641 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact643 : ¬(ZeroDimensionalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact642 («conditional_rule.countable-power-zero-dimensional» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact644 : ∃ s : Set TopologyByExample.DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.DeletedDiameter.exists_closed_discrete_continuum_le
theorem fact645 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_pseudocompactSpace
theorem fact646 : ¬(CountablyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact647 : ¬(CompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact648 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.separableSpace
theorem fact649 : ¬(NormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic51 _ _ _ fact648 fact644 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact650 : ¬(CompletelyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact649 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedDiameter)))
theorem fact651 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_semiregularSpace
theorem fact652 : ¬(RegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact651 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact653 : ¬(CompletelyRegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact652 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact654 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.pathPreconnectedSpace
theorem fact655 : PreconnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact654 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact656 : ¬(∀ s : Set TopologyByExample.DeletedDiameter, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic52 _ _ fact644 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.DeletedDiameter)) (h1 := h1))
theorem fact657 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic51 _ _ _ fact648 fact644 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact658 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact652 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact659 : ¬(DiscreteTopology TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact658 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedDiameter)))
theorem fact660 : FirstCountableTopology TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.firstCountableTopology
theorem fact661 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.submetrizableSpace
theorem fact662 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact661 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedDiameter)))
theorem fact663 : ¬(LindelofSpace TopologyByExample.DeletedDiameter) :=
  propLogic8 _ _ fact656 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DeletedDiameter)))
theorem fact664 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.locallyArcConnectedSpace
theorem fact665 : LocallyPathConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic4 _ _ fact664 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact666 : LocallyConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact665 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact667 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic8 _ _ fact657 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact668 : ¬(SecondCountableTopology TopologyByExample.DeletedDiameter) :=
  propLogic8 _ _ fact663 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact669 : ¬(SigmaCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic8 _ _ fact663 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact670 : T25Space TopologyByExample.DeletedDiameter :=
  propLogic4 _ _ fact662 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedDiameter)))
theorem fact671 : T2Space TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact670 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedDiameter)))
theorem fact672 : T1Space TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact671 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedDiameter)))
theorem fact673 : T0Space TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedDiameter)))
theorem fact674 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedDiameter) :=
  propLogic16 _ _ _ fact655 fact659 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedDiameter)))
theorem fact675 : ¬(TotallySeparatedSpace TopologyByExample.DeletedDiameter) :=
  propLogic8 _ _ fact674 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact676 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic21 _ _ _ fact671 fact652 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact677 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedDiameter) :=
  propLogic8 _ _ fact653 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact678 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact679 : ¬(Finite ℕ) :=
  have h1277 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1277
  (by
    let X := ℕ
    let h_infinite := h1277
    exact (Infinite.not_finite))
theorem fact680 : ¬(CompactSpace ℕ) :=
  propLogic20 _ _ _ fact678 fact679 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact681 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1280 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1280
  have _h1279 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1280
    exact (inferInstance))
  have h1282 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1282
  have _h1281 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1282
    exact (inferInstance))
  propLogic53 _ _ _ fact680 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact682 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact683 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact682 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact684 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact683 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact685 : CompletelyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h1291 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1291
  have _h1290 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1291
    exact (inferInstance))
  propLogic54 _ _ _ fact678 fact684 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact686 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact687 : CompletelyRegularSpace ℕ :=
  propLogic0 _ _ fact686 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact688 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact682 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact689 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact688 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact690 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact687 fact689 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact691 : ¬(Subsingleton ℕ) :=
  propLogic8 _ _ fact679 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact692 : ¬(PreconnectedSpace ℕ) :=
  propLogic20 _ _ _ fact678 fact691 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact693 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1309 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1309
  have _h1308 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1309
    exact (inferInstance))
  have h1311 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1311
  have _h1310 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1311
    exact (inferInstance))
  propLogic53 _ _ _ fact692 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact694 : Countable ℕ :=
  have h1317 : Countable ℕ := inferInstance
  let : Countable ℕ := h1317
  (by
    let X := ℕ
    let h_countable := h1317
    exact (inferInstance))
theorem fact695 : LindelofSpace ℕ :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact696 : ¬(CountablyCompactSpace ℕ) :=
  propLogic6 _ _ _ fact695 fact680 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact697 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1321 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1321
  have _h1320 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1321
    exact (inferInstance))
  propLogic43 _ _ fact696 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact698 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact683 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact699 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h1327 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1327
  have _h1326 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1327
    exact (inferInstance))
  propLogic54 _ _ _ fact678 fact698 («conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact700 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact701 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact700 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℕ)))
theorem fact702 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact703 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact702 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact704 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact701 fact703 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact705 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact706 : LindelofSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic56 _ _ _ _ _ fact695 fact705 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact707 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact708 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact709 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact710 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact709 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact711 : LocallyConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact707 fact710 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact712 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact713 : LocallyPathConnectedSpace ℕ :=
  propLogic4 _ _ fact712 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact714 : LocallyPathConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact713 fact709 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact715 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact682 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact716 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1361 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1361
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1361
    exact (not_subsingleton X))
theorem fact717 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic16 _ _ _ fact715 fact716 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact718 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact717 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact719 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1365 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1365
  have _h1364 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1365
    exact (inferInstance))
  have h1367 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1367
  have _h1366 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1367
    exact (inferInstance))
  propLogic57 _ _ _ fact718 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact720 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact682 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact721 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact720 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact722 : NormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h1375 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1375
  have _h1374 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1375
    exact (inferInstance))
  propLogic58 _ _ _ fact678 fact721 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact723 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic8 _ _ fact692 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact724 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1381 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1381
  have _h1380 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1381
    exact (inferInstance))
  have h1383 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1383
  have _h1382 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1383
    exact (inferInstance))
  propLogic53 _ _ _ fact723 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact725 : PerfectlyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h1387 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1387
  have _h1386 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1387
    exact (inferInstance))
  propLogic58 _ _ _ fact678 fact683 («conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact726 : RegularSpace ℕ :=
  propLogic4 _ _ fact700 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact727 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact689 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact728 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact726 fact727 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact729 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact730 : SecondCountableTopology ℕ :=
  propLogic9 _ _ _ fact700 fact729 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact731 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact730 fact702 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact732 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact702 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact733 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact729 fact732 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact734 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic8 _ _ fact697 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact735 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact736 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact705 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact737 : SigmaCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact735 fact736 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact738 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact739 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact702 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact740 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact738 fact739 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact741 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic16 _ _ _ fact682 fact716 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact742 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1423 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1423
  have _h1422 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1423
    exact (inferInstance))
  have h1425 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1425
  have _h1424 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1425
    exact (inferInstance))
  propLogic57 _ _ _ fact741 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact743 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ fact741 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact744 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1431 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1431
  have _h1430 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1431
    exact (inferInstance))
  have h1433 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1433
  have _h1432 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1433
    exact (inferInstance))
  propLogic57 _ _ _ fact743 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact745 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1437 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1437
  have _h1436 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1437
    exact (inferInstance))
  have h1439 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1439
  have _h1438 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1439
    exact (inferInstance))
  propLogic57 _ _ _ fact717 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact746 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact682 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact747 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic32 _ _ _ fact682 fact716 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact748 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic16 _ _ _ fact746 fact747 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact749 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1449 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1449
  have _h1448 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1449
    exact (inferInstance))
  have h1451 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1451
  have _h1450 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1451
    exact (inferInstance))
  propLogic57 _ _ _ fact748 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact750 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ fact717 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact751 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1457 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1457
  have _h1456 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1457
    exact (inferInstance))
  have h1459 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1459
  have _h1458 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1459
    exact (inferInstance))
  propLogic57 _ _ _ fact750 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact752 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ fact717 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact753 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h1465 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1465
  have _h1464 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1465
    exact (inferInstance))
  have h1467 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1467
  have _h1466 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1467
    exact (inferInstance))
  propLogic57 _ _ _ fact752 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact754 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact755 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact705 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact756 : WeaklyLocallyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact754 fact755 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact757 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic55 _ _ _ fact686 fact688 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact758 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DoubleOriginPlane) := TopologyByExample.DoubleOriginPlane.not_pseudocompactSpace
theorem fact759 : ¬(CountablyCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact758 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact760 : ¬(CompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact759 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact761 : T2Space TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.t2Space
theorem fact762 : T1Space TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact761 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact763 : R0Space TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact762 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact764 : T0Space TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact762 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact765 : ¬(T25Space TopologyByExample.DoubleOriginPlane) := TopologyByExample.DoubleOriginPlane.not_t25Space
theorem fact766 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact765 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact767 : ¬(CompletelyRegularSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic2 _ _ _ fact764 fact766 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact768 : ¬(NormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic11 _ _ _ fact763 fact767 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact769 : ¬(CompletelyNormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact768 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact770 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.pathPreconnectedSpace
theorem fact771 : PreconnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact770 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact772 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic8 _ _ fact758 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact773 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic42 _ _ _ fact770 fact772 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact774 : ¬(DiscreteTopology TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact773 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact775 : SecondCountableTopology TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.secondCountableTopology
theorem fact776 : FirstCountableTopology TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact775 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact777 : TopologyByExample.HasClosedPoint TopologyByExample.DoubleOriginPlane :=
  have _h1506 : Nonempty TopologyByExample.DoubleOriginPlane := inferInstance
  propLogic0 _ _ fact762 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact778 : LindelofSpace TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact775 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact779 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.locallyArcConnectedSpace
theorem fact780 : LocallyPathConnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic4 _ _ fact779 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact781 : LocallyConnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact780 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact782 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic8 _ _ fact766 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact783 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact784 : ¬(PerfectlyNormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic8 _ _ fact769 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact785 : ¬(RegularSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic20 _ _ _ fact764 fact765 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact786 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleOriginPlane :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact787 : ¬(SeqCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic8 _ _ fact759 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact788 : SigmaCompactSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.sigmaCompactSpace
theorem fact789 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic16 _ _ _ fact771 fact774 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact790 : ¬(TotallySeparatedSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact765 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact791 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic21 _ _ _ fact761 fact785 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact792 : ¬(ZeroDimensionalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic22 _ _ _ fact764 fact790 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact793 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact794 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1535 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1537 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1537
  have _h1536 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1537
    exact (inferInstance))
  propLogic27 _ _ _ fact793 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact795 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact796 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact795 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact797 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact798 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact797 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact799 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic15 _ _ _ fact796 fact798 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact800 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact801 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic6 _ _ _ fact800 fact793 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact802 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact801 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact803 : ¬(CountablyCompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have h1552 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1552
  have _h1551 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1552
    exact (inferInstance))
  propLogic31 _ _ fact802 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact804 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact805 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact804 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact806 : LindelofSpace ℝ :=
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact807 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact808 : LindelofSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic59 _ _ _ _ _ fact806 fact807 («conditional_rule.product-lindelof-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact809 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact810 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact811 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1568 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1568
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1568
    exact (not_subsingleton X))
theorem fact812 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact810 fact811 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact813 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact809 fact812 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact814 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact815 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1572 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1574 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1574
  have _h1573 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1574
    exact (inferInstance))
  propLogic60 _ _ _ fact814 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact816 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact817 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact816 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact818 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic15 _ _ _ fact817 fact806 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact819 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact820 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact819 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact821 : TopologicalSpace.SeparableSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic15 _ _ _ fact818 fact820 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact822 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact807 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact823 : SigmaCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic15 _ _ _ fact805 fact822 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact824 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact797 fact811 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact825 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1592 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1594 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1594
  have _h1593 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1594
    exact (inferInstance))
  propLogic60 _ _ _ fact824 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact826 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact824 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact827 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1599 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1601 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1601
  have _h1600 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1601
    exact (inferInstance))
  propLogic60 _ _ _ fact826 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact828 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1604 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1606 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1606
  have _h1605 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1606
    exact (inferInstance))
  propLogic60 _ _ _ fact813 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact829 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic32 _ _ _ fact797 fact811 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact830 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact798 fact829 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact831 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1613 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1615 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1615
  have _h1614 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1615
    exact (inferInstance))
  propLogic60 _ _ _ fact830 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact832 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact813 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact833 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1620 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1622 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1622
  have _h1621 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1622
    exact (inferInstance))
  propLogic60 _ _ _ fact832 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact834 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact813 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact835 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1627 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1629 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1629
  have _h1628 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1629
    exact (inferInstance))
  propLogic60 _ _ _ fact834 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact836 : WeaklyLocallyCompactSpace ℝ :=
  propLogic4 _ _ fact804 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact837 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact807 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact838 : WeaklyLocallyCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic15 _ _ _ fact836 fact837 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact839 : ¬(IndiscreteTopology ℝ) :=
  propLogic8 _ _ fact793 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact840 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic16 _ _ _ fact796 fact839 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact841 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1642 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1644 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1644
  have _h1643 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1644
    exact (inferInstance))
  propLogic27 _ _ _ fact840 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact842 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact843 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact842 fact298 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact844 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1654 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1654
  have h1655 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1654
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1655
  have h1656 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1654
    let h_nontrivial := h1655
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1656
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1654
    let h_nontrivial := h1655
    let h_nonempty := h1656
    exact (inferInstance))
theorem fact845 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact844 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact846 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact845 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact847 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact848 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact847 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact849 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1664 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1664
  have h1665 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1664
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1665
  have h1666 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1664
    let h_nontrivial := h1665
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1666
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1664
    let h_nontrivial := h1665
    let h_nonempty := h1666
    exact (not_subsingleton _))
theorem fact850 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact848 fact849 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact851 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact846 fact850 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact852 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact851 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact853 : ¬(PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1671 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have h1673 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1673
  have _h1672 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1673
    exact (inferInstance))
  propLogic23 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact854 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact855 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact854 fact310 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact856 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact857 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact856 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact858 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact857 fact314 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact859 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1686 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic9 _ _ _ fact842 fact846 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact860 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic62 _ _ _ fact859 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact861 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact862 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact861 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact863 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact862 fact322 («conditional_rule.sum-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact864 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact856 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact865 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact864 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact866 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact865 fact327 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact867 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact864 fact330 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact868 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1707 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1707
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1707
    exact (not_countable))
theorem fact869 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic63 _ _ _ _ _ fact842 fact845 fact857 fact868 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact870 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact869 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact871 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact870 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact872 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact847 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact873 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact872 fact338 («conditional_rule.sum-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact874 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1716 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have h1718 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1718
  have _h1717 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1718
    exact (inferInstance))
  propLogic23 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact875 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic16 _ _ _ fact844 fact868 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact876 : ¬(HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact875 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact877 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ _ fact862 fact876 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact878 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact877 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact879 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact869 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact880 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact846 fact879 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact881 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact880 («conditional_rule.sum-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact882 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact845 fact316 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact883 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ _ fact845 fact868 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact884 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact883 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact885 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact875 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact886 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact885 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact887 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact842 fact847 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact888 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact887 fact351 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact889 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact861 fact353 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact890 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact846 fact317 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact891 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic52 _ _ fact844 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact892 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact856 fact891 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact893 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact892 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact894 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact869 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact895 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact892 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact896 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact895 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact897 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact869 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact898 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact897 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact899 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact879 («conditional_rule.sum-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact900 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact901 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic61 _ _ _ fact900 fact373 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact902 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact851 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact903 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact902 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact904 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1780 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1780
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1780
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact905 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact906 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h1783 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1783
  have h1784 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1783
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1784
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1783
    let h_infinite := h1784
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact907 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact906 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact908 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1790 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1790
  have h1791 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1790
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1791
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1790
    let h_infinite := h1791
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact909 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact908 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact910 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic32 _ _ _ fact907 fact909 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact911 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact912 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact906 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact913 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact914 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact913 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact915 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact916 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact915 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact917 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic36 _ _ _ fact907 fact916 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact918 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic52 _ _ fact906 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact919 : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact917 fact918 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact920 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact921 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact920 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact922 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact911 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact923 : TopologyByExample.HasClosedPoint (OnePoint (WithDiscreteTopology ℝ)) :=
  have _h1814 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic0 _ _ fact916 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact924 : SigmaCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact911 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact925 : LindelofSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact924 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact926 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact913 fact905 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact927 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact926 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact928 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact904 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact929 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact911 fact915 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact930 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact915 fact910 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact931 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact922 fact904 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact932 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact933 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact904 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact934 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact921 fact928 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact935 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact936 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact916 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact937 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic64 _ _ _ fact913 fact936 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact938 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic15 _ _ _ fact936 fact932 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact939 : WeaklyLocallyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact911 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact940 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact941 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact942 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact943 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact944 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact945 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact944 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact946 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact943 fact945 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact947 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact940 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact948 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact947 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact949 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact942 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact950 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact951 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact952 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact951 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact953 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact954 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact953 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact955 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1868 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic0 _ _ fact954 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact956 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ fact941 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact957 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact944 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact958 : LindelofSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact957 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact959 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact960 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact959 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact961 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact962 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ fact942 fact958 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact963 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact942 fact962 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact964 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact965 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1887 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic8 _ _ fact950 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact966 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact954 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact967 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic22 _ _ _ fact947 fact965 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact968 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic1 _ _ fact967 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact969 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ fact968 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact970 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic4 _ _ fact952 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact971 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic16 _ _ _ fact948 fact956 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact972 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact973 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact974 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact973 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact975 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ _ fact974 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact976 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ _ fact972 fact975 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact977 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1911 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact978 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic65 _ _ _ fact972 fact977 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact979 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact980 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ _ fact972 fact979 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact981 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact982 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ _ fact981 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact983 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic65 _ _ _ fact972 fact982 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact984 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact985 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact972 fact984 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact986 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact987 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact986 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact988 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact987 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact989 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ _ fact988 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact990 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact972 fact989 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact991 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ _ fact987 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact992 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact972 fact991 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact993 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1941 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact994 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic66 _ _ _ fact972 fact993 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact995 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic1 _ _ fact994 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact996 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact997 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact972 fact996 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact998 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1951 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact999 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic66 _ _ _ fact972 fact998 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1000 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic8 _ _ fact981 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1001 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic26 _ _ fact1000 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1002 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic66 _ _ _ fact972 fact1001 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1003 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1004 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ _ fact1003 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1005 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact972 fact1004 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1006 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1007 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact972 fact1006 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1008 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic67 _ _ fact972 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1009 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic8 _ _ fact1008 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1010 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1011 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact972 fact1010 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1012 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic11 _ _ _ fact1011 fact994 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1013 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic67 _ _ fact972 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1014 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1015 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic8 _ _ fact1012 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1016 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic8 _ _ fact1012 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1017 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic67 _ _ fact972 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1018 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1019 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact1018 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact1020 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1993 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic0 _ _ fact1019 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1021 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic68 _ _ _ fact1020 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1022 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1023 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ _ fact1021 fact1022 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1024 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1025 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1024 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1026 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ _ fact1021 fact1025 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1027 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact570 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1028 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ _ fact1021 fact1027 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1029 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1030 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1029 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1031 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact573 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1032 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1030 fact1031 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1033 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1021 fact1032 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1034 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic4 _ _ fact1033 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1035 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1036 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1037 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1035 fact1036 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1038 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic72 _ _ _ fact1021 fact1037 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1039 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact558 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1040 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic73 _ _ _ fact1021 fact1039 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1041 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1042 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1041 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1043 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact1042 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1044 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1043 fact588 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1045 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1021 fact1044 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1046 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1042 fact587 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1047 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1021 fact1046 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1048 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact569 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1049 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic73 _ _ _ fact1021 fact1048 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1050 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1051 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact1029 fact1018 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1052 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1051 fact602 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1053 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1021 fact1052 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1054 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ fact1024 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1055 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1054 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1056 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic73 _ _ _ fact1021 fact1055 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1057 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1058 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic8 _ _ fact1057 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1059 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1058 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1060 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic73 _ _ _ fact1021 fact1059 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1061 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1062 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1061 fact618 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1063 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1021 fact1062 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1064 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1035 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1065 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1064 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1066 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic15 _ _ _ fact1065 fact1030 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1067 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1066 fact573 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1068 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1021 fact1067 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1069 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact559 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1070 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic73 _ _ _ fact1021 fact1069 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1071 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic67 _ _ fact1021 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1072 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic8 _ _ fact1071 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1073 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1029 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1074 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1075 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1073 fact1074 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1076 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1021 fact1075 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1077 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic11 _ _ _ fact1076 fact1049 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1078 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic8 _ _ fact1077 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1079 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1080 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1081 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact1082 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1081 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact1083 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact807 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1084 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact1085 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact797 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1086 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1085 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1087 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1088 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1089 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1088 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1090 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1091 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1090 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1092 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1082 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact1093 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic36 _ _ _ fact807 fact810 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1094 : CompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (WithTopology Bool ⊤)))
theorem fact1095 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact1080 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1096 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2129 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2129
  have _h2128 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2129
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact1097 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact1098 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1099 : FirstCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact1087 («conditional_rule.open-extension-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1100 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact1101 : LindelofSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (WithTopology Bool ⊤)))
theorem fact1102 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact1089 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1103 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact1088 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1104 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2147 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2147
  have _h2146 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2147
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact1105 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact1106 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1107 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2155 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2155
  have _h2154 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2155
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1108 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2159 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2159
  have _h2158 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2159
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact1109 : SecondCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact819 («conditional_rule.open-extension-second-countable» (X := (WithTopology Bool ⊤)))
theorem fact1110 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact820 («conditional_rule.open-extension-separable» (X := (WithTopology Bool ⊤)))
theorem fact1111 : SeqCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1112 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact1113 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic28 _ _ fact824 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact1114 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2173 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2173
  have _h2172 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2173
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact1115 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2177 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2177
  have _h2176 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2177
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact1116 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2181 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2181
  have _h2180 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2181
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1117 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2185 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2185
  have _h2184 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2185
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact1118 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2189 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2189
  have _h2188 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2189
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact1119 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact1120 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h2195 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2195
  have _h2194 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2195
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact1121 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact1122 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact1123 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ fact1122 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1124 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic20 _ _ _ fact1121 fact1123 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact1125 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact1126 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact1127 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact1128 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1127 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1129 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1128 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1130 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact1131 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1130 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1132 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1131 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1133 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact1125 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1134 : FirstCountableTopology TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.firstCountableTopology
theorem fact1135 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact1136 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h2212 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  propLogic9 _ _ _ fact1125 fact1135 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact1137 : LindelofSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact1121 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.IntegerBroom)))
theorem fact1138 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact1139 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ fact1138 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1140 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1128 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1141 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1130 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1142 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ fact1126 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1143 : SecondCountableTopology TopologyByExample.IntegerBroom :=
  propLogic36 _ _ _ fact1121 fact1134 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.IntegerBroom)))
theorem fact1144 : TopologicalSpace.SeparableSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact1121 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.IntegerBroom)))
theorem fact1145 : SeqCompactSpace TopologyByExample.IntegerBroom :=
  propLogic9 _ _ _ fact1125 fact1130 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1146 : SigmaCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact1125 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1147 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic75 _ _ _ _ fact1121 fact1141 fact1142 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1148 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact1125 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1149 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic11 _ _ _ fact1148 fact1128 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1150 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ fact1147 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact1151 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ fact1149 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact1152 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ fact1149 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact1153 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ fact1129 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1154 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact1155 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1154 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact1156 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact1157 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact1158 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic15 _ _ _ fact1156 fact1157 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact1159 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1154 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact1160 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact1161 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1160 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1162 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1161 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1163 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic8 _ _ fact1162 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1164 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic76 _ _ _ _ _ fact1155 fact1158 fact1159 fact1163 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact1165 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1164 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact1166 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact1167 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact1166 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact1168 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1156 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact1169 : TopologicalSpace.SeparableSpace TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1156 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrregularLattice)))
theorem fact1170 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1157 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact1171 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact1155 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact1172 : T25Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact1154 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact1173 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic21 _ _ _ fact1155 fact1161 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1174 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact1175 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1176 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact1177 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1176 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1178 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1177 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1179 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1180 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact1181 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic36 _ _ _ fact1179 fact1180 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1182 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ fact1176 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1183 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact1181 fact1182 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1184 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1183 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1185 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact1186 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1185 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1187 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ fact1175 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1188 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic20 _ _ _ fact1181 fact1187 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1189 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ _ fact1186 fact1188 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1190 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1174 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1191 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact1192 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1182 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1193 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1180 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1194 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1174 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1195 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
theorem fact1196 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1197 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic21 _ _ _ fact1196 fact1183 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1198 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1197 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1199 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic36 _ _ _ fact1179 fact1194 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1200 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ fact1184 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1201 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact1193 fact1183 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1202 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1180 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1203 : ¬(SeqCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ fact1177 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1204 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1180 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1205 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact1179 fact1187 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1206 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic42 _ _ _ fact1185 fact1205 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1207 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ fact1205 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1208 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ fact1197 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1209 : WeaklyLocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1195 (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1210 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact1179 fact1192 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1211 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1212 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1211 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1213 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1214 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1215 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ fact1214 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1216 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic77 _ _ _ _ fact1212 fact1213 fact1215 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1217 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1218 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2339 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2338 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1217 h2339
    exact h2338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1219 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2342 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h2341 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1217 h2342
    exact h2341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1220 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2343 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h2340 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1219 h2343
    exact h2340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1221 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2347 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h2346 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1219 h2347
    exact h2346
theorem fact1222 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1218 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1223 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic13 _ _ _ fact1221 fact1222 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1224 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic13 _ _ _ fact1223 fact1222 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1225 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1226 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1218 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1227 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ fact1214 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1228 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic16 _ _ _ fact1218 fact1227 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1229 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1228 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1230 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact1231 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h2361 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1232 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ fact1214 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1233 : ¬(IndiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ fact1215 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1234 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1218 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1235 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1234 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1236 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ _ fact1211 fact1229 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1237 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1220 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1238 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ fact1216 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1239 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic14 _ _ _ fact1211 fact1238 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1240 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic21 _ _ _ fact1235 fact1232 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1241 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ fact1214 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1242 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1241 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1243 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2386 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2385 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic15 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1219 fact1226 h2386
    exact h2385
theorem fact1244 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1212 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1245 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic16 _ _ _ fact1225 fact1229 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1246 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ fact1245 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1247 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic15 _ _ _ fact1244 fact1223 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1248 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic16 _ _ _ fact1225 fact1233 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1249 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2400 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2400
  have h2401 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2400
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2401
  have h2402 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2402
  have h2403 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2403
  have h2404 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2400
    let h_nonempty := h2401
    let h_no_bot := h2402
    let h_countable := h2403
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2400
    let h_nonempty := h2401
    let h_no_bot := h2402
    let h_countable := h2403
    let h_countable_coinitial := h2404
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1250 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1249 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1251 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2407 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2407
  have h2408 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2407
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2408
  have _h2406 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2407
    let h_nonempty := h2408
    exact (inferInstance))
  have h2410 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2410
  have _h2409 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2410
    exact (inferInstance))
  propLogic78 _ _ _ fact1250 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1252 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1253 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1252 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1254 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have h2417 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2417
  have _h2416 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2417
    exact (inferInstance))
  propLogic72 _ _ _ fact797 fact1253 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1255 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1252 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1256 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1257 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2427 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2427
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2427
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1258 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ _ fact1256 fact1257 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1259 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic16 _ _ _ fact1255 fact1258 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1260 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1259 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1261 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2432 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2432
  have h2433 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2432
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2433
  have _h2431 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2432
    let h_nonempty := h2433
    exact (inferInstance))
  have h2435 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2435
  have _h2434 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2435
    exact (inferInstance))
  propLogic78 _ _ _ fact1260 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1262 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact1263 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2439 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2439
  have _h2438 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2439
    exact (inferInstance))
  propLogic31 _ _ fact1249 («conditional_rule.product-countably-compact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1264 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2443 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2443
  have h2444 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2443
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2443
    let h_countable_cofinal_below := h2444
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1265 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact1264 fact1087 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1266 : LindelofSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1262 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1267 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1252 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1268 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1267 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1269 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact1268 fact1089 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1270 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact1267 fact1088 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1271 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2458 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2458
  have h2459 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2458
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2459
  have _h2457 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2458
    let h_nonempty := h2459
    exact (inferInstance))
  have h2461 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2461
  have _h2460 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2461
    exact (inferInstance))
  propLogic79 _ _ _ fact814 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1272 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1253 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1273 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have h2467 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2467
  have _h2466 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2467
    exact (inferInstance))
  propLogic74 _ _ _ fact797 fact1272 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1274 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2473 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2473
  have h2474 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2473
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2474
  have h2475 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2475
  have h2476 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2476
  have h2477 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2473
    let h_nonempty := h2474
    let h_no_bot := h2475
    let h_countable := h2476
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2473
    let h_nonempty := h2474
    let h_no_bot := h2475
    let h_countable := h2476
    let h_countable_coinitial := h2477
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1275 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ fact1274 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1276 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ fact1275 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1277 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2481 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2481
  have _h2480 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2481
    exact (inferInstance))
  propLogic31 _ _ fact1276 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1278 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2485 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2485
  have h2486 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2485
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2486
  have _h2484 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2485
    let h_nonempty := h2486
    exact (inferInstance))
  have h2488 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2488
  have _h2487 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2488
    exact (inferInstance))
  propLogic78 _ _ _ fact1259 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1279 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2493 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2493
  (by
    let X := ℕᵒᵈ
    let h_countable := h2493
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1280 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic36 _ _ _ fact1279 fact1264 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1281 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact1280 fact819 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1282 : TopologicalSpace.SeparableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1262 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1283 : ¬(SeqCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact1263 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1284 : SigmaCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1262 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1285 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2504 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2504
  have h2505 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2504
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2505
  have _h2503 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2504
    let h_nonempty := h2505
    exact (inferInstance))
  have h2507 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2507
  have _h2506 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2507
    exact (inferInstance))
  propLogic79 _ _ _ fact824 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1286 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2511 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2511
  have h2512 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2511
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2512
  have _h2510 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2511
    let h_nonempty := h2512
    exact (inferInstance))
  have h2514 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2514
  have _h2513 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2514
    exact (inferInstance))
  propLogic79 _ _ _ fact826 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1287 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2518 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2518
  have h2519 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2518
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2519
  have _h2517 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2518
    let h_nonempty := h2519
    exact (inferInstance))
  have h2521 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2521
  have _h2520 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2521
    exact (inferInstance))
  propLogic79 _ _ _ fact813 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1288 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2525 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2525
  have h2526 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2525
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2526
  have _h2524 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2525
    let h_nonempty := h2526
    exact (inferInstance))
  have h2528 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2528
  have _h2527 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2528
    exact (inferInstance))
  propLogic79 _ _ _ fact830 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1289 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2532 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2532
  have h2533 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2532
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2533
  have _h2531 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2532
    let h_nonempty := h2533
    exact (inferInstance))
  have h2535 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2535
  have _h2534 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2535
    exact (inferInstance))
  propLogic79 _ _ _ fact832 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1290 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact1252 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1291 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact1290 fact1090 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1292 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2543 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2543
  have h2544 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2543
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2544
  have _h2542 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2543
    let h_nonempty := h2544
    exact (inferInstance))
  have h2546 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2546
  have _h2545 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2546
    exact (inferInstance))
  propLogic79 _ _ _ fact834 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1293 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1294 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact1293 fact837 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1295 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic16 _ _ _ fact1268 fact1276 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1296 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h2555 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2555
  have h2556 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2555
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2556
  have _h2554 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2555
    let h_nonempty := h2556
    exact (inferInstance))
  have h2558 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2558
  have _h2557 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2558
    exact (inferInstance))
  propLogic78 _ _ _ fact1295 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1297 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1298 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact1297 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1299 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1300 : PreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1299 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact1301 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1302 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1301 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1303 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1302 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1304 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1305 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2574 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h2573 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1304 h2574
    exact h2573
theorem fact1306 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1305 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1307 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h2576 : Nonempty TopologyByExample.OmegaOne := inferInstance
  propLogic0 _ _ fact1306 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1308 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1307 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1309 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic18 _ _ _ fact1302 fact1297 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1310 : ¬(LindelofSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact1309 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1311 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic25 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1312 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2587 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h2586 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic15 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1304 fact1302 h2587
    exact h2586
theorem fact1313 : SeqCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1312 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1314 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1309 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1315 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact1314 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1316 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1317 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1316 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1318 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1319 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1320 : CompactSpace Unit :=
  propLogic55 _ _ _ fact1318 fact1319 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1321 : Subsingleton Unit := inferInstance
theorem fact1322 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact1321 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1323 : PerfectlyNormalSpace Unit :=
  propLogic4 _ _ fact1322 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1324 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact1323 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1325 : CountablyCompactSpace Unit :=
  propLogic4 _ _ fact1320 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1326 : DiscreteTopology Unit :=
  propLogic0 _ _ fact1321 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1327 : ExtremallyDisconnected Unit :=
  propLogic4 _ _ fact1326 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1328 : Finite Unit :=
  propLogic0 _ _ fact1321 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact1329 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact1328 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact1330 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact1329 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1331 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1332 : TopologyByExample.PunctiformSpace Unit :=
  propLogic80 _ _ _ fact1319 fact1331 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact1333 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic4 _ _ fact1332 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact1334 : T1Space Unit :=
  propLogic0 _ _ fact1333 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact1335 : TopologyByExample.HasClosedPoint Unit :=
  have _h2622 : Nonempty Unit := inferInstance
  propLogic0 _ _ fact1334 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1336 : LocallyConnectedSpace Unit :=
  propLogic4 _ _ fact1326 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact1337 : LocallyPathConnectedSpace Unit :=
  propLogic4 _ _ fact1322 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (Unit)))
theorem fact1338 : TopologyByExample.UltraconnectedSpace Unit :=
  propLogic4 _ _ fact1322 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (Unit)))
theorem fact1339 : NormalSpace Unit :=
  propLogic0 _ _ fact1338 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (Unit)))
theorem fact1340 : SeqCompactSpace Unit :=
  propLogic4 _ _ fact1322 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1341 : WeaklyLocallyCompactSpace Unit :=
  propLogic4 _ _ fact1320 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1342 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1343 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1344 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic24 _ _ fact1343 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1345 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1346 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1347 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact1348 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1349 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic36 _ _ _ fact1347 fact1348 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1350 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact1351 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact1350 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1352 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic11 _ _ _ fact1349 fact1351 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1353 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic26 _ _ fact1352 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1354 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic8 _ _ fact1352 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1355 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic26 _ _ fact1354 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1356 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1357 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact1358 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact1357 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1359 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact1360 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact1359 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1361 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic18 _ _ _ fact1358 fact1360 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1362 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic8 _ _ fact1361 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1363 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic26 _ _ fact1362 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1364 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact1365 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic24 _ _ fact1364 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1366 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1367 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact1348 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1368 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic24 _ _ fact1367 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1369 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1370 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1371 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic26 _ _ fact464 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
theorem fact1372 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2684 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2685 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2684
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2685
  have h2686 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2684
    let h_uncountable := h2685
    exact (inferInstance))
  let : Infinite ℝ := h2686
  have _h2683 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2684
    let h_uncountable := h2685
    let h_infinite := h2686
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1373 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1374 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1375 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic81 _ _ fact455 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1376 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic26 _ _ fact459 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1377 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1378 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1379 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic24 _ _ fact476 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1380 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic24 _ _ fact477 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1381 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2706 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2707 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2706
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2707
  have h2708 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2706
    let h_uncountable := h2707
    exact (inferInstance))
  let : Infinite ℝ := h2708
  have _h2705 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2706
    let h_uncountable := h2707
    let h_infinite := h2708
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1382 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1383 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1384 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2716 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2717 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2716
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2717
  have h2718 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2716
    let h_uncountable := h2717
    exact (inferInstance))
  let : Infinite ℝ := h2718
  have _h2715 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2716
    let h_uncountable := h2717
    let h_infinite := h2718
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1385 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2722 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2723 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2722
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2723
  have h2724 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2722
    let h_uncountable := h2723
    exact (inferInstance))
  let : Infinite ℝ := h2724
  have _h2721 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2722
    let h_uncountable := h2723
    let h_infinite := h2724
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1386 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic26 _ _ fact460 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1387 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic24 _ _ fact481 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1388 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1389 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1390 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic24 _ _ fact465 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1391 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2738 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2739 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2738
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2739
  have h2740 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2738
    let h_uncountable := h2739
    exact (inferInstance))
  let : Infinite ℝ := h2740
  have _h2737 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2738
    let h_uncountable := h2739
    let h_infinite := h2740
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1392 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2744 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2745 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2744
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2745
  have h2746 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2744
    let h_uncountable := h2745
    exact (inferInstance))
  let : Infinite ℝ := h2746
  have _h2743 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2744
    let h_uncountable := h2745
    let h_infinite := h2746
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1393 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2750 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2751 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2750
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2751
  have h2752 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2750
    let h_uncountable := h2751
    exact (inferInstance))
  let : Infinite ℝ := h2752
  have _h2749 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2750
    let h_uncountable := h2751
    let h_infinite := h2752
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1394 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2756 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2757 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2756
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2757
  have h2758 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2756
    let h_uncountable := h2757
    exact (inferInstance))
  let : Infinite ℝ := h2758
  have _h2755 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2756
    let h_uncountable := h2757
    let h_infinite := h2758
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1395 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2762 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2763 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2762
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2763
  have h2764 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2762
    let h_uncountable := h2763
    exact (inferInstance))
  let : Infinite ℝ := h2764
  have _h2761 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2762
    let h_uncountable := h2763
    let h_infinite := h2764
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1396 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1397 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2770 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2771 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2770
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2771
  have h2772 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2770
    let h_uncountable := h2771
    exact (inferInstance))
  let : Infinite ℝ := h2772
  have _h2769 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2770
    let h_uncountable := h2771
    let h_infinite := h2772
    exact (inferInstance))
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1398 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1399 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact184 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1400 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2779 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1401 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1402 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1403 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact199 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1404 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1405 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1406 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1407 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1406 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1408 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact1407 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1409 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1410 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1409 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1411 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1410 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1412 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact1408 fact1411 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1413 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic24 _ _ fact1412 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1414 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic15 _ _ _ fact1407 fact1410 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1415 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic24 _ _ fact1414 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1416 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2808 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1417 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1418 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1419 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2815 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1420 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2818 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1421 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact227 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1422 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2824 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic31 _ _ fact225 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1423 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact1422 («conditional_rule.open-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1424 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1425 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1426 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic24 _ _ fact237 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1427 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2834 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1428 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2837 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1429 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2840 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1430 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2843 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1431 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2846 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1432 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1433 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2851 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1434 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1435 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1434 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1436 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1435 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1437 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact1438 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact1439 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic64 _ _ _ fact1437 fact1438 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1440 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact1439 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact1441 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact1436 fact1440 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1442 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ _ fact1441 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1443 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h2867 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2867
  have _h2866 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1444 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1445 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1444 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1446 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact1447 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact1445 fact1446 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1448 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ _ fact1447 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1449 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1450 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1451 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact1452 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact1453 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact1452 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1454 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact1453 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact1455 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact1451 fact1454 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1456 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ _ fact1455 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1457 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact1458 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact1459 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact1444 fact1458 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1460 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1459 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1461 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1457 fact1460 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1462 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic48 _ _ _ fact1461 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1463 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic26 _ _ fact1462 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1464 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1465 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h2901 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2901
  have _h2900 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1466 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h2905 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2905
  have _h2904 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1467 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact1468 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic69 _ _ _ fact1467 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1469 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic26 _ _ fact1468 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1470 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1444 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1471 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact1472 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic71 _ _ _ fact1470 fact1471 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1473 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ _ fact1472 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1474 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1475 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1476 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1458 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1477 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2924 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2925 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic48 _ _ _ fact1476 («conditional_rule.product-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1478 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1479 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1478 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1480 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2930 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic43 _ _ fact1479 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1481 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1434 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1482 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1434 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1483 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic13 _ _ _ fact1481 fact1482 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1484 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1457 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1485 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1484 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1486 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic13 _ _ _ fact1483 fact1485 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1487 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1488 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic13 _ _ _ fact1486 fact1487 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1489 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1490 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1491 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1490 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1492 : PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic13 _ _ _ fact1489 fact1491 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1493 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1444 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1494 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1493 fact1476 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1495 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2955 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic43 _ _ fact1494 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1496 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1497 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2958 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic43 _ _ fact1496 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1498 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1487 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1499 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic14 _ _ _ fact1498 fact1478 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1500 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2965 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic43 _ _ fact1499 («conditional_rule.product-lindelof-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1501 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1502 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1501 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1503 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic13 _ _ _ fact1451 fact1502 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1504 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2972 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2973 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic48 _ _ _ fact1461 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1505 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2976 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic43 _ _ fact1478 («conditional_rule.product-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1506 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact1507 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1506 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1508 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h2983 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic8 _ _ fact1507 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1509 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic14 _ _ _ fact1457 fact1508 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1510 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2986 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2987 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic48 _ _ _ fact1509 («conditional_rule.product-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1511 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic8 _ _ fact1479 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1512 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2992 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic43 _ _ fact1511 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1513 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1434 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1514 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic13 _ _ _ fact1513 fact1498 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1515 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic8 _ _ fact1496 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1516 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h3001 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic43 _ _ fact1515 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1517 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1518 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic13 _ _ _ fact1470 fact1517 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1519 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  propLogic8 _ _ fact1495 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))))
theorem fact1520 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h3008 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h3009 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic48 _ _ _ fact1458 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1521 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic16 _ _ _ fact1493 fact1458 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1522 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h3014 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h3015 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic48 _ _ _ fact1521 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1523 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1524 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1525 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1526 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic2 _ _ _ fact1524 fact1525 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1527 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic1 _ _ fact1526 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1528 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1524 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1529 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1528 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1530 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1531 : R0Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1530 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact1532 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic13 _ _ _ fact1529 fact1531 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1533 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1534 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1533 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1535 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic52 _ _ fact1523 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact1536 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1524 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1537 : T0Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1530 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1538 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic9 _ _ _ fact1532 fact1537 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
theorem fact1539 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h3040 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic0 _ _ fact1530 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1540 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic8 _ _ fact1535 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact1541 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1542 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1541 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1543 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1542 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1544 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1532 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1545 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic8 _ _ fact1525 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1546 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic82 _ _ _ fact1523 fact1536 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1547 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic8 _ _ fact1526 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1548 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic8 _ _ fact1540 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1549 : T25Space TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1538 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1550 : T2Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1549 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1551 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic18 _ _ _ fact1524 fact1525 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1552 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact1553 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact1554 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic83 _ _ _ fact1552 fact1553 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact1555 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1556 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact1557 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1558 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1557 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1559 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1560 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1555 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1561 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact1562 : ¬(DiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1561 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1563 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1564 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic30 _ _ _ _ fact1555 fact1563 fact1554 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1565 : SigmaCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1555 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1566 : LindelofSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1565 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1567 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ fact1556 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1568 : ¬(LocallyConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 _ _ _ fact1557 fact1567 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1569 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1570 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1569 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1571 : ¬(LocallyPathConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic6 _ _ _ fact1570 fact1562 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1572 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic9 _ _ _ fact1555 fact1563 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1573 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1558 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1574 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ fact1559 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1575 : ¬(SecondCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1574 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1576 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1577 : T1Space TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1563 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1578 : T0Space TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1577 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1579 : TotallySeparatedSpace TopologyByExample.StoneCechRemainder :=
  propLogic64 _ _ _ fact1557 fact1578 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1580 : TotallyDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1579 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1581 : T25Space TopologyByExample.StoneCechRemainder :=
  propLogic15 _ _ _ fact1578 fact1573 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1582 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1555 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1583 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1584 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1583 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1585 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic31 _ _ fact1584 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1586 : ¬(CompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1585 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1587 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1588 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1587 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1589 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic31 _ _ fact1588 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1590 : ¬(CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1589 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1591 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1592 : RegularSpace Circle :=
  propLogic4 _ _ fact1591 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1593 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1594 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ fact1593 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact1595 : CompletelyRegularSpace Circle :=
  propLogic13 _ _ _ fact1592 fact1594 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)))
theorem fact1596 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic9 _ _ _ fact194 fact195 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1597 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1596 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1598 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1599 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3134 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h3133 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1598 h3134
    exact h3133
theorem fact1600 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1601 : RegularSpace TopologyByExample.LongLine :=
  propLogic13 _ _ _ fact1599 fact1600 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1602 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic13 _ _ _ fact1601 fact1600 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1603 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1597 fact1602 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1604 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic84 _ _ fact1603 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1605 : CompletelyRegularSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic71 _ _ _ fact1595 fact1604 («conditional_rule.sum-completely-regular» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1606 : ¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  have _h3141 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h3142 : Nonempty (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) := inferInstance
  propLogic23 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1607 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact1593 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1608 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1609 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1610 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1609 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1611 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1608 fact1610 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1612 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic24 _ _ fact1611 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1613 : CountablyCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic71 _ _ _ fact1607 fact1612 («conditional_rule.sum-countably-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1614 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact198 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1615 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact1614 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1616 : ¬(FirstCountableTopology ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1615 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1617 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic18 _ _ _ fact1610 fact1583 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1618 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1617 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1619 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact1618 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1620 : ¬(LindelofSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1619 («conditional_rule.sum-lindelof» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1621 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact1622 : LocallyPathConnectedSpace Circle :=
  propLogic4 _ _ fact1621 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact1623 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ fact1622 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Circle)))
theorem fact1624 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1625 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1624 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1626 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1625 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1627 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1411 fact1626 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1628 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1627 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1629 : LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic71 _ _ _ fact1623 fact1628 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1630 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1410 fact1625 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1631 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic44 _ _ fact1630 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1632 : LocallyPathConnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic71 _ _ _ fact1622 fact1631 («conditional_rule.sum-locally-path-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1633 : T2Space Circle :=
  propLogic4 _ _ fact1591 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1634 : NormalSpace Circle :=
  propLogic9 _ _ _ fact1593 fact1633 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact1635 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic9 _ _ _ fact194 fact195 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1636 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3201 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h3200 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1598 h3201
    exact h3200
theorem fact1637 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1636 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1638 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1635 fact1637 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1639 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1608 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1640 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1610 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1641 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1639 fact1640 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1642 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic85 _ _ _ fact1638 fact1641 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1643 : NormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic71 _ _ _ fact1634 fact1642 («conditional_rule.sum-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1644 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  have _h3213 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h3214 : Nonempty (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) := inferInstance
  propLogic23 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1645 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact1587 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1646 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1645 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1647 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact1646 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1648 : ¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1647 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1649 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic13 _ _ _ fact195 fact244 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1650 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1649 fact1601 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1651 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1650 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1652 : RegularSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic71 _ _ _ fact1592 fact1651 («conditional_rule.sum-regular» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1653 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact198 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact1654 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1653 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1655 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic31 _ _ fact1654 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1656 : ¬(SecondCountableTopology ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1655 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1657 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1658 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ fact1657 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1659 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1658 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1660 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact1659 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1661 : ¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1660 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1662 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact1663 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1662 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1664 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact1663 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1665 : ¬(SeqCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1664 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1666 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ fact1617 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1667 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1666 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1668 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact1667 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1669 : ¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1668 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1670 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic86 _ _ fact1584 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1671 : ¬(WeaklyLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic69 _ _ _ fact1670 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1672 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1583 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1673 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1674 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1673 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1675 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1676 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1677 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact1675 fact1676 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1678 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1677 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1679 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1678 fact1602 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1680 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1675 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1681 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1680 fact1610 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1682 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1680 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1683 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1682 fact1640 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1684 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1685 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1686 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1684 fact1685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1687 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1617 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1688 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1689 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1688 fact1626 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1690 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1691 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1690 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1692 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 _ _ fact1673 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1693 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1692 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1694 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1693 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1695 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact1675 fact1676 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1696 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1695 fact1637 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1697 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1692 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1698 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1675 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1699 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic13 _ _ _ fact1676 fact1698 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1700 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1699 fact1601 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1701 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1702 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1701 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1703 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1704 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact1701 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1705 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1684 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1706 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1705 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1707 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic15 _ _ _ fact1706 fact1680 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1708 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1707 fact1609 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1709 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1666 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1710 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1676 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1711 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1710 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1712 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1599 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1713 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1714 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1711 fact1713 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1715 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1710 fact1712 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1716 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1676 fact1599 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1717 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic15 _ _ _ fact1711 fact1699 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1718 : T25Space TopologyByExample.LongLine :=
  propLogic15 _ _ _ fact1713 fact1601 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1719 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact1717 fact1718 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1720 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1721 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1587 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1722 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact570 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1723 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1608 fact1031 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1724 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1031 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1725 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1639 fact1724 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1726 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact198 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1727 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic68 _ _ _ fact206 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1728 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact558 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1729 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1411 fact588 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1730 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1410 fact587 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1731 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1645 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1732 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1731 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1733 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1635 fact602 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1734 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1645 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1735 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact569 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1736 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1653 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1737 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1738 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1737 fact618 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1739 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1662 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1740 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact559 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1741 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact236 fact566 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1742 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact567 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1743 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1744 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact637 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1745 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact244 fact1074 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1746 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1747 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1746 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1748 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1587 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1749 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact570 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1750 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1749 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1751 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1752 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1031 fact1751 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1753 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic87 _ _ _ fact1608 fact1752 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1754 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1755 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1724 fact1754 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1756 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic87 _ _ _ fact1639 fact1755 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1757 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact198 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1758 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact558 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1759 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1758 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1760 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ _ fact435 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1761 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact588 fact1760 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1762 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic87 _ _ _ fact1411 fact1761 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1763 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic26 _ _ fact436 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1764 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1763 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1765 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1764 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1766 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1731 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1767 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1768 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact602 fact1767 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1769 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic87 _ _ _ fact1635 fact1768 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1770 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1645 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1771 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact569 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1772 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1771 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1773 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1653 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1774 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ _ fact443 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1775 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact618 fact1774 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1776 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic87 _ _ _ fact1737 fact1775 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1777 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic53 _ _ _ fact1662 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1778 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact559 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1779 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1778 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1780 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ _ fact440 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1781 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact566 fact1780 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1782 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic87 _ _ _ fact236 fact1781 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1783 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact567 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1784 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1783 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1785 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1786 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1785 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1787 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic48 _ _ _ fact637 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1788 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic57 _ _ _ fact1787 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1789 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1790 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ fact1074 fact1789 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1791 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic87 _ _ _ fact244 fact1790 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1792 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact1793 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h3494 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3494
  (by
    let X := ℝ
    let h_uncountable := h3494
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact1794 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1793 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1795 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact1792 fact1794 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1796 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1795 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1797 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic31 _ _ fact1796 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1798 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h3504 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3504
  (by
    let X := ℝ
    let h_uncountable := h3504
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact1799 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact1798 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1800 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact1801 : R0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact1800 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1802 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1793 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1803 : ¬(IndiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1802 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1804 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic18 _ _ _ fact1801 fact1803 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1805 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic32 _ _ _ fact1799 fact1804 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1806 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1805 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1807 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic31 _ _ fact1806 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1808 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1809 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact1808 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))))
theorem fact1810 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact1811 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact1810 fact1796 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1812 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic26 _ _ fact1811 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1813 : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic9 _ _ _ fact1792 fact1800 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1814 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact1813 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1815 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h3536 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3536
  (by
    let X := ℝ
    let h_uncountable := h3536
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact1816 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ fact1815 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1817 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact1798 fact1816 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1818 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ _ fact1814 fact1817 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1819 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic26 _ _ fact1818 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1820 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic24 _ _ fact1810 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1821 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact1798 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1822 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1821 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1823 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic9 _ _ _ fact1792 fact1800 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1824 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact1823 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1825 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic33 _ _ _ fact1810 fact1793 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1826 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1825 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1827 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact1824 fact1826 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1828 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic31 _ _ fact1827 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1829 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic31 _ _ fact1805 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1830 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ fact1806 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1831 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic26 _ _ fact1830 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1832 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic31 _ _ fact1802 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1833 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic26 _ _ fact1793 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1834 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic26 _ _ fact1795 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1835 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact1800 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1836 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic84 _ _ fact1835 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1837 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic86 _ _ fact1796 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1838 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1476 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1839 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic31 _ _ fact1838 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1840 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1435 fact973 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1841 : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ _ fact1840 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1842 : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic0 _ _ fact1841 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1843 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact974 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1844 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1845 : R0Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1844 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1846 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic13 _ _ _ fact1843 fact1845 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1847 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1486 fact1846 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1848 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic84 _ _ fact1847 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1849 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1850 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic0 _ _ fact1849 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact1851 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1494 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1852 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic26 _ _ fact1851 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1853 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic69 _ _ _ fact981 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1854 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic26 _ _ fact1853 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1855 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1856 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1855 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1857 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1493 fact1856 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1858 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ _ fact1857 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1859 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1451 fact988 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1860 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1859 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1861 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1461 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1862 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic31 _ _ fact1861 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1863 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1483 fact1843 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1864 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1435 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1865 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact973 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1866 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1864 fact1865 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1867 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic85 _ _ _ fact1863 fact1866 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1868 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1846 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1869 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1513 fact1868 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1870 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic4 _ _ fact1869 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1871 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic69 _ _ _ fact1000 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1872 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic31 _ _ fact1871 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1873 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic71 _ _ _ fact1470 fact1003 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1874 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ _ fact1873 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1875 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic21 _ _ _ fact1434 fact1476 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1876 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1875 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1877 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic26 _ _ fact1876 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1878 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic48 _ _ _ fact1458 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1879 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic26 _ _ fact1878 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1880 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic86 _ _ fact1838 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1881 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1882 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic31 _ _ fact1881 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1883 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1673 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1884 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic31 _ _ fact1883 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1885 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact570 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1886 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic86 _ _ fact1885 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1887 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1680 fact1031 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1888 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic24 _ _ fact1887 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1889 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1684 fact1036 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1890 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic24 _ _ fact1889 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1891 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact558 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1892 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic26 _ _ fact1891 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1893 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1688 fact588 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1894 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic4 _ _ fact1893 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1895 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1690 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1896 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic31 _ _ fact1895 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1897 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1693 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1898 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic31 _ _ fact1897 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1899 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1695 fact602 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1900 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1682 fact1724 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1901 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic85 _ _ _ fact1899 fact1900 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1902 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1692 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1903 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic26 _ _ fact1902 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1904 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact569 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1905 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic31 _ _ fact1904 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1906 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1907 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic31 _ _ fact1906 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1908 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ _ fact1701 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1909 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic26 _ _ fact1908 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1910 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1707 fact573 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1911 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic24 _ _ fact1910 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1912 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact559 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1913 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic26 _ _ fact1912 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1914 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic71 _ _ _ fact1711 fact566 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1915 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic84 _ _ fact1914 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1916 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact567 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1917 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic86 _ _ fact1916 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1918 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1919 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic31 _ _ fact1918 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1920 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact637 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1921 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic86 _ _ fact1920 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1922 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic86 _ _ fact1881 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1923 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic31 _ _ fact1747 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1924 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic31 _ _ fact1748 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1925 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic86 _ _ fact1750 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1926 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic24 _ _ fact1753 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1927 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1757 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1928 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1759 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1929 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic4 _ _ fact1762 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1930 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic31 _ _ fact1765 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1931 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic31 _ _ fact1766 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1932 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic85 _ _ _ fact1769 fact1756 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1933 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1770 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1934 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic31 _ _ fact1772 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1935 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic31 _ _ fact1773 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1936 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic24 _ _ fact1776 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1937 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1777 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1938 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1779 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1939 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic84 _ _ fact1782 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1940 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic86 _ _ fact1784 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1941 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic31 _ _ fact1786 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1942 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic86 _ _ fact1788 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1943 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic86 _ _ fact1747 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1944 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h3787 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic0 _ _ fact1484 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1945 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact1944 fact972 fact1476 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1946 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic89 _ _ _ _ _ fact1944 fact972 fact1436 fact975 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1947 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic90 _ _ _ _ _ fact1944 fact972 fact977 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1948 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1949 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic89 _ _ _ _ _ fact1944 fact972 fact1489 fact1948 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1950 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact1944 fact972 fact1494 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1951 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic90 _ _ _ _ _ fact1944 fact972 fact982 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1952 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact1944 fact972 fact1493 fact984 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1953 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact1944 fact972 fact1451 fact989 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1954 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact1944 fact972 fact1461 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1955 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact1944 fact972 fact1483 fact996 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1956 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact1944 fact972 fact1509 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1957 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic93 _ _ _ _ _ fact1944 fact972 fact998 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1958 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic93 _ _ _ _ _ fact1944 fact972 fact993 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1959 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic93 _ _ _ _ _ fact1944 fact972 fact1001 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1960 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact1944 fact972 fact1470 fact1004 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1961 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact1944 fact972 fact1875 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1962 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact1944 fact972 fact1458 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1963 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic92 _ _ _ _ _ fact1944 fact972 fact1521 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1964 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h3828 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1965 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1966 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic94 _ _ _ _ _ fact1964 fact1965 fact1583 («conditional_rule.wedge-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1967 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h3837 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3837
  have _h3836 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3837
    exact (inferInstance))
  propLogic31 _ _ fact1806 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1968 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic26 _ _ fact1967 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1969 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic95 _ _ _ _ _ fact1964 fact1965 fact1968 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1970 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3845 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3845
  have h3844 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3845
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3844
  have h3847 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3847
  have h3846 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3847
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3846
  have _h3843 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1971 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic95 _ _ _ _ _ fact1964 fact1965 fact1970 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1972 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1973 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic96 _ _ _ _ _ fact1964 fact1965 fact1610 fact1972 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1974 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h3858 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3858
  have _h3857 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3858
    exact (inferInstance))
  propLogic31 _ _ fact1818 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1975 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic26 _ _ fact1974 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1976 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic95 _ _ _ _ _ fact1964 fact1965 fact1975 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1977 : ¬(LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic97 _ _ _ _ _ fact1964 fact1965 fact1617 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1978 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact1821 fact1089 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1979 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ _ fact1978 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1980 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic98 _ _ _ _ _ fact1964 fact1965 fact1626 fact1979 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1981 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h3874 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3874
  have _h3873 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3874
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h3876 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3876
  have _h3875 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3876
    exact (inferInstance))
  propLogic78 _ _ _ fact1827 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1982 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic26 _ _ fact1981 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1983 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic99 _ _ _ _ _ fact1964 fact1965 fact1982 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1984 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact1985 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1984 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1986 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic97 _ _ _ _ _ fact1964 fact1965 fact1985 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1987 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1988 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic98 _ _ _ _ _ fact1964 fact1965 fact1637 fact1987 («conditional_rule.wedge-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1989 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic97 _ _ _ _ _ fact1964 fact1965 fact1984 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1990 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3894 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3894
  have h3893 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3894
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3893
  have h3896 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3896
  have h3895 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3896
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3895
  have _h3892 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1991 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic99 _ _ _ _ _ fact1964 fact1965 fact1990 («conditional_rule.wedge-regular» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1992 : ¬(SecondCountableTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1658 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongLine)))
theorem fact1993 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic97 _ _ _ _ _ fact1964 fact1965 fact1992 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1994 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic97 _ _ _ _ _ fact1964 fact1965 fact1658 («conditional_rule.wedge-separable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1995 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1996 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic98 _ _ _ _ _ fact1964 fact1965 fact1609 fact1995 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1997 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic97 _ _ _ _ _ fact1964 fact1965 fact1666 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact1998 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h3915 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3915
  have _h3914 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3915
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h3917 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3917
  have _h3916 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3917
    exact (inferInstance))
  propLogic79 _ _ _ fact824 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1999 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic26 _ _ fact1998 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact2000 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic99 _ _ _ _ _ fact1964 fact1965 fact1999 («conditional_rule.wedge-t0» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact2001 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3925 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3925
  have h3924 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3925
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3924
  have h3927 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3927
  have h3926 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3927
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3926
  have _h3923 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact2002 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic99 _ _ _ _ _ fact1964 fact1965 fact2001 («conditional_rule.wedge-t1» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact2003 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3934 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3934
  have h3933 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3934
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3933
  have h3936 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3936
  have h3935 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3936
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3935
  have _h3932 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact2004 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic99 _ _ _ _ _ fact1964 fact1965 fact2003 («conditional_rule.wedge-t2» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
theorem fact2005 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h3943 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h3943
  have h3942 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h3943
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h3942
  have h3945 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h3945
  have h3944 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h3945
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h3944
  have _h3941 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic23 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact2006 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LongLine) (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))) :=
  propLogic99 _ _ _ _ _ fact1964 fact1965 fact2005 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
