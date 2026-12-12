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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonCovering
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedPlanes
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreLong
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OverlappingIntervalArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpecializingArcEndpoints
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch8Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared01
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : T2Space TopologyByExample.Balogh.Arcs := inferInstance
theorem fact1 : PreconnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact2 : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic13 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact4 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic14 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact5 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem fact6 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact7 : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic10 _ _ _ fact0 fact6 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact8 : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact10 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact11 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact12 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact13 : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact14 : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact15 : T1Space TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact16 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact17 : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic9 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact18 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact19 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact20 : T0Space TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact21 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ _ fact17 fact20 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Arcs)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition22 : Nonempty TopologyByExample.Balogh.Arcs := by
  have h36 : Nonempty TopologyByExample.Balogh.Arcs := inferInstance
  exact h36
theorem fact23 : TopologyByExample.HasClosedPoint TopologyByExample.Balogh.Arcs :=
  have _h37 : Nonempty TopologyByExample.Balogh.Arcs := condition22
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact24 : ¬(IndiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact25 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic14 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact26 : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact27 : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact28 : TopologyByExample.PseudonormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact29 : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic11 _ _ _ fact15 fact28 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact30 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogic15 _ _ _ fact25 fact19 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact31 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic43 _ _ _ fact17 fact24 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact32 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic18 _ _ _ fact1 fact19 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact33 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic16 _ _ _ fact2 fact19 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact34 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact35 : T25Space TopologyByExample.Balogh.Arcs :=
  propLogic46 _ _ _ fact20 fact29 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact36 : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic18 _ _ _ fact26 fact10 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact37 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact38 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact39 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact40 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact41 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact42 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact43 : T0Space TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact44 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic3 _ _ _ fact39 fact43 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact45 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact37 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact46 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact47 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact48 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact49 : T1Space TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact50 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic13 _ _ _ fact42 fact49 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact51 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact52 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic11 _ _ _ fact38 fact43 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact53 : T25Space TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact54 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact55 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact56 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact57 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic98 _ _ _ _ fact54 fact55 fact56 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact58 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact59 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact60 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact56 fact59 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact61 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact62 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact63 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact64 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact62 fact63 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact65 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact66 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact67 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic11 _ _ _ fact54 fact66 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact68 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact69 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact70 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact71 : NormalSpace TopologyByExample.Butterfly :=
  propLogic11 _ _ _ fact54 fact70 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact72 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact73 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic9 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact74 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact75 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact76 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact77 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_fixedPointProperty
theorem fact78 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact79 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact80 : IsGδ (Set.diagonal TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.Butterfly)))
theorem fact81 : ∀ x : TopologyByExample.Butterfly, IsGδ ({x} : Set TopologyByExample.Butterfly) :=
  propLogic6 _ _ fact80 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact82 : T1Space TopologyByExample.Butterfly :=
  propLogic6 _ _ fact81 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.Butterfly)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition83 : Nonempty TopologyByExample.Butterfly := by
  have h128 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h128
theorem fact84 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h129 : Nonempty TopologyByExample.Butterfly := condition83
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact85 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic5 _ _ fact60 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact86 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact87 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact88 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact89 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic11 _ _ _ fact54 fact70 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact90 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic15 _ _ _ fact56 fact59 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact91 : ¬(Subsingleton TopologyByExample.Butterfly) :=
  have _h145 : Nonempty TopologyByExample.Butterfly := condition83
  propLogic5 _ _ fact77 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Butterfly)))
theorem fact92 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic64 _ _ _ fact79 fact91 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Butterfly)))
theorem fact93 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact94 : T25Space TopologyByExample.Butterfly :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact95 : T2Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact96 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic18 _ _ _ fact74 fact59 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact97 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic16 _ _ _ fact87 fact59 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact98 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic5 _ _ fact96 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact99 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic16 _ _ _ fact72 fact86 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact100 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic18 _ _ _ fact74 fact86 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact101 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact102 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact103 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact104 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact105 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact106 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact107 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic4 _ _ _ fact105 fact102 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact108 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic52 _ _ _ _ fact104 fact106 fact107 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact109 : ¬(TopologyByExample.DieudonneCompleteSpace TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact110 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact111 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact112 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ _ fact111 fact107 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact113 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic10 _ _ _ fact104 fact112 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact114 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact115 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact116 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact117 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact102 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact118 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic18 _ _ _ fact115 fact117 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact119 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact120 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact102 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact121 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact120 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact122 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic19 _ _ _ fact103 fact121 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition123 : Nonempty TopologyByExample.CofiniteRealChain := by
  have h199 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  exact h199
theorem fact124 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h200 : Nonempty TopologyByExample.CofiniteRealChain := condition123
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact125 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact126 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic15 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact127 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact128 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic16 _ _ _ fact127 fact102 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact129 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic99 _ _ _ _ fact125 fact126 fact128 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact130 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact131 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact132 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact133 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic15 _ _ _ fact105 fact113 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact134 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact135 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact114 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact136 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic15 _ _ _ fact105 fact113 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact137 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic17 _ _ _ fact101 fact121 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact138 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact139 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic18 _ _ _ fact115 fact121 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic43 _ _ _ fact125 fact121 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact141 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact142 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact143 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h237 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h237
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact144 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h239 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h240 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h239
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h240
  have h241 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h239
    let h_uncountable := h240
    exact (inferInstance))
  let : Infinite ℝ := h241
  (by
    let X := ℝ
    let h_continuum := h239
    let h_uncountable := h240
    let h_infinite := h241
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact145 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact146 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h246 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h247 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h246
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h247
  have h248 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h246
    let h_uncountable := h247
    exact (inferInstance))
  let : Infinite ℝ := h248
  (by
    let X := ℝ
    let h_continuum := h246
    let h_uncountable := h247
    let h_infinite := h248
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact147 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact148 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact149 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact150 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact151 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact152 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact153 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact154 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact155 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h263 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h264 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h263
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h264
  (by
    let X := ℝ
    let h_continuum := h263
    let h_uncountable := h264
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact156 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact157 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic100 _ _ _ _ _ fact150 fact152 fact153 fact156 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact158 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact159 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact160 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact161 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic19 _ _ _ fact159 fact160 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact162 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact163 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h277 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h278 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h277
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h278
  have h279 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h277
    let h_uncountable := h278
    exact (inferInstance))
  let : Infinite ℝ := h279
  (by
    let X := ℝ
    let h_continuum := h277
    let h_uncountable := h278
    let h_infinite := h279
    exact (inferInstance))
theorem fact164 : ContractibleSpace (CofiniteTopology ℝ) :=
  have h281 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h281
    exact (TopologyByExample.HomotopyMore.cofinite h_continuum))
