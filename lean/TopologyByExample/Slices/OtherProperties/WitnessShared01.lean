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
import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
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
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DeletedDiscArcs
import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DenseTraceBiconnected
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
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
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_pseudocompactSpace
theorem fact1 : ¬(CountablyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact2 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact3 : T2Space TopologyByExample.ArensSquare := inferInstance
theorem fact4 : Countable TopologyByExample.ArensSquare := inferInstance
theorem fact5 : SigmaCompactSpace TopologyByExample.ArensSquare :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact6 : TotallyDisconnectedSpace TopologyByExample.ArensSquare := inferInstance
theorem fact7 : T1Space TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
theorem fact8 : T0Space TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
theorem fact9 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
theorem fact10 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact11 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic30 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
theorem fact12 : ¬(NormalSpace TopologyByExample.ArensSquare) :=
  propLogic94 _ _ _ _ _ fact3 fact5 fact6 fact11 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
theorem fact13 : ¬(CompletelyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact14 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact15 : ¬(CompletelyRegularSpace TopologyByExample.ArensSquare) :=
  propLogic12 _ _ _ fact8 fact14 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact16 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact17 : ¬(PreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic35 _ _ _ fact4 fact16 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.ArensSquare)))
theorem fact18 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
theorem fact19 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h30 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
theorem fact20 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic95 _ _ _ fact18 fact19 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
theorem fact21 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
theorem fact22 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
theorem fact23 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
theorem fact24 : LindelofSpace TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ArensSquare)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic14 _ _ _ fact6 fact21 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact26 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensSquare :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ArensSquare)))
theorem fact27 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic15 _ _ _ fact26 fact21 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact28 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact29 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ArensSquare)))
theorem fact30 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic6 _ _ _ fact26 fact19 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensSquare)))
theorem fact31 : ¬(PerfectlyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact32 : ¬(RegularSpace TopologyByExample.ArensSquare) :=
  propLogic18 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact33 : TopologicalSpace.SeparableSpace TopologyByExample.ArensSquare :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ArensSquare)))
theorem fact34 : ¬(SeqCompactSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact35 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic25 _ _ _ fact3 fact32 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ArensSquare)))
theorem fact36 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact37 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact38 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact39 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact40 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact41 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact42 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact43 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact44 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact45 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact46 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact47 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ _ fact43 fact46 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact48 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact49 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact50 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact51 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic15 _ _ _ fact50 fact37 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact52 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact53 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic18 _ _ _ fact49 fact36 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact54 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact55 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact56 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact57 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact58 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h95 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact59 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact60 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact61 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact62 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact63 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic15 _ _ _ fact44 fact54 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact64 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h105 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact65 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact44 fact64 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact66 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact67 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact68 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic25 _ _ _ fact38 fact37 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact69 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact70 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact71 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact48 fact54 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact73 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact74 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact50 fact36 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact75 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact48 fact61 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact77 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact78 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact79 : PerfectlyNormalSpace Circle :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact80 : CompletelyNormalSpace Circle :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact81 : RegularSpace Circle :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact82 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact83 : CompletelyRegularSpace Circle :=
  propLogic2 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)))
theorem fact84 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact85 : PreconnectedSpace Circle :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact86 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact87 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact88 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact89 : ¬(DiscreteTopology Circle) :=
  propLogic36 _ _ _ fact77 fact88 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle)))
theorem fact90 : FirstCountableTopology Circle :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact91 : FrechetUrysohnSpace Circle :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact92 : TopologyByExample.SubmetrizableSpace Circle :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Circle)))
theorem fact93 : TopologyByExample.FunctionallyHausdorffSpace Circle :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Circle)))
theorem fact94 : T2Space Circle :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact95 : T1Space Circle :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact96 : TopologyByExample.HasClosedPoint Circle :=
  have _h159 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Circle)))
theorem fact97 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact98 : LindelofSpace Circle :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Circle)))
theorem fact99 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact100 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact101 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact102 : LocallyPathConnectedSpace Circle :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact103 : NormalSpace Circle :=
  propLogic5 _ _ _ fact77 fact94 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact104 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact105 : TopologicalSpace.SeparableSpace Circle :=
  propLogic7 _ _ _ fact87 fact77 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact106 : SecondCountableTopology Circle :=
  propLogic5 _ _ _ fact78 fact105 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact107 : SequentialSpace Circle :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact108 : SeqCompactSpace Circle :=
  propLogic7 _ _ _ fact107 fact86 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact109 : T0Space Circle :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Circle)))
theorem fact110 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact111 : ¬(TotallySeparatedSpace Circle) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact112 : T25Space Circle :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Circle)))
theorem fact113 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic96 _ _ _ _ _ fact77 fact94 fact78 fact99 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact114 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact115 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact116 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic19 _ _ fact115 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.Butterfly)))
theorem fact117 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic56 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact118 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact119 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact120 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact121 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact118 fact120 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact122 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact123 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic19 _ _ fact122 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.Butterfly)))
theorem fact124 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic6 _ _ _ fact117 fact123 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact125 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h207 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.Butterfly)))
theorem fact126 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact127 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic56 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact128 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact129 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact130 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact131 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic15 _ _ _ fact130 fact115 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact132 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic19 _ _ fact131 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact133 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact134 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic20 _ _ fact133 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.Butterfly)))
theorem fact135 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact136 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact137 : T25Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact138 : T2Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact139 : T1Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact138 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
theorem fact140 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h232 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact141 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact142 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic20 _ _ fact130 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact143 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic56 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact144 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact145 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h243 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.Butterfly)))
theorem fact146 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact147 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact148 : R0Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact149 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic16 _ _ _ fact148 fact120 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact150 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic19 _ _ fact149 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact151 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic35 _ _ _ fact147 fact150 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact152 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h257 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact153 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic19 _ _ fact119 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact154 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic56 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.Butterfly)))
theorem fact155 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact156 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic19 _ _ fact155 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.Butterfly)))
theorem fact157 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic20 _ _ fact129 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.Butterfly)))
theorem fact158 : T0Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact159 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic20 _ _ fact158 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.Butterfly)))
theorem fact160 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h274 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.Butterfly)))
theorem fact161 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h277 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact162 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h280 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.Butterfly)))
theorem fact163 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact164 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic19 _ _ fact114 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact165 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h287 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.Butterfly)))
theorem fact166 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact167 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact166 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact168 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact167 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact169 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic56 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact170 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact171 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact172 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact171 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact173 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic6 _ _ _ fact169 fact172 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact174 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h303 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact175 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic3 _ _ fact174 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact176 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact177 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic55 _ _ fact176 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact178 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact179 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic36 _ _ _ fact176 fact178 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact180 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact179 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact181 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact182 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact181 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact183 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact184 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact185 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h320 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact186 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact187 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact188 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact189 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact190 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic6 _ _ _ fact188 fact189 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact191 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact190 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact192 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic56 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact193 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact194 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h335 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact195 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact196 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact197 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact189 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact198 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact197 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact199 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic35 _ _ _ fact196 fact198 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact200 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h347 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact201 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact202 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact201 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact203 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic56 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact204 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact178 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact205 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact166 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact206 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h360 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact207 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h363 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact208 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h366 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact209 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact210 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact211 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic53 _ _ fact210 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact212 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h373 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact213 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic56 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact214 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact215 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h379 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h378 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact214 h379
    exact h378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact216 : T2Space TopologyByExample.LongRay := by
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
    have h380 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact214 h381
    exact h380
theorem fact217 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact218 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic97 _ _ _ _ fact215 fact216 fact217 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact219 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic64 _ _ _ _ fact216 fact217 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact220 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact221 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact222 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact223 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic66 _ _ _ fact220 fact222 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact224 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact225 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact226 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact227 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact228 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact229 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic16 _ _ _ fact228 fact220 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact230 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic65 _ _ _ fact226 fact229 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact231 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic55 _ _ fact226 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact232 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  have _h404 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact233 : SigmaCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact234 : LindelofSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact235 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact236 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h411 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h410 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic7 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact235 fact223 h411
    exact h410
theorem fact237 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact238 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic67 _ _ _ fact223 fact237 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact239 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact240 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact239 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact241 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic3 _ _ fact240 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact242 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic64 _ _ _ _ fact216 fact217 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact243 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic64 _ _ _ _ fact216 fact217 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact244 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact245 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact244 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact246 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact247 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact246 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact248 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic53 _ _ fact245 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact249 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact250 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic81 _ _ fact249 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
theorem fact251 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact252 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic55 _ _ fact251 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact253 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic68 _ _ _ fact216 fact217 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact254 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact255 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact254 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact256 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ _ fact222 fact255 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact257 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact256 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact258 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact259 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact258 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact260 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic69 _ _ _ fact216 fact217 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact261 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact262 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact239 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact263 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ _ fact222 fact262 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact264 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ fact263 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact265 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact266 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
theorem fact267 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact268 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic5 _ _ _ fact265 fact267 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact269 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact270 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
theorem fact271 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact272 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact273 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
theorem fact274 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact275 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact276 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
theorem fact277 : TopologyByExample.HasClosedPoint TopologyByExample.ConcentricCircles :=
  have _h473 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConcentricCircles)))
theorem fact278 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact279 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact280 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact281 : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
theorem fact282 : ¬(LocallyPathConnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact283 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic8 _ _ _ fact265 fact273 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)))
theorem fact284 : NormalSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConcentricCircles)))
theorem fact285 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact286 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic25 _ _ _ fact280 fact278 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact287 : WeaklyLocallyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact288 : RegularSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ _ fact267 fact287 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact289 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact290 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact291 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)))
theorem fact292 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic7 _ _ _ fact291 fact272 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact293 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact294 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
theorem fact295 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact296 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact297 : T25Space TopologyByExample.ConcentricCircles :=
  propLogic7 _ _ _ fact293 fact288 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact298 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic30 _ _ _ fact293 fact296 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
theorem fact299 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact300 : ¬(AlexandrovDiscrete TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact301 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact302 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_finitelyGeneratedHomologySpace
theorem fact303 : ¬(CompactSpace TopologyByExample.CountableBouquet) :=
  propLogic18 _ _ _ fact301 fact302 (fun _ _ ↦ «conditional_rule.cw-compact-implies-finitely-generated-homology» (X := (TopologyByExample.CountableBouquet)))
theorem fact304 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact305 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact306 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact307 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact308 : R0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact309 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ _ fact306 fact308 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact310 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact311 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact312 : ¬(CountablyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic12 _ _ _ fact304 fact299 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact313 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact314 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_fixedPointProperty
theorem fact315 : T0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact316 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ _ fact309 fact315 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CountableBouquet)))
theorem fact317 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h536 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact318 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact319 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact320 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact321 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact322 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact323 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact299 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact324 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact325 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact299 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact326 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact327 : ¬(SeqCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact312 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact328 : ¬(Subsingleton TopologyByExample.CountableBouquet) :=
  have _h553 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CountableBouquet)))
theorem fact329 : T2Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact330 : ¬(TotallyDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic8 _ _ _ fact311 fact328 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CountableBouquet)))
theorem fact331 : ¬(TotallySeparatedSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact330 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact332 : T25Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact333 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic16 _ _ _ fact304 fact299 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact334 : ¬(ZeroDimensionalSpace TopologyByExample.CountableBouquet) :=
  propLogic25 _ _ _ fact321 fact300 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.CountableBouquet)))
theorem fact335 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact336 : ¬(Finite ℕ) :=
  have h572 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h572
  (by
    let X := ℕ
    let h_infinite := h572
    exact (Infinite.not_finite))
