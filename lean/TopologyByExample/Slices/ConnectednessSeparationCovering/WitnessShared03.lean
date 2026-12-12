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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonCovering
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OverlappingIntervalArcs
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : T2Space TopologyByExample.Balogh.Arcs := inferInstance
theorem fact1 : PreconnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact2 : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact4 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic6 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact5 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem fact6 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact7 : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic22 _ _ _ fact0 fact6 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact8 : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact10 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact11 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact12 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact13 : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact14 : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact15 : T1Space TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact16 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact17 : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic8 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact18 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact19 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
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
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact25 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic6 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact26 : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact27 : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact28 : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact29 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogic9 _ _ _ fact25 fact19 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact30 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic37 _ _ _ fact17 fact24 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact31 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic12 _ _ _ fact1 fact19 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact32 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic10 _ _ _ fact2 fact19 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact33 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact34 : T25Space TopologyByExample.Balogh.Arcs :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact35 : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic12 _ _ _ fact26 fact10 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact36 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact37 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact38 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact39 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic143 _ _ _ _ fact36 fact37 fact38 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact40 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact41 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact42 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic18 _ _ _ fact38 fact41 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact43 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact44 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact45 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact46 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic18 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact47 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact48 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact49 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact36 fact48 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact50 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact51 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact52 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact53 : NormalSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact36 fact52 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact54 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact55 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic8 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact56 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact57 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact58 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact59 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact60 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact61 : T25Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact62 : T2Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact63 : T1Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition64 : Nonempty TopologyByExample.Butterfly := by
  have h102 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h102
theorem fact65 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h103 : Nonempty TopologyByExample.Butterfly := condition64
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact66 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact67 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic7 _ _ fact45 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact68 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact69 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact70 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact36 fact52 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact71 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact38 fact41 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact72 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact54 fact67 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact73 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact53 fact72 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact74 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact75 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact56 fact41 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact76 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact68 fact41 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact77 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact56 fact67 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact79 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact80 : ¬(Subsingleton Bool) :=
  have h137 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h137
  (by
    let X := Bool
    let h_nontrivial := h137
    exact (not_subsingleton X))
theorem fact81 : ¬(PreconnectedSpace Bool) :=
  propLogic30 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact82 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact83 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic41 _ _ fact82 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact84 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact85 : Finite Bool :=
  have h145 : Finite Bool := inferInstance
  let : Finite Bool := h145
  (by
    let X := Bool
    let h_finite := h145
    exact (inferInstance))
theorem fact86 : CompactSpace Bool :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact87 : CompactSpace (ℕ → Bool) :=
  propLogic86 _ _ fact86 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact88 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact89 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h149 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h148 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact88 h149
    exact h148
theorem fact90 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact91 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact92 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic86 _ _ fact91 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact93 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic41 _ _ fact81 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact94 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic144 _ _ fact86 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact95 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact96 : T2Space Bool :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact97 : T2Space (ℕ → Bool) :=
  propLogic86 _ _ fact96 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact98 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact94 fact97 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact99 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact100 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic113 _ _ fact80 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact101 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact102 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact103 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact104 : FirstCountableTopology (ℕ → Bool) :=
  propLogic86 _ _ fact103 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact105 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact106 : TotallySeparatedSpace Bool :=
  propLogic42 _ _ _ fact105 fact81 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact107 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact108 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic86 _ _ fact107 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact109 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact110 : T0Space Bool :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition111 : Nonempty Bool := by
  have h191 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h191
  have h190 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h191
    exact (inferInstance))
  exact h190
theorem fact112 : TopologyByExample.HasClosedPoint Bool :=
  have _h192 : Nonempty Bool := condition111
  propLogic3 _ _ _ fact86 fact110 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact113 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic109 _ _ fact112 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact114 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic11 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact115 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic28 _ _ fact114 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact116 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic137 _ _ _ fact82 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact117 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact118 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic145 _ _ _ fact81 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact119 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic86 _ _ fact95 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact120 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact121 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact122 : RegularSpace Bool :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact123 : RegularSpace (ℕ → Bool) :=
  propLogic86 _ _ fact122 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact124 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic113 _ _ fact80 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact125 : SecondCountableTopology (ℕ → Bool) :=
  propLogic86 _ _ fact102 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact126 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact127 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic41 _ _ fact126 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact128 : T0Space (ℕ → Bool) :=
  propLogic86 _ _ fact110 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact129 : T1Space Bool :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact130 : T1Space (ℕ → Bool) :=
  propLogic86 _ _ fact129 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact131 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact132 : TotallyDisconnectedSpace Bool :=
  propLogic43 _ _ _ _ fact86 fact101 fact131 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact133 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic86 _ _ fact132 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact134 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact135 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic86 _ _ fact134 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact136 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic86 _ _ fact106 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact137 : T25Space Bool :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact138 : T25Space (ℕ → Bool) :=
  propLogic86 _ _ fact137 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact139 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact140 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic86 _ _ fact139 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact141 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact142 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact143 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact144 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact145 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact146 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact147 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact148 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact149 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact150 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic8 _ _ _ fact147 fact149 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact151 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact152 : R0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact153 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic8 _ _ _ fact150 fact152 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact154 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact155 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact156 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact157 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic18 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact158 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact159 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact160 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CompleteErdos)))
theorem fact161 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
theorem fact162 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic22 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact163 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact164 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact165 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact166 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact167 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic55 _ _ _ fact144 fact155 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition168 : Nonempty TopologyByExample.CompleteErdos := by
  have h295 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h295
theorem fact169 : ¬(Subsingleton TopologyByExample.CompleteErdos) :=
  have _h296 : Nonempty TopologyByExample.CompleteErdos := condition168
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompleteErdos)))
theorem fact170 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic55 _ _ _ fact160 fact169 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CompleteErdos)))
theorem fact171 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact172 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact173 : T25Space TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact174 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact175 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact176 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact177 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact178 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact179 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic30 _ _ _ fact175 fact178 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact180 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact181 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact182 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact174 fact176 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact183 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic23 _ _ _ fact181 fact182 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact184 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact180 fact183 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact185 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact186 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact185 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact187 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact183 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact188 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact189 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact190 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic20 _ _ _ fact180 fact176 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact191 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic35 _ _ _ _ fact188 fact189 fact190 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact192 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact193 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic146 _ _ _ _ fact180 fact174 fact176 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact194 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact195 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic30 _ _ _ fact181 fact178 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact196 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition197 : Nonempty TopologyByExample.DispersionCantorChain := by
  have h342 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  exact h342