theorem fact165 : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact166 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem fact167 : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact168 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition169 : Nonempty (CofiniteTopology ℝ) := by
  have h292 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h293 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h292
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h293
  have h294 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h292
    let h_uncountable := h293
    exact (inferInstance))
  let : Infinite ℝ := h294
  have h291 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h292
    let h_uncountable := h293
    let h_infinite := h294
    exact (inferInstance))
  exact h291
theorem fact170 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h295 : Nonempty (CofiniteTopology ℝ) := condition169
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact171 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact172 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h300 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h301 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h300
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h301
  have h302 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h300
    let h_uncountable := h301
    exact (inferInstance))
  let : Infinite ℝ := h302
  (by
    let X := ℝ
    let h_continuum := h300
    let h_uncountable := h301
    let h_infinite := h302
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact173 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h304 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h305 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h304
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h305
  have h306 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h304
    let h_uncountable := h305
    exact (inferInstance))
  let : Infinite ℝ := h306
  (by
    let X := ℝ
    let h_continuum := h304
    let h_uncountable := h305
    let h_infinite := h306
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact174 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h308 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h308
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact175 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact176 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact177 : ParacompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact145 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact178 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact179 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic77 _ _ _ fact172 fact164 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-contractible» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact180 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact181 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact182 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ _ fact163 fact181 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact183 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic43 _ _ _ fact178 fact181 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact184 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact185 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic43 _ _ _ fact159 fact184 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact186 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact187 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition188 : Nonempty ℝ := by
  have h331 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition189 : Nonempty (WithTopology Bool ⊤) := by
  have h334 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h334
  have h333 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h334
    exact (inferInstance))
  exact h333
theorem fact190 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h332 : Nonempty ℝ := condition188
  have _h335 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic101 _ _ _ fact187 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact191 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact192 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact193 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h343 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h343
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h343
    exact (not_subsingleton X))