theorem fact337 : ¬(CompactSpace ℕ) :=
  propLogic18 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact338 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h575 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h575
  have _h574 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h575
    exact (inferInstance))
  have h577 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h577
  have _h576 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h577
    exact (inferInstance))
  propLogic72 _ _ _ fact337 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact339 : ¬(CompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact338 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact340 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact341 : RegularSpace ℕ :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact342 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact343 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact344 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact345 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact346 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact341 fact345 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact347 : RegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic20 _ _ fact346 («conditional_rule.countable-power-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact348 : Countable ℕ :=
  have h603 : Countable ℕ := inferInstance
  let : Countable ℕ := h603
  (by
    let X := ℕ
    let h_countable := h603
    exact (inferInstance))
theorem fact349 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact350 : SecondCountableTopology ℕ :=
  propLogic5 _ _ _ fact340 fact349 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact351 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact352 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact353 : SecondCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic20 _ _ fact352 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact354 : HereditarilyLindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact355 : PerfectlyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic13 _ _ _ fact347 fact354 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact356 : CompletelyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact355 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact357 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact358 : CompletelyRegularSpace ℕ :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact359 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact358 fact344 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact360 : CompletelyRegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic20 _ _ fact359 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact361 : LindelofSpace ℕ :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact362 : ¬(CountablyCompactSpace ℕ) :=
  propLogic15 _ _ _ fact361 fact337 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact363 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h627 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h627
  have _h626 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h627
    exact (inferInstance))
  propLogic42 _ _ fact362 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact364 : ¬(CountablyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic21 _ _ fact363 («conditional_rule.countable-power-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact365 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℕ)))
theorem fact366 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact367 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact365 fact366 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact368 : FirstCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic20 _ _ fact367 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact369 : LindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact370 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact371 : ¬(PreconnectedSpace ℕ) :=
  propLogic18 _ _ _ fact335 fact370 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact372 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h647 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h647
  have _h646 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h647
    exact (inferInstance))
  have h649 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h649
  have _h648 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h649
    exact (inferInstance))
  propLogic72 _ _ _ fact371 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact373 : ¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic23 _ _ _ fact372 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact374 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic4 _ _ fact371 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact375 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h657 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h657
  have _h656 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h657
    exact (inferInstance))
  have h659 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h659
  have _h658 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h659
    exact (inferInstance))
  propLogic72 _ _ _ fact374 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact376 : ¬(LocallyPathConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic24 _ _ _ fact375 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact377 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact378 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h669 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h669
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h669
    exact (not_subsingleton X))
theorem fact379 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact377 fact378 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact380 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ fact379 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact381 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h673 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h673
  have _h672 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h673
    exact (inferInstance))
  have h675 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h675
  have _h674 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h675
    exact (inferInstance))
  propLogic71 _ _ _ fact380 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact382 : ¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact381 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact383 : NormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic13 _ _ _ fact347 fact369 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact384 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact385 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact349 fact384 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact386 : TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic20 _ _ fact385 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact387 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic4 _ _ fact363 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact388 : ¬(SeqCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact387 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact389 : ¬(SigmaCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact338 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact390 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact342 fact378 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact391 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h697 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h697
  have _h696 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h697
    exact (inferInstance))
  have h699 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h699
  have _h698 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h699
    exact (inferInstance))
  propLogic71 _ _ _ fact390 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact392 : ¬(T0Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact391 («conditional_rule.countable-power-t0» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact393 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact394 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h707 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h707
  have _h706 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h707
    exact (inferInstance))
  have h709 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h709
  have _h708 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h709
    exact (inferInstance))
  propLogic71 _ _ _ fact393 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact395 : ¬(T1Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact394 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact396 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h715 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h715
  have _h714 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h715
    exact (inferInstance))
  have h717 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h717
  have _h716 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h717
    exact (inferInstance))
  propLogic71 _ _ _ fact379 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact397 : ¬(T2Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact396 («conditional_rule.countable-power-t2» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact398 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact399 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic35 _ _ _ fact342 fact378 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact400 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact398 fact399 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact401 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h729 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h729
  have _h728 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h729
    exact (inferInstance))
  have h731 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h731
  have _h730 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h731
    exact (inferInstance))
  propLogic71 _ _ _ fact400 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact402 : ¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact401 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact403 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact404 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h739 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h739
  have _h738 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h739
    exact (inferInstance))
  have h741 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h741
  have _h740 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h741
    exact (inferInstance))
  propLogic71 _ _ _ fact403 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact405 : ¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact404 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact406 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact407 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h749 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h749
  have _h748 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h749
    exact (inferInstance))
  have h751 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h751
  have _h750 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h751
    exact (inferInstance))
  propLogic71 _ _ _ fact406 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact408 : ¬(T25Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic19 _ _ fact407 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact409 : ¬(WeaklyLocallyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact338 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact410 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact357 fact343 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact411 : ZeroDimensionalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic20 _ _ fact410 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact412 : ¬(CompactSpace (ℕ × Prop)) :=
  have h762 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h762
  have _h761 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h762
    exact (inferInstance))
  have _h763 : Nonempty Prop := inferInstance
  propLogic48 _ _ _ fact337 («conditional_rule.product-compact» (X := (ℕ)) (Y := (Prop)))
theorem fact413 : CompletelyNormalSpace Prop := inferInstance
theorem fact414 : CompletelyNormalSpace (ℕ × Prop) :=
  have h767 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h767
  have _h766 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h767
    exact (inferInstance))
  propLogic99 _ _ _ fact335 fact413 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact415 : T0Space Prop := inferInstance
theorem fact416 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact417 : ¬(R0Space Prop) :=
  propLogic35 _ _ _ fact415 fact416 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact418 : ¬(RegularSpace Prop) :=
  propLogic4 _ _ fact417 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact419 : ¬(CompletelyRegularSpace Prop) :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact420 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have h777 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h777
  have _h776 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h777
    exact (inferInstance))
  have _h778 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact419 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact421 : ¬(PreconnectedSpace (ℕ × Prop)) :=
  have h782 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h782
  have _h781 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h782
    exact (inferInstance))
  have _h783 : Nonempty Prop := inferInstance
  propLogic48 _ _ _ fact371 («conditional_rule.product-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact422 : ¬(CountablyCompactSpace (ℕ × Prop)) :=
  have _h786 : Nonempty Prop := inferInstance
  propLogic21 _ _ fact362 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact423 : Finite Prop := inferInstance
theorem fact424 : CompactSpace Prop :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact425 : LindelofSpace (ℕ × Prop) :=
  propLogic100 _ _ _ _ _ fact361 fact424 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact426 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact427 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact428 : LocallyConnectedSpace Prop :=
  propLogic1 _ _ fact427 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact429 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact426 fact428 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact430 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact431 : LocallyPathConnectedSpace ℕ :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact432 : LocallyPathConnectedSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact431 fact427 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact433 : ¬(T2Space Prop) :=
  propLogic4 _ _ fact416 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact434 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic3 _ _ fact433 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact435 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have h810 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h810
  have _h809 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h810
    exact (inferInstance))
  have _h811 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact434 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
theorem fact436 : NormalSpace Prop :=
  propLogic0 _ _ fact413 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact437 : NormalSpace (ℕ × Prop) :=
  have h817 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h817
  have _h816 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h817
    exact (inferInstance))
  propLogic101 _ _ _ fact335 fact436 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact438 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × Prop)) :=
  have h821 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h821
  have _h820 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h821
    exact (inferInstance))
  have _h822 : Nonempty Prop := inferInstance
  propLogic48 _ _ _ fact374 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact439 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic3 _ _ fact417 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact440 : ¬(PerfectlyNormalSpace (ℕ × Prop)) :=
  have h828 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h828
  have _h827 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h828
    exact (inferInstance))
  propLogic21 _ _ fact439 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact441 : ¬(RegularSpace (ℕ × Prop)) :=
  have h832 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h832
  have _h831 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h832
    exact (inferInstance))
  have _h833 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact418 («conditional_rule.product-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact442 : SecondCountableTopology Prop :=
  propLogic0 _ _ fact423 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact443 : TopologicalSpace.SeparableSpace Prop :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact444 : TopologicalSpace.SeparableSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact349 fact443 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (Prop)))
theorem fact445 : ¬(SeqCompactSpace (ℕ × Prop)) :=
  propLogic4 _ _ fact422 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ × Prop)))
theorem fact446 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact447 : SigmaCompactSpace Prop :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact448 : SigmaCompactSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact449 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact450 : T0Space ℕ :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact451 : T0Space (ℕ × Prop) :=
  propLogic7 _ _ _ fact450 fact415 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact452 : ¬(T1Space (ℕ × Prop)) :=
  have h857 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h857
  have _h856 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h857
    exact (inferInstance))
  have _h858 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact416 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
theorem fact453 : ¬(T2Space (ℕ × Prop)) :=
  have h862 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h862
  have _h861 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h862
    exact (inferInstance))
  have _h863 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact433 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
theorem fact454 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic4 _ _ fact416 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact455 : ¬(TotallyDisconnectedSpace (ℕ × Prop)) :=
  have h869 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h869
  have _h868 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h869
    exact (inferInstance))
  have _h870 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact454 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (Prop)))
theorem fact456 : ¬(TotallySeparatedSpace Prop) :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact457 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have h876 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h876
  have _h875 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h876
    exact (inferInstance))
  have _h877 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact456 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
theorem fact458 : ¬(T25Space Prop) :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact459 : ¬(T25Space (ℕ × Prop)) :=
  have h883 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h883
  have _h882 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h883
    exact (inferInstance))
  have _h884 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact458 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (Prop)))
theorem fact460 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact461 : WeaklyLocallyCompactSpace Prop :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact462 : WeaklyLocallyCompactSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact460 fact461 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact463 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic30 _ _ _ fact415 fact456 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact464 : ¬(ZeroDimensionalSpace (ℕ × Prop)) :=
  have h896 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h896
  have _h895 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h896
    exact (inferInstance))
  have _h897 : Nonempty Prop := inferInstance
  propLogic51 _ _ _ fact463 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (Prop)))
theorem fact465 : ∃ s : Set TopologyByExample.DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.DeletedDiameter.exists_closed_discrete_continuum_le
theorem fact466 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_pseudocompactSpace
theorem fact467 : ¬(CountablyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact468 : ¬(CompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact469 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.separableSpace
theorem fact470 : ¬(NormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic79 _ _ _ fact469 fact465 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact471 : ¬(CompletelyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact470 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedDiameter)))
theorem fact472 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_semiregularSpace
theorem fact473 : ¬(RegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact472 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact474 : ¬(CompletelyRegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact473 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact475 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.pathPreconnectedSpace
theorem fact476 : PreconnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact475 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact477 : ¬(∀ s : Set TopologyByExample.DeletedDiameter, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic44 _ _ fact465 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.DeletedDiameter)) (h1 := h1))
theorem fact478 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic79 _ _ _ fact469 fact465 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact479 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact473 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact480 : ¬(DiscreteTopology TopologyByExample.DeletedDiameter) :=
  propLogic3 _ _ fact479 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedDiameter)))
theorem fact481 : FirstCountableTopology TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.firstCountableTopology
theorem fact482 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.submetrizableSpace
theorem fact483 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact482 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedDiameter)))
theorem fact484 : ¬(LindelofSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact477 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DeletedDiameter)))
theorem fact485 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.locallyArcConnectedSpace
theorem fact486 : LocallyPathConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact485 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact487 : LocallyConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact488 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact489 : ¬(SecondCountableTopology TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact484 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact490 : ¬(SigmaCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact484 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact491 : T25Space TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedDiameter)))
theorem fact492 : T2Space TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact491 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedDiameter)))
theorem fact493 : T1Space TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedDiameter)))
theorem fact494 : T0Space TopologyByExample.DeletedDiameter :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedDiameter)))
theorem fact495 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedDiameter) :=
  propLogic8 _ _ _ fact476 fact480 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedDiameter)))
