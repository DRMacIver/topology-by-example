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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CocountableReals
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedRadius
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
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
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.SwingleProfiles
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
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
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DeletedRadiusMetacompact
import TopologyByExample.Theorems.DenseFilterExpansion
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
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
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
public import TopologyByExample.Theorems.OrdinalRayArcs
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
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
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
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
  propLogic22 _ _ fact0 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact2 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic22 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact3 : T2Space TopologyByExample.ArensSquare := inferInstance
theorem fact4 : Countable TopologyByExample.ArensSquare := inferInstance
theorem fact5 : SigmaCompactSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact6 : TotallyDisconnectedSpace TopologyByExample.ArensSquare := inferInstance
theorem fact7 : T1Space TopologyByExample.ArensSquare :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
theorem fact8 : T0Space TopologyByExample.ArensSquare :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
theorem fact9 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
theorem fact10 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic22 _ _ fact9 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact11 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic25 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
theorem fact12 : ¬(NormalSpace TopologyByExample.ArensSquare) :=
  propLogic66 _ _ _ _ _ fact3 fact5 fact6 fact11 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
theorem fact13 : ¬(CompletelyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic22 _ _ fact12 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact14 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ArensSquare) :=
  propLogic22 _ _ fact9 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact15 : ¬(CompletelyRegularSpace TopologyByExample.ArensSquare) :=
  propLogic40 _ _ _ fact8 fact14 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact16 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact17 : ¬(PreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic35 _ _ _ fact4 fact16 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.ArensSquare)))
theorem fact18 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
theorem fact19 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h30 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  propLogic5 _ _ fact18 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
theorem fact20 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic95 _ _ _ fact18 fact19 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
theorem fact21 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic22 _ _ fact20 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
theorem fact22 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
theorem fact23 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
theorem fact24 : LindelofSpace TopologyByExample.ArensSquare :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ArensSquare)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic24 _ _ _ fact6 fact21 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact26 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ArensSquare)))
theorem fact27 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic6 _ _ _ fact26 fact21 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact28 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact29 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic22 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ArensSquare)))
theorem fact30 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic30 _ _ _ fact26 fact19 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensSquare)))
theorem fact31 : ¬(PerfectlyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact32 : ¬(RegularSpace TopologyByExample.ArensSquare) :=
  propLogic0 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact33 : TopologicalSpace.SeparableSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ArensSquare)))
theorem fact34 : ¬(SeqCompactSpace TopologyByExample.ArensSquare) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact35 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic13 _ _ _ fact3 fact32 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ArensSquare)))
theorem fact36 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact37 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact38 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact39 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact40 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact41 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact42 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact43 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic35 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact44 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact45 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact44 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact46 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact47 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact48 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact47 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact49 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact50 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact51 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact52 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact53 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact54 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact55 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact54 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact56 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact55 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact57 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact58 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact59 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact60 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact61 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact62 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic22 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact63 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact64 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact65 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact42 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact66 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact67 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact68 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact69 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact70 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic25 _ _ _ fact41 fact66 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact71 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact72 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ fact71 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact73 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact74 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact75 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact77 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact78 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic12 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact79 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact80 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact81 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact82 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic12 _ _ _ fact78 fact81 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact83 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact84 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact85 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact86 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact85 fact72 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact87 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact88 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic0 _ _ _ fact84 fact71 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact89 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ fact88 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact90 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact91 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact92 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact93 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h141 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact94 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact95 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ fact94 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact96 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact97 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact98 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact79 fact89 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact99 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h151 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact100 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic30 _ _ _ fact79 fact99 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact101 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact102 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact103 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic13 _ _ _ fact73 fact72 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact104 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact105 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact106 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic26 _ _ _ fact83 fact89 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact107 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact106 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact108 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact109 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic26 _ _ _ fact85 fact71 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact110 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic26 _ _ _ fact83 fact96 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact111 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact112 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic22 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact113 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact112 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.Butterfly)))
theorem fact114 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic29 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact115 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact116 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact117 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic22 _ _ fact116 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact118 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic40 _ _ _ fact115 fact117 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact119 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic22 _ _ fact118 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact120 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact119 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.Butterfly)))
theorem fact121 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic30 _ _ _ fact114 fact120 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact122 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h192 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.Butterfly)))
theorem fact123 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact122 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact124 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact125 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact126 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact127 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact128 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact127 fact112 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact129 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact128 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact130 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact131 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact130 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.Butterfly)))
theorem fact132 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact133 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact134 : T25Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact135 : T2Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact136 : T1Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
theorem fact137 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h217 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact138 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact139 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact127 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact140 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact141 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact142 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h228 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.Butterfly)))
theorem fact143 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic22 _ _ fact142 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact144 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact145 : R0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact146 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic21 _ _ _ fact145 fact117 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact147 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact146 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact148 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic35 _ _ _ fact144 fact147 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact149 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h242 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact150 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact116 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact151 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic29 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.Butterfly)))
theorem fact152 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact153 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact152 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.Butterfly)))
theorem fact154 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact126 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.Butterfly)))
theorem fact155 : T0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact156 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact155 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.Butterfly)))
theorem fact157 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h259 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.Butterfly)))
theorem fact158 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h262 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact159 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h265 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.Butterfly)))
theorem fact160 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic5 _ _ fact142 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact161 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact111 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact162 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h272 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.Butterfly)))
theorem fact163 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact164 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic22 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact165 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact164 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact166 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic29 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact167 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact168 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic5 _ _ fact167 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact169 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact168 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact170 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic30 _ _ _ fact166 fact169 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact171 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h288 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact172 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic22 _ _ fact171 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact173 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact174 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic32 _ _ fact173 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact175 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact176 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic41 _ _ _ fact173 fact175 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact177 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic22 _ _ fact176 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact178 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic22 _ _ fact177 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact179 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact178 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact180 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact181 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact182 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h305 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact183 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact184 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact185 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact186 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact187 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic30 _ _ _ fact185 fact186 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact188 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact187 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact189 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact190 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact191 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h320 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact192 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic22 _ _ fact191 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact193 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact194 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic5 _ _ fact186 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact195 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact194 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact196 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic35 _ _ _ fact193 fact195 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact197 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h332 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact198 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic5 _ _ fact187 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact199 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact198 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact200 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic29 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact201 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact175 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact202 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact163 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact203 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h345 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact204 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h348 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact205 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h351 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact206 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic5 _ _ fact191 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))))
theorem fact207 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact208 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic28 _ _ fact207 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact209 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.NovakSpace.Carrier))) :=
  have _h358 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  propLogic31 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact210 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact211 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact212 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h364 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h363 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact211 h364
    exact h363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact213 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h366 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h365 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact211 h366
    exact h365
theorem fact214 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact215 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic96 _ _ _ _ fact212 fact213 fact214 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact216 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic97 _ _ _ _ fact213 fact214 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact217 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact218 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact219 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact220 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic98 _ _ _ fact217 fact219 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact221 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact222 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact223 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact224 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact225 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact226 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic21 _ _ _ fact225 fact217 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact227 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic99 _ _ _ fact223 fact226 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact228 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ fact223 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact229 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  have _h389 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact230 : SigmaCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact231 : LindelofSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact232 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact233 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h396 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h395 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic16 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact232 fact220 h396
    exact h395
theorem fact234 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact235 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic39 _ _ _ fact220 fact234 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact236 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact237 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic45 _ _ fact236 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact238 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic22 _ _ fact237 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact239 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic97 _ _ _ _ fact213 fact214 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact240 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic97 _ _ _ _ fact213 fact214 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact241 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact242 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact241 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact243 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic22 _ _ fact242 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact244 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic45 _ _ fact243 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact245 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ fact242 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact246 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact247 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic75 _ _ fact246 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
theorem fact248 : T0Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact249 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ fact248 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact250 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic100 _ _ _ fact213 fact214 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact251 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic22 _ _ fact236 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact252 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic22 _ _ fact251 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact253 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic26 _ _ _ fact219 fact252 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact254 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic45 _ _ fact253 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact255 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact256 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic45 _ _ fact255 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact257 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic101 _ _ _ fact213 fact214 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact258 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact259 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic22 _ _ fact236 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact260 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic26 _ _ _ fact219 fact259 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact261 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic45 _ _ fact260 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact262 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact263 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact264 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h450 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h450
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h450
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact265 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic102 _ _ _ _ fact263 fact262 fact264 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact266 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h455 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h455
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact267 : ¬(DiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ fact266 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact268 : ¬(Subsingleton (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact267 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact269 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ _ fact265 fact268 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact270 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h460 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h460
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact271 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact272 : CompletelyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact273 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact274 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact275 : ¬(R0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic35 _ _ _ fact263 fact274 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact276 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact275 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact277 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ fact276 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact278 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact279 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact280 : PreconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact281 : CountablyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact282 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact283 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact284 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h486 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h487 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h486
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h487
  have _h485 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h486
    let h_nonempty := h487
    exact (inferInstance))
  propLogic9 _ _ _ fact270 fact263 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact285 : LindelofSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact286 : LocallyPathConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact287 : LocallyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact286 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact288 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact289 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ fact288 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact290 : NormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact291 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ fact275 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact292 : TopologicalSpace.SeparableSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact293 : SeqCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic9 _ _ _ fact270 fact278 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact294 : SigmaCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact295 : ¬(TotallyDisconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact296 : ¬(TotallySeparatedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact288 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact297 : ¬(T25Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact288 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact298 : WeaklyLocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact299 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ _ fact263 fact296 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact300 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact301 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact302 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic33 _ _ fact301 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact303 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact304 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact305 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact306 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic9 _ _ _ fact303 fact305 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact307 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact308 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact309 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact308 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact310 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact311 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact312 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact313 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic69 _ _ _ _ fact303 fact305 fact312 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact314 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic22 _ _ fact313 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact315 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic34 _ _ _ _ fact303 fact305 fact302 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)))
theorem fact316 : T1Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact305 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact317 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h542 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact318 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact319 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact318 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact320 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact321 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact322 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact323 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact304 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact324 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic22 _ _ fact323 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact325 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic9 _ _ _ fact303 fact305 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact326 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact327 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic12 _ _ _ fact305 fact326 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact328 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact315 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact329 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact330 : T0Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact331 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic26 _ _ _ fact309 fact314 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact332 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ fact331 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact333 : T25Space TopologyByExample.ContinuumCube :=
  propLogic16 _ _ _ fact330 fact327 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact334 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic26 _ _ _ fact322 fact323 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact335 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact336 : ¬(Finite ℕ) :=
  have h579 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h579
  (by
    let X := ℕ
    let h_infinite := h579
    exact (Infinite.not_finite))
theorem fact337 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact338 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h582 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h582
  have _h581 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h582
    exact (inferInstance))
  have h584 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h584
  have _h583 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h584
    exact (inferInstance))
  propLogic79 _ _ _ fact337 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact339 : ¬(CompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact338 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact340 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact341 : RegularSpace ℕ :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact342 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact343 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact344 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact345 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact344 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact346 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact341 fact345 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact347 : RegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact346 («conditional_rule.countable-power-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact348 : Countable ℕ :=
  have h610 : Countable ℕ := inferInstance
  let : Countable ℕ := h610
  (by
    let X := ℕ
    let h_countable := h610
    exact (inferInstance))
theorem fact349 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact350 : SecondCountableTopology ℕ :=
  propLogic9 _ _ _ fact340 fact349 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact351 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact352 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact353 : SecondCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact352 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact354 : HereditarilyLindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact355 : PerfectlyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic15 _ _ _ fact347 fact354 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact356 : CompletelyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact357 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact358 : CompletelyRegularSpace ℕ :=
  propLogic3 _ _ fact357 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact359 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact358 fact344 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact360 : CompletelyRegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact359 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact361 : LindelofSpace ℕ :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact362 : ¬(CountablyCompactSpace ℕ) :=
  propLogic6 _ _ _ fact361 fact337 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact363 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h634 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h634
  have _h633 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h634
    exact (inferInstance))
  propLogic45 _ _ fact362 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact364 : ¬(CountablyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic7 _ _ fact363 («conditional_rule.countable-power-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact365 : FirstCountableTopology ℕ :=
  propLogic3 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℕ)))
theorem fact366 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact367 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact365 fact366 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact368 : FirstCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact367 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact369 : LindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact370 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact336 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact371 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact335 fact370 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact372 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h654 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h654
  have _h653 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h654
    exact (inferInstance))
  have h656 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h656
  have _h655 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h656
    exact (inferInstance))
  propLogic79 _ _ _ fact371 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact373 : ¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic10 _ _ _ fact372 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact374 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact371 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact375 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h664 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h664
  have _h663 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h664
    exact (inferInstance))
  have h666 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h666
  have _h665 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h666
    exact (inferInstance))
  propLogic79 _ _ _ fact374 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact376 : ¬(LocallyPathConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic11 _ _ _ fact375 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact377 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact378 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h676 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h676
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h676
    exact (not_subsingleton X))