theorem fact198 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h343 : Nonempty TopologyByExample.DispersionCantorChain := condition197
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact199 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact200 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact201 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact175 fact194 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact202 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic147 _ _ _ _ fact196 fact175 fact199 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact203 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic33 _ _ _ fact196 fact174 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact204 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic20 _ _ _ fact203 fact194 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact205 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic58 _ _ _ _ fact174 fact199 fact182 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact206 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact207 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact180 fact183 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact208 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact209 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact210 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact211 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact212 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact192 fact200 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact213 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact214 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact215 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic6 _ _ _ fact213 fact214 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact216 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact217 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact218 : T0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact219 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact220 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact221 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogic30 _ _ _ fact219 fact220 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact222 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogic18 _ _ _ fact218 fact221 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact223 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic9 _ _ _ fact216 fact222 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact224 : ¬(CompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact225 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact226 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact225 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact227 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact226 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact228 : R0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact229 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact230 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact231 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact232 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic10 _ _ _ fact228 fact231 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact233 : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic23 _ _ _ fact219 fact232 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact234 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact233 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact235 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact236 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
theorem fact237 : ¬(DiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty TopologyByExample.HewittCondensedComb := by
  have h410 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h410
theorem fact239 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h411 : Nonempty TopologyByExample.HewittCondensedComb := condition238
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact240 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic37 _ _ _ fact214 fact220 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact241 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedComb) :=
  propLogic30 _ _ _ fact217 fact240 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact242 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact243 : ¬(ParacompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic22 _ _ _ fact213 fact233 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact244 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact245 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ _ fact215 fact220 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact246 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact240 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact247 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact248 : T25Space TopologyByExample.HewittCondensedComb :=
  propLogic33 _ _ _ fact218 fact216 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact249 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic37 _ _ _ fact218 fact247 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact250 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact251 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition252 : Nonempty TopologyByExample.IntegerBroom := by
  have h435 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h435
theorem fact253 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h436 : Nonempty TopologyByExample.IntegerBroom := condition252
  propLogic3 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact254 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic15 _ _ fact253 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact255 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic112 _ _ _ fact253 fact250 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact256 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact257 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic134 _ _ _ fact253 fact256 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact258 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact259 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact258 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact260 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact261 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic134 _ _ _ fact253 fact260 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact262 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact263 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact264 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact265 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic112 _ _ _ fact253 fact264 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact266 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact267 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact268 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact269 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic112 _ _ _ fact253 fact268 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact270 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact271 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic126 _ _ _ fact253 fact270 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact272 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic124 _ _ _ fact253 fact259 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact273 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic22 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact274 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact275 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact276 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic16 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact277 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact278 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact279 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic124 _ _ _ fact253 fact278 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact280 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact281 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic126 _ _ _ fact253 fact280 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact282 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact283 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic126 _ _ _ fact253 fact282 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact284 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic50 _ _ fact253 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact285 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact286 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact287 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact288 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact289 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition290 : Nonempty TopologyByExample.WarsawCircle := by
  have h501 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h501
theorem fact291 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h502 : Nonempty TopologyByExample.WarsawCircle := condition290
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact292 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic15 _ _ fact291 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact293 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact294 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic112 _ _ _ fact291 fact293 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact295 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact296 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact297 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic112 _ _ _ fact291 fact296 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact298 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact299 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact300 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ _ fact298 fact299 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact301 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic112 _ _ _ fact291 fact300 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact302 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact303 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact304 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic112 _ _ _ fact291 fact303 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact305 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact306 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact307 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact308 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic112 _ _ _ fact291 fact307 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact309 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic50 _ _ fact291 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact310 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact311 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact312 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact313 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic7 _ _ fact312 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact314 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact315 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact316 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic124 _ _ _ fact291 fact315 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact317 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ fact293 fact288 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact318 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic126 _ _ _ fact291 fact317 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact319 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact320 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic126 _ _ _ fact291 fact319 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact321 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic126 _ _ _ fact291 fact298 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact322 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic16 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact323 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact324 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h565 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h564 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact323 h565
    exact h564
theorem fact325 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition326 : Nonempty TopologyByExample.OpenLongRay := by
  have h567 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h567
theorem fact327 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h568 : Nonempty TopologyByExample.OpenLongRay := condition326
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact328 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ fact327 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact329 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact330 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h574 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h573 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact329 h574
    exact h573
theorem fact331 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition332 : Nonempty TopologyByExample.LongLine := by
  have h576 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h576
theorem fact333 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h577 : Nonempty TopologyByExample.LongLine := condition332
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact334 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact335 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact336 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic6 _ _ _ fact330 fact335 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact337 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic103 _ _ _ _ _ fact328 fact333 fact334 fact336 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact338 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact322 fact337 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact339 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic15 _ _ fact322 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact340 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact341 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic100 _ _ _ _ _ fact328 fact333 fact340 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact342 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ _ fact322 fact341 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact343 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact344 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact345 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact344 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact346 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact347 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic101 _ _ _ _ _ fact328 fact333 fact343 fact346 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact348 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact322 fact347 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact349 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact350 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic102 _ _ _ _ _ fact328 fact333 fact349 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact351 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ _ fact322 fact350 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact352 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic23 _ _ _ fact348 fact351 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact353 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h607 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h606 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact323 h607
    exact h606
theorem fact354 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact355 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ _ _ fact353 fact324 fact354 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact356 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h610 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h609 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact329 h610
    exact h609
theorem fact357 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic103 _ _ _ _ _ fact328 fact333 fact355 fact356 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact358 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact322 fact357 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact359 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact360 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact359 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact361 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact362 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact363 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic27 _ _ _ fact360 fact362 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact364 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact365 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic103 _ _ _ _ _ fact328 fact333 fact363 fact364 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact366 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact322 fact365 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact367 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact368 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact369 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact370 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact371 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact372 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact373 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact372 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact374 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact375 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic103 _ _ _ _ _ fact328 fact333 fact370 fact374 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact376 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact322 fact375 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact377 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ fact322 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact378 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact377 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact379 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ fact322 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact380 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact379 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact381 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact382 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact383 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact382 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact384 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact339 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact385 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ fact322 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact386 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact387 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ _ fact386 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact388 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic102 _ _ _ _ _ fact328 fact333 fact387 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact389 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ _ fact322 fact388 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact390 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact389 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact391 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ _ fact324 fact354 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact392 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact393 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic101 _ _ _ _ _ fact328 fact333 fact391 fact392 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact394 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact322 fact393 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact395 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact372 fact340 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact396 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic104 _ _ _ _ _ fact328 fact333 fact395 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact397 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ _ fact322 fact396 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact398 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact399 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic101 _ _ _ _ _ fact328 fact333 fact398 fact335 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact400 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact322 fact399 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact401 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact402 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ fact322 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact403 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic50 _ _ fact322 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact404 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact403 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact405 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact404 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact406 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic15 _ _ fact328 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact407 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic15 _ _ fact328 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact408 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact328 fact343 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact409 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ _ fact328 fact349 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact410 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic23 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact411 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact328 fact355 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact412 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ _ fact324 fact354 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact413 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact328 fact412 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact414 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact328 fact363 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact415 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact328 fact370 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact416 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic50 _ _ fact328 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact417 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact416 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact418 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact328 fact398 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact419 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic10 _ _ _ fact418 fact406 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact420 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact421 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact420 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact422 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic16 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact423 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact424 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic50 _ _ fact328 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact425 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ _ fact328 fact387 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact426 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact425 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact427 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact328 fact391 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact428 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact429 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact328 fact428 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact430 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ _ fact324 fact354 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact431 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact328 fact430 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact432 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic50 _ _ fact328 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact433 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact432 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact434 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic50 _ _ fact328 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact435 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact432 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact436 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic50 _ _ fact328 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact437 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact436 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact438 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact439 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact440 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact441 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact440 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact442 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic30 _ _ _ fact439 fact441 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact443 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) := TopologyByExample.IntegerBroom.not_not_isMeagre_univ
theorem fact444 : ¬(BaireSpace TopologyByExample.IntegerBroom) :=
  have _h770 : Nonempty TopologyByExample.IntegerBroom := condition252
  propLogic7 _ _ fact443 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.IntegerBroom)))
