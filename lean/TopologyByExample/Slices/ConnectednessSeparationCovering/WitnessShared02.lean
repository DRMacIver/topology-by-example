/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InterlockingMetacompact
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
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
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : PerfectlyNormalSpace TopologyByExample.BingExampleH.Space := inferInstance
theorem fact1 : ¬(FirstCountableTopology TopologyByExample.BingExampleH.Space) := TopologyByExample.BingExampleH.not_firstCountableTopology
theorem fact2 : ¬(CountablyCompactSpace TopologyByExample.BingExampleH.Space) :=
  propLogic2 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact3 : ¬(CompactSpace TopologyByExample.BingExampleH.Space) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact4 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleH.Space) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact5 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingExampleH.Space) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact6 : CompletelyNormalSpace TopologyByExample.BingExampleH.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact7 : ZeroDimensionalSpace TopologyByExample.BingExampleH.Space := inferInstance
theorem fact8 : CompletelyRegularSpace TopologyByExample.BingExampleH.Space :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact9 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleH.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact10 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingExampleH.Space :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact11 : ¬(ExtremallyDisconnected TopologyByExample.BingExampleH.Space) := TopologyByExample.BingExampleH.not_extremallyDisconnected
theorem fact12 : ¬(DiscreteTopology TopologyByExample.BingExampleH.Space) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact13 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleH.Space := inferInstance
theorem fact14 : T0Space TopologyByExample.BingExampleH.Space :=
  propLogic7 _ _ fact13 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact15 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingExampleH.Space :=
  propLogic4 _ _ _ fact8 fact14 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact16 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogic11 _ _ _ fact13 fact12 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact17 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleH.Space) := TopologyByExample.BingExampleH.not_metacompactSpace
theorem fact18 : ¬(ParacompactSpace TopologyByExample.BingExampleH.Space) :=
  propLogic6 _ _ fact17 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact19 : ¬(LocallyConnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogic2 _ _ _ fact7 fact18 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogic6 _ _ fact19 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact21 : NormalSpace TopologyByExample.BingExampleH.Space :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact22 : R0Space TopologyByExample.BingExampleH.Space :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact23 : RegularSpace TopologyByExample.BingExampleH.Space :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact24 : T1Space TopologyByExample.BingExampleH.Space :=
  propLogic44 _ _ _ fact22 fact14 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact25 : TotallySeparatedSpace TopologyByExample.BingExampleH.Space :=
  propLogic68 _ _ _ fact7 fact14 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact26 : T2Space TopologyByExample.BingExampleH.Space :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact27 : TotallyDisconnectedSpace TopologyByExample.BingExampleH.Space :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact28 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingExampleH.Space :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact29 : T25Space TopologyByExample.BingExampleH.Space :=
  propLogic7 _ _ fact25 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact30 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact31 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact32 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact33 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic117 _ _ _ _ fact30 fact31 fact32 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact34 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact35 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact36 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ _ fact32 fact35 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact37 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact38 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact39 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact40 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact41 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact42 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact43 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic68 _ _ _ fact30 fact42 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact44 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact45 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact46 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact47 : NormalSpace TopologyByExample.Butterfly :=
  propLogic68 _ _ _ fact30 fact46 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact48 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact49 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic9 _ _ _ fact47 fact48 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact50 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact51 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact52 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact53 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact54 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact55 : T25Space TopologyByExample.Butterfly :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact56 : T2Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact57 : T1Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition58 : Nonempty TopologyByExample.Butterfly := by
  have h88 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h88
theorem fact59 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h89 : Nonempty TopologyByExample.Butterfly := condition58
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact60 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact61 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact62 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic7 _ _ fact32 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact63 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact64 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic68 _ _ _ fact30 fact46 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact65 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic33 _ _ _ fact32 fact35 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact66 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic34 _ _ _ fact48 fact61 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact67 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic28 _ _ _ fact47 fact66 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact68 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact69 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic35 _ _ _ fact50 fact35 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact70 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic34 _ _ _ fact62 fact35 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact71 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact72 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic35 _ _ _ fact50 fact61 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact73 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact74 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact75 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact76 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact77 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic53 _ _ fact76 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact78 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact79 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact80 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact81 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h129 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h128 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact80 h129
    exact h128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact82 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h131 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h130 : T2Space TopologyByExample.LongRay := propLogic7 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact80 h131
    exact h130
theorem fact83 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact84 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic50 _ _ _ _ fact81 fact82 fact83 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact85 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic54 _ _ _ _ fact82 fact83 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact86 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact87 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact88 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact89 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic52 _ _ _ fact86 fact88 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact90 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact91 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact92 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact93 : ¬(DiscreteTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic64 _ _ fact86 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.LongRay)))
theorem fact94 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact95 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact96 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ fact95 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact97 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ _ fact85 fact96 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact98 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ fact94 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition99 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h158 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h158
theorem fact100 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  have _h159 : Nonempty (OnePoint TopologyByExample.LongRay) := condition99
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact101 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact102 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact103 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact104 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact105 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic34 _ _ _ fact102 fact104 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact106 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic53 _ _ fact105 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact107 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.LongRay)) :=
  propLogic13 _ _ _ fact98 fact106 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact108 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact109 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic66 _ _ _ fact82 fact83 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact110 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic118 _ _ _ _ fact89 fact109 fact74 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact111 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h178 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h177 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic12 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact108 fact89 h178
    exact h177
theorem fact112 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ _ fact89 fact73 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact113 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic54 _ _ _ _ fact82 fact83 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact114 : ParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact115 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic54 _ _ _ _ fact82 fact83 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact116 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic33 _ _ _ fact101 fact104 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact117 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic23 _ _ fact116 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
theorem fact118 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact119 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ _ fact113 fact118 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact120 : ¬(Subsingleton (OnePoint TopologyByExample.LongRay)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact121 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic35 _ _ _ fact88 fact104 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact122 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic53 _ _ fact121 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact123 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact124 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic53 _ _ fact123 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact125 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic69 _ _ _ fact82 fact83 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact126 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact127 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic35 _ _ _ fact88 fact126 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact128 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic53 _ _ fact127 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact129 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h214 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h214
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact130 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h216 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h217 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h216
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h217
  have h218 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h216
    let h_uncountable := h217
    exact (inferInstance))
  let : Infinite ℝ := h218
  (by
    let X := ℝ
    let h_continuum := h216
    let h_uncountable := h217
    let h_infinite := h218
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact131 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact132 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h223 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h224 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h223
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h224
  have h225 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h223
    let h_uncountable := h224
    exact (inferInstance))
  let : Infinite ℝ := h225
  (by
    let X := ℝ
    let h_continuum := h223
    let h_uncountable := h224
    let h_infinite := h225
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact133 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact134 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact135 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h232 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h233 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h232
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h233
  have h234 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h232
    let h_uncountable := h233
    exact (inferInstance))
  let : Infinite ℝ := h234
  (by
    let X := ℝ
    let h_continuum := h232
    let h_uncountable := h233
    let h_infinite := h234
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact136 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact137 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact138 : R0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact139 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h243 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h244 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h243
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h244
  (by
    let X := ℝ
    let h_continuum := h243
    let h_uncountable := h244
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact140 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact139 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact141 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact142 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic34 _ _ _ fact138 fact141 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact143 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic27 _ _ _ fact136 fact142 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact144 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact145 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact146 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact147 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic13 _ _ _ fact145 fact146 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact148 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact149 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h259 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h260 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h259
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h260
  have h261 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h259
    let h_uncountable := h260
    exact (inferInstance))
  let : Infinite ℝ := h261
  (by
    let X := ℝ
    let h_continuum := h259
    let h_uncountable := h260
    let h_infinite := h261
    exact (inferInstance))
theorem fact150 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic7 _ _ fact131 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact151 : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic7 _ _ fact150 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact152 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem fact153 : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact154 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition155 : Nonempty (CofiniteTopology ℝ) := by
  have h274 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h275 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h274
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h275
  have h276 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h274
    let h_uncountable := h275
    exact (inferInstance))
  let : Infinite ℝ := h276
  have h273 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h274
    let h_uncountable := h275
    let h_infinite := h276
    exact (inferInstance))
  exact h273