theorem fact194 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact195 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact194 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact196 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact191 fact195 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact197 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h347 : Nonempty ℝ := condition188
  have _h348 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact196 («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact198 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact199 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h352 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h351 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact198 h352
    exact h351
theorem fact200 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h353 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic68 _ _ _ fact192 fact199 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact201 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact202 : CompletelyRegularSpace ℝ :=
  propLogic6 _ _ fact201 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact203 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact204 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact205 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic46 _ _ _ fact202 fact204 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact206 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact207 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact208 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact209 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic46 _ _ _ fact207 fact208 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact210 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact211 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact210 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact212 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact213 : T2Space ℝ :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact214 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic9 _ _ _ fact211 fact213 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact215 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact216 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact217 : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic102 _ _ _ _ _ fact215 fact216 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact218 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact219 : ¬(Subsingleton ℝ) :=
  have _h383 : Nonempty ℝ := condition188
  propLogic5 _ _ fact218 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact220 : ¬(DiscreteTopology ℝ) :=
  propLogic64 _ _ _ fact207 fact219 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact221 : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h386 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic26 _ _ fact220 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact222 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact223 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact224 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact223 fact193 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact225 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h395 : Nonempty ℝ := condition188
  have _h396 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact224 («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact226 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact227 : BaireSpace ℝ :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact228 : T1Space ℝ :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact229 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic6 _ _ fact201 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact230 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic6 _ _ fact229 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact231 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic4 _ _ _ fact230 fact220 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact232 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact233 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact208 fact232 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact234 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h413 : Nonempty ℝ := condition188
  have _h414 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic103 _ _ _ _ _ _ _ _ _ _ _ _ _ fact227 fact228 fact231 fact233 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact235 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact236 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact237 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact238 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact239 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact240 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic46 _ _ _ fact237 fact239 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact241 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact242 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact243 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact191 fact193 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact244 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact242 fact243 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact245 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact246 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h435 : Nonempty ℝ := condition188
  have _h436 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact245 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact247 : NormalSpace ℝ :=
  propLogic6 _ _ fact199 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact248 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact249 : PerfectlyNormalSpace ℝ :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact250 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact251 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact252 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact253 : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ fact247 fact250 fact216 fact251 fact252 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact254 : ParacompactSpace ℝ :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact255 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic83 _ _ _ fact254 fact216 («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact256 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact257 : PerfectlyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h458 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic93 _ _ _ fact192 fact249 («conditional_rule.product-indiscrete-perfectly-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact258 : RegularSpace ℝ :=
  propLogic6 _ _ fact202 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact259 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic46 _ _ _ fact258 fact251 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact260 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h465 : Nonempty ℝ := condition188
  have _h466 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact195 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact261 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact262 : SecondCountableTopology ℝ :=
  propLogic6 _ _ fact261 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact263 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic46 _ _ _ fact262 fact252 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact264 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact265 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic4 _ _ _ fact264 fact187 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact266 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic5 _ _ fact265 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact267 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h477 : Nonempty ℝ := condition188
  have _h478 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic101 _ _ _ fact266 («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact268 : ¬(Subsingleton (ℝ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact269 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h483 : Nonempty ℝ := condition188
  have _h484 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact194 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact270 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact194 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact271 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h489 : Nonempty ℝ := condition188
  have _h490 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact270 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact272 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h493 : Nonempty ℝ := condition188
  have _h494 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact244 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact273 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h497 : Nonempty ℝ := condition188
  have _h498 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact233 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact274 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ _ fact238 fact232 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact275 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h503 : Nonempty ℝ := condition188
  have _h504 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact274 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact276 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact277 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h509 : Nonempty ℝ := condition188
  have _h510 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact276 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact278 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact279 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h515 : Nonempty ℝ := condition188
  have _h516 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic49 _ _ _ fact278 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact280 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact187 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact281 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic18 _ _ _ fact207 fact280 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact282 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h523 : Nonempty ℝ := condition188
  have _h524 : Nonempty (WithTopology Bool ⊤) := condition189
  propLogic101 _ _ _ fact281 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact283 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem fact284 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem fact285 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact286 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact287 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact288 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem fact289 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem fact290 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic16 _ _ _ fact289 fact283 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact291 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogic35 _ _ _ fact288 fact290 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact292 : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact291 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact293 : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact289 fact283 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact294 : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogic36 _ _ _ fact288 fact293 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact295 : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact296 : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact297 : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogic5 _ _ fact283 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact298 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTelophase) :=
  propLogic19 _ _ _ fact288 fact297 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact299 : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition300 : Nonempty TopologyByExample.HewittTelophase := by
  have h551 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  exact h551
theorem fact301 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h552 : Nonempty TopologyByExample.HewittTelophase := condition300
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem fact302 : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact303 : LocallyConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact304 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic13 _ _ _ fact295 fact302 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact305 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic5 _ _ fact292 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact306 : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogic105 _ _ _ _ fact304 fact289 fact283 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact307 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic18 _ _ _ fact295 fact297 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact308 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogic35 _ _ _ fact299 fact307 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact309 : T0Space TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem fact310 : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogic106 _ _ _ _ fact295 fact289 fact283 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact311 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic16 _ _ _ fact302 fact296 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact312 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogic5 _ _ fact310 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact313 : ¬(T25Space TopologyByExample.HewittTelophase) :=
  propLogic5 _ _ fact310 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact314 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic18 _ _ _ fact295 fact293 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact315 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact316 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact317 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic36 _ _ _ fact315 fact316 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact318 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact319 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact320 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact319 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact321 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact322 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact323 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact324 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact325 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact326 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic17 _ _ _ fact325 fact317 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact327 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic35 _ _ _ fact323 fact326 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact328 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact329 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic35 _ _ _ fact324 fact328 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact330 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact331 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact332 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact333 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic19 _ _ _ fact324 fact316 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact334 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic8 _ _ _ fact332 fact333 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact335 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic64 _ _ _ fact325 fact316 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition336 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h613 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h613
theorem fact337 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h614 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := condition336
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact338 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic35 _ _ _ fact323 fact317 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact339 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact340 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact320 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact341 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact342 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact320 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact343 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact344 : R1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact345 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic18 _ _ _ fact325 fact316 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact346 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic35 _ _ _ fact331 fact345 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact347 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic13 _ _ _ fact344 fact332 (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact348 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact333 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact349 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic46 _ _ _ fact332 fact343 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact350 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic43 _ _ _ fact332 fact348 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact351 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact352 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition353 : Nonempty TopologyByExample.ContinuumCube := by
  have h644 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h644
theorem fact354 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h645 : Nonempty TopologyByExample.ContinuumCube := condition353
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact355 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact356 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic68 _ _ _ fact354 fact355 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact357 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact358 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic107 _ _ _ fact354 fact357 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact359 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ fact354 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact360 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact361 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact362 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact363 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic93 _ _ _ fact354 fact362 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact364 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic93 _ _ _ fact354 fact361 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact365 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ fact354 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact366 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))))
theorem fact367 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ fact354 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact368 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact369 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h671 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h670 : T2Space TopologyByExample.OpenLongRay := propLogic6 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact368 h671
    exact h670
theorem fact370 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition371 : Nonempty TopologyByExample.OpenLongRay := by
  have h673 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h673
theorem fact372 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h674 : Nonempty TopologyByExample.OpenLongRay := condition371
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact373 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic42 _ _ fact372 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact374 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact375 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ fact373 fact374 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact376 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic32 _ _ fact373 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact377 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic33 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact378 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ fact373 fact377 («conditional_rule.indiscrete-loop-blowup-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact379 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact380 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic93 _ _ _ fact373 fact379 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact381 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact382 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic96 _ _ _ fact373 fact381 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact383 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic35 _ _ _ fact380 fact382 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact384 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h693 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h692 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact368 h693
    exact h692
theorem fact385 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact386 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic39 _ _ _ _ fact384 fact369 fact385 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact387 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ fact373 fact386 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact388 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact369 fact385 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact389 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ fact373 fact388 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact390 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact391 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact392 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact393 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact394 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic41 _ _ _ fact391 fact393 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact395 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ fact373 fact394 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact396 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact377 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact397 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact396 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact398 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact399 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ fact373 fact398 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact400 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic61 _ _ fact373 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact401 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact402 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic61 _ _ fact373 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact403 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic5 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact404 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact405 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact406 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact407 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact408 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic61 _ _ fact373 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact409 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact410 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic38 _ _ fact409 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact411 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic96 _ _ _ fact373 fact410 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact412 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact413 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact369 fact385 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact414 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic93 _ _ _ fact373 fact413 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact415 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact377 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact416 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic93 _ _ _ fact373 fact415 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact417 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact418 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic93 _ _ _ fact373 fact417 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact419 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ _ _ fact369 fact385 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact420 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic93 _ _ _ fact373 fact419 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact421 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact422 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic61 _ _ fact373 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact423 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic61 _ _ fact373 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact424 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact425 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic5 _ _ fact424 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact426 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact427 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition428 : Nonempty TopologyByExample.RudinArcSpace := by
  have h770 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h770
theorem fact429 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h771 : Nonempty TopologyByExample.RudinArcSpace := condition428
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact430 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact431 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact432 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic13 _ _ _ fact430 fact431 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact433 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic14 _ _ _ fact426 fact432 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact434 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic57 _ _ _ fact429 fact433 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact435 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ fact429 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact436 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact437 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact436 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact438 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact426 fact437 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact439 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact438 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact440 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic58 _ _ _ fact429 fact439 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact441 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact442 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact441 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact443 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic60 _ _ _ fact429 fact442 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact444 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact445 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact446 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic58 _ _ _ fact429 fact441 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact447 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact448 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact449 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic9 _ _ _ fact447 fact448 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact450 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic57 _ _ _ fact429 fact449 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact451 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic57 _ _ _ fact429 fact430 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact452 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic58 _ _ _ fact429 fact436 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact453 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact454 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact455 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact431 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact456 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact457 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic16 _ _ _ fact455 fact456 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact458 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact457 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact459 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact460 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic33 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact461 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact435 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact462 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact431 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact463 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact462 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact464 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact447 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact465 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact436 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact466 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact465 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact467 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic60 _ _ _ fact429 fact466 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact468 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact432 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact469 : TopologyByExample.PseudonormalSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ fact447 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact470 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic11 _ _ _ fact427 fact469 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact471 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact470 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact472 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact473 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact472 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact474 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact475 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact472 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact476 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact477 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact476 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact478 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact457 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact479 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact474 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact480 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact481 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact482 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact481 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact483 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact216 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact484 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact481 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact485 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact486 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact192 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact487 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ _ fact486 fact243 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact488 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact489 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact216 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact490 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ fact429 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact491 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic32 _ _ fact429 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact492 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic58 _ _ _ fact429 fact439 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact493 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic60 _ _ _ fact429 fact442 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact494 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact495 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact494 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact496 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic58 _ _ _ fact429 fact441 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact497 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic57 _ _ _ fact429 fact449 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact498 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic57 _ _ _ fact429 fact430 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact499 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic58 _ _ _ fact429 fact436 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact500 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact501 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact500 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact502 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact432 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact503 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic16 _ _ _ fact502 fact490 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact504 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact503 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact505 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact504 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact506 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact491 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact507 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact508 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact462 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact509 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact447 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact510 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic60 _ _ _ fact429 fact466 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact511 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic59 _ _ _ fact429 fact470 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact512 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact513 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact512 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact514 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact515 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact512 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact516 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic61 _ _ fact429 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact517 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact516 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact518 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic5 _ _ fact503 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact519 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact520 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact521 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact522 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact523 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact524 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact523 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact525 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact524 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact526 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.IrregularLattice := TopologyByExample.LocalOrder.irregular
theorem fact527 : TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact526 (fun _ ↦ «conditional_rule.locally-metrizable-implies-locally-pseudometrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact528 : R0Space TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact527 (fun _ ↦ «conditional_rule.locally-pseudometrizable-implies-r0» (X := (TopologyByExample.IrregularLattice)))
theorem fact529 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact523 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact530 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact528 fact529 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact531 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact532 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact533 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact534 : Countable TopologyByExample.IrregularLattice :=
  propLogic14 _ _ _ fact532 fact533 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact535 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic46 _ _ _ fact532 fact533 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact536 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact537 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact538 : TopologyByExample.MetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic9 _ _ _ fact535 fact537 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact539 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact538 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact540 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
theorem fact541 : ¬(ParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact537 fact530 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact542 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic19 _ _ _ fact540 fact541 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact543 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact524 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact544 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.IrregularLattice)))
theorem fact545 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact533 fact543 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact546 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact547 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic10 _ _ _ fact546 fact543 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact548 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact546 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact549 : ¬(LocallyPathConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic4 _ _ _ fact548 fact543 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact550 : ¬(PerfectlyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic5 _ _ fact531 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact551 : T0Space TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact533 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact552 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact553 : T25Space TopologyByExample.IrregularLattice :=
  propLogic6 _ _ fact536 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact554 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic5 _ _ fact529 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact555 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact556 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1002 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h1001 : T2Space TopologyByExample.LongLine := propLogic6 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact555 h1002
    exact h1001
theorem fact557 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact558 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic14 _ _ _ fact556 fact557 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact559 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact560 : ¬(ContractibleSpace TopologyByExample.LongLine) := TopologyByExample.HomotopyMore.longLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition561 : Nonempty TopologyByExample.LongLine := by
  have h1006 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h1006
theorem fact562 : ¬(Subsingleton TopologyByExample.LongLine) :=
  have _h1007 : Nonempty TopologyByExample.LongLine := condition561
  propLogic5 _ _ fact560 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongLine)))
theorem fact563 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLine) :=
  propLogic86 _ _ _ _ fact559 fact556 fact562 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.LongLine)))