theorem fact379 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic26 _ _ _ fact377 fact378 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact380 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic22 _ _ fact379 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact381 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h680 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h680
  have _h679 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h680
    exact (inferInstance))
  have h682 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h682
  have _h681 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h682
    exact (inferInstance))
  propLogic78 _ _ _ fact380 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact382 : ¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact381 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact383 : NormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic15 _ _ _ fact347 fact369 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact384 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact385 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact349 fact384 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact386 : TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact385 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact387 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic5 _ _ fact363 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact388 : ¬(SeqCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact387 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact389 : ¬(SigmaCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic14 _ _ fact338 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact390 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic26 _ _ _ fact342 fact378 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact391 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h704 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h704
  have _h703 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h704
    exact (inferInstance))
  have h706 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h706
  have _h705 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h706
    exact (inferInstance))
  propLogic78 _ _ _ fact390 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact392 : ¬(T0Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact391 («conditional_rule.countable-power-t0» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact393 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact394 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h714 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h714
  have _h713 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h714
    exact (inferInstance))
  have h716 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h716
  have _h715 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h716
    exact (inferInstance))
  propLogic78 _ _ _ fact393 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact395 : ¬(T1Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact394 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact396 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h722 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h722
  have _h721 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h722
    exact (inferInstance))
  have h724 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h724
  have _h723 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h724
    exact (inferInstance))
  propLogic78 _ _ _ fact379 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact397 : ¬(T2Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact396 («conditional_rule.countable-power-t2» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact398 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact399 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic35 _ _ _ fact342 fact378 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact400 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic26 _ _ _ fact398 fact399 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact401 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h736 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h736
  have _h735 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h736
    exact (inferInstance))
  have h738 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h738
  have _h737 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h738
    exact (inferInstance))
  propLogic78 _ _ _ fact400 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact402 : ¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact401 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact403 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact404 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h746 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h746
  have _h745 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h746
    exact (inferInstance))
  have h748 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h748
  have _h747 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h748
    exact (inferInstance))
  propLogic78 _ _ _ fact403 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact405 : ¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact404 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact406 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact407 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have h756 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h756
  have _h755 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h756
    exact (inferInstance))
  have h758 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h758
  have _h757 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h758
    exact (inferInstance))
  propLogic78 _ _ _ fact406 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact408 : ¬(T25Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic1 _ _ fact407 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact409 : ¬(WeaklyLocallyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic14 _ _ fact338 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact410 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact357 fact343 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact411 : ZeroDimensionalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic4 _ _ fact410 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact412 : ¬(CompactSpace (ℕ × Prop)) :=
  have h769 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h769
  have _h768 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h769
    exact (inferInstance))
  have _h770 : Nonempty Prop := inferInstance
  propLogic27 _ _ _ fact337 («conditional_rule.product-compact» (X := (ℕ)) (Y := (Prop)))
theorem fact413 : CompletelyNormalSpace Prop := inferInstance
theorem fact414 : CompletelyNormalSpace (ℕ × Prop) :=
  have h774 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h774
  have _h773 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h774
    exact (inferInstance))
  propLogic63 _ _ _ fact335 fact413 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact415 : T0Space Prop := inferInstance
theorem fact416 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact417 : ¬(R0Space Prop) :=
  propLogic35 _ _ _ fact415 fact416 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact418 : ¬(RegularSpace Prop) :=
  propLogic5 _ _ fact417 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact419 : ¬(CompletelyRegularSpace Prop) :=
  propLogic22 _ _ fact418 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact420 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have h784 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h784
  have _h783 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h784
    exact (inferInstance))
  have _h785 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact419 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact421 : ¬(PreconnectedSpace (ℕ × Prop)) :=
  have h789 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h789
  have _h788 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h789
    exact (inferInstance))
  have _h790 : Nonempty Prop := inferInstance
  propLogic27 _ _ _ fact371 («conditional_rule.product-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact422 : ¬(CountablyCompactSpace (ℕ × Prop)) :=
  have _h793 : Nonempty Prop := inferInstance
  propLogic7 _ _ fact362 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact423 : Finite Prop := inferInstance
theorem fact424 : CompactSpace Prop :=
  propLogic3 _ _ fact423 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact425 : LindelofSpace (ℕ × Prop) :=
  propLogic52 _ _ _ _ _ fact361 fact424 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact426 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact427 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact428 : LocallyConnectedSpace Prop :=
  propLogic3 _ _ fact427 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact429 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact426 fact428 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact430 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact431 : LocallyPathConnectedSpace ℕ :=
  propLogic2 _ _ fact430 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact432 : LocallyPathConnectedSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact431 fact427 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact433 : ¬(T2Space Prop) :=
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact434 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic22 _ _ fact433 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact435 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have h817 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h817
  have _h816 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h817
    exact (inferInstance))
  have _h818 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact434 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
theorem fact436 : NormalSpace Prop :=
  propLogic2 _ _ fact413 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact437 : NormalSpace (ℕ × Prop) :=
  have h824 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h824
  have _h823 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h824
    exact (inferInstance))
  propLogic65 _ _ _ fact335 fact436 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact438 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × Prop)) :=
  have h828 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h828
  have _h827 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h828
    exact (inferInstance))
  have _h829 : Nonempty Prop := inferInstance
  propLogic27 _ _ _ fact374 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact439 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic22 _ _ fact417 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact440 : ¬(PerfectlyNormalSpace (ℕ × Prop)) :=
  have h835 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h835
  have _h834 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h835
    exact (inferInstance))
  propLogic7 _ _ fact439 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact441 : ¬(RegularSpace (ℕ × Prop)) :=
  have h839 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h839
  have _h838 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h839
    exact (inferInstance))
  have _h840 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact418 («conditional_rule.product-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact442 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact423 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact443 : TopologicalSpace.SeparableSpace Prop :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact444 : TopologicalSpace.SeparableSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact349 fact443 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (Prop)))
theorem fact445 : ¬(SeqCompactSpace (ℕ × Prop)) :=
  propLogic5 _ _ fact422 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ × Prop)))
theorem fact446 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact447 : SigmaCompactSpace Prop :=
  propLogic2 _ _ fact424 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact448 : SigmaCompactSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact449 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact450 : T0Space ℕ :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact451 : T0Space (ℕ × Prop) :=
  propLogic16 _ _ _ fact450 fact415 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact452 : ¬(T1Space (ℕ × Prop)) :=
  have h864 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h864
  have _h863 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h864
    exact (inferInstance))
  have _h865 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact416 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
theorem fact453 : ¬(T2Space (ℕ × Prop)) :=
  have h869 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h869
  have _h868 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h869
    exact (inferInstance))
  have _h870 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact433 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
theorem fact454 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact455 : ¬(TotallyDisconnectedSpace (ℕ × Prop)) :=
  have h876 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h876
  have _h875 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h876
    exact (inferInstance))
  have _h877 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact454 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (Prop)))
theorem fact456 : ¬(TotallySeparatedSpace Prop) :=
  propLogic5 _ _ fact433 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact457 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have h883 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h883
  have _h882 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h883
    exact (inferInstance))
  have _h884 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact456 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
theorem fact458 : ¬(T25Space Prop) :=
  propLogic5 _ _ fact433 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact459 : ¬(T25Space (ℕ × Prop)) :=
  have h890 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h890
  have _h889 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h890
    exact (inferInstance))
  have _h891 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact458 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (Prop)))
theorem fact460 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact461 : WeaklyLocallyCompactSpace Prop :=
  propLogic2 _ _ fact424 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact462 : WeaklyLocallyCompactSpace (ℕ × Prop) :=
  propLogic16 _ _ _ fact460 fact461 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact463 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic25 _ _ _ fact415 fact456 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact464 : ¬(ZeroDimensionalSpace (ℕ × Prop)) :=
  have h903 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h903
  have _h902 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h903
    exact (inferInstance))
  have _h904 : Nonempty Prop := inferInstance
  propLogic53 _ _ _ fact463 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (Prop)))