theorem fact445 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact446 : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact447 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact448 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) :=
  propLogic30 _ _ _ fact447 fact441 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact449 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact440 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact450 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact278 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact451 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact450 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact452 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact453 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact454 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact455 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic87 _ _ _ _ fact439 fact280 fact453 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact456 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic22 _ _ _ fact270 fact259 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact457 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact458 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic37 _ _ _ fact263 fact441 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact459 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact456 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact460 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact456 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact461 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact462 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact463 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact464 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact465 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact464 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact466 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact467 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ _ fact465 fact466 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact468 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic6 _ _ _ fact463 fact467 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact469 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact463 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition470 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h817 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h817
theorem fact471 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h818 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition470
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact472 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact466 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact473 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact474 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem fact475 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem fact476 : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem fact477 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact478 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact479 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact480 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact478 fact479 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact481 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic23 _ _ _ fact477 fact480 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact482 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact483 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact482 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact484 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact485 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic84 _ _ _ _ fact476 fact478 fact484 (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact486 : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact479 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact487 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic19 _ _ _ fact485 fact486 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact488 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem fact489 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact488 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact490 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact491 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact477 fact474 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact492 : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact491 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact493 : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact475 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact494 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic30 _ _ _ fact485 fact493 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact495 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact480 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact496 : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic12 _ _ _ fact476 fact482 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact497 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact496 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact498 : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact499 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact483 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact500 : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact498 fact482 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact501 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact484 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact502 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem fact503 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ fact502 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact504 : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact484 fact503 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact505 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact496 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact506 : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact496 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact507 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic23 _ _ _ fact343 fact349 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact508 : ¬(DiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ fact360 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact509 : T0Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact510 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic17 _ _ fact509 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact511 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ _ fact412 fact510 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact512 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic23 _ _ _ fact343 fact349 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact513 : ¬(IndiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact514 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic7 _ _ fact349 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact515 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic7 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact516 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact517 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact518 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact517 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact519 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ _ fact516 fact518 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact520 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ _ fact519 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact521 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic37 _ _ _ fact412 fact513 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact522 : ¬(Subsingleton (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ fact508 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact523 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic17 _ _ fact325 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact524 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ fact324 fact354 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact525 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact362 fact518 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact526 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ _ fact525 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact527 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact528 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact527 fact518 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact529 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ _ fact528 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact530 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact525 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact531 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ _ fact530 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
theorem fact532 : T25Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic34 _ _ _ fact324 fact354 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact533 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact386 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact534 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact362 fact533 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact535 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ _ fact534 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact536 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact537 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ fact536 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact538 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact537 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact539 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLine) :=
  propLogic18 _ _ _ fact344 fact538 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact540 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ fact537 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact541 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact542 : RegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact330 fact541 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact543 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact542 fact541 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact544 : ¬(Finite TopologyByExample.LongLine) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact545 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact546 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogic3 _ _ _ fact543 fact545 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact547 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LongLine) :=
  propLogic1 _ _ fact539 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LongLine)))
theorem fact548 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact536 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact549 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ _ fact344 fact538 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact550 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic37 _ _ _ fact543 fact548 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact551 : ¬(Subsingleton TopologyByExample.LongLine) :=
  propLogic1 _ _ fact544 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.LongLine)))