theorem fact156 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h277 : Nonempty (CofiniteTopology ℝ) := condition155
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact157 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact158 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h282 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h282
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact159 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact160 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact161 : ParacompactSpace (CofiniteTopology ℝ) :=
  propLogic7 _ _ fact131 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact162 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic7 _ _ fact129 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact163 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic35 _ _ _ fact150 fact139 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact164 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact165 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic28 _ _ _ fact129 fact164 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact166 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic35 _ _ _ fact149 fact164 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact167 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic31 _ _ _ fact162 fact164 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact168 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact169 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic31 _ _ _ fact145 fact168 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact170 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
theorem fact171 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
theorem fact172 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
theorem fact173 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact174 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact175 : ¬(DiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact176 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ _ fact171 fact175 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact177 : ¬(CountablyCompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact178 : ¬(CompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact179 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact180 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact181 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact180 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact182 : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
theorem fact183 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact184 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact185 : T1Space TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.t1Space
theorem fact186 : ¬(∀ s : Set TopologyByExample.CofiniteWithDiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5 _ _ _ fact185 fact177 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)) (h2 := h2))
theorem fact187 : ¬(NormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic11 _ _ _ fact184 fact186 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact188 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact189 : ¬(IndiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact190 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic25 _ _ _ fact183 fact189 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact191 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic7 _ _ fact170 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact192 : PreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact193 : ¬(Subsingleton TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact194 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic13 _ _ _ fact183 fact193 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition195 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := by
  have h345 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := inferInstance
  exact h345
theorem fact196 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteWithDiscreteTail :=
  have _h346 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := condition195
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact197 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact198 : LocallyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact199 : LocallyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic7 _ _ fact171 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact200 : ¬(ParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact201 : ¬(RegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic35 _ _ _ fact182 fact189 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact202 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic33 _ _ _ fact171 fact175 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact203 : ¬(T2Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic35 _ _ _ fact182 fact193 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact204 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic35 _ _ _ fact192 fact175 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact205 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic34 _ _ _ fact199 fact175 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact206 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact207 : ¬(T25Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact208 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic35 _ _ _ fact198 fact179 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact210 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact209 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact211 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact212 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact213 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact214 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact215 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact216 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic9 _ _ _ fact213 fact215 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact217 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact218 : R0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact219 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic9 _ _ _ fact216 fact218 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact220 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact221 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact222 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CompleteErdos)))
theorem fact223 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact224 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact225 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic58 _ _ _ fact210 fact224 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact226 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact227 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact228 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact229 : T25Space TopologyByExample.CompleteErdos :=
  propLogic7 _ _ fact214 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact230 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact231 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact232 : ¬(Finite ℕ) :=
  have h414 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h414
  (by
    let X := ℕ
    let h_infinite := h414
    exact (Infinite.not_finite))
theorem fact233 : ¬(Subsingleton ℕ) :=
  propLogic6 _ _ fact232 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact234 : ¬(TopologyByExample.ArcConnectedSpace ℕ) :=
  propLogic27 _ _ _ fact231 fact233 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℕ)))
theorem fact235 : ¬(CompactSpace ℕ) :=
  propLogic13 _ _ _ fact230 fact232 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact236 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact237 : ZeroDimensionalSpace ℕ :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact238 : CompletelyRegularSpace ℕ :=
  propLogic0 _ _ fact237 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact239 : ¬(PreconnectedSpace ℕ) :=
  propLogic13 _ _ _ fact230 fact233 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact240 : Countable ℕ :=
  have h428 : Countable ℕ := inferInstance
  let : Countable ℕ := h428
  (by
    let X := ℕ
    let h_countable := h428
    exact (inferInstance))
theorem fact241 : LindelofSpace ℕ :=
  propLogic7 _ _ fact240 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact242 : ¬(CountablyCompactSpace ℕ) :=
  propLogic5 _ _ _ fact241 fact235 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact243 : TopologyByExample.FullyT4Space ℕ :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact244 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact245 : TopologyByExample.CountablyMetacompactSpace ℕ :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ)))
theorem fact246 : ExtremallyDisconnected ℕ :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact247 : T0Space ℕ :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact248 : TopologyByExample.FunctionallyHausdorffSpace ℕ :=
  propLogic4 _ _ _ fact238 fact247 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (ℕ)))
theorem fact249 : ¬(PreirreducibleSpace ℕ) :=
  propLogic33 _ _ _ fact244 fact242 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (ℕ)))
theorem fact250 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact251 : LocallyConnectedSpace ℕ :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact252 : LocallyPathConnectedSpace ℕ :=
  propLogic7 _ _ fact250 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact253 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact254 : NormalSpace ℕ :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact255 : ParacompactSpace ℕ :=
  propLogic7 _ _ fact253 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact256 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact257 : RegularSpace ℕ :=
  propLogic7 _ _ fact253 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact258 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic7 _ _ fact240 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact259 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
theorem fact260 : T2Space ℕ :=
  propLogic7 _ _ fact253 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact261 : T1Space ℕ :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact262 : TotallySeparatedSpace ℕ :=
  propLogic68 _ _ _ fact237 fact247 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact263 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact264 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic44 _ _ _ fact240 fact261 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact265 : ¬(TopologyByExample.UltraconnectedSpace ℕ) :=
  propLogic34 _ _ _ fact250 fact234 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (ℕ)))
theorem fact266 : T25Space ℕ :=
  propLogic12 _ _ _ fact247 fact257 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact267 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact268 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition269 : Nonempty ℝ := by
  have h482 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition270 : Nonempty (WithTopology Bool ⊤) := by
  have h485 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h485
  have h484 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h485
    exact (inferInstance))
  exact h484
theorem fact271 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h483 : Nonempty ℝ := condition269
  have _h486 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic61 _ _ _ fact268 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact272 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact273 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact274 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h494 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h494
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h494
    exact (not_subsingleton X))