theorem fact564 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact565 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact566 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact567 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact568 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1015 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h1014 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact555 h1015
    exact h1014
theorem fact569 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact570 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact571 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact572 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact573 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact574 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact573 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact575 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact574 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact576 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact577 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact556 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact578 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact577 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact579 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogic3 _ _ _ fact570 fact578 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact580 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h1035 : Nonempty TopologyByExample.LongLine := condition561
  propLogic0 _ _ fact577 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact581 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LongLine) :=
  propLogic5 _ _ fact563 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LongLine)))
theorem fact582 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact583 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact584 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact583 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact585 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact584 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact586 : NormalSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact568 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact587 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic16 _ _ _ fact573 fact564 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact588 : RegularSpace TopologyByExample.LongLine :=
  propLogic6 _ _ fact570 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact589 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic18 _ _ _ fact571 fact562 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongLine)))
theorem fact590 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic35 _ _ _ fact577 fact589 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact591 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic43 _ _ _ fact570 fact582 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact592 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic43 _ _ _ fact557 fact562 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLine)))
theorem fact593 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact594 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLine) :=
  propLogic5 _ _ fact591 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.LongLine)))
theorem fact595 : T25Space TopologyByExample.LongLine :=
  propLogic46 _ _ _ fact578 fact588 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact596 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic18 _ _ _ fact571 fact582 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact597 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact598 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact599 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact598 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact600 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact599 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact601 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact602 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1072 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1071 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact601 h1072
    exact h1071
theorem fact603 : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem fact604 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact603 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact605 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact606 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact605 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact607 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact606 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact608 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact609 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact599 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact610 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact611 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact612 : T0Space TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact611 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact613 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ _ fact604 fact612 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact614 : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact598 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact615 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact611 fact609 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact616 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1095 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1094 : T2Space TopologyByExample.OmegaOne := propLogic6 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact601 h1095
    exact h1094
theorem fact617 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact616 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact618 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact611 fact617 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact619 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact618 fact609 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact620 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ _ fact616 fact615 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact621 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact602 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact622 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact606 fact597 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact623 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact604 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact624 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic43 _ _ _ fact604 fact614 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact625 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact610 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact626 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact618 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact627 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact628 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic108 _ _ _ _ fact616 fact618 fact627 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact629 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact628 fact612 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact630 : T25Space TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact613 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact631 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
theorem fact632 : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
theorem fact633 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
theorem fact634 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
theorem fact635 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic35 _ _ _ fact633 fact634 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact636 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
theorem fact637 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
theorem fact638 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact637 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact639 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic5 _ _ fact632 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact640 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic36 _ _ _ fact638 fact639 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact641 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact637 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact642 : PreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact643 : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
theorem fact644 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic6 _ _ fact643 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact645 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact644 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact646 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic18 _ _ _ fact633 fact634 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact647 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact648 : ¬(Subsingleton TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic5 _ _ fact631 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact649 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic19 _ _ _ fact638 fact648 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact650 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic4 _ _ _ fact637 fact632 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact651 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic5 _ _ fact636 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact652 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact651 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact653 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic16 _ _ _ fact643 fact632 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact654 : ¬(R0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic4 _ _ _ fact637 fact639 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact655 : ¬(RegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic5 _ _ fact654 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact656 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
theorem fact657 : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition658 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := by
  have h1156 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nonempty
  exact h1156
theorem fact659 : ¬(T1Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  have _h1157 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := condition658
  propLogic5 _ _ fact650 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact660 : ¬(T2Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic5 _ _ fact659 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact661 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic5 _ _ fact659 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact662 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic43 _ _ _ fact641 fact648 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact663 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic5 _ _ fact649 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact664 : ¬(T25Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic5 _ _ fact660 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact665 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact666 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact667 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact666 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact668 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact667 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact669 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic109 _ _ _ fact665 fact668 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition670 : Nonempty TopologyByExample.InterlockingInterval := by
  have h1176 : Nonempty TopologyByExample.InterlockingInterval := inferInstance
  exact h1176
theorem fact671 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1177 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact672 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact673 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact674 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact673 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact675 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic36 _ _ _ fact672 fact674 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact676 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic20 _ _ fact675 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact677 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1186 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact678 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact679 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic33 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact680 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic0 _ _ fact679 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))))
theorem fact681 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1195 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact682 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1198 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.InterlockingInterval)))
theorem fact683 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic33 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact684 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic5 _ _ fact667 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact685 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic69 _ _ fact684 («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact686 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact687 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic66 _ _ _ fact686 fact669 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact688 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact689 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic21 _ _ fact688 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact690 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic6 _ _ fact686 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact691 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic21 _ _ fact690 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact692 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1217 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact693 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic33 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact694 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic33 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact695 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic33 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact696 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1226 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact697 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1229 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact698 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact666 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact699 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic20 _ _ fact698 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.InterlockingInterval)))
theorem fact700 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic33 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact701 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic20 _ _ fact666 («conditional_rule.open-extension-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact702 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1240 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact703 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1243 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact704 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1246 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact705 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1249 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact706 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1252 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.InterlockingInterval)))
theorem fact707 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1255 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.InterlockingInterval)))
theorem fact708 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1258 : Nonempty TopologyByExample.InterlockingInterval := condition670
  propLogic30 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.InterlockingInterval)))