theorem fact496 : ¬(TotallySeparatedSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact497 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic25 _ _ _ fact492 fact473 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact498 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedDiameter) :=
  propLogic4 _ _ fact474 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact499 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact500 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact501 : CompletelyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h957 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h957
  have _h956 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h957
    exact (inferInstance))
  propLogic102 _ _ _ fact335 fact500 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact502 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact503 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h963 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h963
  have _h962 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h963
    exact (inferInstance))
  propLogic102 _ _ _ fact335 fact502 («conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact504 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact505 : LindelofSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic103 _ _ _ _ _ fact361 fact504 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact506 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact507 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact506 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact508 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact507 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact509 : LocallyConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact426 fact508 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact510 : LocallyPathConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact431 fact507 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact511 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact512 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact511 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact513 : NormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h982 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h982
  have _h981 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h982
    exact (inferInstance))
  propLogic104 _ _ _ fact335 fact512 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact514 : PerfectlyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h986 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h986
  have _h985 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h986
    exact (inferInstance))
  propLogic104 _ _ _ fact335 fact499 («conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact515 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact504 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact516 : SigmaCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact446 fact515 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact517 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact518 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact519 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact517 fact518 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact520 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact504 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact521 : WeaklyLocallyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic98 _ _ _ fact460 fact520 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact522 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact523 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1005 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1005
  have h1006 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1005
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1006
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1005
    let h_infinite := h1006
    exact (Infinite.not_finite))
theorem fact524 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ _ fact522 fact523 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact525 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact526 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact525 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact527 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact528 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ _ fact522 fact527 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact529 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1017 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1017
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1017
    exact (not_countable))
theorem fact530 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic14 _ _ _ fact522 fact529 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact531 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic15 _ _ _ fact522 fact529 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact532 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact533 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact532 fact524 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact534 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact535 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact536 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact531 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact537 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact538 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact539 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact540 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact538 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact541 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact542 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact543 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact544 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact545 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ fact544 fact529 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact546 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact547 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic25 _ _ _ fact534 fact524 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact548 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact537 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact549 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact544 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact550 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact551 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact550 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact552 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact525 fact549 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact553 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact554 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact555 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ _ fact549 fact543 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact556 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact557 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact558 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1073 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1072 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact557 h1073
    exact h1072
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact559 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1076 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h1075 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic0 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact557 h1076
    exact h1075
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact560 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1077 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h1074 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic1 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact559 h1077
    exact h1074
theorem fact561 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact562 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact561 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact563 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ _ fact558 fact562 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact564 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact563 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact565 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact566 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact567 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact558 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact568 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact569 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic12 _ _ _ fact565 fact568 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact570 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact569 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact571 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact572 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact573 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1093 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h1092 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic73 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact558 fact559 fact571 h1093
    exact h1092
theorem fact574 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact575 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact561 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact576 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic14 _ _ _ fact575 fact570 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact577 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact578 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic15 _ _ _ fact577 fact570 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact579 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ _ fact558 fact562 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact580 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact562 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact581 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic105 _ _ _ _ _ fact573 fact566 fact579 fact580 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact582 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact558 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact583 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ _ fact562 fact582 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact584 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1115 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h1114 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic7 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact559 fact567 h1115
    exact h1114
theorem fact585 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact558 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact586 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact580 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact587 : T25Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact561 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact588 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic45 _ _ _ _ fact562 fact575 fact582 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact589 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h1129 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1129
  (by
    let X := ℝ
    let h_uncountable := h1129
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact590 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact589 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact591 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact592 : R0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact591 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact593 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1138 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1138
  (by
    let X := ℝ
    let h_uncountable := h1138
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact594 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact593 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact595 : ¬(IndiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact594 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact596 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact592 fact595 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact597 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic35 _ _ _ fact590 fact596 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact598 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact597 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact599 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1145 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1145
  have _h1144 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1145
    exact (inferInstance))
  propLogic21 _ _ fact598 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact600 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact591 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact601 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1154 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1154
  (by
    let X := ℝ
    let h_uncountable := h1154
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact602 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact603 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic18 _ _ _ fact590 fact602 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact604 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic12 _ _ _ fact600 fact603 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact605 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1159 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1159
  have _h1158 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1159
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1161 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1161
  have _h1160 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1161
    exact (inferInstance))
  propLogic57 _ _ _ fact604 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact606 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact607 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact608 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact609 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic5 _ _ _ fact606 fact608 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact610 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact611 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic5 _ _ _ fact610 fact591 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact612 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact613 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact612 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact614 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic15 _ _ _ fact611 fact613 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact615 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact614 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact616 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1181 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1181
  have _h1180 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1181
    exact (inferInstance))
  propLogic21 _ _ fact615 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact617 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact589 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact618 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact619 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact618 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact620 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic5 _ _ _ fact617 fact619 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact621 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact622 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic15 _ _ _ fact621 fact613 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact623 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1197 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1197
  have _h1196 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1197
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1199 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1199
  have _h1198 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1199
    exact (inferInstance))
  propLogic57 _ _ _ fact622 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact624 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1203 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1203
  have _h1202 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1203
    exact (inferInstance))
  propLogic21 _ _ fact597 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact625 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact621 fact602 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact626 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1209 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1209
  have _h1208 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1209
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1211 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1211
  have _h1210 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1211
    exact (inferInstance))
  propLogic57 _ _ _ fact625 («conditional_rule.product-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact627 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact628 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact629 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact628 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact630 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic18 _ _ _ fact600 fact629 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact631 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1221 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1221
  have _h1220 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1221
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1223 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1223
  have _h1222 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1223
    exact (inferInstance))
  propLogic57 _ _ _ fact630 («conditional_rule.product-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact632 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1227 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1227
  have _h1226 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1227
    exact (inferInstance))
  propLogic21 _ _ fact594 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact633 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1231 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1231
  have _h1230 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1231
    exact (inferInstance))
  propLogic21 _ _ fact593 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact634 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1236 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1236
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1236
    exact (not_subsingleton X))
theorem fact635 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact607 fact634 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact636 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1239 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1239
  have _h1238 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1239
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1241 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1241
  have _h1240 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1241
    exact (inferInstance))
  propLogic58 _ _ _ fact635 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact637 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact635 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact638 : ¬(T1Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1247 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1247
  have _h1246 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1247
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1249 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1249
  have _h1248 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1249
    exact (inferInstance))
  propLogic58 _ _ _ fact637 («conditional_rule.product-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact639 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1253 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1253
  have _h1252 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1253
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1255 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1255
  have _h1254 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1255
    exact (inferInstance))
  propLogic57 _ _ _ fact628 («conditional_rule.product-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact640 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1259 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1259
  have _h1258 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1259
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1261 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1261
  have _h1260 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1261
    exact (inferInstance))
  propLogic57 _ _ _ fact629 («conditional_rule.product-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact641 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic37 _ _ _ _ fact610 fact591 fact613 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact642 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h1267 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1267
  have _h1266 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1267
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h1269 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1269
  have _h1268 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1269
    exact (inferInstance))
  propLogic57 _ _ _ fact641 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact643 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact644 : Finite Bool :=
  have h1275 : Finite Bool := inferInstance
  let : Finite Bool := h1275
  (by
    let X := Bool
    let h_finite := h1275
    exact (inferInstance))
theorem fact645 : CompactSpace Bool :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact646 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact643 fact645 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact647 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact648 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact647 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact649 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact650 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact649 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact651 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1287 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1287
  have h1288 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1287
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1288
  have h1289 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1287
    let h_nontrivial := h1288
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1289
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1287
    let h_nontrivial := h1288
    let h_nonempty := h1289
    exact (not_subsingleton _))
theorem fact652 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ _ fact650 fact651 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact653 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact648 fact652 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact654 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact653 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact655 : ¬(PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1294 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have h1296 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1296
  have _h1295 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1296
    exact (inferInstance))
  propLogic32 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact656 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact657 : CountablyCompactSpace Bool :=
  propLogic0 _ _ fact645 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact658 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact656 fact657 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact659 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact660 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact661 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact644 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact662 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact661 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact663 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact660 fact662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact664 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1315 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic5 _ _ _ fact643 fact648 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact665 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic106 _ _ _ fact664 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact666 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact667 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact666 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact668 : LindelofSpace Bool :=
  propLogic1 _ _ fact661 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact669 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact667 fact668 («conditional_rule.sum-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact670 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact671 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact670 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact672 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact673 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact674 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact671 fact673 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact675 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact676 : LocallyPathConnectedSpace Bool :=
  propLogic0 _ _ fact675 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact677 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact670 fact676 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact678 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1346 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1346
  have h1347 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1346
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1347
  have h1348 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1346
    let h_nontrivial := h1347
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1348
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1346
    let h_nontrivial := h1347
    let h_nonempty := h1348
    exact (inferInstance))
theorem fact679 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact678 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact680 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1351 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1351
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1351
    exact (not_countable))