theorem fact465 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact466 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact465 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact467 : CompletelyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h912 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h912
  have _h911 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h912
    exact (inferInstance))
  propLogic54 _ _ _ fact335 fact466 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact468 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact465 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact469 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h918 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h918
  have _h917 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h918
    exact (inferInstance))
  propLogic54 _ _ _ fact335 fact468 («conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact470 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact471 : LindelofSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic103 _ _ _ _ _ fact361 fact470 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact472 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact473 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact472 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact474 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact473 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact475 : LocallyConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact426 fact474 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact476 : LocallyPathConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact431 fact473 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact477 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact478 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact477 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact479 : NormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h937 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h937
  have _h936 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h937
    exact (inferInstance))
  propLogic56 _ _ _ fact335 fact478 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact480 : PerfectlyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have h941 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h941
  have _h940 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h941
    exact (inferInstance))
  propLogic56 _ _ _ fact335 fact465 («conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact481 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact470 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact482 : SigmaCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact446 fact481 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact483 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact484 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact485 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact483 fact484 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact486 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact470 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact487 : WeaklyLocallyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic71 _ _ _ fact460 fact486 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact488 : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_sigmaCompactSpace
theorem fact489 : ¬(CompactSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact488 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact490 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.submetrizableSpace
theorem fact491 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedRadius)))
theorem fact492 : T25Space TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact491 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedRadius)))
theorem fact493 : T2Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedRadius)))
theorem fact494 : T1Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedRadius)))
theorem fact495 : R0Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DeletedRadius)))
theorem fact496 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_semiregularSpace
theorem fact497 : ¬(RegularSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact496 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedRadius)))
theorem fact498 : ¬(CompletelyRegularSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact497 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact499 : ¬(NormalSpace TopologyByExample.DeletedRadius) :=
  propLogic24 _ _ _ fact495 fact498 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact500 : ¬(CompletelyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact499 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact501 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.pathPreconnectedSpace
theorem fact502 : PreconnectedSpace TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact503 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_pseudocompactSpace
theorem fact504 : ¬(CountablyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact503 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedRadius)))
theorem fact505 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.separableSpace
theorem fact506 : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_secondCountableTopology
theorem fact507 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedRadius) :=
  propLogic40 _ _ _ fact505 fact506 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact508 : ¬(DiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact507 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedRadius)))
theorem fact509 : FirstCountableTopology TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.firstCountableTopology
theorem fact510 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedRadius :=
  have _h986 : Nonempty TopologyByExample.DeletedRadius := inferInstance
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedRadius)))
theorem fact511 : ¬(IndiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic22 _ _ fact506 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact512 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.metacompactSpace
theorem fact513 : LindelofSpace TopologyByExample.DeletedRadius :=
  propLogic71 _ _ _ fact505 fact512 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.DeletedRadius)))
theorem fact514 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.locallyArcConnectedSpace
theorem fact515 : LocallyPathConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact514 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact516 : LocallyConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact515 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact517 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic5 _ _ fact500 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact518 : ¬(SeqCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic5 _ _ fact504 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact519 : T0Space TopologyByExample.DeletedRadius :=
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedRadius)))
theorem fact520 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedRadius) :=
  propLogic26 _ _ _ fact502 fact508 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact521 : ¬(TotallySeparatedSpace TopologyByExample.DeletedRadius) :=
  propLogic5 _ _ fact520 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedRadius)))
theorem fact522 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic26 _ _ _ fact513 fact488 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact523 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedRadius) :=
  propLogic26 _ _ _ fact502 fact511 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact524 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact525 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h1013 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1013
  have h1014 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1013
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1014
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1013
    let h_infinite := h1014
    exact (Infinite.not_finite))
theorem fact526 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ _ fact524 fact525 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact527 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact528 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact527 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact529 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ fact525 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact530 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ _ fact524 fact529 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact531 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h1025 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1025
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1025
    exact (not_countable))
theorem fact532 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic24 _ _ _ fact524 fact531 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact533 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic6 _ _ _ fact524 fact531 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact534 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact535 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic24 _ _ _ fact534 fact526 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact536 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact537 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact536 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact538 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact536 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact539 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact540 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have h1044 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1044
  have h1045 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1044
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1045
  have _h1043 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1044
    let h_infinite := h1045
    exact (inferInstance))
  propLogic3 _ _ fact539 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact541 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ fact533 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact542 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact543 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact544 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact542 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact545 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact534 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact546 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ fact530 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact547 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact536 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact548 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact549 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic21 _ _ _ fact548 fact531 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact550 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ fact532 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact551 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic13 _ _ _ fact536 fact526 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact552 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ fact541 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact553 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact548 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact554 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic15 _ _ _ fact527 fact553 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact555 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact554 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact556 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic16 _ _ _ fact553 fact547 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact557 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact558 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact559 : Finite Bool :=
  have h1085 : Finite Bool := inferInstance
  let : Finite Bool := h1085
  (by
    let X := Bool
    let h_finite := h1085
    exact (inferInstance))
theorem fact560 : CompactSpace Bool :=
  propLogic3 _ _ fact559 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact561 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact558 fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact562 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact563 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact562 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact564 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact565 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact566 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1097 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1097
  have h1098 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1097
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1098
  have h1099 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1097
    let h_nontrivial := h1098
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1099
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1097
    let h_nontrivial := h1098
    let h_nonempty := h1099
    exact (not_subsingleton _))
theorem fact567 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ _ fact565 fact566 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact568 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic40 _ _ _ fact563 fact567 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact569 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact568 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact570 : ¬(PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1104 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have h1106 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1106
  have _h1105 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1106
    exact (inferInstance))
  propLogic31 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact571 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact558 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact572 : CountablyCompactSpace Bool :=
  propLogic2 _ _ fact560 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact573 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact571 fact572 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact574 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact575 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact574 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact576 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact577 : FirstCountableTopology Bool :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact578 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact575 fact577 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact579 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1125 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic9 _ _ _ fact558 fact563 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact580 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic105 _ _ _ fact579 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact581 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact558 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact582 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact581 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact583 : LindelofSpace Bool :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact584 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact582 fact583 («conditional_rule.sum-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact585 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact574 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact586 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact585 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact587 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact588 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact589 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact586 fact588 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact590 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact591 : LocallyPathConnectedSpace Bool :=
  propLogic2 _ _ fact590 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact592 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact585 fact591 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact593 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1156 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1156
  have h1157 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1156
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1157
  have h1158 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1156
    let h_nontrivial := h1157
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1158
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1156
    let h_nontrivial := h1157
    let h_nonempty := h1158
    exact (inferInstance))
theorem fact594 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact593 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact595 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1161 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1161
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1161
    exact (not_countable))
theorem fact596 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic106 _ _ _ _ _ fact558 fact594 fact575 fact595 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact597 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ fact596 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact598 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact597 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact599 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact600 : TopologyByExample.FullyT4Space Bool :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact601 : NormalSpace Bool :=
  propLogic2 _ _ fact600 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact602 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact599 fact601 («conditional_rule.sum-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact603 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1174 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have h1176 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1176
  have _h1175 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1176
    exact (inferInstance))
  propLogic31 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact604 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic26 _ _ _ fact593 fact595 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact605 : ¬(HereditarilyLindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact604 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact606 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ _ fact582 fact605 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact607 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact606 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact608 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact596 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact609 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ _ fact563 fact608 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact610 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact609 («conditional_rule.sum-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact611 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact612 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact594 fact611 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact613 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ _ fact594 fact595 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact614 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact613 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact615 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact604 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact616 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact615 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact617 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact558 fact564 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact618 : Countable Bool :=
  propLogic3 _ _ fact559 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact619 : SeqCompactSpace Bool :=
  propLogic17 _ _ _ fact560 fact618 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact620 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact617 fact619 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact621 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact560 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact622 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact581 fact621 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact623 : T0Space Bool :=
  propLogic2 _ _ fact611 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact624 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact563 fact623 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact625 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic48 _ _ fact593 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact626 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic26 _ _ _ fact574 fact625 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact627 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact626 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact628 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact629 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact626 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact630 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact629 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact631 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact596 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact632 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact631 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact633 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact608 («conditional_rule.sum-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact634 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact558 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact635 : WeaklyLocallyCompactSpace Bool :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact636 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic104 _ _ _ fact634 fact635 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact637 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact638 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact637 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact639 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic40 _ _ _ fact563 fact566 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact640 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic26 _ _ _ fact638 fact639 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact641 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic27 _ _ _ fact640 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact642 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact643 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact644 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact645 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact644 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact646 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact647 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic47 _ _ _ fact646 fact643 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact648 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact647 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact649 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact650 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact649 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact651 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact650 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact652 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact653 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact652 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact654 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic48 _ _ fact643 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact655 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact656 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact655 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact657 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact658 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact657 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact659 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact660 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
theorem fact661 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1273 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  propLogic3 _ _ fact660 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact662 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact663 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic24 _ _ _ fact662 fact642 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact664 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact654 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact665 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact666 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact662 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact667 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact666 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact668 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic21 _ _ _ fact652 fact642 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact669 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ fact668 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact670 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact658 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact671 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact664 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact672 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact656 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact673 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact664 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact674 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact642 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact675 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact660 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact676 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic26 _ _ _ fact653 fact674 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact677 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact668 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact678 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic5 _ _ fact668 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact679 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact665 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact680 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic26 _ _ _ fact653 fact663 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact681 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact682 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact683 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic40 _ _ _ fact681 fact682 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact684 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic22 _ _ fact682 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact685 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact686 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact685 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact687 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact688 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact687 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact689 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact690 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact691 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic12 _ _ _ fact681 fact690 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact692 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic30 _ _ _ fact691 fact682 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact693 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic6 _ _ _ fact690 fact689 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact694 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic40 _ _ _ fact685 fact693 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact695 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic5 _ _ fact694 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact696 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic5 _ _ fact689 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact697 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact698 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic5 _ _ fact689 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact699 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact700 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic5 _ _ fact692 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact701 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact697 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact702 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact681 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact703 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic17 _ _ _ fact697 fact702 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact704 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic15 _ _ _ fact685 fact701 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact705 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic16 _ _ _ fact701 fact691 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact706 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact707 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact708 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact709 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact708 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact710 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact711 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact710 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact712 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic12 _ _ _ fact709 fact711 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact713 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact706 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact714 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact713 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact715 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact708 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact716 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact717 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact708 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact718 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact717 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact719 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact708 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact720 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact719 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact721 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h1364 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic3 _ _ fact720 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact722 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact707 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact723 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact710 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact724 : LindelofSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact723 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact725 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact726 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact725 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact727 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact726 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact728 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic16 _ _ _ fact708 fact724 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact729 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic9 _ _ _ fact708 fact728 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact730 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact708 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact731 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h1383 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic5 _ _ fact716 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact732 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact720 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact733 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic25 _ _ _ fact713 fact731 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact734 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic22 _ _ fact733 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact735 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact734 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact736 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact737 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic26 _ _ _ fact714 fact722 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact738 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact739 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h1405 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1405
  (by
    let X := ℕ
    let h_infinite := h1405
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact740 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact739 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact741 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1409 : Countable ℕ := inferInstance
  let : Countable ℕ := h1409
  have h1410 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1410
  (by
    let X := ℕ
    let h_countable := h1409
    let h_infinite := h1410
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact742 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact741 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact743 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic35 _ _ _ fact740 fact742 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact744 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact743 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact745 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact744 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact746 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic55 _ _ _ fact738 fact745 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact747 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1419 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1419
  have _h1418 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1419
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact748 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic55 _ _ _ fact738 fact747 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact749 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact750 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact738 fact749 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact751 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1430 : Countable ℕ := inferInstance
  let : Countable ℕ := h1430
  (by
    let X := ℕ
    let h_countable := h1430
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact752 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact751 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact753 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact752 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact754 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ fact738 fact753 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact755 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact756 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact755 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact757 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic56 _ _ _ fact738 fact756 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact758 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1443 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1443
  (by
    let X := ℕ
    let h_infinite := h1443
    exact (inferInstance))
theorem fact759 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic39 _ _ _ fact758 fact741 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact760 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact759 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact761 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic57 _ _ _ fact738 fact760 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact762 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1451 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1451
  have _h1450 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1451
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℕ)))
theorem fact763 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic57 _ _ _ fact738 fact762 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact764 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic22 _ _ fact763 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact765 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact766 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic56 _ _ _ fact738 fact765 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact767 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1462 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1462
  have _h1461 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1462
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact768 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic57 _ _ _ fact738 fact767 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact769 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact770 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact769 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact771 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic56 _ _ _ fact738 fact770 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact772 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact773 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic56 _ _ _ fact738 fact772 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact774 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic58 _ _ fact738 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact775 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic5 _ _ fact774 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact776 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact777 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic56 _ _ _ fact738 fact776 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact778 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic24 _ _ _ fact777 fact763 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact779 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic5 _ _ fact778 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact780 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact317 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact781 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact782 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact781 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact783 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ fact782 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact784 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact783 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact785 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact780 fact784 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact786 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic44 _ _ _ fact304 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact787 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact780 fact786 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact788 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact789 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact790 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic35 _ _ _ fact788 fact789 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact791 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact790 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact792 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ fact791 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact793 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact792 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact794 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact780 fact793 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact795 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact796 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact795 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact797 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact310 fact796 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact798 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact780 fact797 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact799 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic44 _ _ _ fact315 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact800 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact780 fact799 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact801 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact781 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact802 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact780 fact801 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact803 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact791 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact804 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact780 fact803 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact805 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic22 _ _ fact804 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact806 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact807 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact806 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact808 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact325 fact807 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact809 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact780 fact808 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact810 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic44 _ _ _ fact323 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact811 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact780 fact810 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact812 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic44 _ _ _ fact328 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact813 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact780 fact812 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact814 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact815 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact329 fact814 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact816 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact780 fact815 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact817 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic44 _ _ _ fact312 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact818 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact780 fact817 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact819 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact782 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact820 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact780 fact819 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact821 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ fact780 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact822 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact821 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact823 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact824 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact326 fact823 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact825 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact780 fact824 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact826 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ _ fact825 fact804 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact827 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact826 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact828 : CompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (WithTopology Bool ⊤)))
theorem fact829 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact830 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact831 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact832 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ _ fact831 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact833 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1579 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1579
  have _h1578 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1579
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact834 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact835 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact836 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact837 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact836 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact838 : FirstCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ _ fact837 («conditional_rule.open-extension-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact839 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact840 : LindelofSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (WithTopology Bool ⊤)))
theorem fact841 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact842 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact841 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact843 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ _ fact842 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact844 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ _ fact841 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact845 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1604 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1604
  have _h1603 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1604
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact846 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact847 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact848 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1612 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1612
  have _h1611 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1612
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact849 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1616 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1616
  have _h1615 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1616
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact850 : SecondCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ _ fact836 («conditional_rule.open-extension-second-countable» (X := (WithTopology Bool ⊤)))
theorem fact851 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact836 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact852 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ _ fact851 («conditional_rule.open-extension-separable» (X := (WithTopology Bool ⊤)))
theorem fact853 : SeqCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact854 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact855 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1631 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1631
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1631
    exact (not_subsingleton X))