theorem fact275 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact276 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact277 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact272 fact276 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact278 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h498 : Nonempty ℝ := condition269
  have _h499 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact277 («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact279 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact280 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h503 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h502 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact279 h503
    exact h502
theorem fact281 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h504 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic36 _ _ _ fact273 fact280 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact282 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact283 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact284 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact285 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact286 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic12 _ _ _ fact283 fact285 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact287 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact288 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact289 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact290 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic12 _ _ _ fact288 fact289 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact291 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact292 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact291 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact293 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h526 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h525 : T2Space ℝ := propLogic7 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact279 h526
    exact h525
theorem fact294 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic9 _ _ _ fact292 fact293 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact295 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact296 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact297 : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic63 _ _ _ _ _ fact295 fact296 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact298 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact299 : ¬(Subsingleton ℝ) :=
  have _h534 : Nonempty ℝ := condition269
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact300 : ¬(DiscreteTopology ℝ) :=
  propLogic58 _ _ _ fact288 fact299 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact301 : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h537 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic64 _ _ fact300 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact302 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact303 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact304 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact303 fact274 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact305 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h546 : Nonempty ℝ := condition269
  have _h547 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact304 («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact306 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact307 : BaireSpace ℝ :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact308 : T1Space ℝ :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact309 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact310 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic7 _ _ fact309 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact311 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic7 _ _ fact310 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact312 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic5 _ _ _ fact311 fact300 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact313 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact314 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact289 fact313 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact315 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h564 : Nonempty ℝ := condition269
  have _h565 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic119 _ _ _ _ _ _ _ _ _ _ _ _ _ fact307 fact308 fact312 fact314 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact316 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact317 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact318 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact319 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact320 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact321 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic12 _ _ _ fact318 fact320 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact322 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic7 _ _ fact316 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact323 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact324 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact272 fact274 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact325 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic34 _ _ _ fact323 fact324 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact326 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact327 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h586 : Nonempty ℝ := condition269
  have _h587 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact326 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact328 : NormalSpace ℝ :=
  propLogic7 _ _ fact280 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact329 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact330 : PerfectlyNormalSpace ℝ :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact331 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact332 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact333 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact334 : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ fact328 fact331 fact296 fact332 fact333 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact335 : ParacompactSpace ℝ :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact336 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic65 _ _ _ fact335 fact296 («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact337 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic7 _ _ fact267 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact338 : PerfectlyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h609 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic39 _ _ _ fact273 fact330 («conditional_rule.product-indiscrete-perfectly-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact339 : RegularSpace ℝ :=
  propLogic7 _ _ fact283 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact340 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic12 _ _ _ fact339 fact332 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact341 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h616 : Nonempty ℝ := condition269
  have _h617 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact276 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact342 : LindelofSpace ℝ :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact343 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic12 _ _ _ fact329 fact342 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact344 : SecondCountableTopology ℝ :=
  propLogic4 _ _ _ fact329 fact343 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact345 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic12 _ _ _ fact344 fact333 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact346 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic5 _ _ _ fact282 fact268 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact347 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic6 _ _ fact346 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact348 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h632 : Nonempty ℝ := condition269
  have _h633 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic61 _ _ _ fact347 («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact349 : ¬(Subsingleton (ℝ × WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact301 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact350 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h638 : Nonempty ℝ := condition269
  have _h639 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact275 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact351 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact352 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h644 : Nonempty ℝ := condition269
  have _h645 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact351 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact353 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h648 : Nonempty ℝ := condition269
  have _h649 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact325 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact354 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h652 : Nonempty ℝ := condition269
  have _h653 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact314 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact355 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic34 _ _ _ fact319 fact313 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact356 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h658 : Nonempty ℝ := condition269
  have _h659 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact355 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact357 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact358 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h664 : Nonempty ℝ := condition269
  have _h665 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact357 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact359 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact360 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h670 : Nonempty ℝ := condition269
  have _h671 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic62 _ _ _ fact359 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact361 : ¬(IndiscreteTopology ℝ) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact362 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic35 _ _ _ fact288 fact361 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact363 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h678 : Nonempty ℝ := condition269
  have _h679 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic61 _ _ _ fact362 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact364 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem fact365 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem fact366 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact367 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact368 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact369 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem fact370 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem fact371 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic34 _ _ _ fact370 fact364 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact372 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogic27 _ _ _ fact369 fact371 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact373 : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact374 : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ _ fact370 fact364 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact375 : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogic25 _ _ _ fact369 fact374 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact376 : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact377 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.countablyMetacompactSpace
theorem fact378 : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact379 : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact364 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact380 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTelophase) :=
  propLogic13 _ _ _ fact369 fact379 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact381 : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition382 : Nonempty TopologyByExample.HewittTelophase := by
  have h706 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  exact h706
theorem fact383 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h707 : Nonempty TopologyByExample.HewittTelophase := condition382
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem fact384 : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic7 _ _ fact370 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact385 : LocallyConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact386 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic44 _ _ _ fact376 fact384 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact387 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact373 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact388 : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogic121 _ _ _ _ fact386 fact370 fact364 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact389 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic35 _ _ _ fact376 fact379 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact390 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogic27 _ _ _ fact381 fact389 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact391 : T0Space TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem fact392 : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogic122 _ _ _ _ fact376 fact370 fact364 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact393 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic34 _ _ _ fact384 fact378 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact394 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact392 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact395 : ¬(T25Space TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact392 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact396 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic35 _ _ _ fact376 fact374 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact397 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact398 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact399 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic25 _ _ _ fact397 fact398 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact400 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact399 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact401 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact402 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact401 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact403 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact404 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact405 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact406 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact407 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact408 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic28 _ _ _ fact407 fact399 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact409 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic27 _ _ _ fact405 fact408 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact410 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact399 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact411 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic27 _ _ _ fact406 fact410 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact412 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact413 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact414 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact413 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact415 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic13 _ _ _ fact406 fact398 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact416 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ _ fact414 fact415 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact417 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic58 _ _ _ fact407 fact398 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition418 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h768 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h768
theorem fact419 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h769 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := condition418
  propLogic0 _ _ fact413 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact420 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic27 _ _ _ fact405 fact399 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact421 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact422 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact423 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact422 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact424 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact425 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact426 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic35 _ _ _ fact407 fact398 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact427 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic27 _ _ _ fact413 fact426 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact428 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic12 _ _ _ fact414 fact425 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact429 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact430 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact415 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact431 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic31 _ _ _ fact414 fact430 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact432 : T2Space TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.t2Space
theorem fact433 : T1Space TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterBingHBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition434 : Nonempty TopologyByExample.KnasterBingHBouquet := by
  have h797 : Nonempty TopologyByExample.KnasterBingHBouquet := inferInstance
  exact h797
theorem fact435 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterBingHBouquet :=
  have _h798 : Nonempty TopologyByExample.KnasterBingHBouquet := condition434
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact436 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
theorem fact437 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact438 : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) := TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
theorem fact439 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact438 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact440 : ¬(DiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact441 : ¬(Subsingleton TopologyByExample.KnasterBingHBouquet) :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact442 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic13 _ _ _ fact437 fact441 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact443 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic40 _ _ _ fact435 fact442 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact444 : ¬(CompactSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact438 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact445 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic40 _ _ _ fact435 fact444 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact446 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic41 _ _ _ fact435 fact438 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact447 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact448 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact449 : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
theorem fact450 : CompletelyNormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact451 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet)) :=
  propLogic42 _ _ _ fact435 fact450 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact452 : PreconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic7 _ _ fact437 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact453 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet)) :=
  propLogic42 _ _ _ fact435 fact452 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact454 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact455 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact454 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact456 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet)) :=
  propLogic42 _ _ _ fact435 fact455 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact457 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic60 _ _ _ _ fact432 fact437 fact441 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact458 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic41 _ _ _ fact435 fact457 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact459 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact460 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic38 _ _ fact435 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact461 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact462 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic6 _ _ fact461 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact463 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic6 _ _ fact462 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact464 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact465 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic38 _ _ fact435 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact466 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic12 _ _ _ fact433 fact437 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact467 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic5 _ _ _ fact466 fact440 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact468 : ¬(LocallyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic28 _ _ _ fact436 fact467 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact469 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic41 _ _ _ fact435 fact468 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact470 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic41 _ _ _ fact435 fact467 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact471 : NormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic7 _ _ fact450 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact472 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet)) :=
  propLogic43 _ _ _ fact435 fact471 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact473 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic34 _ _ _ fact436 fact444 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact474 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic28 _ _ _ fact471 fact473 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact475 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic28 _ _ _ fact437 fact474 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact476 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic41 _ _ _ fact435 fact475 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact477 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact478 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic38 _ _ fact435 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact479 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic38 _ _ fact435 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact480 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact481 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic6 _ _ fact480 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))))