theorem fact681 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic107 _ _ _ _ _ fact643 fact679 fact660 fact680 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact682 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact681 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact683 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact682 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact684 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact649 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact685 : TopologyByExample.FullyT4Space Bool :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact686 : NormalSpace Bool :=
  propLogic0 _ _ fact685 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact687 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact684 fact686 («conditional_rule.sum-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact688 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1364 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have h1366 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1366
  have _h1365 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1366
    exact (inferInstance))
  propLogic32 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact689 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic8 _ _ _ fact678 fact680 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact690 : ¬(HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact689 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact691 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact667 fact690 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact692 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact691 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact693 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact694 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ _ fact648 fact693 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact695 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact694 («conditional_rule.sum-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact696 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact697 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact679 fact696 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact698 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact679 fact680 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact699 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact698 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact700 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact689 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact701 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact700 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact702 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact643 fact649 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact703 : Countable Bool :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact704 : SeqCompactSpace Bool :=
  propLogic11 _ _ _ fact645 fact703 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact705 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact702 fact704 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact706 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact645 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact707 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact666 fact706 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact708 : T0Space Bool :=
  propLogic0 _ _ fact696 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact709 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact648 fact708 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact710 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic44 _ _ fact678 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact711 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact659 fact710 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact712 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact711 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact713 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact681 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact714 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact711 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact715 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact714 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact716 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact717 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact716 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact718 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact693 («conditional_rule.sum-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact719 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact720 : WeaklyLocallyCompactSpace Bool :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact721 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic80 _ _ _ fact719 fact720 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact722 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact649 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact723 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact722 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact724 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact648 fact651 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact725 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact723 fact724 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact726 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic48 _ _ _ fact725 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact727 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact728 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact729 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact730 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact729 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact731 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact732 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic79 _ _ _ fact731 fact728 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact733 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact732 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact734 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact735 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact734 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact736 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact735 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact737 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact738 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact737 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact739 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic44 _ _ fact728 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact740 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact741 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact740 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact742 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact743 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact742 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact744 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact745 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
theorem fact746 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1463 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  propLogic1 _ _ fact745 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact747 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact748 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic14 _ _ _ fact747 fact727 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact749 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact739 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact750 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact751 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic0 _ _ fact747 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact752 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact751 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact753 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic16 _ _ _ fact737 fact727 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact754 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact753 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact755 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact743 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact756 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact749 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact757 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact741 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact758 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact749 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact759 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact727 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact760 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact745 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact761 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic8 _ _ _ fact738 fact759 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact762 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact753 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact763 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact753 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact764 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic0 _ _ fact750 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact765 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic8 _ _ _ fact738 fact748 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact766 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact767 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact768 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic12 _ _ _ fact766 fact767 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact769 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact770 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact771 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact772 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact773 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact772 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact774 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact775 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact776 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ _ fact766 fact775 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact777 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic6 _ _ _ fact776 fact767 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact778 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic15 _ _ _ fact775 fact774 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact779 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic12 _ _ _ fact770 fact778 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact780 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact779 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact781 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact774 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact782 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact783 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact774 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact784 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact785 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact777 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact786 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact782 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact787 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact766 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact788 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact782 fact787 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact789 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ _ fact770 fact786 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact790 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ _ fact786 fact776 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact791 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact792 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact793 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic13 _ _ _ fact118 fact792 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact794 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact795 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic59 _ _ _ fact40 fact794 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact796 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic20 _ _ fact795 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact797 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic102 _ _ _ fact791 fact796 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact798 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h1548 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1548
  have _h1547 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact799 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic108 _ _ _ fact791 fact798 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact800 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic59 _ _ _ fact55 fact133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact801 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic20 _ _ fact800 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact802 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic102 _ _ _ fact791 fact801 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact803 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact804 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic104 _ _ _ fact791 fact803 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact805 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact806 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact807 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact806 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact808 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic59 _ _ _ fact62 fact807 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact809 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic20 _ _ fact808 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact810 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic104 _ _ _ fact791 fact809 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact811 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic41 _ _ _ fact63 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact812 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic19 _ _ fact811 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact813 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic109 _ _ _ fact791 fact812 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact814 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h1581 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1581
  have _h1580 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact815 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic109 _ _ _ fact791 fact814 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact816 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic3 _ _ fact815 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact817 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact818 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic104 _ _ _ fact791 fact817 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact819 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have h1592 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1592
  have _h1591 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact820 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic109 _ _ _ fact791 fact819 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact821 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic60 _ _ _ fact119 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact822 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic19 _ _ fact821 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact823 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic109 _ _ _ fact791 fact822 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact824 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact825 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic59 _ _ _ fact67 fact824 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact826 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic20 _ _ fact825 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact827 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic104 _ _ _ fact791 fact826 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact828 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact829 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic104 _ _ _ fact791 fact828 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact830 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic110 _ _ fact791 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact831 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic4 _ _ fact830 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact832 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact833 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic104 _ _ _ fact791 fact832 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact834 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic14 _ _ _ fact833 fact815 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact835 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic4 _ _ fact834 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact836 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact837 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact836 fact634 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact838 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact839 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact840 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact839 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact841 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact842 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact841 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact843 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact838 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact844 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact839 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact845 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact607 fact634 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact846 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact847 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact846 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact848 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact849 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact848 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact850 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact851 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact850 fact837 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact852 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact851 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact853 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact854 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact853 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact855 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact842 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact856 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact848 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact857 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic11 _ _ _ fact838 fact836 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact858 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact838 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact859 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact608 fact845 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact860 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact851 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact861 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact851 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact862 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact838 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact863 : CompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-compact» (X := (WithTopology Bool ⊤)))
theorem fact864 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic55 _ _ fact840 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact865 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1679 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1679
  have _h1678 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1679
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact866 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact867 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact868 : FirstCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic55 _ _ fact849 («conditional_rule.open-extension-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact869 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact870 : LindelofSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := (WithTopology Bool ⊤)))
theorem fact871 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic55 _ _ fact619 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact872 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic55 _ _ fact618 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact873 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1697 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1697
  have _h1696 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1697
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact874 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact875 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact876 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1705 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1705
  have _h1704 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1705
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact877 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1709 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1709
  have _h1708 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1709
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact878 : SecondCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic55 _ _ fact848 («conditional_rule.open-extension-second-countable» (X := (WithTopology Bool ⊤)))
theorem fact879 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic55 _ _ fact856 («conditional_rule.open-extension-separable» (X := (WithTopology Bool ⊤)))
theorem fact880 : SeqCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact881 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact882 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic53 _ _ fact635 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact883 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1723 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1723
  have _h1722 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1723
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact884 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1727 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1727
  have _h1726 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1727
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact885 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1731 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1731
  have _h1730 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1731
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact886 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1735 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1735
  have _h1734 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1735
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact887 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1739 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1739
  have _h1738 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1739
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact888 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact889 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1745 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1745
  have _h1744 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1745
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact890 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact891 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
theorem fact892 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact893 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact894 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact893 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact895 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact896 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact895 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact897 : ParacompactSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact898 : T2Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact899 : NormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ _ fact897 fact898 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact900 : RegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact901 : R0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact900 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact902 : CompletelyRegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ _ fact899 fact901 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact903 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact890 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact904 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact905 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact906 : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact905 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact907 : ¬(CountablyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic15 _ _ _ fact906 fact892 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact908 : FirstCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact905 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact909 : TopologyByExample.SubmetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact910 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact909 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact911 : T1Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact898 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact912 : TopologyByExample.HasClosedPoint TopologyByExample.IrrationalCoordinatePlane :=
  have _h1784 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  propLogic1 _ _ fact911 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact913 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem fact914 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact892 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact915 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact916 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact915 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact917 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact916 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact918 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact905 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact919 : ¬(SeqCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic25 _ _ _ fact894 fact892 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact920 : T0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact911 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact921 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact913 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact922 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact921 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact923 : T25Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact910 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact924 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem fact925 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic8 _ _ _ fact904 fact914 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact926 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact927 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact928 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact929 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact928 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact930 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact929 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact931 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact932 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact933 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ _ fact931 fact932 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact934 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact928 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact935 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic35 _ _ _ fact933 fact934 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact936 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact935 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact937 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact938 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact937 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact939 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact927 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact940 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic18 _ _ _ fact933 fact939 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact941 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ _ fact938 fact940 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact942 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact943 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact944 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact934 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact945 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact946 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact947 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
theorem fact948 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact949 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact948 fact935 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact950 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact949 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact951 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ _ fact931 fact946 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact952 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact936 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact953 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic30 _ _ _ fact945 fact935 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact954 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact955 : ¬(SeqCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact929 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact956 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact957 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact931 fact939 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact958 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic67 _ _ _ fact937 fact957 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact959 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact957 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact960 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact949 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact961 : WeaklyLocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact947 (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact962 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact931 fact944 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact963 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact964 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact965 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1864 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic4 _ _ fact964 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact966 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic18 _ _ _ fact963 fact965 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact967 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact968 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact969 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact970 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact969 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact971 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic111 _ _ _ _ fact967 fact968 fact970 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact972 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact971 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact973 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact968 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact974 : R0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact975 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact970 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact976 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact974 fact975 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact977 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact976 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact978 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact979 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic36 _ _ _ fact978 fact965 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact980 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact981 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic11 _ _ _ fact963 fact973 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact982 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact981 fact979 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact983 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact970 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact984 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact968 fact966 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact985 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact986 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic11 _ _ _ fact963 fact967 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
theorem fact987 : TopologicalSpace.SeparableSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact963 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KirchSpace)))
theorem fact988 : ¬(SeqCompactSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ fact971 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact989 : SigmaCompactSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact963 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact990 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact991 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ _ fact978 fact965 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact992 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact993 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact992 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact994 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact968 fact970 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact995 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ fact975 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact996 : RegularSpace TopologyByExample.LongRay :=
  propLogic2 _ _ _ fact216 fact217 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact997 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic2 _ _ _ fact996 fact217 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact998 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h1918 : Nonempty TopologyByExample.LongRay := inferInstance
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact999 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1000 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact999 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1001 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1000 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1002 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1003 : T25Space TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact251 fact996 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1004 : Countable (CofiniteTopology ℕ) :=
  have h1931 : Countable ℕ := inferInstance
  let : Countable ℕ := h1931
  (by
    let X := ℕ
    let h_countable := h1931
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1005 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1006 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic11 _ _ _ fact1004 fact1005 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1007 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1935 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1935
  have _h1934 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1935
    exact (inferInstance))
  propLogic54 _ _ fact1006 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1008 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
theorem fact1009 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h1944 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1944
  (by
    let X := ℕ
    let h_infinite := h1944
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1010 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1009 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1011 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1948 : Countable ℕ := inferInstance
  let : Countable ℕ := h1948
  have h1949 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1949
  (by
    let X := ℕ
    let h_countable := h1948
    let h_infinite := h1949
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1012 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1011 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1013 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic35 _ _ _ fact1010 fact1012 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1014 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1013 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1015 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact1014 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1016 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1956 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1956
  have _h1955 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1956
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1017 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℕ)))
theorem fact1018 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1019 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1020 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1967 : Countable ℕ := inferInstance
  let : Countable ℕ := h1967
  (by
    let X := ℕ
    let h_countable := h1967
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1021 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1020 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1022 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic20 _ _ fact1021 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1023 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1024 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1025 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1026 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic20 _ _ fact1025 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1027 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1980 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1980
  (by
    let X := ℕ
    let h_infinite := h1980
    exact (inferInstance))
theorem fact1028 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic67 _ _ _ fact1027 fact1011 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1029 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact1028 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1030 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1985 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1985
  have _h1984 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1985
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℕ)))
theorem fact1031 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1032 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1033 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1993 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1993
  have _h1992 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1993
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1034 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1997 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1997
  have _h1996 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1997
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℕ)))
theorem fact1035 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic20 _ _ fact1020 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1036 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1037 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic20 _ _ fact1036 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1038 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1039 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1040 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1005 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1041 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic20 _ _ fact1040 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1042 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2014 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2014
  have _h2013 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2014
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact1043 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2018 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2018
  have _h2017 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2018
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact1044 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2022 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2022
  have _h2021 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2022
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact1045 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2026 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2026
  have _h2025 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2026
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℕ)))
theorem fact1046 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2030 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2030
  have _h2029 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2030
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1047 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1048 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h2036 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2036
  have _h2035 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2036
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1049 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1050 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h2045 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2046 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2045
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2046
  have h2047 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2045
    let h_uncountable := h2046
    exact (inferInstance))
  let : Infinite ℝ := h2047
  (by
    let X := ℝ
    let h_continuum := h2045
    let h_uncountable := h2046
    let h_infinite := h2047
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1051 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact1050 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact1052 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1053 : R0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact1052 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact1054 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h2056 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2057 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2056
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2057
  (by
    let X := ℝ
    let h_continuum := h2056
    let h_uncountable := h2057
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact1055 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1056 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1055 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1057 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic16 _ _ _ fact1053 fact1056 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact1058 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic35 _ _ _ fact1051 fact1057 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact1059 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1058 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact1060 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic19 _ _ fact1059 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
theorem fact1061 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2066 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2067 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2066
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2067
  have h2068 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2066
    let h_uncountable := h2067
    exact (inferInstance))
  let : Infinite ℝ := h2068
  have _h2065 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2066
    let h_uncountable := h2067
    let h_infinite := h2068
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1062 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1063 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1064 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic112 _ _ fact1050 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1065 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic19 _ _ fact1054 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1066 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1067 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1068 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1069 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic20 _ _ fact1068 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1070 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h2088 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h2088
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact1071 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact1070 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1072 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic20 _ _ fact1071 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1073 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2093 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2094 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2093
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2094
  have h2095 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2093
    let h_uncountable := h2094
    exact (inferInstance))
  let : Infinite ℝ := h2095
  have _h2092 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2093
    let h_uncountable := h2094
    let h_infinite := h2095
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1074 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1075 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1076 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2103 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2104 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2103
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2104
  have h2105 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2103
    let h_uncountable := h2104
    exact (inferInstance))
  let : Infinite ℝ := h2105
  have _h2102 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2103
    let h_uncountable := h2104
    let h_infinite := h2105
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1077 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2109 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2110 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2109
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2110
  have h2111 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2109
    let h_uncountable := h2110
    exact (inferInstance))
  let : Infinite ℝ := h2111
  have _h2108 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2109
    let h_uncountable := h2110
    let h_infinite := h2111
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1078 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic19 _ _ fact1055 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1079 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1080 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic20 _ _ fact1079 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1081 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1082 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1083 : T0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact1052 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1084 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic20 _ _ fact1083 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1085 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2128 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2129 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2128
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2129
  have h2130 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2128
    let h_uncountable := h2129
    exact (inferInstance))
  let : Infinite ℝ := h2130
  have _h2127 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2128
    let h_uncountable := h2129
    let h_infinite := h2130
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1086 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2134 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2135 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2134
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2135
  have h2136 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2134
    let h_uncountable := h2135
    exact (inferInstance))
  let : Infinite ℝ := h2136
  have _h2133 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2134
    let h_uncountable := h2135
    let h_infinite := h2136
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1087 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2140 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2141 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2140
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2141
  have h2142 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2140
    let h_uncountable := h2141
    exact (inferInstance))
  let : Infinite ℝ := h2142
  have _h2139 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2140
    let h_uncountable := h2141
    let h_infinite := h2142
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1088 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2146 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2147 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2146
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2147
  have h2148 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2146
    let h_uncountable := h2147
    exact (inferInstance))
  let : Infinite ℝ := h2148
  have _h2145 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2146
    let h_uncountable := h2147
    let h_infinite := h2148
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1089 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2152 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2153 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2152
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2153
  have h2154 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2152
    let h_uncountable := h2153
    exact (inferInstance))
  let : Infinite ℝ := h2154
  have _h2151 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2152
    let h_uncountable := h2153
    let h_infinite := h2154
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1090 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1091 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h2160 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2161 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2160
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2161
  have h2162 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2160
    let h_uncountable := h2161
    exact (inferInstance))
  let : Infinite ℝ := h2162
  have _h2159 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2160
    let h_uncountable := h2161
    let h_infinite := h2162
    exact (inferInstance))
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1092 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1093 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1094 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1093 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1095 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic55 _ _ fact1094 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1096 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2171 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1097 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1098 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1099 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1100 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic53 _ _ fact1099 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1101 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1102 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1103 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1104 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1105 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1104 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1106 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic55 _ _ fact1105 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1107 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic55 _ _ fact1104 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1108 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2192 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1109 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1110 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1111 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2199 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1112 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2202 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1113 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1099 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1114 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic53 _ _ fact1113 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1115 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1116 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1093 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1117 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic113 _ _ _ fact1115 fact1116 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1118 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic53 _ _ fact1117 («conditional_rule.open-extension-separable» (X := (TopologyByExample.RadialInterval)))
theorem fact1119 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1120 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1121 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1122 : T0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1121 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1123 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic55 _ _ fact1122 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1124 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2223 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RadialInterval)))
theorem fact1125 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2226 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1126 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2229 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.RadialInterval)))
theorem fact1127 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2232 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.RadialInterval)))
theorem fact1128 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2235 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1129 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1130 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2240 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RadialInterval)))
theorem fact1131 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1132 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1133 : CompactSpace Unit :=
  propLogic98 _ _ _ fact1131 fact1132 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1134 : CompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1133 fact838 («conditional_rule.sum-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1135 : Subsingleton Unit := inferInstance
theorem fact1136 : IndiscreteTopology Unit :=
  propLogic1 _ _ fact1135 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1137 : PerfectlyNormalSpace Unit :=
  propLogic0 _ _ fact1136 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1138 : CompletelyNormalSpace Unit :=
  propLogic1 _ _ fact1137 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1139 : CompletelyNormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1138 fact840 («conditional_rule.sum-completely-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1140 : ¬(PreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2255 : Nonempty Unit := inferInstance
  have h2257 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2257
  have _h2256 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2257
    exact (inferInstance))
  propLogic32 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1141 : Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance
theorem fact1142 : CountablyCompactSpace Unit :=
  propLogic0 _ _ fact1133 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1143 : CountablyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1142 fact843 («conditional_rule.sum-countably-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1144 : DiscreteTopology Unit :=
  propLogic1 _ _ fact1135 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1145 : ExtremallyDisconnected Unit :=
  propLogic0 _ _ fact1144 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1146 : ExtremallyDisconnected (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1145 fact847 («conditional_rule.sum-extremally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1147 : Finite Unit :=
  propLogic1 _ _ fact1135 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact1148 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact1147 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact1149 : FirstCountableTopology Unit :=
  propLogic1 _ _ fact1148 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1150 : FirstCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1149 fact849 («conditional_rule.sum-first-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1151 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1152 : T2Space Unit :=
  propLogic0 _ _ fact1151 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1153 : T1Space Unit :=
  propLogic1 _ _ fact1152 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact1154 : TopologyByExample.HasClosedPoint Unit :=
  have _h2283 : Nonempty Unit := inferInstance
  propLogic1 _ _ fact1153 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1155 : TopologyByExample.HasClosedPoint (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic115 _ _ _ fact1154 («conditional_rule.sum-has-closed-point» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1156 : ¬(PreirreducibleSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2287 : Nonempty Unit := inferInstance
  have h2289 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2289
  have _h2288 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2289
    exact (inferInstance))
  propLogic32 _ («conditional_rule.sum-not-hyperconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1157 : LindelofSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1141 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1158 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact1151 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1159 : LocallyConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1158 fact619 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1160 : LocallyPathConnectedSpace Unit :=
  propLogic0 _ _ fact1151 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1161 : LocallyPathConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1160 fact618 («conditional_rule.sum-locally-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1162 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic58 _ _ _ fact852 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1163 : NormalSpace Unit :=
  propLogic5 _ _ _ fact1133 fact1152 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1164 : NormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1163 fact854 («conditional_rule.sum-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1165 : ¬(TopologyByExample.PathPreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2308 : Nonempty Unit := inferInstance
  have h2310 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2310
  have _h2309 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2310
    exact (inferInstance))
  propLogic32 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1166 : SecondCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1148 fact848 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1167 : TopologicalSpace.SeparableSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1141 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1168 : SeqCompactSpace Unit :=
  propLogic0 _ _ fact1136 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1169 : SeqCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1168 fact857 («conditional_rule.sum-sequentially-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1170 : SigmaCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1141 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1171 : ¬(T0Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic58 _ _ _ fact635 («conditional_rule.sum-t0» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1172 : ¬(T1Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic58 _ _ _ fact637 («conditional_rule.sum-t1» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1173 : ¬(T2Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic58 _ _ _ fact851 («conditional_rule.sum-t2» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1174 : ¬(TotallyDisconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic58 _ _ _ fact859 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1175 : ¬(TotallySeparatedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic58 _ _ _ fact860 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1176 : ¬(T25Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic58 _ _ _ fact861 («conditional_rule.sum-urysohn» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1177 : WeaklyLocallyCompactSpace Unit :=
  propLogic0 _ _ fact1133 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1178 : WeaklyLocallyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic114 _ _ _ fact1177 fact862 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1179 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1180 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1181 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1182 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1181 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1183 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic35 _ _ _ fact1180 fact1182 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1184 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1185 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1186 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1187 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1188 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1187 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1189 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1186 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1190 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic30 _ _ _ fact1188 fact1189 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1191 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1190 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1192 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1193 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1192 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1194 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1193 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1195 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1196 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1195 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1197 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1179 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1198 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1199 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2363 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic5 _ _ _ fact1185 fact1198 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1200 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1184 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1201 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1187 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1202 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1192 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1203 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1179 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1204 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1189 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1205 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1206 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ _ fact1205 fact1193 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1207 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1206 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1208 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ _ fact1187 fact1197 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1209 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1187 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1210 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ _ fact1185 fact1187 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1211 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1212 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic46 _ _ _ _ fact1187 fact1205 fact1189 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1213 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1200 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1214 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1213 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1215 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1216 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic8 _ _ _ fact1202 fact1189 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1217 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.PointedRationalExtension) := TopologyByExample.PointedRationalExtension.not_pseudocompactSpace
theorem fact1218 : ¬(CountablyCompactSpace TopologyByExample.PointedRationalExtension) :=
  propLogic3 _ _ fact1217 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1219 : ¬(CompactSpace TopologyByExample.PointedRationalExtension) :=
  propLogic3 _ _ fact1218 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1220 : ¬(CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2403 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2404 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2403
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2404
  have _h2402 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2403
    let h_nonempty := h2404
    exact (inferInstance))
  have _h2405 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic60 _ _ _ fact1219 («conditional_rule.product-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1221 : TopologicalSpace.SeparableSpace TopologyByExample.PointedRationalExtension := TopologyByExample.PointedRationalExtension.separableSpace
theorem fact1222 : ∃ s : Set TopologyByExample.PointedRationalExtension, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.PointedRationalExtension.exists_closed_discrete_continuum_le
theorem fact1223 : ¬(NormalSpace TopologyByExample.PointedRationalExtension) :=
  propLogic79 _ _ _ fact1221 fact1222 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.PointedRationalExtension)) (h2 := h2))
theorem fact1224 : ¬(CompletelyNormalSpace TopologyByExample.PointedRationalExtension) :=
  propLogic3 _ _ fact1223 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1225 : ¬(CompletelyNormalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2413 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2414 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2413
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2414
  have _h2412 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2413
    let h_nonempty := h2414
    exact (inferInstance))
  propLogic42 _ _ fact1224 («conditional_rule.product-completely-normal-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1226 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact1227 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1228 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1227 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1229 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h2426 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h2426
  have h2427 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h2426
    let h_countable_bounded := h2427
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact1230 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1229 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1231 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1230 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1232 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic6 _ _ _ fact1228 fact1231 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1233 : ¬(CompletelyRegularSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2432 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2433 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2432
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2433
  have _h2431 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2432
    let h_nonempty := h2433
    exact (inferInstance))
  have _h2434 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic41 _ _ _ fact1232 («conditional_rule.product-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1234 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1235 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1234 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1236 : PreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1235 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1237 : PreconnectedSpace TopologyByExample.PointedRationalExtension := TopologyByExample.PointedRationalExtension.preconnectedSpace
theorem fact1238 : PreconnectedSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension)) :=
  propLogic2 _ _ _ fact1236 fact1237 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1239 : ¬(CountablyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2446 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2447 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2446
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2447
  have _h2445 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2446
    let h_nonempty := h2447
    exact (inferInstance))
  propLogic42 _ _ fact1218 («conditional_rule.product-countably-compact-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1240 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact1241 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1240 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1242 : FirstCountableTopology TopologyByExample.PointedRationalExtension := TopologyByExample.PointedRationalExtension.firstCountableTopology
theorem fact1243 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension)) :=
  propLogic2 _ _ _ fact1241 fact1242 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1244 : ¬(∀ s : Set TopologyByExample.PointedRationalExtension, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic44 _ _ fact1222 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.PointedRationalExtension)) (h1 := h1))
theorem fact1245 : ¬(LindelofSpace TopologyByExample.PointedRationalExtension) :=
  propLogic4 _ _ fact1244 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1246 : ¬(LindelofSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2460 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2461 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2460
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2461
  have _h2459 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2460
    let h_nonempty := h2461
    exact (inferInstance))
  propLogic42 _ _ fact1245 («conditional_rule.product-lindelof-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1247 : ¬(LocallyConnectedSpace TopologyByExample.PointedRationalExtension) := TopologyByExample.PointedRationalExtension.not_locallyConnectedSpace
theorem fact1248 : ¬(LocallyConnectedSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2465 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2466 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2465
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2466
  have _h2464 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2465
    let h_nonempty := h2466
    exact (inferInstance))
  have _h2467 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic60 _ _ _ fact1247 («conditional_rule.product-locally-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1249 : ¬(LocallyPathConnectedSpace TopologyByExample.PointedRationalExtension) :=
  propLogic4 _ _ fact1247 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1250 : ¬(LocallyPathConnectedSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2473 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2474 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2473
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2474
  have _h2472 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2473
    let h_nonempty := h2474
    exact (inferInstance))
  have _h2475 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic60 _ _ _ fact1249 («conditional_rule.product-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1251 : ¬(NormalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2479 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2480 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2479
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2480
  have _h2478 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2479
    let h_nonempty := h2480
    exact (inferInstance))
  propLogic42 _ _ fact1223 («conditional_rule.product-normal-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1252 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PointedRationalExtension := TopologyByExample.PointedRationalExtension.totallyPathDisconnectedSpace
theorem fact1253 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PointedRationalExtension) := TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.PointedRationalExtension.denseTrace
theorem fact1254 : ¬(Subsingleton TopologyByExample.PointedRationalExtension) :=
  propLogic4 _ _ fact1253 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1255 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PointedRationalExtension) :=
  propLogic6 _ _ _ fact1252 fact1254 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1256 : ¬(TopologyByExample.PathPreconnectedSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2488 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2489 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2488
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2489
  have _h2487 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2488
    let h_nonempty := h2489
    exact (inferInstance))
  have _h2490 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic60 _ _ _ fact1255 («conditional_rule.product-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1257 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact1258 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact1259 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact1258 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1260 : ¬(R0Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic35 _ _ _ fact1257 fact1259 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1261 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1260 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1262 : ¬(PerfectlyNormalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have _h2500 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic42 _ _ fact1261 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1263 : ¬(RegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact1260 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1264 : ¬(RegularSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2506 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2507 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2506
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2507
  have _h2505 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2506
    let h_nonempty := h2507
    exact (inferInstance))
  have _h2508 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic41 _ _ _ fact1263 («conditional_rule.product-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1265 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have _h2511 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic42 _ _ fact1230 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1266 : ¬(TopologicalSpace.SeparableSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have _h2514 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic42 _ _ fact1229 («conditional_rule.product-separable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1267 : ¬(SeqCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  propLogic4 _ _ fact1239 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))))
theorem fact1268 : ¬(SigmaCompactSpace TopologyByExample.PointedRationalExtension) :=
  propLogic4 _ _ fact1245 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1269 : ¬(SigmaCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2522 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2523 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2522
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2523
  have _h2521 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2522
    let h_nonempty := h2523
    exact (inferInstance))
  have _h2524 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic60 _ _ _ fact1268 («conditional_rule.product-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1270 : TopologyByExample.SubmetrizableSpace TopologyByExample.PointedRationalExtension := TopologyByExample.PointedRationalExtension.submetrizableSpace
theorem fact1271 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PointedRationalExtension :=
  propLogic1 _ _ fact1270 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1272 : T25Space TopologyByExample.PointedRationalExtension :=
  propLogic0 _ _ fact1271 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1273 : T2Space TopologyByExample.PointedRationalExtension :=
  propLogic1 _ _ fact1272 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1274 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.PointedRationalExtension) := TopologyByExample.PointedRationalExtension.not_semiregularSpace
theorem fact1275 : ¬(RegularSpace TopologyByExample.PointedRationalExtension) :=
  propLogic3 _ _ fact1274 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1276 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PointedRationalExtension) :=
  propLogic25 _ _ _ fact1273 fact1275 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.PointedRationalExtension)))
theorem fact1277 : ¬(WeaklyLocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.PointedRationalExtension))) :=
  have h2538 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2539 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2538
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2539
  have _h2537 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2538
    let h_nonempty := h2539
    exact (inferInstance))
  have _h2540 : Nonempty TopologyByExample.PointedRationalExtension := inferInstance
  propLogic60 _ _ _ fact1276 («conditional_rule.product-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.PointedRationalExtension)))
theorem fact1278 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact1279 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) :=
  have h2547 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h2547
  (by
    let X := ℝ
    let h_uncountable := h2547
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact1280 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic8 _ _ _ fact1278 fact1279 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1281 : ¬(CompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact1280 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1282 : ¬(CompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2550 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have _h2551 : Nonempty (ℕ → Bool) := inferInstance
  propLogic41 _ _ _ fact1281 («conditional_rule.product-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1283 : LindelofSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact1284 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) :=
  have h2559 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h2559
  (by
    let X := ℝ
    let h_uncountable := h2559
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact1285 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic8 _ _ _ fact1284 fact1279 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)) (h2 := h2))
theorem fact1286 : ¬(HereditarilyLindelofSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic4 _ _ fact1285 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1287 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic25 _ _ _ fact1283 fact1286 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1288 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1289 : T2Space Bool :=
  propLogic0 _ _ fact1288 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1290 : T1Space Bool :=
  propLogic1 _ _ fact1289 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact1291 : T1Space (ℕ → Bool) :=
  propLogic20 _ _ fact1290 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1292 : FirstCountableTopology (ℕ → Bool) :=
  propLogic20 _ _ fact662 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1293 : ¬(Subsingleton Bool) :=
  have h2575 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2575
  (by
    let X := Bool
    let h_nontrivial := h2575
    exact (not_subsingleton X))
theorem fact1294 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic22 _ _ fact1293 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact1295 : ¬(CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic116 _ _ _ _ _ _ _ _ _ fact1287 fact1291 fact1292 fact1294 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1296 : ¬(CountablyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic15 _ _ _ fact1283 fact1281 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1297 : ¬(CountablyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2581 : Nonempty (ℕ → Bool) := inferInstance
  propLogic42 _ _ fact1296 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1298 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact1299 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1298 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1300 : RegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1299 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1301 : R0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1300 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1302 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1284 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1303 : T0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1302 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1304 : T1Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic11 _ _ _ fact1301 fact1303 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1305 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic4 _ _ fact1285 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1306 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic36 _ _ _ fact1283 fact1305 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1307 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact1306 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1308 : ¬(FirstCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic117 _ _ _ _ fact1304 fact1284 fact1307 (fun _ _ _ ↦ «conditional_rule.t1-first-countable-almost-discrete-implies-completely-metrizable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1309 : ¬(FirstCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2605 : Nonempty (ℕ → Bool) := inferInstance
  propLogic42 _ _ fact1308 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1310 : CompactSpace (ℕ → Bool) :=
  propLogic20 _ _ fact645 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact1311 : LindelofSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic118 _ _ _ _ _ fact1283 fact1310 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1312 : ¬(PreconnectedSpace Bool) :=
  propLogic18 _ _ _ fact672 fact1293 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1313 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic23 _ _ _ fact1312 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1314 : ¬(LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2616 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have _h2617 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ _ fact1313 («conditional_rule.product-locally-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1315 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact1312 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact1316 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic24 _ _ _ fact1315 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1317 : ¬(LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2624 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have _h2625 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ _ fact1316 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1318 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2628 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have _h2629 : Nonempty (ℕ → Bool) := inferInstance
  propLogic41 _ _ _ fact1306 («conditional_rule.product-metrizable» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1319 : ¬(PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2632 : Nonempty (ℕ → Bool) := inferInstance
  propLogic42 _ _ fact1287 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1320 : ¬(SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic36 _ _ _ fact1302 fact1280 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1321 : ¬(SecondCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2637 : Nonempty (ℕ → Bool) := inferInstance
  propLogic42 _ _ fact1320 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1322 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2640 : Nonempty (ℕ → Bool) := inferInstance
  propLogic42 _ _ fact1305 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1323 : ¬(SeqCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic4 _ _ fact1297 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))))
theorem fact1324 : ¬(SigmaCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2645 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have _h2646 : Nonempty (ℕ → Bool) := inferInstance
  propLogic41 _ _ _ fact1280 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1325 : T0Space (ℕ → Bool) :=
  propLogic20 _ _ fact708 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1326 : T0Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic2 _ _ _ fact1303 fact1325 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1327 : T1Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic2 _ _ _ fact1304 fact1291 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1328 : T25Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic7 _ _ _ fact1303 fact1300 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1329 : T2Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1328 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1330 : T2Space (ℕ → Bool) :=
  propLogic20 _ _ fact1289 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1331 : T2Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic2 _ _ _ fact1329 fact1330 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1332 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic13 _ _ _ fact1298 fact1303 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1333 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1332 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1334 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact1335 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1336 : TotallyDisconnectedSpace Bool :=
  propLogic17 _ _ _ _ fact645 fact1334 fact1335 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1337 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic20 _ _ fact1336 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1338 : TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic2 _ _ _ fact1333 fact1337 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1339 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1340 : TotallySeparatedSpace Bool :=
  propLogic28 _ _ _ fact1339 fact1312 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1341 : T25Space Bool :=
  propLogic0 _ _ fact1340 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1342 : T25Space (ℕ → Bool) :=
  propLogic20 _ _ fact1341 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1343 : T25Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic2 _ _ _ fact1328 fact1342 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1344 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic8 _ _ _ fact1283 fact1280 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1345 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2687 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  have _h2688 : Nonempty (ℕ → Bool) := inferInstance
  propLogic41 _ _ _ fact1344 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1346 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1347 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1348 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic12 _ _ _ fact1346 fact1347 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1349 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1350 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1351 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact1346 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1352 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact1351 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1353 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ _ fact1350 fact1352 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1354 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1355 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic3 _ _ fact1354 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1356 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1357 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic3 _ _ fact1356 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1358 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1359 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic119 _ _ _ _ fact1358 fact1351 fact1357 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1360 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic1 _ _ fact1351 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1361 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic5 _ _ _ fact1353 fact1360 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1362 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1353 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1363 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic11 _ _ _ fact1358 fact1362 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1364 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic4 _ _ fact1349 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1365 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic12 _ _ _ fact1363 fact1364 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1366 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic5 _ _ _ fact1358 fact1351 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1367 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1366 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1368 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1361 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1369 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2724 : Nonempty TopologyByExample.LongRay := inferInstance
  have _h2725 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic48 _ _ _ fact220 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1370 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1369 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1371 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1014 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1372 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1373 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2735 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2735
  (by
    let X := ℕ
    let h_infinite := h2735
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1374 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1375 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have h2737 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2737
  have _h2736 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2737
    exact (inferInstance))
  propLogic120 _ _ _ _ _ _ fact1372 fact1020 fact1005 fact1373 fact1374 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1376 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic18 _ _ _ fact1004 fact1375 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1377 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1376 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1378 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1372 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1379 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1380 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1378 fact1379 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1381 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact1382 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact1383 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact1384 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic49 _ _ fact1383 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1385 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic50 _ _ _ _ fact1381 fact1382 fact1384 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)))
theorem fact1386 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2751 : Nonempty TopologyByExample.LongRay := inferInstance
  propLogic21 _ _ fact1385 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1387 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1386 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1388 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2756 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic21 _ _ fact229 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1389 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1388 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1390 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1391 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1390 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1392 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1391 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1393 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1001 fact1392 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1394 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1025 fact1393 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1395 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1028 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1396 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2772 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2772
  (by
    let X := ℕ
    let h_infinite := h2772
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1397 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1396 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1398 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1397 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1399 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1013 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1400 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1014 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1401 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1400 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1402 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1396 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1403 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic18 _ _ _ fact1040 fact1402 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1404 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1403 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1405 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2789 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic21 _ _ fact246 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1406 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1405 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1407 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2794 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic21 _ _ fact245 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1408 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1407 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1409 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1410 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1409 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1411 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2801 : Nonempty TopologyByExample.LongRay := inferInstance
  have _h2802 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic48 _ _ _ fact1002 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1412 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1411 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1413 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1382 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact1414 : T0Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1413 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1415 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact251 fact1414 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1416 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1040 fact1415 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1417 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact226 fact1413 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1418 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1005 fact1417 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1419 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1396 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1420 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1402 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1421 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1422 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1421 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1423 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1422 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1424 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1423 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1425 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1426 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact1425 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1427 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1428 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1429 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic35 _ _ _ fact1427 fact1428 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1430 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1429 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1431 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1430 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1432 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1431 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1433 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1434 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1433 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1435 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1436 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1435 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1437 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact1434 fact1436 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1438 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1434 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1439 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1436 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1440 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact1438 fact1439 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1441 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1442 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1443 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact1441 fact1442 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1444 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1421 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1445 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1446 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1447 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1446 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1448 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact1445 fact1447 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1449 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1450 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact1449 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1451 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact1425 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1452 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1451 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1453 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact1452 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1454 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1455 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ _ fact1433 fact1454 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1456 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1457 : NormalSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1456 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1458 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact1455 fact1457 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1459 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact1451 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1460 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1430 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1461 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1462 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1461 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1463 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact1462 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1464 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic41 _ _ _ fact1461 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1465 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1441 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1466 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1465 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1467 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact1466 fact1434 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1468 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact1467 fact1435 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1469 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1422 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1470 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1454 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1471 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1470 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1472 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact1471 fact1427 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1473 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1428 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1474 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1428 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1475 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1474 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1476 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1474 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1477 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact1476 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1478 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1479 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact1478 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1480 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1481 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic41 _ _ _ fact1480 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1482 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ _ fact1381 fact1382 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1483 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1482 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1484 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1485 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2919 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2918 : T2Space TopologyByExample.LongLine := propLogic0 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1484 h2919
    exact h2918
theorem fact1486 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1487 : RegularSpace TopologyByExample.LongLine :=
  propLogic2 _ _ _ fact1485 fact1486 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1488 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic2 _ _ _ fact1487 fact1486 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1489 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1483 fact1488 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1490 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1381 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1491 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1492 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1491 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1493 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1490 fact1492 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1494 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1490 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1495 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1492 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1496 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1494 fact1495 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1497 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic41 _ _ _ fact1385 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1498 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic16 _ _ _ fact1492 fact1478 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1499 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact1498 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1500 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1501 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1500 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1502 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1501 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1503 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1392 fact1502 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1504 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1391 fact1501 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1505 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1480 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1506 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1505 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1507 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic41 _ _ _ fact1506 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1508 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ _ fact1381 fact1382 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1509 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2960 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2959 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic1 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1484 h2960
    exact h2959
theorem fact1510 : NormalSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1509 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1511 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1508 fact1510 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1512 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic41 _ _ _ fact1505 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1513 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1381 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1514 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact1382 fact1513 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1515 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1514 fact1487 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1516 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1385 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact1517 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic41 _ _ _ fact1516 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1518 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1519 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1518 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1520 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact1519 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1521 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact1522 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic41 _ _ _ fact1521 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1523 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1498 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1524 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact1523 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1525 : T1Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1485 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1526 : T0Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1525 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1527 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1414 fact1526 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1528 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1413 fact1525 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1529 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1382 fact1485 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1530 : T25Space TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact1414 fact1514 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1531 : T25Space TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1526 fact1487 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1532 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1530 fact1531 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1533 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1513 fact1486 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1534 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact1535 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic48 _ _ _ fact1534 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1536 : ¬(CompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic41 _ _ _ fact1535 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1537 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1538 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1539 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic79 _ _ _ fact1537 fact1538 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1540 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 _ _ fact1539 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1541 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ _ fact1540 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1542 : ¬(CompletelyNormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic41 _ _ _ fact1541 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1543 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact1544 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact1545 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ _ fact1543 fact1544 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1546 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ _ fact1545 fact1544 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1547 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1548 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1549 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic64 _ _ _ _ fact1547 fact1548 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1550 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact1546 fact1549 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1551 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1552 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1551 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1553 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1552 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1554 : CompletelyRegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact1550 fact1553 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1555 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact1556 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact1555 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1557 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1558 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact1557 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1559 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact1556 fact1558 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1560 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1561 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1560 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1562 : CountablyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact1559 fact1561 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1563 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic16 _ _ _ fact1556 fact1534 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1564 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic48 _ _ _ fact1563 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1565 : ¬(LindelofSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic41 _ _ _ fact1564 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1566 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact1567 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic64 _ _ _ _ fact1547 fact1548 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1568 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact1566 fact1567 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1569 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1551 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1570 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1569 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1571 : NormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact1568 fact1570 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1572 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic64 _ _ _ _ fact1547 fact1548 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1573 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact1545 fact1572 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1574 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1553 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1575 : RegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact1573 fact1574 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1576 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact1555 fact1557 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1577 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1578 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic11 _ _ _ fact1560 fact1577 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1579 : SeqCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact1576 fact1578 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1580 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact1563 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1581 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic48 _ _ _ fact1580 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1582 : ¬(SigmaCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic41 _ _ _ fact1581 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1583 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h3080 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h3080
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h3080
    exact (not_subsingleton X))
theorem fact1584 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1551 fact1583 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1585 : ¬(T0Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic60 _ _ _ fact1584 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1586 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1584 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1587 : ¬(T1Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic60 _ _ _ fact1586 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1588 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1551 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1589 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic18 _ _ _ fact1577 fact1583 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1590 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic16 _ _ _ fact1588 fact1589 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1591 : ¬(T2Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic60 _ _ _ fact1590 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1592 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1551 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1593 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic35 _ _ _ fact1551 fact1583 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1594 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1592 fact1593 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1595 : ¬(TotallyDisconnectedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic60 _ _ _ fact1594 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1596 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1590 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1597 : ¬(TotallySeparatedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic60 _ _ _ fact1596 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1598 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1590 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1599 : ¬(T25Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic60 _ _ _ fact1598 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1600 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic56 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1601 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1600 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1602 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact1544 fact1601 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1603 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1560 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1604 : WeaklyLocallyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact1602 fact1603 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1605 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact1606 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact1605 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1607 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic45 _ _ _ _ fact1543 fact1606 fact1544 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1608 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact1609 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact1608 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact1610 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic45 _ _ _ _ fact1547 fact1609 fact1548 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact1611 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic121 _ _ _ fact1610 fact1548 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1612 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact1607 fact1611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1613 : ZeroDimensionalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact1612 fact1552 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1614 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1615 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic1 _ _ fact1614 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1616 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic70 _ _ _ fact1553 fact1615 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1617 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1618 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1617 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1619 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic70 _ _ _ fact1561 fact1618 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1620 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1621 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic5 _ _ _ fact1617 fact1620 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1622 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic70 _ _ _ fact1570 fact1621 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1623 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1615 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1624 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic70 _ _ _ fact1574 fact1623 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1625 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1626 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ fact1625 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1627 : ¬(TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic71 _ _ _ fact1626 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1628 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1629 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic71 _ _ _ fact1628 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1630 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic72 _ _ _ fact1584 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1631 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic72 _ _ _ fact1586 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1632 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic72 _ _ _ fact1590 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1633 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic72 _ _ _ fact1594 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1634 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic72 _ _ _ fact1596 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1635 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic72 _ _ _ fact1598 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1636 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic70 _ _ _ fact1552 fact1614 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1637 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic21 _ _ fact37 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1638 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic20 _ _ fact39 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1639 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic1 _ _ fact1638 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1640 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic75 _ _ fact47 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1641 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1642 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic1 _ _ fact1641 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1643 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic19 _ _ fact51 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1644 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic20 _ _ fact55 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1645 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1646 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic20 _ _ fact50 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1647 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1648 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic21 _ _ fact63 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1649 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1650 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1651 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1652 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic122 _ _ _ _ fact1649 fact1650 fact1651 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1653 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic76 _ _ _ fact43 fact52 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1654 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic20 _ _ fact67 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1655 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic19 _ _ fact68 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1656 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic19 _ _ fact36 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1657 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic75 _ _ fact70 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1658 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic75 _ _ fact45 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1659 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic75 _ _ fact73 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1660 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic78 _ _ fact37 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1661 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1662 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact1661 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact1663 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic20 _ _ fact571 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1664 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic56 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
theorem fact1665 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic20 _ _ fact574 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1666 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic21 _ _ fact576 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1667 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic21 _ _ fact578 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1668 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic21 _ _ fact568 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1669 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic20 _ _ fact565 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1670 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic20 _ _ fact585 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1671 : T0Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic75 _ _ fact586 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1672 : T1Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic75 _ _ fact580 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1673 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic75 _ _ fact558 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1674 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1675 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1674 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1676 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1675 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1677 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1678 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact1677 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1679 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1680 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1681 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ _ fact1679 fact1680 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1682 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic16 _ _ _ fact1681 fact1675 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1683 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic35 _ _ _ fact1678 fact1682 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1684 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1683 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1685 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1684 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1686 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1687 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1686 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact1688 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact1679 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1689 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ _ fact1688 fact1675 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1690 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact1689 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1691 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1692 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ _ fact1691 fact1680 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1693 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1674 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1694 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ _ fact1692 fact1693 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1695 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1694 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1696 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact1695 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1697 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ fact1688 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1698 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact1677 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1699 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact1698 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1700 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic11 _ _ _ fact1679 fact1680 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1701 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ _ fact1700 fact1693 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1702 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1701 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1703 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1683 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1704 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ _ _ fact1677 fact1689 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1705 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact1704 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1706 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact1705 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1707 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact1695 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1708 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic21 _ _ fact1707 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1709 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact1679 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1710 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ fact1709 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1711 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact1679 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1712 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ fact1711 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1713 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact1680 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1714 : T0Space (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic75 _ _ fact1713 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1715 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic78 _ _ fact1675 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1716 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1717 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact1716 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1718 : ¬(CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic42 _ _ fact1717 («conditional_rule.uniform-cone-compact-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1719 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1720 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic42 _ _ fact1719 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1721 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1722 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h3330 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h3329 : T2Space TopologyByExample.OmegaOne := propLogic0 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1721 h3330
    exact h3329
theorem fact1723 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1724 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ _ fact1722 fact1723 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1725 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ _ fact1724 fact1723 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1726 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic20 _ _ fact1725 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1727 : CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ fact1726 («conditional_rule.uniform-cone-completely-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1728 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1729 : PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1728 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1730 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1731 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1730 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1732 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h3345 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h3342 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1721 fact1731 h3345
    exact h3342
theorem fact1733 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic20 _ _ fact1732 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1734 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1733 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1735 : CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic55 _ _ fact1734 («conditional_rule.uniform-cone-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1736 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1737 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic20 _ _ fact1736 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1738 : FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic55 _ _ fact1737 («conditional_rule.uniform-cone-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1739 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic56 _ («conditional_rule.uniform-cone-has-closed-point» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1740 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact1731 fact1716 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1741 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1740 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1742 : ¬(LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic53 _ _ fact1741 («conditional_rule.uniform-cone-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1743 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1744 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1722 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1745 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact1743 fact1744 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1746 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1747 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1746 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1748 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1747 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1749 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ _ fact1745 fact1748 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1750 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic23 _ _ _ fact1749 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1751 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic42 _ _ fact1750 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1752 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact1747 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1753 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic42 _ _ fact1752 («conditional_rule.uniform-cone-metrizable-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1754 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1755 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1734 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1756 : NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic121 _ _ _ fact1754 fact1755 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1757 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact1719 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1758 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic53 _ _ fact1757 («conditional_rule.uniform-cone-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1759 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic20 _ _ fact1724 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1760 : RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1759 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1761 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1762 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1761 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1763 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1762 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1764 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact1763 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1765 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic42 _ _ fact1764 («conditional_rule.uniform-cone-second-countable-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1766 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic19 _ _ fact1762 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1767 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic53 _ _ fact1766 («conditional_rule.uniform-cone-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1768 : SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic55 _ _ fact1733 («conditional_rule.uniform-cone-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1769 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ fact1716 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1770 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic53 _ _ fact1769 («conditional_rule.uniform-cone-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1771 : T0Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1743 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1772 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic20 _ _ fact1771 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1773 : T0Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ fact1772 («conditional_rule.uniform-cone-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1774 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic20 _ _ fact1744 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1775 : T1Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ fact1774 («conditional_rule.uniform-cone-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1776 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic20 _ _ fact1722 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact1777 : T2Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1776 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1778 : T25Space TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact1771 fact1724 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1779 : T25Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic20 _ _ fact1778 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1780 : T25Space (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ fact1779 («conditional_rule.uniform-cone-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1781 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic78 _ _ fact1717 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1782 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact1783 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1782 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1784 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1783 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1785 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1784 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1786 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1480 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1787 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1786 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1788 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact1789 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1790 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic35 _ _ _ fact1788 fact1789 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1791 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1790 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1792 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1791 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1793 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1792 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1794 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic78 _ _ fact1793 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1795 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1796 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1795 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))))
theorem fact1797 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact1798 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1797 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1799 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1798 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1800 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1799 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1801 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1385 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1802 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1801 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1803 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact1804 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1803 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1805 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1381 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1806 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1805 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1807 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1804 fact1806 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1808 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic20 _ _ fact1807 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1809 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact1810 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1809 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1811 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1810 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1812 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1809 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1813 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1812 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1814 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1813 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1815 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1816 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact1815 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1817 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1816 fact1508 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1818 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact1819 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1818 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1820 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1819 fact1494 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1821 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic76 _ _ _ fact1817 fact1820 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1822 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1790 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1823 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1822 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1824 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1823 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1825 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1791 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1826 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1825 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1827 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact1516 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1828 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1827 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1829 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact1803 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1830 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1831 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1829 fact1830 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1832 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic20 _ _ fact1831 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1833 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1798 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1834 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1833 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1835 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1834 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1836 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic41 _ _ _ fact1782 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1837 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1836 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1838 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic78 _ _ fact1784 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1839 : ¬(CompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1370 («conditional_rule.uniform-cone-compact-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1840 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1371 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1841 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic78 _ _ fact1377 («conditional_rule.uniform-cone-completely-regular» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1842 : CountablyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic20 _ _ fact1380 («conditional_rule.uniform-cone-countably-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1843 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1387 («conditional_rule.uniform-cone-first-countable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1844 : ¬(LindelofSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1389 («conditional_rule.uniform-cone-lindelof» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1845 : LocallyConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic0 _ _ fact1394 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1846 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1395 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1847 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1398 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1848 : ¬(NormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1399 («conditional_rule.uniform-cone-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1849 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1401 («conditional_rule.uniform-cone-perfectly-normal» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1850 : ¬(RegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1404 («conditional_rule.uniform-cone-regular-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1851 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1406 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1852 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1408 («conditional_rule.uniform-cone-separable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1853 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1410 («conditional_rule.uniform-cone-sequentially-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1854 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic19 _ _ fact1412 («conditional_rule.uniform-cone-sigma-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1855 : T0Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ fact1416 («conditional_rule.uniform-cone-t0» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1856 : T1Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ fact1418 («conditional_rule.uniform-cone-t1» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1857 : ¬(T2Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic21 _ _ fact1419 («conditional_rule.uniform-cone-t2-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1858 : ¬(T25Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic78 _ _ fact1420 («conditional_rule.uniform-cone-urysohn» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1859 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic78 _ _ fact1370 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1860 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1479 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1861 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1481 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1862 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ fact1489 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1863 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic20 _ _ fact1493 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1864 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic19 _ _ fact1497 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1865 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic19 _ _ fact1499 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1866 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic0 _ _ fact1503 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1867 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic81 _ _ fact1504 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1868 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1507 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1869 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic76 _ _ _ fact1511 fact1496 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1870 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic19 _ _ fact1512 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1871 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic0 _ _ fact1515 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1872 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic21 _ _ fact1517 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1873 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic19 _ _ fact1520 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1874 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic19 _ _ fact1522 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1875 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic19 _ _ fact1524 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1876 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ fact1527 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1877 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ fact1528 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1878 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic0 _ _ fact1529 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1879 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ fact1532 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1880 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic78 _ _ fact1479 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1881 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1882 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1883 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic13 _ _ _ fact1881 fact1882 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1884 : T2Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1883 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1885 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1886 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic12 _ _ _ fact1884 fact1885 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1887 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic42 _ _ fact1886 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1888 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1885 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1889 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic42 _ _ fact1888 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1890 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1881 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1891 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic123 _ _ fact1890 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1892 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic56 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1893 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1892 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))))
theorem fact1894 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1895 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1894 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1896 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic55 _ _ fact1895 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1897 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1898 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic55 _ _ fact1897 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1899 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic56 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.VaughanSpace)))
theorem fact1900 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1890 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1901 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic6 _ _ _ fact1900 fact1885 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1902 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic53 _ _ fact1901 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1903 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1888 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1904 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic12 _ _ _ fact1881 fact1903 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1905 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic42 _ _ fact1904 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1906 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic42 _ _ fact1885 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1907 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic53 _ _ fact1903 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1908 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1900 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1909 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1910 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1909 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1911 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1910 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1912 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic42 _ _ fact1911 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1913 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic53 _ _ fact1910 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1914 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1897 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1915 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1914 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1916 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic7 _ _ _ fact1915 fact1895 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1917 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic55 _ _ fact1916 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1918 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1901 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1919 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic53 _ _ fact1918 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1920 : T0Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic123 _ _ fact1882 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.VaughanSpace)))
theorem fact1921 : T1Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1884 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1922 : T1Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic123 _ _ fact1921 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1923 : T2Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1884 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1924 : T25Space TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1883 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1925 : T25Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic123 _ _ fact1924 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1926 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic78 _ _ fact1886 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1927 : TotallyDisconnectedSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1883 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1928 : ¬(TopologyByExample.FullyT4Space TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1885 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1929 : ¬(DiscreteTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1928 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.VaughanSpace)))
theorem fact1930 : ¬(PreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic12 _ _ _ fact1927 fact1929 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.VaughanSpace)))
theorem fact1931 : ¬(LocallyPathConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1904 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1932 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1930 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1933 : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
theorem fact1934 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic82 _ _ _ _ _ fact58 fact317 fact37 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1935 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic84 _ _ _ _ _ fact58 fact317 fact40 fact305 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1936 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic84 _ _ _ _ _ fact58 fact317 fact47 fact309 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1937 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic84 _ _ _ _ _ fact58 fact317 fact48 fact311 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1938 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic82 _ _ _ _ _ fact58 fact317 fact51 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1939 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic83 _ _ _ _ _ fact58 fact317 fact299 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1940 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic85 _ _ _ _ _ fact58 fact317 fact50 fact319 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1941 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic85 _ _ _ _ _ fact58 fact317 fact62 fact321 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1942 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic86 _ _ _ _ _ fact58 fact317 fact63 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1943 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic85 _ _ _ _ _ fact58 fact317 fact43 fact306 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1944 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic86 _ _ _ _ _ fact58 fact317 fact65 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1945 : PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic85 _ _ _ _ _ fact58 fact317 fact39 fact304 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1946 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic85 _ _ _ _ _ fact58 fact317 fact66 fact324 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1947 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic87 _ _ _ _ _ fact58 fact317 fact325 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1948 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic85 _ _ _ _ _ fact58 fact317 fact67 fact326 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1949 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic86 _ _ _ _ _ fact58 fact317 fact68 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1950 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic86 _ _ _ _ _ fact58 fact317 fact36 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1951 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic86 _ _ _ _ _ fact58 fact317 fact74 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1952 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h3741 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic1 _ _ fact1413 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact1953 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1954 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1955 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic124 _ _ _ _ _ fact1952 fact1953 fact1381 fact1954 («conditional_rule.wedge-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1956 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic125 _ _ _ _ _ fact1952 fact1953 fact1480 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1957 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3752 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1958 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic126 _ _ _ _ _ fact1952 fact1953 fact1957 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1959 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1960 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic124 _ _ _ _ _ fact1952 fact1953 fact1490 fact1959 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1961 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic125 _ _ _ _ _ fact1952 fact1953 fact1385 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1962 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1963 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic127 _ _ _ _ _ fact1952 fact1953 fact1806 fact1962 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1964 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic20 _ _ fact62 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1965 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic127 _ _ _ _ _ fact1952 fact1953 fact1392 fact1964 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1966 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic19 _ _ fact63 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1967 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic128 _ _ _ _ _ fact1952 fact1953 fact1966 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1968 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic129 _ _ _ _ _ fact1952 fact1953 fact1506 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1969 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1970 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic127 _ _ _ _ _ fact1952 fact1953 fact1508 fact1969 («conditional_rule.wedge-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1971 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic129 _ _ _ _ _ fact1952 fact1953 fact1505 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1972 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3783 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1973 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic128 _ _ _ _ _ fact1952 fact1953 fact1972 («conditional_rule.wedge-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1974 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic129 _ _ _ _ _ fact1952 fact1953 fact1516 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1975 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic20 _ _ fact67 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1976 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic127 _ _ _ _ _ fact1952 fact1953 fact1830 fact1975 («conditional_rule.wedge-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1977 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic129 _ _ _ _ _ fact1952 fact1953 fact1521 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1978 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1979 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic127 _ _ _ _ _ fact1952 fact1953 fact1805 fact1978 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1980 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic20 _ _ fact70 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1981 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic127 _ _ _ _ _ fact1952 fact1953 fact1414 fact1980 («conditional_rule.wedge-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1982 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3804 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1983 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic128 _ _ _ _ _ fact1952 fact1953 fact1982 («conditional_rule.wedge-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1984 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3809 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1985 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic128 _ _ _ _ _ fact1952 fact1953 fact1984 («conditional_rule.wedge-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1986 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3814 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic32 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1987 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic128 _ _ _ _ _ fact1952 fact1953 fact1986 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1988 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic56 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1989 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic127 _ _ _ _ _ fact1952 fact1953 fact1513 fact1988 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