theorem fact856 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact829 fact855 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact857 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic28 _ _ fact856 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact858 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1636 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1636
  have _h1635 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1636
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact859 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1640 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1640
  have _h1639 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1640
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact860 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1644 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1644
  have _h1643 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1644
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact861 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1648 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1648
  have _h1647 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1648
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact862 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1652 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1652
  have _h1651 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1652
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact863 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact864 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have h1658 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1658
  have _h1657 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1658
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact865 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) := TopologyByExample.OrdinalRayArcs.left.1
theorem fact866 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact867 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact866 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact868 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact796 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact869 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact868 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem fact870 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact871 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic3 _ _ fact870 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact872 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact873 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem fact874 : ¬(Subsingleton TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact865 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LeftRay)))
theorem fact875 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic107 _ _ _ fact873 fact874 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact876 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact877 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact876 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact878 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact789 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact879 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ fact878 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact880 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic22 _ _ fact790 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact881 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact781 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact882 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact883 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact789 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact884 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact878 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact885 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic17 _ _ _ fact807 fact882 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact886 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic5 _ _ fact878 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact887 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic25 _ _ _ fact788 fact884 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact888 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact889 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact890 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1695 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h1694 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact889 h1695
    exact h1694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact891 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1699 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h1698 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact889 h1699
    exact h1698
theorem fact892 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact893 : RegularSpace TopologyByExample.LongLine :=
  propLogic12 _ _ _ fact891 fact892 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact894 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic12 _ _ _ fact893 fact892 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact895 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact896 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact895 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact897 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact898 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact899 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact898 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact900 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact899 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact901 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact902 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic22 _ _ fact901 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact903 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic22 _ _ fact902 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact904 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact905 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact906 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h1715 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic3 _ _ fact905 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact907 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic22 _ _ fact901 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact908 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic21 _ _ _ fact899 fact888 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact909 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact910 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact909 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact911 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact910 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact912 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact890 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact913 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic5 _ _ fact897 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact914 : ¬(SecondCountableTopology TopologyByExample.LongLine) :=
  propLogic22 _ _ fact913 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongLine)))