theorem fact482 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterBingHBouquet))) :=
  propLogic38 _ _ fact435 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact483 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact484 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact485 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact486 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact487 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact488 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact489 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ fact488 fact324 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact490 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact488 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact491 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact492 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact493 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h910 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h909 : T2Space TopologyByExample.OpenLongRay := propLogic7 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact492 h910
    exact h909
theorem fact494 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact493 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact495 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ fact494 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition496 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h913 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h913
theorem fact497 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h914 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition496
  propLogic0 _ _ fact495 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact498 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic45 _ _ fact497 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact499 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic45 _ _ fact497 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact500 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact501 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact497 fact500 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact502 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact503 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic49 _ _ _ fact497 fact502 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact504 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic27 _ _ _ fact501 fact503 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact505 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h928 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h927 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact492 h928
    exact h927
theorem fact506 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact507 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic50 _ _ _ _ fact505 fact493 fact506 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact508 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ _ fact497 fact507 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact509 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic54 _ _ _ _ fact493 fact506 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact510 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ _ fact497 fact509 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact511 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact512 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact511 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact513 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact514 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact513 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact515 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic52 _ _ _ fact512 fact514 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact516 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ _ fact497 fact515 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact517 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact518 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact517 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact519 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact518 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact520 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact519 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact521 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic36 _ _ _ fact497 fact520 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact522 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic38 _ _ fact497 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact523 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact524 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact525 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact524 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact526 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact497 fact525 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact527 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic34 _ _ _ fact526 fact498 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact528 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact527 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact529 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact528 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact530 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact531 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact499 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact532 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic38 _ _ fact497 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact533 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact534 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic53 _ _ fact533 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact535 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic49 _ _ _ fact497 fact534 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact536 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact535 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact537 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic54 _ _ _ _ fact493 fact506 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact538 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact497 fact537 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact539 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact517 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact540 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact497 fact539 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact541 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic54 _ _ _ _ fact493 fact506 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact542 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic39 _ _ _ fact497 fact541 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact543 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic38 _ _ fact497 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact544 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact545 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic38 _ _ fact497 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact546 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact543 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact547 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic38 _ _ fact497 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact548 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact547 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact549 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact527 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact550 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact551 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.InterlockingInterval)) := TopologyByExample.InterlockingInterval.not_not_isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition552 : Nonempty TopologyByExample.InterlockingInterval := by
  have h1006 : Nonempty TopologyByExample.InterlockingInterval := inferInstance
  exact h1006
theorem fact553 : ¬(BaireSpace TopologyByExample.InterlockingInterval) :=
  have _h1007 : Nonempty TopologyByExample.InterlockingInterval := condition552
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.InterlockingInterval)))
theorem fact554 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem fact555 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact556 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact555 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact557 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact553 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InterlockingInterval)))
theorem fact558 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact559 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact560 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact561 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic25 _ _ _ fact558 fact560 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact562 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic7 _ _ fact558 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact563 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact564 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic25 _ _ _ fact562 fact563 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact565 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic7 _ _ fact550 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact566 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact565 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact567 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact568 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact567 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact569 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ _ fact558 fact555 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact570 : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact554 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact571 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.InterlockingInterval) :=
  propLogic13 _ _ _ fact562 fact570 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.InterlockingInterval)))
theorem fact572 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact573 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic7 _ _ fact558 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact574 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic7 _ _ fact572 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact575 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact576 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact575 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact577 : ¬(T2Space TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact576 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact578 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact577 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact579 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic31 _ _ _ fact568 fact569 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact580 : ¬(ParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact569 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact581 : ¬(PerfectlyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact569 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact582 : SecondCountableTopology TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instSecondCountableTopology
theorem fact583 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.InterlockingInterval :=
  propLogic7 _ _ fact582 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.InterlockingInterval)))