theorem fact709 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact710 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact711 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic33 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact712 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic0 _ _ fact711 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))))
theorem fact713 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic33 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact714 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic20 _ _ fact547 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact715 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))) :=
  propLogic20 _ _ fact714 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact716 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic33 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact717 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic21 _ _ fact533 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact718 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic21 _ _ fact717 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact719 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic33 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact720 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic21 _ _ fact551 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact721 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic21 _ _ fact720 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact722 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact723 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact724 : TopologyByExample.ArcConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact722 fact723 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact725 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact726 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact725 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact727 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact728 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1296 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1296
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1296
    exact (not_subsingleton X))
theorem fact729 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic35 _ _ _ fact727 fact728 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact730 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic16 _ _ _ fact726 fact729 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition731 : Nonempty TopologyByExample.WarsawCircle := by
  have h1299 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition732 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h1302 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1302
  have h1301 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1302
    exact (inferInstance))
  exact h1301
theorem fact733 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1300 : Nonempty TopologyByExample.WarsawCircle := condition731
  have _h1303 : Nonempty (WithTopology (ℝ) ⊤) := condition732
  propLogic72 _ _ _ fact730 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact734 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic109 _ _ _ fact724 fact733 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact735 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact736 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact735 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact737 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact736 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact738 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact737 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact739 : CompletelyNormalSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  have _h1314 : Nonempty (WithTopology (ℝ) ⊤) := condition732
  propLogic57 _ _ _ fact727 fact738 («conditional_rule.product-indiscrete-completely-normal» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact740 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic21 _ _ fact739 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition741 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := by
  have h1319 : Nonempty TopologyByExample.WarsawCircle := condition731
  let : Nonempty TopologyByExample.WarsawCircle := h1319
  have h1320 : Nonempty (WithTopology (ℝ) ⊤) := condition732
  let : Nonempty (WithTopology (ℝ) ⊤) := h1320
  have h1318 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  exact h1318
theorem fact742 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1321 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition741
  propLogic30 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact743 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact744 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic33 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact745 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact746 : ¬(LocallyConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1329 : Nonempty TopologyByExample.WarsawCircle := condition731
  have _h1330 : Nonempty (WithTopology (ℝ) ⊤) := condition732
  propLogic75 _ _ _ fact745 («conditional_rule.product-locally-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact747 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic20 _ _ fact746 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact748 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ fact745 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact749 : ¬(LocallyPathConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1337 : Nonempty TopologyByExample.WarsawCircle := condition731
  have _h1338 : Nonempty (WithTopology (ℝ) ⊤) := condition732
  propLogic75 _ _ _ fact748 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact750 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic20 _ _ fact749 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact751 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic33 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact752 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic33 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact753 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1346 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition741
  propLogic30 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact754 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1349 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition741
  propLogic30 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact755 : Countable ℚ := inferInstance
theorem fact756 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact757 : T2Space ℚ :=
  propLogic6 _ _ fact756 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact758 : T1Space ℚ :=
  propLogic0 _ _ fact757 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact759 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic13 _ _ _ fact755 fact758 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition760 : Nonempty ℚ := by
  have h1358 : Nonempty ℚ := inferInstance
  exact h1358
theorem fact761 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1359 : Nonempty ℚ := condition760
  propLogic32 _ _ fact759 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (ℚ)))
theorem fact762 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1362 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℚ)))
theorem fact763 : PerfectlyNormalSpace ℚ :=
  propLogic6 _ _ fact756 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact764 : CompletelyNormalSpace ℚ :=
  propLogic0 _ _ fact763 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact765 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic34 _ _ fact764 («conditional_rule.open-extension-completely-normal» (X := (ℚ)))
theorem fact766 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1371 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
theorem fact767 : PreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic33 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
theorem fact768 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1376 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
theorem fact769 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1379 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℚ)))
theorem fact770 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic33 _ («conditional_rule.open-extension-has-closed-point» (X := (ℚ)))
theorem fact771 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact772 : CompletelyRegularSpace ℚ :=
  propLogic6 _ _ fact771 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact773 : ZeroDimensionalSpace ℚ :=
  propLogic46 _ _ _ fact755 fact772 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact774 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact756 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact775 : SecondCountableTopology ℚ :=
  propLogic13 _ _ _ fact755 fact774 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact776 : TopologyByExample.EmbeddableInRealLine ℚ :=
  propLogic78 _ _ _ _ fact773 fact775 fact758 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℚ)))