theorem fact915 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic5 _ _ fact908 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact916 : T0Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact905 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact917 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic26 _ _ _ fact896 fact903 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact918 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic5 _ _ fact917 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact919 : T25Space TopologyByExample.LongLine :=
  propLogic16 _ _ _ fact916 fact893 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact920 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic26 _ _ _ fact896 fact907 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact921 : RegularSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact213 fact214 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact922 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact921 fact214 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact923 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h1748 : Nonempty TopologyByExample.LongRay := inferInstance
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact924 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact925 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact924 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact926 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact925 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact927 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact226 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact928 : T25Space TopologyByExample.LongRay :=
  propLogic16 _ _ _ fact248 fact921 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact929 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic4 _ _ fact215 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact930 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1761 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact931 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact932 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact227 («conditional_rule.open-extension-first-countable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact933 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact934 : LindelofSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact935 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic4 _ _ fact233 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact936 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact235 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact937 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1776 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact938 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact939 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact940 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1783 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact941 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1786 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact942 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact244 («conditional_rule.open-extension-second-countable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact943 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact245 («conditional_rule.open-extension-separable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact944 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic4 _ _ fact249 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact945 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1795 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact946 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1798 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact947 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1801 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact948 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1804 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact949 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1807 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact950 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact951 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1812 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact952 : Countable (CofiniteTopology ℕ) :=
  have h1817 : Countable ℕ := inferInstance
  let : Countable ℕ := h1817
  (by
    let X := ℕ
    let h_countable := h1817
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact953 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact954 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic17 _ _ _ fact952 fact953 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact955 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1821 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1821
  have _h1820 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1821
    exact (inferInstance))
  propLogic70 _ _ fact954 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact956 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
theorem fact957 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℕ)))
theorem fact958 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact959 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact960 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1833 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1833
  have _h1832 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1833
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℕ)))
theorem fact961 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact962 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact751 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact963 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact964 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact953 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact965 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact964 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact966 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1847 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1847
  have _h1846 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1847
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact967 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1851 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1851
  have _h1850 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1851
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact968 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1855 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1855
  have _h1854 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1855
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact969 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1859 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1859
  have _h1858 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1859
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℕ)))
theorem fact970 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1863 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1863
  have _h1862 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1863
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact971 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h1867 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1867
  have _h1866 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1867
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact972 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact973 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h1876 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1877 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1876
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1877
  have h1878 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1876
    let h_uncountable := h1877
    exact (inferInstance))
  let : Infinite ℝ := h1878
  (by
    let X := ℝ
    let h_continuum := h1876
    let h_uncountable := h1877
    let h_infinite := h1878
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact974 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact973 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact975 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact976 : R0Space (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact975 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact977 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1887 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1888 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1887
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1888
  (by
    let X := ℝ
    let h_continuum := h1887
    let h_uncountable := h1888
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact978 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact977 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact979 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic22 _ _ fact978 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact980 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic21 _ _ _ fact976 fact979 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact981 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic35 _ _ _ fact974 fact980 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact982 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic22 _ _ fact981 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact983 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic1 _ _ fact982 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
theorem fact984 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1897 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1898 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1897
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1898
  have h1899 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1897
    let h_uncountable := h1898
    exact (inferInstance))
  let : Infinite ℝ := h1899
  have _h1896 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1897
    let h_uncountable := h1898
    let h_infinite := h1899
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact985 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact986 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact987 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic108 _ _ fact973 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact988 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic1 _ _ fact977 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact989 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact990 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact991 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact992 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact991 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact993 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h1919 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h1919
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact994 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact993 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact995 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact994 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact996 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1924 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1925 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1924
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1925
  have h1926 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1924
    let h_uncountable := h1925
    exact (inferInstance))
  let : Infinite ℝ := h1926
  have _h1923 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1924
    let h_uncountable := h1925
    let h_infinite := h1926
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact997 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact998 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact999 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1934 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1935 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1934
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1935
  have h1936 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1934
    let h_uncountable := h1935
    exact (inferInstance))
  let : Infinite ℝ := h1936
  have _h1933 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1934
    let h_uncountable := h1935
    let h_infinite := h1936
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1000 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1940 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1941 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1940
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1941
  have h1942 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1940
    let h_uncountable := h1941
    exact (inferInstance))
  let : Infinite ℝ := h1942
  have _h1939 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1940
    let h_uncountable := h1941
    let h_infinite := h1942
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1001 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic1 _ _ fact978 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1002 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1003 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact1002 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1004 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1005 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1006 : T0Space (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact975 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1007 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact1006 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1008 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1959 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1960 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1959
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1960
  have h1961 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1959
    let h_uncountable := h1960
    exact (inferInstance))
  let : Infinite ℝ := h1961
  have _h1958 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1959
    let h_uncountable := h1960
    let h_infinite := h1961
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1009 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1965 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1966 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1965
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1966
  have h1967 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1965
    let h_uncountable := h1966
    exact (inferInstance))
  let : Infinite ℝ := h1967
  have _h1964 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1965
    let h_uncountable := h1966
    let h_infinite := h1967
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1010 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1971 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1972 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1971
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1972
  have h1973 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1971
    let h_uncountable := h1972
    exact (inferInstance))
  let : Infinite ℝ := h1973
  have _h1970 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1971
    let h_uncountable := h1972
    let h_infinite := h1973
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1011 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1977 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1978 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1977
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1978
  have h1979 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1977
    let h_uncountable := h1978
    exact (inferInstance))
  let : Infinite ℝ := h1979
  have _h1976 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1977
    let h_uncountable := h1978
    let h_infinite := h1979
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1012 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1983 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1984 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1983
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1984
  have h1985 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1983
    let h_uncountable := h1984
    exact (inferInstance))
  let : Infinite ℝ := h1985
  have _h1982 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1983
    let h_uncountable := h1984
    let h_infinite := h1985
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1013 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1014 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have h1991 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1992 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1991
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1992
  have h1993 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1991
    let h_uncountable := h1992
    exact (inferInstance))
  let : Infinite ℝ := h1993
  have _h1990 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1991
    let h_uncountable := h1992
    let h_infinite := h1993
    exact (inferInstance))
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1015 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1016 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic1 _ _ fact1015 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1017 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1998 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1018 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1019 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1020 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic4 _ _ fact1019 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1021 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1022 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1023 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1024 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic4 _ _ fact1023 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1025 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1026 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic1 _ _ fact1025 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1027 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2013 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1028 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1029 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1030 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2020 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1031 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2023 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1032 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1033 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic22 _ _ fact1032 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1034 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic1 _ _ fact1033 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1035 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic1 _ _ fact1032 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1036 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1037 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1038 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1037 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1039 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1038 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1040 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic4 _ _ fact1039 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1041 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2040 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1042 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2043 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1043 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2046 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1044 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h2054 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2054
  (by
    let X := ℝ
    let h_uncountable := h2054
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact1045 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact1044 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1046 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact1047 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have h2060 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2060
  have _h2059 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2060
    exact (TopologyByExample.CocountableTopology.nonempty))
  propLogic3 _ _ fact1046 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1048 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact1049 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact1050 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact1049 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1051 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic39 _ _ _ fact1048 fact1050 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1052 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic21 _ _ _ fact1047 fact1051 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1053 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic35 _ _ _ fact1045 fact1052 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1054 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ fact1053 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1055 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h2071 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2071
  have _h2070 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2071
    exact (inferInstance))
  propLogic7 _ _ fact1054 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1056 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact1055 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1057 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2077 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2077
  have h2076 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2077
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2076
  have h2079 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2079
  have h2078 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2079
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2078
  have _h2075 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1058 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1059 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1060 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic9 _ _ _ fact1048 fact1046 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1061 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact1049 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1062 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact1060 fact1061 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1063 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ fact1062 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1064 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h2096 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2096
  have _h2095 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2096
    exact (inferInstance))
  propLogic7 _ _ fact1063 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1065 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact1064 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1066 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1067 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact1044 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1068 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact1067 fact842 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1069 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1068 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1070 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact1060 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1071 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact1070 fact1061 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1072 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h2114 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2114
  have _h2113 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2114
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h2116 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2116
  have _h2115 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2116
    exact (inferInstance))
  propLogic92 _ _ _ fact1071 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1073 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact1072 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1074 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2122 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2122
  have h2121 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2122
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2121
  have h2124 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2124
  have h2123 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2124
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2123
  have _h2120 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1075 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1076 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1077 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2133 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2133
  have h2132 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2133
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2132
  have h2135 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2135
  have h2134 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2135
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2134
  have _h2131 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1078 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2140 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2140
  have h2139 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2140
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2139
  have h2142 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2142
  have h2141 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2142
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2141
  have _h2138 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1079 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h2148 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2148
  (by
    let X := ℝ
    let h_uncountable := h2148
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact1080 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ fact1079 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1081 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h2151 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2151
  have _h2150 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2151
    exact (inferInstance))
  propLogic7 _ _ fact1080 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1082 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact1081 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1083 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h2157 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2157
  have _h2156 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2157
    exact (inferInstance))
  propLogic7 _ _ fact1079 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1084 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact1083 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1085 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1086 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have h2165 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2165
  have _h2164 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2165
    exact (TopologyByExample.CocountableTopology.nonempty))
  have h2167 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2167
  have _h2166 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2167
    exact (inferInstance))
  propLogic94 _ _ _ fact856 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1087 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact1086 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1088 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2173 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2173
  have h2172 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2173
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2172
  have h2175 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2175
  have h2174 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2175
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2174
  have _h2171 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1089 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2180 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2180
  have h2179 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2180
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2179
  have h2182 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2182
  have h2181 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2182
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2181
  have _h2178 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1090 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2187 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2187
  have h2186 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2187
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2186
  have h2189 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2189
  have h2188 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2189
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2188
  have _h2185 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1091 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2194 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2194
  have h2193 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2194
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2193
  have h2196 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2196
  have h2195 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2196
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2195
  have _h2192 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1092 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2201 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2201
  have h2200 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2201
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2200
  have h2203 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2203
  have h2202 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2203
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2202
  have _h2199 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1093 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1094 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have h2210 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2210
  have h2209 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2210
    exact (TopologyByExample.CocountableTopology.nonempty))
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2209
  have h2212 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2212
  have h2211 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2212
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h2211
  have _h2208 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1095 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1096 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1097 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1096 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1098 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic32 _ _ fact1097 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1099 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2221 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1100 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1101 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1102 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1103 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic28 _ _ fact1102 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1104 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1105 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1106 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1107 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1106 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1108 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1109 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic32 _ _ fact1108 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1110 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic32 _ _ fact1107 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1111 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2242 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1112 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1113 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1114 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2249 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1115 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2252 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1116 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic5 _ _ fact1102 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1117 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic28 _ _ fact1116 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1118 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1119 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1096 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1120 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic109 _ _ _ fact1118 fact1119 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1121 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic28 _ _ fact1120 («conditional_rule.open-extension-separable» (X := (TopologyByExample.RadialInterval)))
theorem fact1122 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1123 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1124 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1125 : T0Space TopologyByExample.RadialInterval :=
  propLogic3 _ _ fact1124 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1126 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic32 _ _ fact1125 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1127 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2273 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RadialInterval)))
theorem fact1128 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2276 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1129 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2279 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.RadialInterval)))
theorem fact1130 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2282 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.RadialInterval)))
theorem fact1131 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2285 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1132 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1133 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2290 : Nonempty TopologyByExample.RadialInterval := inferInstance
  propLogic31 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RadialInterval)))
theorem fact1134 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1135 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1134 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1136 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1137 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2295 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2294 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1136 h2295
    exact h2294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1138 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2299 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2298 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1136 h2299
    exact h2298