theorem fact584 : ¬(RegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ _ fact583 fact569 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact585 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact586 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact576 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact587 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact576 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact588 : ¬(T25Space TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact577 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact589 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact590 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem fact591 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact592 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem fact593 : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact594 : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact593 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact595 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic13 _ _ _ fact591 fact594 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact596 : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact597 : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact598 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem fact599 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact600 : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact599 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact601 : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact602 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact599 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact603 : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact599 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact604 : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic9 _ _ _ fact602 fact603 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact605 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact606 : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact605 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact607 : R0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact606 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact608 : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic9 _ _ _ fact604 fact607 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact609 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem fact610 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact611 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact610 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact612 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.KnasterKuratowskiFan) :=
  propLogic28 _ _ _ fact609 fact592 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact613 : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact599 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact614 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact613 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition615 : Nonempty TopologyByExample.KnasterKuratowskiFan := by
  have h1102 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  exact h1102
theorem fact616 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h1103 : Nonempty TopologyByExample.KnasterKuratowskiFan := condition615
  propLogic0 _ _ fact606 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact617 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact592 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact618 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact619 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic34 _ _ _ fact590 fact597 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact620 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic123 _ _ _ _ fact590 fact617 fact619 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem fact621 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact599 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact622 : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact623 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic13 _ _ _ fact622 fact596 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact624 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic28 _ _ _ fact604 fact619 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact625 : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact606 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact626 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic35 _ _ _ fact609 fact593 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact627 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact626 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact628 : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ fact614 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact629 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic33 _ _ _ fact599 fact598 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact630 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic78 _ _ _ _ fact622 fact606 fact612 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact631 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact632 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact631 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact633 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact634 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ fact633 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact635 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact636 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact635 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem fact637 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact638 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic31 _ _ _ fact637 fact633 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact639 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact638 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact640 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact641 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact640 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact642 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ fact633 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact643 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact642 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact644 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact645 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic7 _ _ fact644 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact646 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ _ fact641 fact645 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact647 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic11 _ _ _ fact644 fact643 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact648 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ _ fact640 fact634 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact649 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ fact648 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact650 : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ fact633 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact651 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact652 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact653 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic9 _ _ _ fact651 fact652 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact654 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact651 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact655 : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic44 _ _ _ fact644 fact654 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact656 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic7 _ _ fact655 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact657 : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogic68 _ _ _ fact640 fact645 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact658 : T25Space TopologyByExample.MADPsiSpace :=
  propLogic12 _ _ _ fact645 fact653 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact659 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact660 : Cardinal.mk (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact661 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1178 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1178
  have h1179 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1178
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1179
  have h1180 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1180
  have h1181 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1181
  have h1182 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1178
    let h_nonempty := h1179
    let h_no_bot := h1180
    let h_countable := h1181
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1178
    let h_nonempty := h1179
    let h_no_bot := h1180
    let h_countable := h1181
    let h_countable_coinitial := h1182
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact662 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact661 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition663 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h1185 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1185
  have h1186 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1185
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1186
  have h1184 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1185
    let h_nonempty := h1186
    exact (inferInstance))
  exact h1184
theorem fact664 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1187 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1188 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic124 _ _ _ fact662 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact665 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1191 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1192 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact277 («conditional_rule.product-completely-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact666 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact667 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact666 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact668 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1198 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic36 _ _ _ fact273 fact667 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact669 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact666 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact670 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact671 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1208 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1208
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1208
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact672 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ _ fact670 fact671 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact673 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35 _ _ _ fact669 fact672 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact674 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact673 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact675 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1212 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1213 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic124 _ _ _ fact674 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact676 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact666 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact677 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact676 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact678 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact677 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact679 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ _ fact678 fact289 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact680 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1225 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1225
  have h1226 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1225
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1226
  have h1227 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1227
  have h1228 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1228
  have h1229 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1225
    let h_nonempty := h1226
    let h_no_bot := h1227
    let h_countable := h1228
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1225
    let h_nonempty := h1226
    let h_no_bot := h1227
    let h_countable := h1228
    let h_countable_coinitial := h1229
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact681 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1230 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic64 _ _ fact680 («conditional_rule.product-countably-metacompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact682 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact683 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic126 _ _ _ fact682 fact671 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact684 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic27 _ _ _ fact683 fact671 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact685 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1237 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic64 _ _ fact684 («conditional_rule.product-discrete-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact686 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1240 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1241 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact304 («conditional_rule.product-functionally-hausdorff» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact687 : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic31 _ _ _ fact660 fact685 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact688 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact666 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact689 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact688 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact690 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ _ fact689 fact320 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact691 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ _ fact688 fact319 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact692 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1254 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1255 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact326 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact693 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact667 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact694 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1260 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic39 _ _ _ fact273 fact693 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact695 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact680 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact696 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact695 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact697 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1267 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic64 _ _ fact696 («conditional_rule.product-paracompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact698 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ _ fact677 fact323 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact699 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact695 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact700 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1274 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic64 _ _ fact699 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact701 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1277 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1278 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic124 _ _ _ fact673 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact702 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1281 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1282 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact276 («conditional_rule.product-scattered» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact703 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact669 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact704 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ _ fact703 fact303 (fun _ _ ↦ «conditional_rule.product-strongly-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact705 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact685 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact706 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1291 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1292 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact275 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact707 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1295 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1296 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact351 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact708 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1299 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1300 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact325 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact709 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1303 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1304 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact314 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact710 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1307 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1308 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact355 («conditional_rule.product-totally-path-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact711 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1311 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1312 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact357 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact712 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic4 _ _ _ fact676 fact488 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact713 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1317 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1318 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic125 _ _ _ fact359 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact714 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35 _ _ _ fact689 fact699 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact715 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1323 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition663
  have _h1324 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic124 _ _ _ fact714 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact716 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact717 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact718 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact717 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact719 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact718 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact720 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact721 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1331 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1330 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact720 h1331
    exact h1330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact722 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1335 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1334 : T2Space TopologyByExample.OmegaOne := propLogic7 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact720 h1335
    exact h1334
theorem fact723 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact724 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact722 fact723 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact725 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact724 fact723 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact726 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact727 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact726 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact728 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact727 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact729 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact728 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact730 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact718 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact731 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact716 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact732 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact733 : T0Space TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact732 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact734 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ _ fact725 fact733 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact735 : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact717 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact736 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact732 fact730 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact737 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact722 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact738 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic44 _ _ _ fact732 fact737 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact739 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact738 fact730 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact740 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic5 _ _ _ fact722 fact736 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact741 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact721 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact742 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic34 _ _ _ fact727 fact716 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact743 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic31 _ _ _ fact725 fact735 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact744 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact731 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact745 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact738 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact746 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic59 _ _ _ _ fact722 fact738 fact723 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact747 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic68 _ _ _ fact746 fact733 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact748 : T25Space TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact733 fact724 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact749 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem fact750 : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition751 : Nonempty (OnePoint ℚ) := by
  have h1382 : Nonempty (OnePoint ℚ) := inferInstance
  exact h1382
theorem fact752 : ¬(Subsingleton (OnePoint ℚ)) :=
  have _h1383 : Nonempty (OnePoint ℚ) := condition751
  propLogic6 _ _ fact750 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (OnePoint ℚ)))
theorem fact753 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint ℚ)) :=
  propLogic13 _ _ _ fact749 fact752 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (OnePoint ℚ)))
theorem fact754 : CompactSpace (OnePoint ℚ) :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact755 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact756 : ¬(TopologicalSpace.MetrizableSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact755 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact757 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact756 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint ℚ)))
theorem fact758 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact759 : T2Space ℚ :=
  propLogic7 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact760 : T1Space ℚ :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact761 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact762 : ¬(NormalSpace (OnePoint ℚ)) :=
  propLogic70 _ _ _ _ fact760 fact761 («conditional_rule.one-point-compactification-normal» (X := (ℚ)))
theorem fact763 : ¬(CompletelyNormalSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact762 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint ℚ)))
theorem fact764 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic70 _ _ _ _ fact760 fact761 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
theorem fact765 : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) := TopologyByExample.OpcRationals.stronglyConnectedSpace
theorem fact766 : PreconnectedSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact765 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (OnePoint ℚ)))
theorem fact767 : T1Space (OnePoint ℚ) :=
  propLogic29 _ _ fact760 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact768 : TopologyByExample.MetacompactSpace (OnePoint ℚ) :=
  propLogic4 _ _ _ fact749 fact767 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (OnePoint ℚ)))
theorem fact769 : TopologyByExample.CountablyMetacompactSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (OnePoint ℚ)))
theorem fact770 : ¬(CompactSpace ℚ) :=
  propLogic1 _ _ fact761 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact771 : ¬(DiscreteTopology (OnePoint ℚ)) :=
  propLogic64 _ _ fact770 («conditional_rule.one-point-compactification-not-discrete» (X := (ℚ)))
theorem fact772 : ¬(T25Space (OnePoint ℚ)) :=
  propLogic19 _ _ _ fact761 («conditional_rule.one-point-compactification-urysohn» (X := (ℚ)))
theorem fact773 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact772 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (OnePoint ℚ)))
theorem fact774 : TopologyByExample.HasClosedPoint (OnePoint ℚ) :=
  have _h1419 : Nonempty (OnePoint ℚ) := condition751
  propLogic0 _ _ fact767 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint ℚ)))
theorem fact775 : Countable ℚ := inferInstance
theorem fact776 : ParacompactSpace ℚ :=
  propLogic7 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact777 : NormalSpace ℚ :=
  propLogic9 _ _ _ fact776 fact759 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact778 : RegularSpace ℚ :=
  propLogic7 _ _ fact758 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact779 : R0Space ℚ :=
  propLogic0 _ _ fact778 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact780 : CompletelyRegularSpace ℚ :=
  propLogic9 _ _ _ fact777 fact779 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact781 : ZeroDimensionalSpace ℚ :=
  propLogic12 _ _ _ fact775 fact780 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact782 : T0Space ℚ :=
  propLogic0 _ _ fact760 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact783 : TotallySeparatedSpace ℚ :=
  propLogic68 _ _ _ fact781 fact782 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact784 : TotallyDisconnectedSpace ℚ :=
  propLogic0 _ _ fact783 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact785 : TopologyByExample.HasDispersionPoint (OnePoint ℚ) :=
  propLogic112 _ _ _ fact766 fact784 («conditional_rule.one-point-compactification-dispersion-point» (X := (ℚ)))
theorem fact786 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic0 _ _ fact775 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact787 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact761 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact788 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic31 _ _ _ fact786 fact787 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact789 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic5 _ _ _ fact759 fact788 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact790 : ¬(LocallyPathConnectedSpace (OnePoint ℚ)) :=
  propLogic53 _ _ fact789 («conditional_rule.one-point-compactification-locally-path-connected» (X := (ℚ)))
theorem fact791 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact790 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint ℚ)))
theorem fact792 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic2 _ _ _ fact781 fact789 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact793 : ¬(LocallyConnectedSpace (OnePoint ℚ)) :=
  propLogic53 _ _ fact792 («conditional_rule.one-point-compactification-locally-connected» (X := (ℚ)))
theorem fact794 : ParacompactSpace (OnePoint ℚ) :=
  propLogic7 _ _ fact754 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint ℚ)))
theorem fact795 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact762 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (OnePoint ℚ)))
theorem fact796 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint ℚ)) :=
  propLogic123 _ _ _ _ fact785 fact790 fact795 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (OnePoint ℚ)) (h3 := h3))