theorem fact777 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ _ fact776 fact759 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (ℚ)))
theorem fact778 : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic110 _ _ fact777 («conditional_rule.open-extension-dispersion-point» (X := (ℚ)))
theorem fact779 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic0 _ _ fact755 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact780 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact781 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact782 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic43 _ _ _ fact779 fact781 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact783 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic71 _ _ _ fact782 («conditional_rule.open-extension-locally-arc-connected» (X := (ℚ)))
theorem fact784 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact785 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic1 _ _ fact784 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact786 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic10 _ _ _ fact773 fact785 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem fact787 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic31 _ _ fact786 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
theorem fact788 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic4 _ _ _ fact757 fact782 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact789 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic31 _ _ fact788 («conditional_rule.open-extension-locally-path-connected» (X := (ℚ)))
theorem fact790 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1418 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
theorem fact791 : NormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic33 _ («conditional_rule.open-extension-normal» (X := (ℚ)))
theorem fact792 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic33 _ («conditional_rule.open-extension-path-connected» (X := (ℚ)))
theorem fact793 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1425 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℚ)))
theorem fact794 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1428 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-regular» (X := (ℚ)))
theorem fact795 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact796 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic77 _ _ _ fact795 fact771 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact797 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic31 _ _ fact796 («conditional_rule.open-extension-scattered» (X := (ℚ)))
theorem fact798 : T0Space ℚ :=
  propLogic0 _ _ fact758 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact799 : T0Space (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic34 _ _ fact798 («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem fact800 : ¬(T1Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1439 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact801 : ¬(T2Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1442 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem fact802 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1445 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℚ)))
theorem fact803 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1448 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
theorem fact804 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1451 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
theorem fact805 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic33 _ («conditional_rule.open-extension-ultraconnected» (X := (ℚ)))
theorem fact806 : ¬(T25Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1456 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-urysohn» (X := (ℚ)))
theorem fact807 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1459 : Nonempty ℚ := condition760
  propLogic30 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
theorem fact808 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem fact809 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OverlappingInterval) := TopologyByExample.IsolatedMore.overlapping
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition810 : Nonempty TopologyByExample.OverlappingInterval := by
  have h1463 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  exact h1463
theorem fact811 : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  have _h1464 : Nonempty TopologyByExample.OverlappingInterval := condition810
  propLogic5 _ _ fact809 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact812 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic64 _ _ _ fact808 fact811 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact813 : CompactSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instCompactSpace