theorem fact552 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact364 fact538 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact553 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact345 fact538 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact554 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact555 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact333 fact340 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact556 : T25Space TopologyByExample.LongLine :=
  propLogic33 _ _ _ fact545 fact542 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact557 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact364 fact548 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact558 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsContinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
theorem fact559 : ∃ s : Set TopologyByExample.NaturalsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
theorem fact560 : ¬(FirstCountableTopology TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_firstCountableTopology
theorem fact561 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact560 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact562 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact561 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact563 : TopologicalSpace.SeparableSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.separableSpace
theorem fact564 : ¬(NormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic78 _ _ _ fact563 fact559 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem fact565 : ¬(CompletelyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact564 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact566 : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.zeroDimensionalSpace
theorem fact567 : CompletelyRegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact566 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact568 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactContinuum
theorem fact569 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact568 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact570 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact571 : ¬(DiscreteTopology TopologyByExample.NaturalsContinuumPower) :=
  propLogic7 _ _ fact570 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact572 : T2Space TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.t2Space
theorem fact573 : T1Space TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact574 : T0Space TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact573 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact575 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic3 _ _ _ fact567 fact574 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NaturalsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact576 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsContinuumPower) := by
  intro h
  exact TopologyByExample.NaturalsContinuumPower.no_isolated_point h.exists_isOpen_singleton
theorem fact577 : ¬(ParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact569 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact578 : ¬(PerfectlyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic1 _ _ fact569 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact579 : RegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact580 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic65 _ _ _ fact576 fact558 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem fact581 : TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic5 _ _ _ fact566 fact574 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact582 : TotallyDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic0 _ _ fact581 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact583 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic2 _ _ fact582 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact584 : T25Space TopologyByExample.NaturalsContinuumPower :=
  propLogic33 _ _ _ fact574 fact579 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact585 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
theorem fact586 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact587 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact588 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact589 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic7 _ _ fact588 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact590 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact591 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact592 : PreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact593 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact594 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic2 _ _ fact593 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact595 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact594 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact596 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact597 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact598 : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact599 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic10 _ _ _ fact593 fact586 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact600 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact587 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact601 : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
theorem fact602 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic7 _ _ fact601 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact603 : ¬(T1Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact601 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact604 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact605 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_biconnectedSpace
theorem fact606 : ¬(CompactSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_compactSpace
theorem fact607 : CountablyCompactSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.countablyCompactSpace
theorem fact608 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic10 _ _ _ fact607 fact606 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact609 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact608 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact610 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact609 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact611 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.ultraconnectedSpace
theorem fact612 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact613 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact606 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact614 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic19 _ _ _ fact612 fact613 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact615 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact616 : PreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact617 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic2 _ _ fact607 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact618 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic0 _ _ fact617 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact619 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_locallyConnectedSpace
theorem fact620 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact619 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact621 : ¬(Subsingleton TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact605 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact622 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic30 _ _ _ fact612 fact621 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact623 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic20 _ _ _ fact611 fact606 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact624 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact619 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact625 : ¬(R0Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic20 _ _ _ fact611 fact613 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact626 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic7 _ _ fact625 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact627 : ¬(RegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact625 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact628 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.scatteredSpace
theorem fact629 : T0Space TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition630 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := by
  have h1059 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.nonempty
  exact h1059
theorem fact631 : ¬(T1Space TopologyByExample.OmegaOneTailOmegaOne) :=
  have _h1060 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := condition630
  propLogic1 _ _ fact623 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact632 : ¬(T2Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact631 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact633 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact631 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact634 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic37 _ _ _ fact615 fact621 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact635 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact622 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact636 : ¬(T25Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact632 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact637 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact614 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact638 : CompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact639 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact640 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact639 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact641 : ¬(PerfectlyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic24 _ _ fact640 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact642 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact641 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact643 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact642 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact644 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact645 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic37 _ _ _ fact644 fact639 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact646 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic24 _ _ fact645 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact647 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact648 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact649 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic26 _ _ _ _ fact647 fact648 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact650 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact651 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact650 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact652 : ∀ S : Set (Set (OnePoint (TopologyByExample.MADPsiSpace))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 _ _ fact651 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact653 : CountablyCompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact638 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact654 : TopologyByExample.CountablyParacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact653 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact655 : TopologyByExample.CountablyMetacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic0 _ _ fact654 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact656 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact657 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact656 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact658 : ¬(DiscreteTopology (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic28 _ _ fact657 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact659 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact660 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact659 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact661 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact639 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact662 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact661 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact663 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic10 _ _ _ fact660 fact662 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact664 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic18 _ _ _ fact647 fact663 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact665 : ¬(ExtremallyDisconnected (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic24 _ _ fact664 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact666 : ¬(TopologyByExample.FSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic87 _ _ _ _ fact649 fact652 fact665 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (h3 := h3))
theorem fact667 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact668 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact667 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact669 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic17 _ _ fact668 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact670 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic3 _ _ _ fact649 fact669 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact671 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact672 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic18 _ _ _ fact671 fact640 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact673 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact674 : ¬(LocallyPathConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic24 _ _ fact673 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact675 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic7 _ _ fact674 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact676 : ¬(LocallyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic24 _ _ fact672 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact677 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic26 _ _ _ _ fact647 fact648 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact678 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic26 _ _ _ _ fact647 fact648 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact679 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic17 _ _ fact667 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact680 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic1 _ _ fact666 (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact681 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact647 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact682 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic17 _ _ fact681 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact683 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic31 _ _ _ fact647 fact648 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact684 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ _ fact679 fact682 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact685 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact684 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact686 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic120 _ _ _ fact671 fact648 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact687 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic5 _ _ _ fact686 fact669 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact688 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic34 _ _ _ fact647 fact648 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact689 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact690 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact691 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact692 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact693 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact692 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact694 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact695 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic7 _ _ fact694 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact696 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact693 fact695 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact697 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic23 _ _ _ fact691 fact696 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact698 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic24 _ _ fact697 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact699 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact700 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact699 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact701 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact690 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact702 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact701 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact703 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact702 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact704 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact705 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact704 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition706 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1182 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1182
theorem fact707 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1183 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition706
  propLogic0 _ _ fact705 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact708 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic109 _ _ fact707 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact709 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact710 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic28 _ _ fact694 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact711 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic19 _ _ _ fact691 fact695 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact712 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic9 _ _ _ fact692 fact711 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact713 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic136 _ _ _ _ fact705 fact712 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact714 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact690 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact715 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact689 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact716 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic136 _ _ _ _ fact705 fact712 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact717 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
theorem fact718 : CompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact719 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact720 : ¬(T2Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic148 _ _ _ fact719 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact721 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact720 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact722 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact721 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact723 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact724 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition725 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h1212 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1212
theorem fact726 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h1213 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition725
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact727 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact728 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact727 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact729 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact726 fact728 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact730 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic23 _ _ _ fact723 fact729 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact731 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic24 _ _ fact730 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact732 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact733 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact734 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic55 _ _ _ fact732 fact733 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact735 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic19 _ _ _ fact723 fact734 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact736 : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic28 _ _ fact735 («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact737 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
theorem fact738 : PreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact737 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact739 : CountablyCompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact740 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact739 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact741 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact740 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact742 : ¬(DiscreteTopology TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic28 _ _ fact728 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact743 : ¬(T25Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic148 _ _ _ fact719 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact744 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7 _ _ fact743 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact745 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic109 _ _ fact726 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact746 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) := TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact747 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact748 : LocallyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic0 _ _ fact747 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact749 : ¬(NormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic149 _ _ _ _ fact724 fact719 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact750 : ParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact751 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2 _ _ fact717 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact752 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact730 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact753 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact752 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact754 : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic28 _ _ fact753 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact755 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact756 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact719 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact757 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic30 _ _ _ fact755 fact756 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact758 : ¬(RegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic28 _ _ fact757 («conditional_rule.one-point-compactification-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact759 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact723 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact760 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact761 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact759 fact760 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact762 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic23 _ _ _ fact724 fact761 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact763 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic41 _ _ fact762 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact764 : T0Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic86 _ _ fact755 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact765 : T1Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic86 _ _ fact724 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact766 : ¬(TotallyDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic28 _ _ fact761 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact767 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact768 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact767 fact760 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact769 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic28 _ _ fact768 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact770 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact719 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact771 : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic28 _ _ fact770 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact772 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic37 _ _ _ fact755 fact770 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact773 : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic28 _ _ fact772 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact774 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact775 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic2 _ _ fact774 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact776 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact777 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact778 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact777 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact779 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic41 _ _ fact778 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact780 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic59 _ _ _ fact775 fact779 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact781 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact782 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic16 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact783 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact784 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic39 _ _ _ fact774 fact783 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact785 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic61 _ _ _ fact784 fact780 («conditional_rule.open-extension-locally-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact786 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact787 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact786 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact788 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact774 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact789 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact788 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact790 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic40 _ _ _ fact787 fact789 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact791 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic17 _ _ fact790 («conditional_rule.open-extension-locally-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact792 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact783 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact793 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic34 _ _ _ fact792 fact788 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact794 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic17 _ _ fact793 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact795 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic16 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact796 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic41 _ _ fact776 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact797 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic14 _ _ fact796 («conditional_rule.open-extension-t0» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact798 : ¬(T1Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))))
theorem fact799 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact800 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact799 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact801 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact802 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact801 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact803 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact802 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact804 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact803 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact805 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic22 _ _ _ fact800 fact804 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact806 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic41 _ _ fact805 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact807 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact808 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic86 _ _ fact807 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact809 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact807 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact810 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic86 _ _ fact809 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact811 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact812 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact813 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact814 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact811 fact813 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition815 : Nonempty TopologyByExample.KirchSpace := by
  have h1357 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1357
theorem fact816 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1358 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic15 _ _ fact814 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact817 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact818 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1363 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact819 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact813 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact820 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact821 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact820 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact822 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact821 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact823 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ _ fact819 fact822 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact824 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact823 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact825 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic41 _ _ fact824 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact826 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1378 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact827 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact828 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact829 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact828 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))))
theorem fact830 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1387 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact831 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1390 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KirchSpace)))
theorem fact832 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact833 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact811 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact834 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact835 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact836 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1400 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic1 _ _ fact835 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact837 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic55 _ _ _ fact834 fact836 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact838 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic37 _ _ _ fact833 fact837 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact839 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic110 _ _ _ fact838 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact840 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact841 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic86 _ _ fact840 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact842 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact814 fact837 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact843 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic41 _ _ fact842 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact844 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1412 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact845 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact846 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact847 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact848 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1421 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact849 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1424 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact850 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic56 _ _ _ fact835 fact836 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact851 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic41 _ _ fact850 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KirchSpace)))
theorem fact852 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact853 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact813 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact854 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic86 _ _ fact853 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact855 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1437 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact856 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1440 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KirchSpace)))
theorem fact857 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1443 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact858 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1446 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact859 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1449 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KirchSpace)))
theorem fact860 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1452 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact861 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1455 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KirchSpace)))
theorem fact862 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem fact863 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
theorem fact864 : SecondCountableTopology TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instSecondCountableTopology
theorem fact865 : ¬(Countable TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_countable
theorem fact866 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OverlappingInterval) :=
  propLogic20 _ _ _ fact864 fact865 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact867 : ¬(DiscreteTopology TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact866 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.OverlappingInterval)))
theorem fact868 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic18 _ _ _ fact863 fact867 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.OverlappingInterval)))
theorem fact869 : CompactSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instCompactSpace
theorem fact870 : ¬(R0Space TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_r0Space
theorem fact871 : ¬(RegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact870 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact872 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact871 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact873 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact872 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact874 : PreirreducibleSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instPreirreducibleSpace
theorem fact875 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
theorem fact876 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact875 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact877 : ¬(CompletelyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic19 _ _ _ fact874 fact876 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact878 : ¬(CompletelyRegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact871 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact879 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact862 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact880 : PreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic0 _ _ fact879 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact881 : CountablyCompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact882 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact881 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact883 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic0 _ _ fact882 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact884 : ¬(Finite TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact865 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact885 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact874 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact886 : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact884 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OverlappingInterval)))
theorem fact887 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogic30 _ _ _ fact885 fact886 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact888 : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition889 : Nonempty TopologyByExample.OverlappingInterval := by
  have h1494 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  exact h1494
theorem fact890 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h1495 : Nonempty TopologyByExample.OverlappingInterval := condition889
  propLogic3 _ _ _ fact869 fact888 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact891 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact868 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact892 : LocallyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact874 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact893 : LocallyPathConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact863 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact894 : ¬(NormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic23 _ _ _ fact885 fact875 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact895 : ParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact896 : ¬(PerfectlyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact870 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact897 : ¬(T1Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact870 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact898 : ¬(T2Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact897 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact899 : ¬(TotallyDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact897 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact900 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact897 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact901 : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact898 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact902 : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact898 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact903 : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic12 _ _ _ fact892 fact896 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem fact904 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact905 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact906 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact907 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact906 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact908 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic23 _ _ _ fact905 fact907 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact909 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact910 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact911 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact912 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact911 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact913 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ fact912 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact914 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ fact913 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact915 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact916 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact915 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact917 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic37 _ _ _ fact916 fact912 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact918 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ fact917 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact919 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact920 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact919 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact921 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact920 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact922 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact923 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact922 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact924 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact923 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact925 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact926 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic55 _ _ _ fact910 fact925 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact927 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogic30 _ _ _ fact920 fact907 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact928 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact905 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition929 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1556 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1556
theorem fact930 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h1557 : Nonempty TopologyByExample.PosetTwoZeros := condition929
  propLogic3 _ _ _ fact910 fact928 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact931 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact906 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact932 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact909 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact933 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic22 _ _ _ fact905 fact926 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact934 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact919 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact935 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact904 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact936 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact937 : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact938 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ _ fact936 fact920 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact939 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact938 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact940 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic87 _ _ _ _ fact915 fact936 fact912 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact941 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact932 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact942 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ _ fact934 fact926 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact943 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic10 _ _ _ fact935 fact926 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact944 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact941 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact945 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact941 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact946 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact947 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ _ fact934 fact912 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact948 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact949 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact948 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact950 : TopologyByExample.ArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic150 _ _ _ _ fact949 fact336 fact553 («conditional_rule.product-ultraconnected-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition951 : Nonempty (WithTopology Bool ⊤) := by
  have h1598 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1598
  have h1597 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1598
    exact (inferInstance))
  exact h1597
theorem fact952 : ¬(CompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1599 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1600 : Nonempty TopologyByExample.LongLine := condition332
  propLogic81 _ _ _ fact340 («conditional_rule.product-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact953 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact954 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1607 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1607
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1607
    exact (not_subsingleton X))
theorem fact955 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact948 fact954 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact956 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact955 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact957 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic23 _ _ _ fact953 fact956 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact958 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1611 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1612 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact957 («conditional_rule.product-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact959 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact948 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact960 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact959 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact961 : CompletelyRegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact960 fact543 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact962 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact948 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact963 : PreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact962 fact364 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact964 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact965 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ _ _ fact964 fact374 («conditional_rule.product-countably-metacompact-compact-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact966 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic23 _ _ _ fact948 fact954 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact967 : ¬(DiscreteTopology ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1630 : Nonempty TopologyByExample.LongLine := condition332
  propLogic24 _ _ fact966 («conditional_rule.product-discrete-first-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact968 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact948 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact969 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact968 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact970 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact969 fact954 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact971 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1639 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1640 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact970 («conditional_rule.product-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition972 : Nontrivial TopologyByExample.LongLine := by
  have h1643 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h1643
theorem fact973 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  have _h1644 : Nontrivial TopologyByExample.LongLine := condition972
  propLogic151 _ _ _ _ fact336 fact344 fact948 («conditional_rule.product-indiscrete-locally-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact974 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact948 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact975 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact974 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact976 : LocallyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact975 fact346 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact977 : LocallyPathConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact974 fact345 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact978 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact948 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact979 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact953 fact954 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact980 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact978 fact979 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact981 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact980 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact982 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1663 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1664 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact981 («conditional_rule.product-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact983 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact960 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact984 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact985 : NormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ fact964 fact983 fact984 fact392 fact373 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact986 : ¬(ParacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1672 : Nonempty (WithTopology Bool ⊤) := condition951
  propLogic24 _ _ fact395 («conditional_rule.product-paracompact-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact987 : TopologyByExample.PathPreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact978 fact335 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact988 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1677 : Nonempty (WithTopology Bool ⊤) := condition951
  propLogic24 _ _ fact536 («conditional_rule.product-perfectly-normal-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact989 : RegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic6 _ _ _ fact983 fact542 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact990 : ¬(TopologyByExample.ScatteredSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1682 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1683 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact956 («conditional_rule.product-scattered» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact991 : ¬(TopologyByExample.StronglyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1686 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1687 : Nonempty TopologyByExample.LongLine := condition332
  propLogic81 _ _ _ fact550 («conditional_rule.product-strongly-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact992 : ¬(T0Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1690 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1691 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact955 («conditional_rule.product-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact993 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact955 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact994 : ¬(T1Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1696 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1697 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact993 («conditional_rule.product-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact995 : ¬(T2Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1700 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1701 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact980 («conditional_rule.product-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact996 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact962 fact966 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact997 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1706 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1707 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact996 («conditional_rule.product-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact998 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact974 fact966 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact999 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1712 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1713 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact998 («conditional_rule.product-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1000 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1001 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1718 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1719 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact1000 («conditional_rule.product-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1002 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1003 : ¬(T25Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1724 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1725 : Nonempty TopologyByExample.LongLine := condition332
  propLogic82 _ _ _ fact1002 («conditional_rule.product-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1004 : ¬(ZeroDimensionalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1728 : Nonempty (WithTopology Bool ⊤) := condition951
  have _h1729 : Nonempty TopologyByExample.LongLine := condition332
  propLogic81 _ _ _ fact557 («conditional_rule.product-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1005 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact1006 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1007 : ¬(LocallyCompactSpace ℚ) :=
  propLogic7 _ _ fact1006 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1008 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic7 _ _ fact1007 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1009 : Countable ℚ := inferInstance
theorem fact1010 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic0 _ _ fact1009 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact1011 : ¬(CompactSpace ℚ) :=
  propLogic7 _ _ fact1006 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1012 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact1013 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic65 _ _ _ fact1012 fact1005 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact1014 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ℚ) :=
  propLogic23 _ _ _ fact1009 fact1013 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (ℚ)))
theorem fact1015 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact1016 : PerfectlyNormalSpace ℚ :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact1017 : CompletelyNormalSpace ℚ :=
  propLogic0 _ _ fact1016 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact1018 : CompletelyRegularSpace ℚ :=
  propLogic2 _ _ fact1005 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact1019 : TopologyByExample.CountablyParacompactSpace ℚ :=
  propLogic0 _ _ fact1016 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℚ)))
theorem fact1020 : TopologyByExample.CountablyMetacompactSpace ℚ :=
  propLogic0 _ _ fact1019 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℚ)))
theorem fact1021 : ¬(DiscreteTopology ℚ) :=
  propLogic7 _ _ fact1006 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1022 : ZeroDimensionalSpace ℚ :=
  propLogic33 _ _ _ fact1009 fact1018 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1023 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact1015 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1024 : SecondCountableTopology ℚ :=
  propLogic4 _ _ _ fact1009 fact1023 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact1025 : T2Space ℚ :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact1026 : T1Space ℚ :=
  propLogic0 _ _ fact1025 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1027 : TopologyByExample.EmbeddableInRealLine ℚ :=
  propLogic63 _ _ _ _ fact1022 fact1024 fact1026 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℚ)))
theorem fact1028 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
theorem fact1029 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic0 _ _ fact1028 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1030 : Nonempty ℚ := by
  have h1772 : Nonempty ℚ := inferInstance
  exact h1772
theorem fact1031 : TopologyByExample.HasClosedPoint ℚ :=
  have _h1773 : Nonempty ℚ := condition1030
  propLogic0 _ _ fact1026 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℚ)))
theorem fact1032 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic37 _ _ _ fact1010 fact1021 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact1033 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic22 _ _ _ fact1022 fact1008 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem fact1034 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic20 _ _ _ fact1025 fact1032 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact1035 : ParacompactSpace ℚ :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1036 : NormalSpace ℚ :=
  propLogic8 _ _ _ fact1035 fact1025 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1037 : RegularSpace ℚ :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact1038 : ¬(Subsingleton ℚ) :=
  have _h1788 : Nonempty ℚ := condition1030
  propLogic1 _ _ fact1012 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact1039 : T0Space ℚ :=
  propLogic0 _ _ fact1026 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1040 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic4 _ _ _ fact1009 fact1026 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
theorem fact1041 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ _ fact1027 fact1040 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (ℚ)))
theorem fact1042 : TotallySeparatedSpace ℚ :=
  propLogic5 _ _ _ fact1022 fact1039 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact1043 : T25Space ℚ :=
  propLogic2 _ _ fact1029 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℚ)))
theorem fact1044 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h1802 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h1802
  have h1803 : Countable ℕ := inferInstance
  let : Countable ℕ := h1803
  have h1804 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h1802
    let h_countable := h1803
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h1802
    let h_countable := h1803
    let h_countable_cofinal := h1804
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1045 : Nonempty (Topology.WithUpper ℕ) := by
  have h1806 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h1807 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h1806
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h1807
  have h1805 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h1806
    let h_nonempty := h1807
    exact (inferInstance))
  exact h1805
theorem fact1046 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h1808 : Nonempty (Topology.WithUpper ℕ) := condition1045
  propLogic7 _ _ fact1044 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact1047 : CompactSpace (Topology.WithUpper ℕ) :=
  have h1811 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h1811
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1048 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1049 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1048 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1050 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1047 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact1051 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ _ fact1050 fact1046 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1052 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact1051 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact1053 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1048 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1054 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1053 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1055 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1054 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1056 : Countable (Topology.WithUpper ℕ) :=
  have h1828 : Countable ℕ := inferInstance
  let : Countable ℕ := h1828
  (by
    let X := ℕ
    let h_countable := h1828
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1057 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact1058 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1050 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1059 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1058 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact1060 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1057 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact1061 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1048 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1062 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1061 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1063 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h1841 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h1841
  (by
    let X := ℕ
    let h_nontrivial := h1841
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1064 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic30 _ _ _ fact1062 fact1063 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1065 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1066 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have _h1845 : Nonempty (Topology.WithUpper ℕ) := condition1045
  propLogic3 _ _ _ fact1047 fact1065 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact1067 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1049 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1068 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1048 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1069 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1068 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1070 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1046 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1071 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic128 _ _ _ _ _ fact1065 fact1067 fact1069 fact1070 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact1072 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic18 _ _ _ fact1065 fact1063 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1073 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1047 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1074 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic20 _ _ _ fact1053 fact1072 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact1075 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact1074 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1076 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic10 _ _ _ fact1068 fact1060 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact1077 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ _ fact1056 fact1076 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1078 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic12 _ _ _ fact1061 fact1063 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1079 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1078 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact1080 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact1081 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact1082 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact1083 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ _ fact1081 fact1082 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1084 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ _ fact1080 fact1083 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1085 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact1086 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1087 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic22 _ _ _ fact1080 fact1086 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1088 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact1087 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1089 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact1090 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact1089 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1091 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact1090 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1092 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact1091 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1093 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact1094 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact1080 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1095 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact1094 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1096 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ _ fact1093 fact1095 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1097 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1098 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := by
  have h1899 : (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
  have h1898 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) fact1089 h1899
  exact h1898
theorem fact1099 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact1098 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1100 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact1094 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1101 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ _ fact1096 fact1100 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1102 : Nonempty TopologyByExample.RudinArcSpace := by
  have h1906 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h1906
theorem fact1103 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h1907 : Nonempty TopologyByExample.RudinArcSpace := condition1102
  propLogic0 _ _ fact1094 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1104 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact1082 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1105 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic152 _ _ _ _ _ fact1100 fact1093 fact1104 fact1089 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1106 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact1090 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1107 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ _ fact1080 fact1082 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1108 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact1097 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1109 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ fact1096 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1110 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic9 _ _ _ fact1107 fact1099 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1111 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact1095 fact1106 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1112 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact1093 fact1111 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1113 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact1081 fact1099 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1114 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact1082 fact1099 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1115 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact1113 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1116 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ fact1101 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1117 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact1104 fact1090 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1118 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact1119 : T2Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1118 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact1120 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact1121 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic18 _ _ _ fact1119 fact1120 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1122 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact1123 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact1124 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic30 _ _ _ fact1122 fact1123 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1125 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact1124 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact1126 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact1120 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1127 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact1128 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact1129 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1128 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1130 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic7 _ _ fact1123 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1131 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1118 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact1132 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic22 _ _ _ fact1122 fact1130 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1133 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1118 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1134 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic22 _ _ _ fact1133 fact1130 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1135 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1134 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1136 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1129 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1137 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1126 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1138 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1127 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact1139 : T0Space TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1122 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact1140 : T1Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact1141 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1133 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1142 : T25Space TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1118 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact1143 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ _ fact955 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1144 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
theorem fact1145 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1980 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1146 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic28 _ _ fact824 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1147 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic16 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1148 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact1147 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1149 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic2 _ _ fact840 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1150 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic28 _ _ fact842 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1151 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic28 _ _ fact823 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1152 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1995 : Nonempty TopologyByExample.KirchSpace := condition815
  propLogic13 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1153 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic1 _ _ fact1145 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1154 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic37 _ _ _ fact1147 fact1153 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1155 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1156 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1155 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1157 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2005 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2005
theorem fact1158 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2006 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1157
  propLogic0 _ _ fact1156 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1159 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact1160 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact1159 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact1161 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1162 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1161 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1163 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact1164 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic23 _ _ _ fact1163 fact694 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1165 : Nontrivial TopologyByExample.HewittCondensedRudinArc := by
  have h2014 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2014
theorem fact1166 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h2015 : Nontrivial TopologyByExample.HewittCondensedRudinArc := condition1165
  propLogic153 _ _ _ _ _ _ fact707 fact1158 fact1160 fact1162 fact1164 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1167 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic122 _ _ _ _ _ fact707 fact1158 fact1160 fact1162 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1168 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1169 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic154 _ _ _ _ _ fact707 fact1158 fact1168 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1170 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic1 _ _ fact1166 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem fact1171 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1172 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1171 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1173 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic127 _ _ _ _ _ fact707 fact1158 fact1163 fact1172 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1174 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic123 _ _ _ _ _ fact707 fact1158 fact694 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1175 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ _ fact1162 fact1171 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1176 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic127 _ _ _ _ _ fact707 fact1158 fact1159 fact1175 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1177 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact1178 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic127 _ _ _ _ _ fact707 fact1158 fact692 fact1177 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1179 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic127 _ _ _ _ _ fact707 fact1158 fact691 fact1161 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1180 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1181 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1182 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h2041 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h2041
theorem fact1183 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h2042 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1182
  propLogic0 _ _ fact1181 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1184 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1185 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1184 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1186 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h2047 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2047
theorem fact1187 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h2048 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition1186
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1188 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1189 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1190 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1191 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1192 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1191 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1193 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic66 _ _ _ _ fact1181 fact1190 fact1192 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1194 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1193 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1195 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h2056 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2056
theorem fact1196 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  have _h2057 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition1195
  propLogic153 _ _ _ _ _ _ fact1183 fact1187 fact1188 fact1189 fact1194 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1197 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1198 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2062 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h2061 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1197 h2062
    exact h2061
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1199 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2063 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h2060 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1198 h2063
    exact h2060
theorem fact1200 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1201 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1200 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1202 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1201 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1203 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic122 _ _ _ _ _ fact1183 fact1187 fact1199 fact1202 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1204 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2073 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h2072 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1198 h2073
    exact h2072
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1205 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2076 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2075 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1197 h2076
    exact h2075
theorem fact1206 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1205 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1207 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact1204 fact1206 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1208 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact1207 fact1206 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1209 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1200 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1210 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1211 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1210 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1212 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ _ fact1209 fact1211 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1213 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic122 _ _ _ _ _ fact1183 fact1187 fact1208 fact1212 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1214 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic122 _ _ _ _ _ fact1183 fact1187 fact1188 fact1189 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1215 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1181 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1216 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ _ fact1208 fact1215 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1217 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1200 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1218 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1217 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1219 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic122 _ _ _ _ _ fact1183 fact1187 fact1216 fact1218 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1220 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic1 _ _ fact1196 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))))
theorem fact1221 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1222 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic125 _ _ _ _ _ fact1183 fact1187 fact1221 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1223 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1199 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1224 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1200 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1225 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ _ fact1210 fact1224 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1226 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic127 _ _ _ _ _ fact1183 fact1187 fact1223 fact1225 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1227 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic127 _ _ _ _ _ fact1183 fact1187 fact1207 fact1209 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1228 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1229 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic127 _ _ _ _ _ fact1183 fact1187 fact1215 fact1228 («conditional_rule.wedge-t0» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1230 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic127 _ _ _ _ _ fact1183 fact1187 fact1181 fact1185 («conditional_rule.wedge-t1» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1231 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic127 _ _ _ _ _ fact1183 fact1187 fact1204 fact1224 («conditional_rule.wedge-t2» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1232 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic127 _ _ _ _ _ fact1183 fact1187 fact1180 fact1184 («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1233 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic33 _ _ _ fact1215 fact1207 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1234 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1218 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1235 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic127 _ _ _ _ _ fact1183 fact1187 fact1233 fact1234 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