theorem fact797 : ¬(PerfectlyNormalSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact763 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (OnePoint ℚ)))
theorem fact798 : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_semiregularSpace
theorem fact799 : ¬(RegularSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact798 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (OnePoint ℚ)))
theorem fact800 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact801 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact802 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic80 _ _ _ fact800 fact801 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact803 : ¬(TopologyByExample.ScatteredSpace (OnePoint ℚ)) :=
  propLogic23 _ _ fact802 («conditional_rule.one-point-compactification-scattered» (X := (ℚ)))
theorem fact804 : T0Space (OnePoint ℚ) :=
  propLogic29 _ _ fact782 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact805 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic127 _ _ _ fact761 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact806 : ¬(TotallyDisconnectedSpace (OnePoint ℚ)) :=
  propLogic35 _ _ _ fact766 fact771 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint ℚ)))
theorem fact807 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ) :=
  propLogic44 _ _ _ fact749 fact767 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℚ)))
theorem fact808 : ¬(TotallySeparatedSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact805 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (OnePoint ℚ)))
theorem fact809 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact764 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
theorem fact810 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition811 : Nontrivial TopologyByExample.ContinuumCube := by
  have h1484 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  exact h1484
theorem fact812 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  have _h1485 : Nontrivial TopologyByExample.ContinuumCube := condition811
  propLogic75 _ _ fact810 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact813 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition814 : Nonempty TopologyByExample.ContinuumCube := by
  have h1490 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1490
theorem fact815 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1491 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact816 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact817 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic14 _ _ fact816 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact818 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1496 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact819 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact820 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))))
theorem fact821 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1503 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact822 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1506 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
theorem fact823 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact824 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact825 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic103 _ _ _ fact824 fact812 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact826 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact824 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact827 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact826 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact828 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic15 _ _ fact827 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact829 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic15 _ _ fact826 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact830 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1521 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact831 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact832 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic24 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact833 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1528 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact834 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1531 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact835 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact836 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact837 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact838 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic98 _ _ _ _ fact835 fact836 fact837 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact839 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic14 _ _ fact838 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact840 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact836 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact841 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact840 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact842 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic15 _ _ fact841 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact843 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1544 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact844 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1547 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact845 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1550 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact846 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1553 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact847 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1556 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact848 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1559 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact849 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1562 : Nonempty TopologyByExample.ContinuumCube := condition814
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact850 : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact272 («conditional_rule.open-extension-countable» (X := (WithTopology Bool ⊤)))
theorem fact851 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1569 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-discrete» (X := (WithTopology Bool ⊤)))
theorem fact852 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic6 _ _ fact851 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact853 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic13 _ _ _ fact850 fact852 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact854 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1574 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact855 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact484 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact856 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1579 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact857 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact858 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact859 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact858 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact860 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1588 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (WithTopology Bool ⊤)))
theorem fact861 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact862 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic128 _ _ _ fact489 («conditional_rule.open-extension-locally-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact863 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact320 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact864 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic29 _ _ fact319 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact865 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1599 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact866 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact867 : ParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact868 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact869 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1608 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact870 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1611 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact871 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic23 _ _ fact275 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact872 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1616 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact873 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1619 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact874 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1622 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact875 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1625 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact876 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1628 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact877 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1631 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact878 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1634 : Nonempty (WithTopology Bool ⊤) := condition270
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact879 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact880 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact879 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact881 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact882 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact881 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact883 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact882 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact884 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact883 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact885 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic11 _ _ _ fact880 fact884 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact886 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic14 _ _ fact885 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact887 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact888 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic15 _ _ fact887 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact889 : T0Space TopologyByExample.IrregularLattice :=
  propLogic7 _ _ fact887 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact890 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic15 _ _ fact889 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact891 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact892 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact893 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact892 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact894 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic44 _ _ _ fact891 fact893 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition895 : Nonempty TopologyByExample.KirchSpace := by
  have h1659 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1659
theorem fact896 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1660 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic45 _ _ fact894 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact897 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact898 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1665 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact899 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact893 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact900 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact901 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact900 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact902 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact901 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact903 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact899 fact902 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact904 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact905 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic14 _ _ fact904 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact906 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1680 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact907 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact908 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact909 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact908 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))))
theorem fact910 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1689 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact911 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1692 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KirchSpace)))
theorem fact912 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact913 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact891 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact914 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact915 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact916 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1702 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic6 _ _ fact915 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact917 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic58 _ _ _ fact914 fact916 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact918 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic31 _ _ _ fact913 fact917 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact919 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic77 _ _ _ fact918 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact920 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact921 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic15 _ _ fact920 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact922 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ _ fact894 fact917 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact923 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic14 _ _ fact922 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact924 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1714 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact925 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact926 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact927 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact928 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1723 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact929 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1726 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact930 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic97 _ _ _ fact915 fact916 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact931 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic14 _ _ fact930 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KirchSpace)))
theorem fact932 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic24 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact933 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact893 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact934 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic15 _ _ fact933 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact935 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1739 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact936 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1742 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KirchSpace)))
theorem fact937 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1745 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact938 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1748 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact939 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1751 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KirchSpace)))
theorem fact940 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1754 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact941 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1757 : Nonempty TopologyByExample.KirchSpace := condition895
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KirchSpace)))
theorem fact942 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact943 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact944 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact945 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic0 _ _ fact944 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))))
theorem fact946 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact947 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))) :=
  propLogic14 _ _ fact886 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact948 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact949 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic15 _ _ fact888 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact950 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic24 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact951 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic15 _ _ fact890 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact952 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact953 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact954 : TopologyByExample.ArcConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact952 fact953 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact955 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact956 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic7 _ _ fact955 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact957 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact958 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1789 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1789
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1789
    exact (not_subsingleton X))
theorem fact959 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic27 _ _ _ fact957 fact958 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact960 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic34 _ _ _ fact956 fact959 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition961 : Nonempty TopologyByExample.WarsawCircle := by
  have h1792 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition962 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h1795 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1795
  have h1794 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1795
    exact (inferInstance))
  exact h1794