theorem fact1139 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1140 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ _ fact1138 fact1139 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1141 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ _ fact1140 fact1139 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1142 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1143 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1142 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1144 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1145 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1146 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1147 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1146 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1148 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact1149 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1138 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1150 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2309 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  propLogic3 _ _ fact1149 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1151 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1152 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1151 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1153 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1154 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic41 _ _ _ fact1145 fact1153 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1155 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1156 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1155 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1157 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1156 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1158 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1151 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1159 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1137 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1160 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact1144 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1161 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ fact1160 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1162 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact1134 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1163 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact1154 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1164 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact1149 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1165 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ fact1143 fact1147 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1166 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact1165 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1167 : T25Space TopologyByExample.OpenLongRay :=
  propLogic16 _ _ _ fact1164 fact1140 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1168 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ fact1143 fact1152 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1169 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1170 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1171 : CompactSpace Unit :=
  propLogic71 _ _ _ fact1169 fact1170 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1172 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1173 : CompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1171 fact1172 («conditional_rule.sum-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1174 : Subsingleton Unit := inferInstance
theorem fact1175 : IndiscreteTopology Unit :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1176 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1177 : CompletelyNormalSpace Unit :=
  propLogic3 _ _ fact1176 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1178 : CompletelyNormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1177 fact831 («conditional_rule.sum-completely-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1179 : ¬(PreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2355 : Nonempty Unit := inferInstance
  have h2357 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2357
  have _h2356 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2357
    exact (inferInstance))
  propLogic31 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1180 : Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance
theorem fact1181 : CountablyCompactSpace Unit :=
  propLogic2 _ _ fact1171 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1182 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1172 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1183 : CountablyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1181 fact1182 («conditional_rule.sum-countably-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1184 : DiscreteTopology Unit :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1185 : ExtremallyDisconnected Unit :=
  propLogic2 _ _ fact1184 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1186 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1187 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1186 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1188 : ExtremallyDisconnected (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1185 fact1187 («conditional_rule.sum-extremally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1189 : Finite Unit :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact1190 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact1189 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact1191 : FirstCountableTopology Unit :=
  propLogic3 _ _ fact1190 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1192 : FirstCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1191 fact837 («conditional_rule.sum-first-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1193 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1194 : TopologyByExample.PunctiformSpace Unit :=
  propLogic72 _ _ _ fact1170 fact1193 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact1195 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic2 _ _ fact1194 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact1196 : T1Space Unit :=
  propLogic3 _ _ fact1195 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact1197 : TopologyByExample.HasClosedPoint Unit :=
  have _h2391 : Nonempty Unit := inferInstance
  propLogic3 _ _ fact1196 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1198 : TopologyByExample.HasClosedPoint (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic111 _ _ _ fact1197 («conditional_rule.sum-has-closed-point» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1199 : ¬(PreirreducibleSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2395 : Nonempty Unit := inferInstance
  have h2397 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2397
  have _h2396 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2397
    exact (inferInstance))
  propLogic31 _ («conditional_rule.sum-not-hyperconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1200 : LindelofSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1180 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1201 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact1184 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact1202 : LocallyConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1201 fact842 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1203 : LocallyPathConnectedSpace Unit :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (Unit)))
theorem fact1204 : LocallyPathConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1203 fact841 («conditional_rule.sum-locally-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1205 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1206 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact1207 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ _ fact1206 fact855 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1208 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic21 _ _ _ fact1205 fact1207 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact1209 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic22 _ _ fact1208 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1210 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic94 _ _ _ fact1209 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1211 : TopologyByExample.UltraconnectedSpace Unit :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (Unit)))
theorem fact1212 : NormalSpace Unit :=
  propLogic3 _ _ fact1211 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (Unit)))
theorem fact1213 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1214 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact1213 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1215 : NormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1212 fact1214 («conditional_rule.sum-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1216 : ¬(TopologyByExample.PathPreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2430 : Nonempty Unit := inferInstance
  have h2432 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h2432
  have _h2431 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h2432
    exact (inferInstance))
  propLogic31 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1217 : SecondCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1190 fact836 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1218 : TopologicalSpace.SeparableSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1180 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1219 : SeqCompactSpace Unit :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1220 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic17 _ _ _ fact1172 fact1206 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1221 : SeqCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1219 fact1220 («conditional_rule.sum-sequentially-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1222 : SigmaCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1180 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1223 : ¬(T0Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic94 _ _ _ fact856 («conditional_rule.sum-t0» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1224 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact856 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1225 : ¬(T1Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic94 _ _ _ fact1224 («conditional_rule.sum-t1» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1226 : ¬(T2Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic94 _ _ _ fact1208 («conditional_rule.sum-t2» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1227 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact1228 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact829 fact855 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1229 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact1227 fact1228 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact1230 : ¬(TotallyDisconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic94 _ _ _ fact1229 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1231 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact1208 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1232 : ¬(TotallySeparatedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic94 _ _ _ fact1231 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1233 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact1208 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1234 : ¬(T25Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic94 _ _ _ fact1233 («conditional_rule.sum-urysohn» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1235 : WeaklyLocallyCompactSpace Unit :=
  propLogic2 _ _ fact1171 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1236 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1172 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact1237 : WeaklyLocallyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic110 _ _ _ fact1235 fact1236 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1238 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1239 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1240 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1241 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1240 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1242 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic35 _ _ _ fact1239 fact1241 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1243 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1244 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1245 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1246 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1247 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1246 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1248 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1245 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1249 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic25 _ _ _ fact1247 fact1248 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1250 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic22 _ _ fact1249 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1251 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1252 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1251 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1253 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1252 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1254 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1244 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1255 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1254 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1256 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1238 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1257 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1239 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1258 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2501 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic9 _ _ _ fact1244 fact1257 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1259 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1243 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1260 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1246 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1261 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1251 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1262 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1238 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1263 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic22 _ _ fact1248 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1264 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1265 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic17 _ _ _ fact1264 fact1252 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1266 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1265 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1267 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic17 _ _ _ fact1246 fact1256 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1268 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1246 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1269 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic17 _ _ _ fact1244 fact1246 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1270 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1244 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1271 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic112 _ _ _ _ fact1246 fact1264 fact1248 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1272 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1259 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1273 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1272 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1274 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1244 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1275 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic26 _ _ _ fact1261 fact1248 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1276 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact1277 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact1276 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1278 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact1279 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic22 _ _ fact1278 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1280 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic22 _ _ fact1279 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1281 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic24 _ _ _ fact1277 fact1280 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1282 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic22 _ _ fact1281 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1283 : ¬(CompletelyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2546 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic45 _ _ fact1282 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1284 : ¬(CompletelyRegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2549 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  have _h2550 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic44 _ _ _ fact1280 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1285 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact1286 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact1285 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1287 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact1288 : FirstCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic12 _ _ _ fact1286 fact1287 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1289 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact1290 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact1291 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact1290 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1292 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact1291 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1293 : LindelofSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic113 _ _ _ _ _ fact1289 fact1292 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1294 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic22 _ _ fact1279 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1295 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2565 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  have _h2566 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic44 _ _ _ fact1294 («conditional_rule.product-metrizable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1296 : ¬(NormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2569 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic45 _ _ fact1281 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1297 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic5 _ _ fact1282 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1298 : ¬(PerfectlyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2574 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic45 _ _ fact1297 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1299 : ¬(RegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2577 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  have _h2578 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic44 _ _ _ fact1279 («conditional_rule.product-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1300 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact1301 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ fact1300 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1302 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic22 _ _ fact1301 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1303 : ¬(SecondCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2585 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  propLogic45 _ _ fact1302 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1304 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2588 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  propLogic45 _ _ fact1301 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1305 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact1276 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1306 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact1307 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact1306 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1308 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic3 _ _ fact1307 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1309 : T0Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic12 _ _ _ fact1305 fact1308 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1310 : T1Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic12 _ _ _ fact1276 fact1307 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1311 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact1289 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1312 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic24 _ _ _ fact1311 fact1279 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1313 : ¬(T2Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2605 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  have _h2606 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic44 _ _ _ fact1312 («conditional_rule.product-t2» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1314 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact1315 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact1314 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1316 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic3 _ _ fact1315 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1317 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact1318 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact1319 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic21 _ _ _ fact1317 fact1318 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1320 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic22 _ _ fact1319 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1321 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic26 _ _ _ fact1316 fact1320 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1322 : ¬(TotallyDisconnectedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2619 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  have _h2620 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic44 _ _ _ fact1321 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1323 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic5 _ _ fact1312 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1324 : ¬(TotallySeparatedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2625 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  have _h2626 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic44 _ _ _ fact1323 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1325 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic5 _ _ fact1312 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1326 : ¬(T25Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2631 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  have _h2632 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic44 _ _ _ fact1325 («conditional_rule.product-urysohn» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1327 : ¬(ZeroDimensionalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2635 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  have _h2636 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  propLogic44 _ _ _ fact1319 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1328 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1329 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1330 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic47 _ _ _ fact1329 fact1328 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1331 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1332 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact1333 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact1332 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact1334 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1335 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic51 _ _ _ _ fact1331 fact1333 fact1334 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact1336 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact1330 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact1337 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic40 _ _ _ fact1335 fact1336 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1338 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact1337 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1339 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic47 _ _ _ fact1329 fact1328 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1340 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1341 : T0Space TopologyByExample.RationalSequence :=
  propLogic2 _ _ fact1340 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1342 : T1Space TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact1331 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact1343 : Countable ℚ := inferInstance
theorem fact1344 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic3 _ _ fact1343 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact1345 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact1346 : ParacompactSpace ℚ :=
  propLogic2 _ _ fact1345 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1347 : T2Space ℚ :=
  propLogic2 _ _ fact1345 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact1348 : NormalSpace ℚ :=
  propLogic12 _ _ _ fact1346 fact1347 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1349 : RegularSpace ℚ :=
  propLogic2 _ _ fact1345 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact1350 : R0Space ℚ :=
  propLogic3 _ _ fact1349 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact1351 : CompletelyRegularSpace ℚ :=
  propLogic12 _ _ _ fact1348 fact1350 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact1352 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1353 : ¬(DiscreteTopology ℚ) :=
  propLogic22 _ _ fact1352 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1354 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact1345 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1355 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic25 _ _ _ fact1344 fact1353 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact1356 : ZeroDimensionalSpace ℚ :=
  propLogic16 _ _ _ fact1343 fact1351 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1357 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic6 _ _ _ fact1347 fact1355 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact1358 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic40 _ _ _ fact1356 fact1357 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact1359 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic2 _ _ fact1343 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
theorem fact1360 : T1Space ℚ :=
  propLogic3 _ _ fact1347 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1361 : T0Space ℚ :=
  propLogic3 _ _ fact1360 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1362 : TotallySeparatedSpace ℚ :=
  propLogic15 _ _ _ fact1356 fact1361 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact1363 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ fact1362 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact1364 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2694 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2694
  have h2695 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2694
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2695
  have h2696 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2696
  have h2697 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2697
  have h2698 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2694
    let h_nonempty := h2695
    let h_no_bot := h2696
    let h_countable := h2697
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2694
    let h_nonempty := h2695
    let h_no_bot := h2696
    let h_countable := h2697
    let h_countable_coinitial := h2698
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1365 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic22 _ _ fact1364 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1366 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1367 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1366 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1368 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1366 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1369 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1370 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2710 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2710
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2710
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1371 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic40 _ _ _ fact1369 fact1370 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1372 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic26 _ _ _ fact1368 fact1371 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1373 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic22 _ _ fact1372 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1374 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2715 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2715
  (by
    let X := ℕᵒᵈ
    let h_countable := h2715
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1375 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2717 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2717
  have h2718 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2717
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2718
  have h2719 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2719
  have h2720 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2720
  have h2721 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2717
    let h_nonempty := h2718
    let h_no_bot := h2719
    let h_countable := h2720
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2717
    let h_nonempty := h2718
    let h_no_bot := h2719
    let h_countable := h2720
    let h_countable_coinitial := h2721
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1376 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1375 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1377 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2725 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2725
  have h2726 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2725
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2725
    let h_countable_cofinal_below := h2726
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1378 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1366 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1379 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact1378 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1380 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1367 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1381 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1376 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1382 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic17 _ _ _ fact1374 fact1377 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1383 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1366 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1384 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1385 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic26 _ _ _ fact1379 fact1381 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1386 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact1387 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact1388 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic73 _ _ _ fact1386 fact1387 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact1389 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1390 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
theorem fact1391 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1392 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic9 _ _ _ fact1389 fact1391 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1393 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1392 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1394 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1389 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1395 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact1396 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic22 _ _ fact1395 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact1397 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1398 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic34 _ _ _ _ fact1389 fact1391 fact1388 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)))
theorem fact1399 : NormalSpace (Ultrafilter ℕ) :=
  propLogic9 _ _ _ fact1389 fact1391 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1400 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1401 : ¬(TopologyByExample.UltraconnectedSpace (Ultrafilter ℕ)) :=
  propLogic26 _ _ _ fact1389 fact1400 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact1402 : ¬(TopologyByExample.StronglyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic39 _ _ _ fact1399 fact1401 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Ultrafilter ℕ)))
theorem fact1403 : ¬(PreirreducibleSpace (Ultrafilter ℕ)) :=
  propLogic22 _ _ fact1402 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Ultrafilter ℕ)))
theorem fact1404 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1389 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact1405 : LindelofSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1404 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Ultrafilter ℕ)))
theorem fact1406 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic17 _ _ _ fact1397 fact1391 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1407 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1406 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1408 : ¬(LocallyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic24 _ _ _ fact1407 fact1396 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1409 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic9 _ _ _ fact1397 fact1391 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact1410 : TopologyByExample.TotallyPathDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1409 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1411 : ¬(LocallyPathConnectedSpace (Ultrafilter ℕ)) :=
  propLogic6 _ _ _ fact1410 fact1396 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1412 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1389 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1413 : RegularSpace (Ultrafilter ℕ) :=
  propLogic12 _ _ _ fact1391 fact1412 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1414 : ¬(SecondCountableTopology (Ultrafilter ℕ)) :=
  propLogic5 _ _ fact1398 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Ultrafilter ℕ)))
theorem fact1415 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1416 : T1Space (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1391 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact1417 : T0Space (Ultrafilter ℕ) :=
  propLogic3 _ _ fact1416 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Ultrafilter ℕ)))
theorem fact1418 : T25Space (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1406 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Ultrafilter ℕ)))
theorem fact1419 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic51 _ _ _ _ fact1391 fact1407 fact1412 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1420 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic44 _ _ _ fact72 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1421 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1422 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1421 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1423 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact75 fact1422 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1424 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1422 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1425 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1426 : R0Space TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1425 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1427 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic12 _ _ _ fact1424 fact1426 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1428 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact82 fact1427 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1429 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2807 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2808 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic31 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1430 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic44 _ _ _ fact86 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1431 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1421 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1432 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact87 fact1431 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1433 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1434 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic60 _ _ _ fact1433 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1435 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1436 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1435 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1437 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact85 fact1436 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1438 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact1439 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1440 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1439 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1441 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact97 fact1440 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1442 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic44 _ _ _ fact98 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1443 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact78 fact1424 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1444 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2833 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  have _h2834 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  propLogic31 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1445 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact74 fact1421 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1446 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1427 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1447 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact101 fact1446 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1448 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic5 _ _ fact1433 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1449 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic60 _ _ _ fact1448 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1450 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1451 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic62 _ _ _ fact102 fact1450 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1452 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic44 _ _ _ fact103 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1453 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic44 _ _ _ fact71 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1454 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic44 _ _ _ fact109 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1455 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1456 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2856 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2855 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1455 h2856
    exact h2855
theorem fact1457 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact270 fact1456 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1458 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2861 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h2860 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1455 h2861
    exact h2860
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1459 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2862 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h2859 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1458 h2862
    exact h2859
theorem fact1460 : CompletelyNormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact272 fact1459 («conditional_rule.sum-completely-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1461 : ¬(CompletelyRegularSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic44 _ _ _ fact277 («conditional_rule.sum-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1462 : ¬(PreconnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube))) :=
  have h2868 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2869 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2868
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2869
  have _h2867 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2868
    let h_nonempty := h2869
    exact (inferInstance))
  have _h2870 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic31 _ («conditional_rule.sum-not-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1463 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1456 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1464 : CountablyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact281 fact1463 («conditional_rule.sum-countably-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1465 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact1466 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact283 fact1465 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1467 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1456 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1468 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1467 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1469 : LindelofSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact285 fact1468 («conditional_rule.sum-lindelof» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1470 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1471 : LocallyConnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact287 fact1470 («conditional_rule.sum-locally-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1472 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1473 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1474 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1473 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1475 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic26 _ _ _ fact1456 fact1474 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1476 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ fact1475 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1477 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ _ fact1472 fact1476 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1478 : ¬(LocallyPathConnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic60 _ _ _ fact1477 («conditional_rule.sum-locally-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1479 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1459 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1480 : NormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact290 fact1479 («conditional_rule.sum-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1481 : ¬(TopologyByExample.PathPreconnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube))) :=
  have h2902 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2903 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2902
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2903
  have _h2901 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2902
    let h_nonempty := h2903
    exact (inferInstance))
  have _h2904 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic31 _ («conditional_rule.sum-not-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1482 : ¬(PerfectlyNormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic44 _ _ _ fact291 («conditional_rule.sum-perfectly-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1483 : ¬(RegularSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic44 _ _ _ fact276 («conditional_rule.sum-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1484 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact1473 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1485 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic22 _ _ fact1484 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1486 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic60 _ _ _ fact1485 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1487 : ¬(TopologicalSpace.SeparableSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic60 _ _ _ fact1484 («conditional_rule.sum-separable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1488 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2920 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2919 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic16 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1458 fact1463 h2920
    exact h2919
theorem fact1489 : SeqCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact293 fact1488 («conditional_rule.sum-sequentially-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1490 : SigmaCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact294 fact1467 («conditional_rule.sum-sigma-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1491 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1456 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1492 : WeaklyLocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact298 fact1491 («conditional_rule.sum-weakly-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1493 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1494 : CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1493 fact303 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1495 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic44 _ _ _ fact744 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1496 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1497 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1496 fact310 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1498 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact315 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1499 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact751 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1500 : LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1499 fact319 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1501 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact755 fact322 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1502 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic44 _ _ _ fact759 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1503 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic44 _ _ _ fact743 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1504 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact328 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1505 : TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact769 fact329 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1506 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic60 _ _ _ fact312 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1507 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1508 : SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1507 fact318 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1509 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact964 fact330 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1510 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1511 : WeaklyLocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic62 _ _ _ fact1510 fact326 («conditional_rule.sum-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1512 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1513 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1512 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1514 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1513 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1515 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic80 _ _ _ fact1514 fact184 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1516 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1517 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1516 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1518 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic80 _ _ _ fact1517 fact173 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1519 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1514 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1520 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic80 _ _ _ fact1519 fact185 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1521 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact175 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1522 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2986 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2986
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2986
    exact (not_subsingleton X))
theorem fact1523 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic26 _ _ _ fact1512 fact1522 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1524 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic79 _ _ _ fact1523 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1525 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic5 _ _ fact1523 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1526 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic79 _ _ _ fact1525 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1527 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1512 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1528 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1529 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ _ fact1528 fact1522 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1530 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic21 _ _ _ fact1527 fact1529 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1531 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic79 _ _ _ fact1530 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1532 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact1512 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1533 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic35 _ _ _ fact1512 fact1522 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1534 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic26 _ _ _ fact1532 fact1533 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1535 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic79 _ _ _ fact1534 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1536 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic5 _ _ fact1530 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1537 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic79 _ _ _ fact1536 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1538 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic5 _ _ fact1530 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1539 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic79 _ _ _ fact1538 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1540 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact207 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1541 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact1542 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact185 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1543 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic17 _ _ _ fact1541 fact1542 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1544 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic80 _ _ _ fact1513 fact1543 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1545 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic79 _ _ _ fact783 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1546 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1547 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1548 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic54 _ _ _ fact1546 fact1547 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1549 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic80 _ _ _ fact796 fact1548 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1550 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic79 _ _ _ fact781 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1551 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact97 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1552 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic56 _ _ _ fact1546 fact1551 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1553 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic80 _ _ _ fact877 fact1552 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1554 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact98 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1555 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic57 _ _ _ fact1546 fact1554 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1556 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1555 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1557 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact102 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1558 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic56 _ _ _ fact1546 fact1557 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1559 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic80 _ _ _ fact814 fact1558 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1560 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic79 _ _ _ fact782 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1561 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic58 _ _ fact1546 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1562 : ¬(T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1561 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1563 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic5 _ _ fact1561 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1564 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1563 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1565 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1566 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic56 _ _ _ fact1546 fact1565 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1567 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic80 _ _ _ fact823 fact1566 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1568 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact783 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1569 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic60 _ _ _ fact745 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1570 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact792 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1571 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact796 fact749 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1572 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact868 fact958 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1573 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact872 fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1574 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact781 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1575 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact877 fact756 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1576 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic60 _ _ _ fact760 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1577 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact879 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1578 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact807 fact765 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1579 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact880 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1580 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact791 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1581 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact881 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1582 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact814 fact770 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1583 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact795 fact772 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1584 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact782 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1585 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact788 fact965 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1586 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact789 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1587 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact878 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1588 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic44 _ _ _ fact886 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1589 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ fact823 fact776 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1590 : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have h3117 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3117
  have _h3116 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3117
    exact (inferInstance))
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem fact1591 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact744 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1592 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h3125 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3125
  (by
    let X := ℕ
    let h_infinite := h3125
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1593 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1594 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have h3127 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3127
  have _h3126 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3127
    exact (inferInstance))
  propLogic43 _ _ _ _ _ _ fact1493 fact751 fact953 fact1592 fact1593 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1595 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ _ fact952 fact1594 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1596 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic77 _ _ fact1595 («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1597 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1598 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1597 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem fact1599 : FirstCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact752 («conditional_rule.uniform-cone-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1600 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic29 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1601 : LindelofSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1499 («conditional_rule.uniform-cone-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1602 : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact755 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1603 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact759 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1604 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h3148 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3148
  (by
    let X := ℕ
    let h_infinite := h3148
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1605 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ fact1604 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1606 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact1605 («conditional_rule.uniform-cone-metrizable-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1607 : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact743 («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1608 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact744 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1609 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact1608 («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1610 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact1604 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1611 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ _ fact964 fact1610 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1612 : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact1611 («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1613 : SecondCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact751 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1614 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact769 («conditional_rule.uniform-cone-separable» (X := (CofiniteTopology ℕ)))
theorem fact1615 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1616 : SeqCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1615 («conditional_rule.uniform-cone-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1617 : SigmaCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1507 («conditional_rule.uniform-cone-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1618 : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic74 _ _ fact964 («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem fact1619 : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic74 _ _ fact953 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem fact1620 : ¬(T2Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact1604 («conditional_rule.uniform-cone-t2-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1621 : ¬(T25Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic77 _ _ fact1610 («conditional_rule.uniform-cone-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1622 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic74 _ _ fact1493 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1623 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact1624 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact1623 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1625 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact1626 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact1627 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ fact1626 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1628 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic30 _ _ _ fact1625 fact1627 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1629 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ fact1628 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1630 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic35 _ _ _ fact1624 fact1629 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1631 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ fact1630 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1632 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact1631 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1633 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1625 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1634 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1633 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1635 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ _ fact1624 fact1627 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1636 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic40 _ _ _ fact1634 fact1635 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1637 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic77 _ _ fact1636 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1638 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic29 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1639 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic3 _ _ fact1638 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))))
theorem fact1640 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact1641 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact1640 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1642 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic4 _ _ fact1641 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1643 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact1644 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ fact1643 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1645 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ fact1644 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1646 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic1 _ _ fact1645 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1647 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic29 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1648 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact1623 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1649 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic2 _ _ fact1648 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1650 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1624 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1651 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic39 _ _ _ fact1650 fact1628 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1652 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact1651 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1653 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact1630 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1654 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact1655 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ fact1654 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1656 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic22 _ _ fact1655 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1657 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic26 _ _ _ fact1623 fact1656 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1658 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact1657 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1659 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact1660 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic4 _ _ fact1659 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1661 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic74 _ _ fact1634 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1662 : T1Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic74 _ _ fact1633 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1663 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic26 _ _ _ fact1623 fact1627 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1664 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic7 _ _ fact1663 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1665 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic5 _ _ fact1663 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1666 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne))) :=
  propLogic77 _ _ fact1665 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1667 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) :=
  propLogic74 _ _ fact1640 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1668 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1669 : T1Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1668 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact1670 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h3264 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 _ _ fact1669 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1671 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact1670 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1672 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact783 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1673 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact1671 fact1672 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1674 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact1673 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1675 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1676 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic44 _ _ _ fact1675 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1677 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact1671 fact1676 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1678 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact1677 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1679 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact792 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1680 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic61 _ _ _ fact1671 fact1679 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1681 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic77 _ _ fact1680 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1682 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1683 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1682 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1684 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1683 fact796 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1685 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1671 fact1684 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1686 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact1685 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1687 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1688 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1687 fact872 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1689 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1671 fact1688 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1690 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact1689 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1691 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact781 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1692 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact1671 fact1691 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1693 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic1 _ _ fact1692 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1694 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1695 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1694 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1696 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1695 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1697 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1696 fact877 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1698 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact1671 fact1697 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1699 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic2 _ _ fact1698 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1700 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1695 fact876 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1701 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact1671 fact1700 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1702 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic75 _ _ fact1701 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1703 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact791 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1704 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact1671 fact1703 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1705 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic22 _ _ fact1704 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1706 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact1705 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1707 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact1682 fact1668 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1708 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1707 fact807 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1709 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact1671 fact1708 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1710 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact1685 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1711 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic76 _ _ _ fact1709 fact1710 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1712 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic5 _ _ fact1675 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1713 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic44 _ _ _ fact1712 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1714 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact1671 fact1713 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1715 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic1 _ _ fact1714 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1716 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact1704 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1717 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1718 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic5 _ _ fact1717 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1719 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic44 _ _ _ fact1718 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1720 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact1671 fact1719 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1721 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact1720 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1722 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1723 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1722 fact814 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1724 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact1671 fact1723 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1725 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact1724 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1726 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1687 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1727 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1726 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1728 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic16 _ _ _ fact1727 fact1683 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1729 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1728 fact795 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1730 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact1671 fact1729 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1731 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic4 _ _ fact1730 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1732 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic60 _ _ _ fact782 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1733 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic64 _ _ _ fact1671 fact1732 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1734 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic1 _ _ fact1733 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1735 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ fact1671 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1736 : ¬(T0Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic77 _ _ fact1735 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1737 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact1735 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1738 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic77 _ _ fact1737 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1739 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1682 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1740 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic62 _ _ _ fact1739 fact823 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1741 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic65 _ _ _ fact1671 fact1740 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1742 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ _ fact1741 fact1704 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1743 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic7 _ _ fact1742 («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1744 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic5 _ _ fact1742 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1745 : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic77 _ _ fact1744 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1746 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))) :=
  propLogic77 _ _ fact1673 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1747 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact888 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1748 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1747 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1749 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact1015 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1750 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1749 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1751 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1752 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact1751 fact1037 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1753 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1752 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1754 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1753 fact894 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1755 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ fact1754 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1756 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1751 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1757 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1756 fact899 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1758 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1757 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1759 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1019 fact904 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1760 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1759 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1761 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact908 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1762 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact1761 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1763 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1023 fact911 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1764 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1763 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1765 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact1025 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1766 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1765 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1767 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic5 _ _ fact1015 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1768 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic22 _ _ fact1767 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1769 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact1768 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1770 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1769 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1771 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact1751 fact1037 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1772 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1771 fact912 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1773 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1756 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1774 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1773 fact900 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1775 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic76 _ _ _ fact1772 fact1774 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1776 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact1767 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1777 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact1776 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1778 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1751 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1779 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic12 _ _ _ fact1037 fact1778 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1780 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1779 fact893 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1781 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1780 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1782 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact1033 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1783 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1782 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1784 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact1032 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1785 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact1784 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1786 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1019 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1787 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1786 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1788 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1787 fact1756 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1789 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1788 fact898 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1790 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1789 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1791 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic60 _ _ _ fact915 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1792 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact1791 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1793 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1039 fact916 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1794 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ fact1793 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1795 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1038 fact905 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1796 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ fact1795 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1797 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1037 fact891 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1798 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact1797 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1799 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1039 fact1779 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1800 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic62 _ _ _ fact1799 fact919 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1801 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ fact1800 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1802 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic77 _ _ fact1747 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))))
theorem fact1803 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1568 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1804 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1569 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1805 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ fact1570 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1806 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact1571 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1807 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact1573 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1808 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic1 _ _ fact1574 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1809 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic2 _ _ fact1575 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1810 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1576 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1811 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1577 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1812 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic76 _ _ _ fact1578 fact1572 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1813 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic1 _ _ fact1579 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1814 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1580 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1815 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1581 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1816 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact1582 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1817 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact1583 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1818 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic1 _ _ fact1584 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1819 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ fact1585 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1820 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ fact1586 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1821 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic7 _ _ fact1587 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1822 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ fact1588 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1823 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ fact1568 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1824 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1825 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1826 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic15 _ _ _ fact1824 fact1825 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1827 : T2Space TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1826 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1828 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1829 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic40 _ _ _ fact1827 fact1828 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1830 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic22 _ _ fact1828 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1831 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1824 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1832 : TotallyDisconnectedSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1826 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1833 : ¬(TopologyByExample.FullyT4Space TopologyByExample.VaughanSpace) :=
  propLogic22 _ _ fact1828 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1834 : ¬(DiscreteTopology TopologyByExample.VaughanSpace) :=
  propLogic22 _ _ fact1833 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.VaughanSpace)))
theorem fact1835 : ¬(PreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic40 _ _ _ fact1832 fact1834 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.VaughanSpace)))
theorem fact1836 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1837 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1838 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1837 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1839 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1840 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1839 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1841 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1831 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1842 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic30 _ _ _ fact1841 fact1828 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1843 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic5 _ _ fact1830 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1844 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic40 _ _ _ fact1824 fact1843 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1845 : ¬(LocallyPathConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic5 _ _ fact1844 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1846 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic5 _ _ fact1835 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1847 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic5 _ _ fact1836 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1848 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic22 _ _ fact1847 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1849 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1840 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1850 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic16 _ _ _ fact1849 fact1838 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1851 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic5 _ _ fact1842 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1852 : T1Space TopologyByExample.VaughanSpace :=
  propLogic3 _ _ fact1827 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1853 : T25Space TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1826 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1854 : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
theorem fact1855 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1856 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact1855 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1857 : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h3607 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic3 _ _ fact1856 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1858 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ («conditional_rule.uniform-cone-has-closed-point» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1859 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1860 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1859 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1861 : ¬(CompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic45 _ _ fact1860 («conditional_rule.uniform-cone-compact-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1862 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic88 _ _ _ _ _ fact1857 fact1858 fact1861 («conditional_rule.wedge-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1863 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1864 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic45 _ _ fact1863 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1865 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic88 _ _ _ _ _ fact1857 fact1858 fact1864 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1866 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1867 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact1866 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1868 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1869 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact1868 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1870 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic12 _ _ _ fact1867 fact1869 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1871 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1872 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h3632 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h3631 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1871 h3632
    exact h3631
theorem fact1873 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1874 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact1872 fact1873 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1875 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact1874 fact1873 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1876 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1875 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1877 : CompletelyRegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic114 _ _ fact1876 («conditional_rule.uniform-cone-completely-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1878 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic89 _ _ _ _ _ fact1857 fact1858 fact1870 fact1877 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1879 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1880 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ («conditional_rule.uniform-cone-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1881 : PreconnectedSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1880 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1882 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic89 _ _ _ _ _ fact1857 fact1858 fact1879 fact1881 («conditional_rule.wedge-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1883 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact1868 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1884 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1885 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1884 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1886 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h3653 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h3650 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic16 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1871 fact1885 h3653
    exact h3650
theorem fact1887 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1886 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1888 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1887 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1889 : CountablyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ fact1888 («conditional_rule.uniform-cone-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1890 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic89 _ _ _ _ _ fact1857 fact1858 fact1883 fact1889 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1891 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact1892 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact1891 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1893 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1894 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1893 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1895 : FirstCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ fact1894 («conditional_rule.uniform-cone-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1896 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic89 _ _ _ _ _ fact1857 fact1858 fact1892 fact1895 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1897 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic21 _ _ _ fact1885 fact1859 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1898 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ fact1897 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1899 : ¬(LindelofSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact1898 («conditional_rule.uniform-cone-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1900 : ¬(LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1857 fact1858 fact1899 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1901 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact1902 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic90 _ _ _ _ _ fact1857 fact1858 fact1901 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1903 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ fact1901 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1904 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic90 _ _ _ _ _ fact1857 fact1858 fact1903 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1905 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact1866 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1906 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact1868 fact1905 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1907 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1908 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1888 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1909 : NormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic115 _ _ _ fact1907 fact1908 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1910 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1857 fact1858 fact1906 fact1909 («conditional_rule.wedge-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1911 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact1912 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 _ _ fact1911 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1913 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic30 _ _ _ fact1855 fact1912 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1914 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic90 _ _ _ _ _ fact1857 fact1858 fact1913 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1915 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ fact1863 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1916 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact1915 («conditional_rule.uniform-cone-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1917 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1857 fact1858 fact1916 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1918 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1874 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1919 : RegularSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1918 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1920 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1857 fact1858 fact1867 fact1919 («conditional_rule.wedge-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1921 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1922 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact1921 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1923 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic22 _ _ fact1922 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1924 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1923 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1925 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic45 _ _ fact1924 («conditional_rule.uniform-cone-second-countable-reflection» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1926 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1857 fact1858 fact1925 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1927 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1922 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1928 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact1927 («conditional_rule.uniform-cone-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1929 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1857 fact1858 fact1928 («conditional_rule.wedge-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1930 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact1892 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1931 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact1930 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1932 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic16 _ _ _ fact1931 fact1883 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1933 : SeqCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ fact1887 («conditional_rule.uniform-cone-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1934 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic91 _ _ _ _ _ fact1857 fact1858 fact1932 fact1933 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1935 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ fact1859 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1936 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic28 _ _ fact1935 («conditional_rule.uniform-cone-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1937 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1857 fact1858 fact1936 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
theorem fact1938 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic77 _ _ fact1860 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1939 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne)))) :=
  propLogic93 _ _ _ _ _ fact1857 fact1858 fact1938 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.UniformCone (ℕ → TopologyByExample.OmegaOne))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