theorem fact814 : ¬(R0Space TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_r0Space
theorem fact815 : ¬(RegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact814 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact816 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact817 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact816 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact818 : PreirreducibleSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instPreirreducibleSpace
theorem fact819 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
theorem fact820 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact819 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact821 : ¬(CompletelyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic36 _ _ _ fact818 fact820 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact822 : ¬(CompletelyRegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact823 : TopologyByExample.FixedPointProperty TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.fixedPointProperty
theorem fact824 : PreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic0 _ _ fact823 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact825 : ¬(Countable TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_countable
theorem fact826 : CountablyCompactSpace TopologyByExample.OverlappingInterval :=
  propLogic6 _ _ fact813 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact827 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic6 _ _ fact826 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact828 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic0 _ _ fact827 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact829 : SecondCountableTopology TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instSecondCountableTopology
theorem fact830 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OverlappingInterval) :=
  propLogic4 _ _ _ fact829 fact825 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact831 : ¬(DiscreteTopology TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact830 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.OverlappingInterval)))
theorem fact832 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic6 _ _ fact818 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact833 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogic19 _ _ _ fact832 fact811 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact834 : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
theorem fact835 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h1496 : Nonempty TopologyByExample.OverlappingInterval := condition810
  propLogic3 _ _ _ fact813 fact834 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact836 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact812 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact837 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
theorem fact838 : LocallyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic6 _ _ fact818 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact839 : LocallyPathConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic6 _ _ fact837 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact840 : ¬(NormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic35 _ _ _ fact832 fact819 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact841 : ParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic6 _ _ fact813 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact842 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic6 _ _ fact808 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact843 : ¬(PerfectlyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact814 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact844 : ¬(T1Space TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact814 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact845 : ¬(T2Space TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact844 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact846 : ¬(TotallyDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact844 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact847 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact844 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact848 : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact845 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact849 : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogic5 _ _ fact845 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact850 : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic18 _ _ _ fact838 fact843 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem fact851 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact852 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact853 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic5 _ _ fact852 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact854 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic10 _ _ _ fact851 fact853 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact855 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact854 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact856 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic31 _ _ fact855 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact857 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact858 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic5 _ _ fact857 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact859 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic38 _ _ fact858 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact860 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact859 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact861 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact862 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic38 _ _ fact857 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact863 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact864 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact851 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact865 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact864 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact866 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic9 _ _ _ fact863 fact865 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact867 : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact866 (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact868 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic33 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact869 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic38 _ _ fact852 («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact870 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic26 _ _ fact855 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact871 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact870 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact872 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact864 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact873 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ _ fact866 fact872 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact874 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic110 _ _ fact873 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact875 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic33 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact876 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact877 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact876 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact878 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic4 _ _ _ fact877 fact871 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact879 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact878 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact880 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact881 : LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic42 _ _ fact880 («conditional_rule.pathless-cone-locally-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact882 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic5 _ _ fact852 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact883 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic26 _ _ fact882 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact884 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic5 _ _ fact882 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact885 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic31 _ _ fact884 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact886 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact882 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact887 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ _ fact864 fact886 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact888 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic15 _ _ _ fact863 fact887 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact889 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic38 _ _ fact888 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact890 : TopologyByExample.PseudonormalSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic6 _ _ fact863 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact891 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic11 _ _ _ fact864 fact890 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact892 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic110 _ _ fact891 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact893 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic5 _ _ fact889 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact894 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic111 _ _ _ _ fact868 fact881 fact893 (fun _ _ _ ↦ «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact895 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic110 _ _ fact872 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact896 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic110 _ _ fact864 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact897 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact851 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact898 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic18 _ _ _ fact868 fact871 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact899 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic5 _ _ fact898 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact900 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic46 _ _ _ fact872 fact891 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact901 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic110 _ _ fact900 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact902 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic18 _ _ _ fact881 fact859 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact903 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact904 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact903 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact905 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact906 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact907 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact906 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact908 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic86 _ _ _ _ fact904 fact905 fact907 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact909 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact908 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact910 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic112 _ _ fact909 fact909 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact911 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact912 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1630 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1629 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact911 h1630
    exact h1629
theorem fact913 : CompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact912 fact912 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact914 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicHilbertCube) := TopologyByExample.CozeroMore.not_lex_cube
theorem fact915 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact914 (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact916 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact917 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact915 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact918 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact919 : ¬(CompletelyNormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic114 _ _ _ _ _ fact915 fact904 fact916 fact918 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact920 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1645 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1644 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic6 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact911 h1645
    exact h1644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact921 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1646 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1643 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic6 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact920 h1646
    exact h1643
theorem fact922 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ fact912 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact923 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic9 _ _ _ fact921 fact922 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact924 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic9 _ _ _ fact923 fact922 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact925 : CompletelyRegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact924 fact924 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact926 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact927 : PreconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact926 fact926 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact928 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ fact912 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact929 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ fact928 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact930 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact929 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact931 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic115 _ _ _ fact912 fact930 («conditional_rule.product-countably-metacompact-compact-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact932 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact904 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact933 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ _ fact924 fact932 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact934 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact933 fact933 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact935 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic9 _ _ _ fact928 fact923 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact936 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic116 _ _ _ _ fact926 fact904 fact909 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact937 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic18 _ _ _ fact905 fact915 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact938 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic117 _ _ _ _ fact921 fact922 fact937 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition939 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1677 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1677
theorem fact940 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1678 : Nonempty TopologyByExample.LexicographicHilbertCube := condition939
  have _h1679 : Nonempty TopologyByExample.LexicographicHilbertCube := condition939
  propLogic118 _ _ _ _ _ _ _ fact935 fact904 fact936 fact938 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact941 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic5 _ _ fact910 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact942 : LocallyConnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact905 fact905 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact943 : T2Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact921 fact921 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact944 : NormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic3 _ _ _ fact913 fact943 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact945 : RegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact923 fact923 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact946 : T0Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact932 fact932 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact947 : T1Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact904 fact904 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact948 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact903 fact903 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact949 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic46 _ _ _ fact932 fact923 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact950 : T25Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic113 _ _ fact949 fact949 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact951 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem fact952 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact953 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact954 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact952 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact955 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact953 fact954 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact956 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact953 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact957 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact958 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact953 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact959 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic9 _ _ _ fact958 fact954 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact960 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact961 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact962 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact961 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact963 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact964 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact963 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact965 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem fact966 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact953 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact967 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact966 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact968 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact969 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact968 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition970 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h1726 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h1726
theorem fact971 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h1727 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition970
  propLogic0 _ _ fact969 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact972 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact973 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact951 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact974 : ¬(LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact963 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact975 : ¬(IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact974 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact976 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact974 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact977 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact953 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact978 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ _ fact952 fact977 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact979 : ParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact953 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact980 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact951 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact981 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic36 _ _ _ fact968 fact980 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact982 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact972 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact983 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic35 _ _ _ fact969 fact982 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact984 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact985 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic43 _ _ _ fact959 fact975 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact986 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact969 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact987 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact982 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact988 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ fact967 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact989 : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic65 _ _ _ _ fact984 fact969 fact965 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact990 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1763 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1763
  have h1764 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1763
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1764
  have h1765 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1765
  have h1766 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1766
  have h1767 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1763
    let h_nonempty := h1764
    let h_no_bot := h1765
    let h_countable := h1766
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1763
    let h_nonempty := h1764
    let h_no_bot := h1765
    let h_countable := h1766
    let h_countable_coinitial := h1767
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact991 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact990 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact992 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact993 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact992 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact994 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact992 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact995 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact996 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1779 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1779
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1779
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact997 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ _ fact995 fact996 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact998 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic18 _ _ _ fact994 fact997 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact999 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact998 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1000 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact992 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1001 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1000 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1002 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1003 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1790 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1790
  have h1791 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1790
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1791
  have h1792 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1792
  have h1793 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1793
  have h1794 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1790
    let h_nonempty := h1791
    let h_no_bot := h1792
    let h_countable := h1793
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1790
    let h_nonempty := h1791
    let h_no_bot := h1792
    let h_countable := h1793
    let h_countable_coinitial := h1794
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1004 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1003 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1005 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact1006 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic119 _ _ _ fact1005 fact996 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact1007 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35 _ _ _ fact1006 fact996 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1008 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact992 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1009 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1008 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1010 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact993 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1011 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1004 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1012 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact1004 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1013 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h1812 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h1812
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h1812
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
theorem fact1014 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic6 _ _ fact994 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1015 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic18 _ _ _ fact1009 fact1012 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1016 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1017 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1018 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic8 _ _ _ fact1016 fact1017 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1019 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1020 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact1019 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1021 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1020 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1022 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1021 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1023 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1024 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1016 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1025 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1024 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1026 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic9 _ _ _ fact1023 fact1025 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1027 : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1028 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1029 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1028 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1030 : ¬(Subsingleton TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact1029 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1031 : ¬(PreconnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic120 _ _ _ _ fact1024 fact1027 fact1030 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1032 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1033 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic36 _ _ _ fact1023 fact1032 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1034 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1024 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1035 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ _ fact1026 fact1034 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1036 : Nonempty TopologyByExample.RudinDowker.Space := by
  have h1844 : Nonempty TopologyByExample.RudinDowker.Space := inferInstance
  exact h1844
theorem fact1037 : TopologyByExample.HasClosedPoint TopologyByExample.RudinDowker.Space :=
  have _h1845 : Nonempty TopologyByExample.RudinDowker.Space := condition1036
  propLogic0 _ _ fact1024 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1038 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1039 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ _ fact1038 fact1024 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1040 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ fact1039 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1041 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic4 _ _ _ fact1040 fact1029 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1042 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1041 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1043 : TopologyByExample.PseudonormalSpace TopologyByExample.RudinDowker.Space :=
  propLogic6 _ _ fact1023 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1044 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic11 _ _ _ fact1024 fact1043 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1045 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic13 _ _ _ fact1038 fact1044 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1046 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic8 _ _ _ fact1045 fact1020 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1047 : ¬(ParacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact1032 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1048 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic5 _ _ fact1031 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1049 : TotallySeparatedSpace TopologyByExample.RudinDowker.Space :=
  propLogic11 _ _ _ fact1045 fact1034 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1050 : TotallyDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1049 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1051 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic46 _ _ _ fact1034 fact1044 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1052 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact1053 : T2Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1052 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact1054 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact1055 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic8 _ _ _ fact1053 fact1054 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1056 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact1057 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact1058 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic19 _ _ _ fact1056 fact1057 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1059 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1058 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact1060 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1054 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1061 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact1062 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact1063 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact1062 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1064 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1057 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1065 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1052 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact1066 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic10 _ _ _ fact1056 fact1064 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1067 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1052 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1068 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic10 _ _ _ fact1067 fact1064 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1069 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact1068 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1070 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact1063 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1071 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact1060 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1072 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact1061 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact1073 : T0Space TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact1056 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact1074 : T1Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1053 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact1075 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact1067 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1076 : T25Space TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact1052 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact1077 : ¬(CompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic121 _ _ _ fact597 («conditional_rule.sum-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1078 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact196 («conditional_rule.sum-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1079 : CompletelyRegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact204 fact604 («conditional_rule.sum-completely-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1080 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact485 fact608 («conditional_rule.sum-countably-metacompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1081 : ¬(DiscreteTopology ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact232 («conditional_rule.sum-discrete» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1082 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact224 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1083 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact245 («conditional_rule.sum-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1084 : NormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact488 fact621 («conditional_rule.sum-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1085 : ¬(ParacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic121 _ _ _ fact622 («conditional_rule.sum-paracompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1086 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic121 _ _ _ fact598 («conditional_rule.sum-perfectly-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1087 : RegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact251 fact623 («conditional_rule.sum-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1088 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact194 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1089 : ¬(T1Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact270 («conditional_rule.sum-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1090 : ¬(T2Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact244 («conditional_rule.sum-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1091 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact233 («conditional_rule.sum-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1092 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact274 («conditional_rule.sum-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1093 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact276 («conditional_rule.sum-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1094 : ¬(T25Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic122 _ _ _ fact278 («conditional_rule.sum-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1095 : ZeroDimensionalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact203 fact628 («conditional_rule.sum-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1096 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact727 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1097 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1096 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1098 : CompletelyNormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic123 _ _ _ fact1097 fact568 («conditional_rule.sum-completely-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1099 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact727 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact1100 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1099 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1101 : CompletelyRegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic123 _ _ _ fact1100 fact570 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1102 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact727 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1103 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact1102 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1104 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic19 _ _ _ fact1103 fact728 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1105 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic122 _ _ _ fact1104 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1106 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic123 _ _ _ fact725 fact583 («conditional_rule.sum-locally-arc-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1107 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact726 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1108 : LocallyConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic123 _ _ _ fact1107 fact585 («conditional_rule.sum-locally-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1109 : LocallyPathConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic123 _ _ _ fact726 fact584 («conditional_rule.sum-locally-path-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1110 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact727 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1111 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact1110 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1112 : NormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic123 _ _ _ fact1111 fact586 («conditional_rule.sum-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1113 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic6 _ _ fact1100 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1114 : RegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic123 _ _ _ fact1113 fact588 («conditional_rule.sum-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1115 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic18 _ _ _ fact727 fact728 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1116 : ¬(T0Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic122 _ _ _ fact1115 («conditional_rule.sum-t0» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1117 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact1115 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact1118 : ¬(T1Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic122 _ _ _ fact1117 («conditional_rule.sum-t1» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1119 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic18 _ _ _ fact1102 fact728 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1120 : ¬(T2Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic122 _ _ _ fact1119 («conditional_rule.sum-t2» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1121 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic5 _ _ fact1119 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact1122 : ¬(T25Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic122 _ _ _ fact1121 («conditional_rule.sum-urysohn» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1123 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1124 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact1125 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic43 _ _ _ fact1123 fact1124 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1126 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic38 _ _ fact1125 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1127 : ¬(CompletelyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic75 _ _ _ fact1126 («conditional_rule.sum-completely-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1128 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact1129 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1130 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic40 _ _ _ _ fact1128 fact1129 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1131 : CompletelyRegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1130 fact39 («conditional_rule.sum-completely-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1132 : ¬(TopologyByExample.CountablyMetacompactSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic72 _ _ _ fact40 («conditional_rule.sum-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1133 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1134 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic6 _ _ fact1133 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1135 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic34 _ _ fact1134 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1136 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic3 _ _ _ fact1130 fact1135 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1137 : TopologyByExample.FunctionallyHausdorffSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1136 fact44 («conditional_rule.sum-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1138 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic40 _ _ _ _ fact1128 fact1129 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1139 : NormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1138 fact45 («conditional_rule.sum-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1140 : ¬(PerfectlyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic72 _ _ _ fact46 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1141 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic40 _ _ _ _ fact1128 fact1129 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1142 : RegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1141 fact47 («conditional_rule.sum-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1143 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic34 _ _ fact1133 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1144 : TopologyByExample.ScatteredSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1143 fact42 («conditional_rule.sum-scattered» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1145 : T0Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1135 fact43 («conditional_rule.sum-t0» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1146 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact1128 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1147 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic34 _ _ fact1146 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1148 : T1Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1147 fact49 («conditional_rule.sum-t1» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1149 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic44 _ _ _ fact1128 fact1129 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1150 : T2Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1149 fact48 («conditional_rule.sum-t2» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1151 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic13 _ _ _ fact1143 fact1147 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1152 : TotallyDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1151 fact50 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1153 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic6 _ _ fact1151 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1154 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1153 fact51 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1155 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1156 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic125 _ _ _ fact1155 fact1129 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1157 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic11 _ _ _ fact1156 fact1135 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1158 : TotallySeparatedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1157 fact52 («conditional_rule.sum-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1159 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic47 _ _ _ fact1128 fact1129 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1160 : T25Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic124 _ _ _ fact1159 fact53 («conditional_rule.sum-urysohn» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1161 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_semiregularSpace
theorem fact1162 : ¬(RegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1161 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1163 : ¬(CompletelyRegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1164 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1165 : ¬(T25Space TopologyByExample.TwoLimitSequence) :=
  propLogic5 _ _ fact1164 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1166 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1165 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1167 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1168 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1169 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact1168 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1170 : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
theorem fact1171 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1170 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1172 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic5 _ _ fact1164 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1173 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact1174 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact735 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1175 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1174 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1176 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact1177 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1176 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1178 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem fact1179 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact1173 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1180 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact1179 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1181 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1182 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact745 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1183 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact736 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact1184 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1183 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact1185 : T2Space TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact736 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact1186 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact1187 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h2104 : Nonempty TopologyByExample.WarsawCircle := condition731
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1188 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact722 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1189 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h2110 : Nonempty TopologyByExample.WarsawCircle := condition731
  propLogic18 _ _ _ fact1173 fact1178 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1190 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic99 _ _ _ _ fact1188 fact748 fact1189 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
theorem fact1191 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact748 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1192 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact748 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1193 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ fact1173 fact1185 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1194 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact1173 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1195 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact736 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1196 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h2125 : Nonempty TopologyByExample.WarsawCircle := condition731
  propLogic5 _ _ fact1178 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1197 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic17 _ _ _ fact722 fact1196 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1198 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic43 _ _ _ fact1175 fact1191 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1199 : T0Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact1200 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic18 _ _ _ fact1177 fact1182 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1201 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic43 _ _ _ fact1188 fact1196 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1202 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ fact1200 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1203 : T25Space TopologyByExample.WarsawCircle :=
  propLogic6 _ _ fact1184 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact1204 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic18 _ _ _ fact1177 fact1191 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared01