theorem fact963 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1793 : Nonempty TopologyByExample.WarsawCircle := condition961
  have _h1796 : Nonempty (WithTopology (ℝ) ⊤) := condition962
  propLogic81 _ _ _ fact960 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact964 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic102 _ _ _ fact954 fact963 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact965 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact966 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact965 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact967 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact966 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact968 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact967 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact969 : CompletelyNormalSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  have _h1807 : Nonempty (WithTopology (ℝ) ⊤) := condition962
  propLogic42 _ _ _ fact957 fact968 («conditional_rule.product-indiscrete-completely-normal» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact970 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic15 _ _ fact969 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition971 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := by
  have h1812 : Nonempty TopologyByExample.WarsawCircle := condition961
  let : Nonempty TopologyByExample.WarsawCircle := h1812
  have h1813 : Nonempty (WithTopology (ℝ) ⊤) := condition962
  let : Nonempty (WithTopology (ℝ) ⊤) := h1813
  have h1811 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  exact h1811
theorem fact972 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1814 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition971
  propLogic22 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact973 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact974 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact975 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact976 : ¬(LocallyConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1822 : Nonempty TopologyByExample.WarsawCircle := condition961
  have _h1823 : Nonempty (WithTopology (ℝ) ⊤) := condition962
  propLogic83 _ _ _ fact975 («conditional_rule.product-locally-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact977 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic14 _ _ fact976 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact978 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact975 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact979 : ¬(LocallyPathConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1830 : Nonempty TopologyByExample.WarsawCircle := condition961
  have _h1831 : Nonempty (WithTopology (ℝ) ⊤) := condition962
  propLogic83 _ _ _ fact978 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact980 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic14 _ _ fact979 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact981 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact982 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact983 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1839 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition971
  propLogic22 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact984 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1842 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition971
  propLogic22 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition985 : Nonempty (ℕ → Bool) := by
  have h1845 : Nonempty (ℕ → Bool) := inferInstance
  exact h1845
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition986 : Nonempty TopologyByExample.OmegaOne := by
  have h1847 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1847
theorem fact987 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1846 : Nonempty (ℕ → Bool) := condition985
  have _h1848 : Nonempty TopologyByExample.OmegaOne := condition986
  propLogic105 _ _ _ fact719 («conditional_rule.product-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact988 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact989 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic7 _ _ fact988 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact990 : T2Space Bool :=
  propLogic7 _ _ fact989 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact991 : T1Space Bool :=
  propLogic0 _ _ fact990 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact992 : T1Space (ℕ → Bool) :=
  propLogic15 _ _ fact991 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact993 : Finite Bool :=
  have h1864 : Finite Bool := inferInstance
  let : Finite Bool := h1864
  (by
    let X := Bool
    let h_finite := h1864
    exact (inferInstance))
theorem fact994 : SecondCountableTopology Bool :=
  propLogic7 _ _ fact993 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact995 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact994 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact996 : FirstCountableTopology (ℕ → Bool) :=
  propLogic15 _ _ fact995 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact997 : ¬(Subsingleton Bool) :=
  have h1870 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1870
  (by
    let X := Bool
    let h_nontrivial := h1870
    exact (not_subsingleton X))
theorem fact998 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic17 _ _ fact997 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact999 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  propLogic129 _ _ _ _ _ _ _ _ _ fact717 fact992 fact996 fact998 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1000 : ZeroDimensionalSpace Bool :=
  propLogic7 _ _ fact988 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact1001 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact1000 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact1002 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1001 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact1003 : CompletelyRegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1002 fact725 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1004 : CompactSpace Bool :=
  propLogic0 _ _ fact993 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact1005 : CompactSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1004 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact1006 : TopologyByExample.CountablyMetacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic107 _ _ _ _ _ fact1005 fact729 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1007 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic7 _ _ fact988 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1008 : ¬(PreconnectedSpace Bool) :=
  propLogic13 _ _ _ fact988 fact997 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1009 : TotallySeparatedSpace Bool :=
  propLogic18 _ _ _ fact1007 fact1008 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1010 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact1009 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact1011 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1010 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact1012 : TopologyByExample.FunctionallyHausdorffSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1011 fact734 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1013 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1900 : Nonempty (ℕ → Bool) := condition985
  have _h1901 : Nonempty TopologyByExample.OmegaOne := condition986
  propLogic105 _ _ _ fact718 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1014 : RegularSpace Bool :=
  propLogic7 _ _ fact989 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact1015 : RegularSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1014 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact1016 : SecondCountableTopology (ℕ → Bool) :=
  propLogic15 _ _ fact994 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact1017 : NormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ fact1005 fact1015 fact1016 fact741 fact728 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1018 : ¬(ParacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1912 : Nonempty (ℕ → Bool) := condition985
  propLogic53 _ _ fact742 («conditional_rule.product-paracompact-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1019 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1915 : Nonempty (ℕ → Bool) := condition985
  propLogic53 _ _ fact717 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1020 : RegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1015 fact724 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1021 : TopologyByExample.ScatteredSpace Bool :=
  propLogic7 _ _ fact988 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact1022 : T0Space Bool :=
  propLogic7 _ _ fact1021 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact1023 : T0Space (ℕ → Bool) :=
  propLogic15 _ _ fact1022 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1024 : T0Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1023 fact733 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1025 : T1Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact992 fact737 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1026 : T2Space (ℕ → Bool) :=
  propLogic15 _ _ fact990 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1027 : T2Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1026 fact722 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1028 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact1029 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact988 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1030 : TotallyDisconnectedSpace Bool :=
  propLogic21 _ _ _ _ fact1004 fact1028 fact1029 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1031 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1030 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1032 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1031 fact738 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1033 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic7 _ _ fact1030 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact1034 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1033 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact1035 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1034 fact745 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1036 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic15 _ _ fact1009 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact1037 : TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1036 fact747 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1038 : T25Space Bool :=
  propLogic7 _ _ fact1009 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1039 : T25Space (ℕ → Bool) :=
  propLogic15 _ _ fact1038 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1040 : T25Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact1039 fact748 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1041 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h1959 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h1959
  have h1960 : Countable ℕ := inferInstance
  let : Countable ℕ := h1960
  have h1961 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h1959
    let h_countable := h1960
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h1959
    let h_countable := h1960
    let h_countable_cofinal := h1961
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1042 : Nonempty (Topology.WithUpper ℕ) := by
  have h1963 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h1964 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h1963
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h1964
  have h1962 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h1963
    let h_nonempty := h1964
    exact (inferInstance))
  exact h1962
theorem fact1043 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h1965 : Nonempty (Topology.WithUpper ℕ) := condition1042
  propLogic1 _ _ fact1041 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact1044 : CompactSpace (Topology.WithUpper ℕ) :=
  have h1968 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h1968
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1045 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1046 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1045 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1047 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1044 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact1048 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic33 _ _ _ fact1047 fact1043 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1049 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1048 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact1050 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1045 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1051 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1050 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1052 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1051 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1053 : Countable (Topology.WithUpper ℕ) :=
  have h1985 : Countable ℕ := inferInstance
  let : Countable ℕ := h1985
  (by
    let X := ℕ
    let h_countable := h1985
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1054 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact1055 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1047 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1056 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact1057 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1054 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact1058 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1045 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1059 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1058 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1060 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h1998 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h1998
  (by
    let X := ℕ
    let h_nontrivial := h1998
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1061 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ _ fact1059 fact1060 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1062 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1063 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have _h2002 : Nonempty (Topology.WithUpper ℕ) := condition1042
  propLogic4 _ _ _ fact1044 fact1062 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact1064 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1046 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1065 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1045 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1066 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1065 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1067 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1043 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1068 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic130 _ _ _ _ _ fact1062 fact1064 fact1066 fact1067 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact1069 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ _ fact1062 fact1060 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1070 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic7 _ _ fact1044 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1071 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ _ fact1050 fact1069 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact1072 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1071 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1073 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic34 _ _ _ fact1065 fact1057 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact1074 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic28 _ _ _ fact1053 fact1073 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1075 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic35 _ _ _ fact1058 fact1060 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1076 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1075 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact1077 : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.arcConnectedSpace
theorem fact1078 : CompactSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.compactSpace
theorem fact1079 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic7 _ _ fact1077 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1080 : PreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1081 : CountablyCompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic7 _ _ fact1078 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1082 : TopologyByExample.CountablyParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic7 _ _ fact1081 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1083 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic0 _ _ fact1082 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1084 : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.hasClosedPoint
theorem fact1085 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
theorem fact1086 : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
theorem fact1087 : LocallyConnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic0 _ _ fact1086 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1088 : ParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic7 _ _ fact1078 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1089 : T0Space TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.t0Space
theorem fact1090 : ¬(T1Space TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1091 : Nonempty TopologyByExample.IntegerBroom := by
  have h2045 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h2045
theorem fact1092 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  have _h2046 : Nonempty TopologyByExample.IntegerBroom := condition1091
  propLogic22 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1093 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact1094 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  have _h2049 : Nonempty TopologyByExample.IntegerBroom := condition1091
  propLogic7 _ _ fact1093 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1095 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic24 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1096 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic0 _ _ fact1095 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1097 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic7 _ _ fact1093 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1098 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic7 _ _ fact1097 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1099 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1098 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1100 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic131 _ _ fact1099 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1101 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact1102 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic64 _ _ fact1101 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.IntegerBroom)))
theorem fact1103 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic7 _ _ fact1093 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1104 : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic15 _ _ fact1103 («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1105 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  have _h2070 : Nonempty TopologyByExample.IntegerBroom := condition1091
  propLogic22 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1106 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic6 _ _ fact1092 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1107 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact1108 : T0Space (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic131 _ _ fact1107 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact1109 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact1110 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact1111 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1110 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1112 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact1113 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic6 _ _ fact1112 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1114 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic99 _ _ _ _ fact1109 fact1111 fact1113 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1115 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic132 _ _ fact1114 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact1116 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic6 _ _ fact1115 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1117 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact1118 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact1119 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact1120 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact1121 : ¬(DiscreteTopology unitInterval) :=
  propLogic6 _ _ fact1120 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact1122 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic2 _ _ _ fact1119 fact1121 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
theorem fact1123 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact1124 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact1125 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic7 _ _ fact1123 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact1126 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic9 _ _ _ fact1124 fact1125 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact1127 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1128 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h2095 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h2094 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact1127 h2095
    exact h2094
theorem fact1129 : RegularSpace unitInterval :=
  propLogic7 _ _ fact1124 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact1130 : CompletelyRegularSpace unitInterval :=
  propLogic9 _ _ _ fact1129 fact1125 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact1131 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact1132 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact1131 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact1133 : CountablyCompactSpace unitInterval :=
  propLogic7 _ _ fact1123 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact1134 : PerfectlyNormalSpace unitInterval :=
  propLogic7 _ _ fact1124 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
theorem fact1135 : TopologyByExample.CountablyParacompactSpace unitInterval :=
  propLogic0 _ _ fact1134 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (unitInterval)))
theorem fact1136 : TopologyByExample.CountablyMetacompactSpace unitInterval :=
  propLogic0 _ _ fact1135 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (unitInterval)))
theorem fact1137 : FirstCountableTopology unitInterval :=
  propLogic0 _ _ fact1124 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact1138 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic7 _ _ fact1124 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact1139 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic0 _ _ fact1138 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact1140 : T2Space unitInterval :=
  propLogic7 _ _ fact1124 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact1141 : T1Space unitInterval :=
  propLogic0 _ _ fact1140 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1142 : Nonempty unitInterval := by
  have h2121 : Nonempty unitInterval := inferInstance
  exact h2121
theorem fact1143 : TopologyByExample.HasClosedPoint unitInterval :=
  have _h2122 : Nonempty unitInterval := condition1142
  propLogic0 _ _ fact1141 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (unitInterval)))
theorem fact1144 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic6 _ _ fact1122 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
theorem fact1145 : LocallyPathConnectedSpace unitInterval :=
  propLogic7 _ _ fact1119 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact1146 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact1145 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact1147 : NormalSpace unitInterval :=
  propLogic7 _ _ fact1128 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact1148 : ParacompactSpace unitInterval :=
  propLogic7 _ _ fact1124 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (unitInterval)))
theorem fact1149 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic7 _ _ fact1118 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact1150 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact1151 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic33 _ _ _ fact1119 fact1121 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact1152 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic7 _ _ fact1124 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact1153 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ _ fact1133 fact1152 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact1154 : ¬(Subsingleton unitInterval) :=
  propLogic6 _ _ fact1117 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact1155 : ¬(TopologyByExample.StronglyConnectedSpace unitInterval) :=
  propLogic58 _ _ _ fact1139 fact1154 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (unitInterval)))
theorem fact1156 : T0Space unitInterval :=
  propLogic0 _ _ fact1141 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact1157 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic6 _ _ fact1150 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact1158 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic34 _ _ _ fact1145 fact1121 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact1159 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic6 _ _ fact1157 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact1160 : T25Space unitInterval :=
  propLogic7 _ _ fact1139 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact1161 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic31 _ _ _ fact1156 fact1159 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact1162 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact1163 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact1162 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1164 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h2162 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h2162
theorem fact1165 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h2163 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition1164
  propLogic0 _ _ fact1163 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact1166 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1167 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1166 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1168 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2168 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2168
theorem fact1169 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2169 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1168
  propLogic0 _ _ fact1167 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1170 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact1171 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact1170 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact1172 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1173 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1172 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1174 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact1175 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact1176 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic27 _ _ _ fact1174 fact1175 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1177 : Nontrivial TopologyByExample.HewittCondensedRudinArc := by
  have h2177 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2177
theorem fact1178 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h2178 : Nontrivial TopologyByExample.HewittCondensedRudinArc := condition1177
  propLogic91 _ _ _ _ _ _ fact1165 fact1169 fact1171 fact1173 fact1176 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1179 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic92 _ _ _ _ _ fact1165 fact1169 fact1171 fact1173 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1180 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1181 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic133 _ _ _ _ _ fact1165 fact1169 fact1180 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1182 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic6 _ _ fact1178 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem fact1183 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1184 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1183 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1185 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic94 _ _ _ _ _ fact1165 fact1169 fact1174 fact1184 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1186 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic134 _ _ _ _ _ fact1165 fact1169 fact1175 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1187 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic44 _ _ _ fact1173 fact1183 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1188 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic94 _ _ _ _ _ fact1165 fact1169 fact1170 fact1187 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1189 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact1190 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact1191 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic94 _ _ _ _ _ fact1165 fact1169 fact1189 fact1190 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1192 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact1193 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic94 _ _ _ _ _ fact1165 fact1169 fact1192 fact1172 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1194 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic24 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1195 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic135 _ _ _ _ _ fact530 fact1194 fact498 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1196 : T2Space TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact966 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact1197 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1196 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact1198 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h2211 : Nonempty TopologyByExample.WarsawCircle := condition961
  propLogic0 _ _ fact1197 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1199 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic42 _ _ _ fact1198 fact968 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1200 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic92 _ _ _ _ _ fact530 fact1194 fact508 fact1199 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1201 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact966 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1202 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact1203 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact1202 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1204 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic9 _ _ _ fact1201 fact1203 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1205 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic42 _ _ _ fact1198 fact1204 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1206 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic92 _ _ _ _ _ fact530 fact1194 fact510 fact1205 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1207 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact1208 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1207 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1209 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic42 _ _ _ fact1198 fact1208 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1210 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic92 _ _ _ _ _ fact530 fact1194 fact516 fact1209 («conditional_rule.wedge-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1211 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic135 _ _ _ _ _ fact530 fact1194 fact529 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1212 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic24 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1213 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic134 _ _ _ _ _ fact530 fact1194 fact532 («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1214 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic41 _ _ _ fact1198 fact975 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1215 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic93 _ _ _ _ _ fact530 fact1194 fact1214 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1216 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic134 _ _ _ _ _ fact530 fact1194 fact503 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1217 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ _ fact1202 fact1196 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1218 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic43 _ _ _ fact1198 fact1217 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1219 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic94 _ _ _ _ _ fact530 fact1194 fact538 fact1218 («conditional_rule.wedge-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1220 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic7 _ _ fact952 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1221 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic43 _ _ _ fact1198 fact1220 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1222 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic94 _ _ _ _ _ fact530 fact1194 fact526 fact1221 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1223 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic43 _ _ _ fact1198 fact1201 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1224 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic94 _ _ _ _ _ fact530 fact1194 fact542 fact1223 («conditional_rule.wedge-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1225 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic134 _ _ _ _ _ fact530 fact1194 fact543 («conditional_rule.wedge-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1226 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic134 _ _ _ _ _ fact530 fact1194 fact546 («conditional_rule.wedge-t1» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1227 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic134 _ _ _ _ _ fact530 fact1194 fact527 («conditional_rule.wedge-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1228 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic134 _ _ _ _ _ fact530 fact1194 fact528 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
