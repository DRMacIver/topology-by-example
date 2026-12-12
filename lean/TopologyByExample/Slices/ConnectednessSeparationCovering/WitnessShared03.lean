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
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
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
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SineCurves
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
public import TopologyByExample.Theorems.CompactOpenHomeoProducts
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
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
public import TopologyByExample.Theorems.MysiorMetacompact
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OverlappingIntervalArcs
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessCone
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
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
public import TopologyByExample.Theorems.TriageBatch9Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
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
  propLogic40 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact4 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic51 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact5 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem fact6 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact7 : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic30 _ _ _ fact0 fact6 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact8 : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact10 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact11 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact12 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact13 : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact14 : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact15 : T1Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact16 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact17 : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic5 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact18 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact19 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact20 : T0Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact21 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Arcs :=
  propLogic6 _ _ _ fact17 fact20 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Arcs)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition22 : Nonempty TopologyByExample.Balogh.Arcs := by
  have h36 : Nonempty TopologyByExample.Balogh.Arcs := inferInstance
  exact h36
theorem fact23 : TopologyByExample.HasClosedPoint TopologyByExample.Balogh.Arcs :=
  have _h37 : Nonempty TopologyByExample.Balogh.Arcs := condition22
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact24 : ¬(IndiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact25 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic51 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact26 : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact27 : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact28 : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact29 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogic17 _ _ _ fact25 fact19 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact30 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic47 _ _ _ fact17 fact24 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact31 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic9 _ _ _ fact1 fact19 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact32 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic10 _ _ _ fact2 fact19 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact33 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact34 : T25Space TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact35 : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic9 _ _ _ fact26 fact10 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact36 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact37 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact38 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact39 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic143 _ _ _ _ fact36 fact37 fact38 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact40 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact41 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact42 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic29 _ _ _ fact38 fact41 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact43 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact44 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact45 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact46 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic29 _ _ _ fact44 fact45 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact47 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact48 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact49 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic32 _ _ _ fact36 fact48 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact50 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact51 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact52 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact53 : NormalSpace TopologyByExample.Butterfly :=
  propLogic32 _ _ _ fact36 fact52 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact54 : R0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact55 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact56 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact57 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact58 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact59 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact60 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact61 : T25Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact62 : T2Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact63 : T1Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition64 : Nonempty TopologyByExample.Butterfly := by
  have h102 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h102
theorem fact65 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h103 : Nonempty TopologyByExample.Butterfly := condition64
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact66 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact67 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact68 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact69 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact70 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic32 _ _ _ fact36 fact52 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact71 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic17 _ _ _ fact38 fact41 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact72 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact54 fact67 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact73 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact53 fact72 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact74 : T0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact75 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact56 fact41 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact76 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact68 fact41 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact77 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact56 fact67 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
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
  propLogic24 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact82 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact83 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic36 _ _ fact82 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact84 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact85 : Finite Bool :=
  have h145 : Finite Bool := inferInstance
  let : Finite Bool := h145
  (by
    let X := Bool
    let h_finite := h145
    exact (inferInstance))
theorem fact86 : CompactSpace Bool :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact87 : CompactSpace (ℕ → Bool) :=
  propLogic60 _ _ fact86 («conditional_rule.countable-power-compact» (X := (Bool)))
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
    have h148 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact88 h149
    exact h148
theorem fact90 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact91 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact92 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic60 _ _ fact91 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact93 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic36 _ _ fact81 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact94 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic144 _ _ fact86 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact95 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact96 : T2Space Bool :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact97 : T2Space (ℕ → Bool) :=
  propLogic60 _ _ fact96 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact98 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic5 _ _ _ fact94 fact97 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact99 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact100 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic61 _ _ fact80 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact101 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact102 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact103 : FirstCountableTopology Bool :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact104 : FirstCountableTopology (ℕ → Bool) :=
  propLogic60 _ _ fact103 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact105 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact106 : TotallySeparatedSpace Bool :=
  propLogic37 _ _ _ fact105 fact81 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact107 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact108 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic60 _ _ fact107 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact109 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact110 : T0Space Bool :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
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
  propLogic6 _ _ _ fact86 fact110 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact113 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic109 _ _ fact112 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact114 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic11 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact115 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic22 _ _ fact114 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact116 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic134 _ _ _ fact82 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact117 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact118 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic145 _ _ _ fact81 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact119 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic60 _ _ fact95 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact120 : NormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact121 : ParacompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact122 : RegularSpace Bool :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact123 : RegularSpace (ℕ → Bool) :=
  propLogic60 _ _ fact122 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact124 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic61 _ _ fact80 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact125 : SecondCountableTopology (ℕ → Bool) :=
  propLogic60 _ _ fact102 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact126 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact127 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic36 _ _ fact126 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact128 : T0Space (ℕ → Bool) :=
  propLogic60 _ _ fact110 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact129 : T1Space Bool :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact130 : T1Space (ℕ → Bool) :=
  propLogic60 _ _ fact129 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact131 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact132 : TotallyDisconnectedSpace Bool :=
  propLogic38 _ _ _ _ fact86 fact101 fact131 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact133 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic60 _ _ fact132 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact134 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact135 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic60 _ _ fact134 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact136 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic60 _ _ fact106 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact137 : T25Space Bool :=
  propLogic4 _ _ fact106 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact138 : T25Space (ℕ → Bool) :=
  propLogic60 _ _ fact137 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact139 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact140 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic60 _ _ fact139 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact141 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
theorem fact142 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
theorem fact143 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
theorem fact144 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact145 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact146 : ¬(DiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact147 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic29 _ _ _ fact142 fact146 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact148 : ¬(CountablyCompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact149 : ¬(CompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact150 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact151 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact152 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact153 : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
theorem fact154 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact155 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact156 : T1Space TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.t1Space
theorem fact157 : ¬(∀ s : Set TopologyByExample.CofiniteWithDiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic7 _ _ _ fact156 fact148 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)) (h2 := h2))
theorem fact158 : ¬(NormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic30 _ _ _ fact155 fact157 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact159 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact160 : ¬(IndiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact161 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic2 _ _ _ fact154 fact160 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact162 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact163 : PreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact164 : ¬(Subsingleton TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact165 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic24 _ _ _ fact154 fact164 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition166 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := by
  have h290 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := inferInstance
  exact h290
theorem fact167 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteWithDiscreteTail :=
  have _h291 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := condition166
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact168 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact169 : LocallyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact170 : LocallyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic4 _ _ fact142 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact171 : ¬(ParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact172 : ¬(RegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic9 _ _ _ fact153 fact160 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact173 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic17 _ _ _ fact142 fact146 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact174 : ¬(T2Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic9 _ _ _ fact153 fact164 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact175 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic9 _ _ _ fact163 fact146 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact176 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic10 _ _ _ fact170 fact146 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact177 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact178 : ¬(T25Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact179 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic9 _ _ _ fact169 fact150 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact180 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
theorem fact181 : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.HewittBernsteinTPD.not_subsingleton
theorem fact182 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic2 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact183 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact184 : RegularSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.regularSpace
theorem fact185 : T1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact186 : T0Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact187 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
theorem fact188 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic24 _ _ _ fact187 fact181 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact189 : ¬(CompletelyRegularSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic29 _ _ _ fact186 fact188 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact190 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic17 _ _ _ fact184 fact189 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact191 : ¬(CompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact192 : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
theorem fact193 : PreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact194 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ _ fact193 fact182 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact195 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic8 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact196 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact197 : ¬(NormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic8 _ _ _ fact187 fact196 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact198 : ¬(CompletelyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact199 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
theorem fact200 : ¬(DiscreteTopology TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic31 _ _ _ fact193 fact181 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition201 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := by
  have h348 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := inferInstance
  exact h348
theorem fact202 : TopologyByExample.HasClosedPoint TopologyByExample.HewittBernsteinTPD.Space :=
  have _h349 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := condition201
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact203 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic8 _ _ _ fact192 fact182 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact204 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact205 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact206 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact207 : ¬(ParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic30 _ _ _ fact184 fact197 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact208 : ¬(PerfectlyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact209 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic9 _ _ _ fact193 fact181 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact210 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic8 _ _ _ fact185 fact209 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact211 : T25Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic27 _ _ _ fact186 fact184 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact212 : T2Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact211 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact213 : ¬(TotallySeparatedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact214 : ¬(ZeroDimensionalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic47 _ _ _ fact186 fact213 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact215 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact216 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact217 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic51 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact218 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact219 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact215 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact220 : T0Space TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact221 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact222 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact223 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogic24 _ _ _ fact221 fact222 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact224 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogic29 _ _ _ fact220 fact223 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact225 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic17 _ _ _ fact218 fact224 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact226 : ¬(CompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact227 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact228 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact229 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact230 : R0Space TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact231 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact232 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact233 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact234 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic10 _ _ _ fact230 fact233 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact235 : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic8 _ _ _ fact221 fact234 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact236 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact237 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact238 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
theorem fact239 : ¬(DiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition240 : Nonempty TopologyByExample.HewittCondensedComb := by
  have h412 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h412
theorem fact241 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h413 : Nonempty TopologyByExample.HewittCondensedComb := condition240
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact242 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic47 _ _ _ fact216 fact222 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact243 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedComb) :=
  propLogic24 _ _ _ fact219 fact242 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact244 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact245 : ¬(ParacompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic30 _ _ _ fact215 fact235 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact246 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact247 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ _ fact217 fact222 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact248 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact249 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact250 : T25Space TopologyByExample.HewittCondensedComb :=
  propLogic27 _ _ _ fact220 fact218 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact251 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic47 _ _ _ fact220 fact249 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact252 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact253 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact254 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact255 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact256 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic51 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact257 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic78 _ _ _ _ fact253 fact256 fact254 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact258 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact254 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact259 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact260 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem fact261 : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic29 _ _ _ fact254 fact260 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact262 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic80 _ _ _ _ fact258 fact259 fact261 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact263 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact264 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact265 : ¬(SigmaCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic30 _ _ _ fact254 fact264 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact266 : ¬(CompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact267 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact268 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact269 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact270 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact271 : TopologyByExample.PseudocompactSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact272 : ¬(CountablyCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact273 : ¬(∀ s : Set TopologyByExample.HewittCondensedRudinArc, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic7 _ _ _ fact258 fact272 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.HewittCondensedRudinArc)) (h2 := h2))
theorem fact274 : ¬(NormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic30 _ _ _ fact271 fact273 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact275 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact276 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact258 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact277 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic24 _ _ _ fact252 fact260 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact278 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic29 _ _ _ fact276 fact277 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact279 : ¬(DiscreteTopology TopologyByExample.HewittCondensedRudinArc) :=
  propLogic31 _ _ _ fact253 fact260 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition280 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h482 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h482
theorem fact281 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h483 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition280
  propLogic3 _ _ fact258 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact282 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact283 : ¬(ParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact284 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic40 _ _ _ fact253 fact255 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact285 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact286 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic9 _ _ _ fact253 fact260 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact287 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic8 _ _ _ fact258 fact286 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact288 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic10 _ _ _ fact255 fact279 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact289 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact290 : T25Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic27 _ _ _ fact276 fact285 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact291 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic47 _ _ _ fact276 fact289 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact292 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact293 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h508 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h507 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact292 h508
    exact h507
theorem fact294 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition295 : Nonempty TopologyByExample.LongRay := by
  have h510 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h510
theorem fact296 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h511 : Nonempty TopologyByExample.LongRay := condition295
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact297 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic23 _ _ fact296 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact298 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact299 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact300 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic41 _ _ _ fact297 fact299 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact301 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic14 _ _ fact297 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact302 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h522 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h521 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact292 h522
    exact h521
theorem fact303 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact304 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic19 _ _ _ _ fact302 fact293 fact303 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact305 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic44 _ _ _ fact297 fact304 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact306 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic20 _ _ _ _ fact293 fact303 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact307 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic44 _ _ _ fact297 fact306 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact308 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact309 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact310 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact309 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact311 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic21 _ _ _ fact308 fact310 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact312 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic44 _ _ _ fact297 fact311 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact313 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic45 _ _ fact297 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact314 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact315 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact316 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact317 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact318 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic15 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact319 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact301 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact320 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic45 _ _ fact297 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact321 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic11 _ _ _ fact311 fact298 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact322 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic43 _ _ _ fact297 fact321 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact323 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic20 _ _ _ _ fact293 fact303 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact324 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ _ fact297 fact323 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact325 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic43 _ _ _ fact297 fact298 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact326 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic20 _ _ _ _ fact293 fact303 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact327 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic42 _ _ _ fact297 fact326 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact328 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact329 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition330 : Nonempty TopologyByExample.RudinArcSpace := by
  have h569 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h569
theorem fact331 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h570 : Nonempty TopologyByExample.RudinArcSpace := condition330
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact332 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact333 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact334 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic40 _ _ _ fact332 fact333 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact335 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic51 _ _ _ fact328 fact334 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact336 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic86 _ _ _ fact331 fact335 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact337 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic14 _ _ fact331 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact338 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact339 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact340 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic30 _ _ _ fact328 fact339 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact341 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact342 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic104 _ _ _ fact331 fact341 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact343 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact344 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact345 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic89 _ _ _ fact331 fact344 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact346 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact347 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact348 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic104 _ _ _ fact331 fact343 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact349 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact350 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact351 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic5 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact352 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic86 _ _ _ fact331 fact351 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact353 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic86 _ _ _ fact331 fact332 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact354 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic104 _ _ _ fact331 fact338 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact355 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic45 _ _ fact331 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact356 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact357 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic91 _ _ _ fact331 fact333 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact358 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic45 _ _ fact331 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact359 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic10 _ _ _ fact357 fact358 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact360 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact361 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact362 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic15 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact363 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact364 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact365 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic91 _ _ _ fact331 fact364 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact366 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic91 _ _ _ fact331 fact349 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact367 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact368 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact369 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic89 _ _ _ fact331 fact368 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact370 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic91 _ _ _ fact331 fact334 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact371 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact372 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic91 _ _ _ fact331 fact371 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact373 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic45 _ _ fact331 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact374 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact375 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic45 _ _ fact331 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact376 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact373 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact377 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic45 _ _ fact331 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact378 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact379 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact380 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact381 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact382 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact383 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact384 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition385 : Nonempty TopologyByExample.WarsawCircle := by
  have h667 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h667
theorem fact386 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h668 : Nonempty TopologyByExample.WarsawCircle := condition385
  propLogic3 _ _ fact384 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact387 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic14 _ _ fact386 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact388 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact389 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic86 _ _ _ fact386 fact388 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact390 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact391 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact390 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact392 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic86 _ _ _ fact386 fact391 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact393 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact394 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact395 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ fact393 fact394 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact396 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic86 _ _ _ fact386 fact395 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact397 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact398 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact399 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic86 _ _ _ fact386 fact398 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact400 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact401 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact402 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact401 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact403 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic86 _ _ _ fact386 fact402 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact404 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic45 _ _ fact386 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact405 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact404 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact406 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact407 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact408 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact409 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact410 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact411 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic89 _ _ _ fact386 fact410 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact412 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ _ fact388 fact383 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact413 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic91 _ _ _ fact386 fact412 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact414 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact415 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic91 _ _ _ fact386 fact414 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact416 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic91 _ _ _ fact386 fact393 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact417 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic15 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact418 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic14 _ _ fact417 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact419 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic14 _ _ fact417 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact420 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact421 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h735 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h734 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact420 h735
    exact h734
theorem fact422 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact421 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition423 : Nonempty TopologyByExample.OpenLongRay := by
  have h737 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h737
theorem fact424 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h738 : Nonempty TopologyByExample.OpenLongRay := condition423
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact425 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ fact424 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact426 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact427 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h744 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h743 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact426 h744
    exact h743
theorem fact428 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact427 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition429 : Nonempty TopologyByExample.LongLine := by
  have h746 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h746
theorem fact430 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h747 : Nonempty TopologyByExample.LongLine := condition429
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact431 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact432 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic127 _ _ _ _ _ fact425 fact430 fact431 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact433 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic41 _ _ _ fact417 fact432 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact434 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact435 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact436 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact435 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact437 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact436 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact438 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic128 _ _ _ _ _ fact425 fact430 fact434 fact437 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact439 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic42 _ _ _ fact417 fact438 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact440 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact441 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic129 _ _ _ _ _ fact425 fact430 fact440 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact442 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact417 fact441 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact443 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ _ fact439 fact442 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact444 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h769 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h768 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact420 h769
    exact h768
theorem fact445 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact446 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic19 _ _ _ _ fact444 fact421 fact445 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact447 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h772 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h771 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact426 h772
    exact h771
theorem fact448 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic126 _ _ _ _ _ fact425 fact430 fact446 fact447 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact449 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact417 fact448 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact450 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact451 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact450 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact452 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact453 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact454 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic21 _ _ _ fact451 fact453 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact455 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact456 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact455 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact457 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic126 _ _ _ _ _ fact425 fact430 fact454 fact456 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact458 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact417 fact457 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact459 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact460 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact459 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact461 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact460 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact462 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact461 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact463 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact464 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact463 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact465 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact464 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact466 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact465 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact467 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic126 _ _ _ _ _ fact425 fact430 fact462 fact466 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact468 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact417 fact467 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact469 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ fact417 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact470 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact471 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact472 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact471 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact473 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic128 _ _ _ _ _ fact425 fact430 fact472 fact455 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact474 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic42 _ _ _ fact417 fact473 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact475 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ _ fact474 fact418 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact476 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact475 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact477 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact476 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact478 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact479 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ fact417 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact480 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact481 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic18 _ _ fact480 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact482 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic129 _ _ _ _ _ fact425 fact430 fact481 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact483 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact417 fact482 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact484 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact485 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic20 _ _ _ _ fact421 fact445 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact486 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact487 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic128 _ _ _ _ _ fact425 fact430 fact485 fact486 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact488 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic42 _ _ _ fact417 fact487 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact489 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact464 fact431 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact490 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic130 _ _ _ _ _ fact425 fact430 fact489 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact491 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact417 fact490 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact492 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ fact417 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact493 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact494 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ fact417 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact495 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact496 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ fact417 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact497 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact496 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact498 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact475 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact499 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact500 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact499 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact501 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact502 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact503 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact504 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic40 _ _ _ fact502 fact503 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact505 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic51 _ _ _ fact500 fact504 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact506 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact500 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition507 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h872 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h872
theorem fact508 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h873 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition507
  propLogic3 _ _ fact506 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact509 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact503 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact510 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact506 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact511 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact512 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition513 : Nonempty TopologyByExample.KirchSpace := by
  have h881 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h881
theorem fact514 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h882 : Nonempty TopologyByExample.KirchSpace := condition513
  propLogic1 _ _ fact512 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact515 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic24 _ _ _ fact511 fact514 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact516 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact517 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact518 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic140 _ _ _ _ fact516 fact517 fact514 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact519 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic3 _ _ fact511 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact520 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact521 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact522 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact521 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact523 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic146 _ _ _ _ fact520 fact516 fact522 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact524 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact525 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact526 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact525 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact527 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact528 : R0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact527 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact529 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact530 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic30 _ _ _ fact528 fact529 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact531 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact532 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact533 : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogic6 _ _ _ fact511 fact527 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact534 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact533 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact535 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic31 _ _ _ fact532 fact514 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact536 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact537 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact538 : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h918 : Nonempty TopologyByExample.KirchSpace := condition513
  propLogic3 _ _ fact527 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact539 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact540 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic47 _ _ _ fact519 fact535 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact541 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic40 _ _ _ fact511 fact527 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact542 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact541 fact535 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact543 : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic30 _ _ _ fact516 fact530 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact544 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact516 fact515 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact545 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact546 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic137 _ _ _ fact512 fact514 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact547 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace :=
  propLogic40 _ _ _ fact532 fact511 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact548 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact527 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact549 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact532 fact514 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact550 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact551 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact529 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact552 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact553 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact552 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact554 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact555 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact556 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact555 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact557 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact556 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem fact558 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact559 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic47 _ _ _ fact558 fact554 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact560 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact561 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact562 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ fact561 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact563 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact564 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact563 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact565 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact566 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact565 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact567 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact568 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact569 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact568 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact570 : SequentialSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MADPsiSpace)))
theorem fact571 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic17 _ _ _ fact570 fact566 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact572 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic29 _ _ _ fact567 fact571 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact573 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact574 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact573 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact575 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogic6 _ _ _ fact562 fact574 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact576 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic30 _ _ _ fact573 fact566 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact577 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic29 _ _ _ fact561 fact555 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact578 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact577 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact579 : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact580 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact581 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic5 _ _ _ fact567 fact580 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact582 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ fact567 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact583 : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic40 _ _ _ fact573 fact582 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact584 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact583 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact585 : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogic32 _ _ _ fact561 fact574 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact586 : T25Space TopologyByExample.MADPsiSpace :=
  propLogic27 _ _ _ fact574 fact581 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact587 : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact588 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_countablyMetacompactSpace
theorem fact589 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact588 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.MixedRay)))
theorem fact590 : ¬(CountablyCompactSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact589 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact591 : ¬(CompactSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MixedRay)))
theorem fact592 : ¬(T1Space TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_t1Space
theorem fact593 : ¬(T2Space TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact594 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact593 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact595 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact594 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact596 : CompletelyNormalSpace TopologyByExample.MixedRay := inferInstance
theorem fact597 : T0Space TopologyByExample.MixedRay := inferInstance
theorem fact598 : ¬(R0Space TopologyByExample.MixedRay) :=
  propLogic8 _ _ _ fact597 fact592 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact599 : ¬(RegularSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact598 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.MixedRay)))
theorem fact600 : ¬(CompletelyRegularSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact599 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MixedRay)))
theorem fact601 : TopologyByExample.PathPreconnectedSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact587 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact602 : PreconnectedSpace TopologyByExample.MixedRay :=
  propLogic3 _ _ fact601 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MixedRay)))
theorem fact603 : ¬(DiscreteTopology TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact594 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact604 : ¬(T25Space TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact593 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact605 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MixedRay) :=
  propLogic0 _ _ fact604 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MixedRay)))
theorem fact606 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay := inferInstance
theorem fact607 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact608 : LocallyPathConnectedSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact607 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact609 : LocallyConnectedSpace TopologyByExample.MixedRay :=
  propLogic3 _ _ fact608 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MixedRay)))
theorem fact610 : NormalSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact596 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MixedRay)))
theorem fact611 : ¬(ParacompactSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact589 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact612 : ¬(PerfectlyNormalSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact589 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact613 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MixedRay) :=
  propLogic17 _ _ _ fact607 fact603 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MixedRay)))
theorem fact614 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.MixedRay) :=
  propLogic10 _ _ _ fact606 fact591 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.MixedRay)))
theorem fact615 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ _ fact610 fact614 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.MixedRay)))
theorem fact616 : ¬(TotallyDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact617 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact618 : ¬(TotallySeparatedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact593 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact619 : ¬(ZeroDimensionalSpace TopologyByExample.MixedRay) :=
  propLogic47 _ _ _ fact597 fact618 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MixedRay)))
theorem fact620 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact621 : Cardinal.mk (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact620 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact622 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1055 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1055
  have h1056 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1055
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1056
  have h1057 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1057
  have h1058 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1058
  have h1059 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1055
    let h_nonempty := h1056
    let h_no_bot := h1057
    let h_countable := h1058
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1055
    let h_nonempty := h1056
    let h_no_bot := h1057
    let h_countable := h1058
    let h_countable_coinitial := h1059
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact623 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact622 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition624 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h1062 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1062
  have h1063 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1062
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1063
  have h1061 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1062
    let h_nonempty := h1063
    exact (inferInstance))
  exact h1061
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition625 : Nonempty (WithTopology Bool ⊤) := by
  have h1066 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1066
  have h1065 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1066
    exact (inferInstance))
  exact h1065
theorem fact626 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1064 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1067 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic147 _ _ _ fact623 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact627 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact628 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact629 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1075 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1075
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1075
    exact (not_subsingleton X))
theorem fact630 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact628 fact629 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact631 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact630 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact632 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact627 fact631 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact633 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1079 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1080 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact632 («conditional_rule.product-completely-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact634 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact635 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact634 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact636 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1086 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic44 _ _ _ fact628 fact635 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact637 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact638 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact639 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1096 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1096
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1096
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact640 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact638 fact639 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact641 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ _ fact637 fact640 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact642 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact643 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1100 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1101 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic147 _ _ _ fact642 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact644 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact645 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact644 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact646 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact645 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact647 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact628 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact648 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact646 fact647 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact649 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1115 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1115
  have h1116 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1115
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1116
  have h1117 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1117
  have h1118 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1118
  have h1119 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1115
    let h_nonempty := h1116
    let h_no_bot := h1117
    let h_countable := h1118
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1115
    let h_nonempty := h1116
    let h_no_bot := h1117
    let h_countable := h1118
    let h_countable_coinitial := h1119
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact650 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1120 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic22 _ _ fact649 («conditional_rule.product-countably-metacompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact651 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact652 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic70 _ _ _ fact651 fact639 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact653 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ _ fact652 fact639 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact654 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1127 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic22 _ _ fact653 («conditional_rule.product-discrete-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact655 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact628 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact656 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact655 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact657 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic24 _ _ _ fact656 fact629 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact658 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1136 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1137 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact657 («conditional_rule.product-functionally-hausdorff» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact659 : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic47 _ _ _ fact621 fact654 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact660 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact661 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact660 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact662 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact628 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact663 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact664 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact661 fact663 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact665 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact660 fact662 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact666 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact628 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact667 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic24 _ _ _ fact627 fact629 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact668 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact666 fact667 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact669 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact668 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact670 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1162 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1163 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact669 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact671 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact635 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact672 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1168 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic42 _ _ _ fact628 fact671 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact673 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact649 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact674 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact673 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact675 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1175 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic22 _ _ fact674 («conditional_rule.product-paracompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact676 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact645 fact666 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact677 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact673 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact678 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1182 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic22 _ _ fact677 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact679 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1185 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1186 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic147 _ _ _ fact641 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact680 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1189 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1190 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact631 («conditional_rule.product-scattered» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact681 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact637 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact682 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact681 fact656 (fun _ _ ↦ «conditional_rule.product-strongly-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact683 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact654 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact684 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1199 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1200 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact630 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact685 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact630 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact686 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1205 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1206 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact685 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact687 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1209 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1210 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact668 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact688 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact628 fact629 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact689 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact647 fact688 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact690 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1217 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1218 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact689 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact691 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact662 fact688 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact692 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1223 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1224 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact691 («conditional_rule.product-totally-path-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact693 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact668 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact694 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1229 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1230 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact693 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact695 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact668 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact696 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1235 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1236 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic148 _ _ _ fact695 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact697 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ _ fact661 fact677 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact698 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1241 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition624
  have _h1242 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic147 _ _ _ fact697 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact699 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact700 : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact699 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact701 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact702 : ¬(Finite ℕ) :=
  have h1250 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1250
  (by
    let X := ℕ
    let h_infinite := h1250
    exact (Infinite.not_finite))
theorem fact703 : ¬(CompactSpace ℕ) :=
  propLogic24 _ _ _ fact701 fact702 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition704 : Nonempty ℕ := by
  have h1253 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1253
  have h1252 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1253
    exact (inferInstance))
  exact h1252
theorem fact705 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1254 : Nonempty ℕ := condition704
  have _h1255 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic97 _ _ _ fact703 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact706 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1258 : Nonempty ℕ := condition704
  have _h1259 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact632 («conditional_rule.product-completely-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact707 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact628 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact708 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact707 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact709 : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) :=
  have _h1266 : Nonempty ℕ := condition704
  propLogic44 _ _ _ fact701 fact708 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact710 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact711 : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ fact710 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact712 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact628 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact713 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact712 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact714 : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic27 _ _ _ fact711 fact713 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact715 : ¬(Subsingleton ℕ) :=
  propLogic1 _ _ fact702 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact716 : ¬(PreconnectedSpace ℕ) :=
  propLogic24 _ _ _ fact701 fact715 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact717 : ¬(PreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1281 : Nonempty ℕ := condition704
  have _h1282 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic97 _ _ _ fact716 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact718 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact701 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact719 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic3 _ _ fact718 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact720 : TopologyByExample.CountablyMetacompactSpace ℕ :=
  propLogic3 _ _ fact719 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ)))
theorem fact721 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact722 : TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic98 _ _ _ _ _ fact720 fact721 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact723 : ¬(DiscreteTopology (ℕ × WithTopology Bool ⊤)) :=
  have _h1294 : Nonempty ℕ := condition704
  propLogic22 _ _ fact688 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact724 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1297 : Nonempty ℕ := condition704
  have _h1298 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact657 («conditional_rule.product-functionally-hausdorff» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact725 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic47 _ _ _ fact700 fact723 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact726 : ¬(TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1303 : Nonempty ℕ := condition704
  have _h1304 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact669 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact727 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact628 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact728 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact727 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact729 : NormalSpace (ℕ × WithTopology Bool ⊤) :=
  have _h1311 : Nonempty ℕ := condition704
  propLogic42 _ _ _ fact701 fact728 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact730 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact701 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact731 : ParacompactSpace ℕ :=
  propLogic4 _ _ fact730 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact732 : ParacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic76 _ _ _ fact731 fact721 («conditional_rule.product-paracompact-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact733 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic1 _ _ fact716 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact734 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1322 : Nonempty ℕ := condition704
  have _h1323 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic97 _ _ _ fact733 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact735 : RegularSpace ℕ :=
  propLogic4 _ _ fact711 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact736 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact713 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact737 : RegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic27 _ _ _ fact735 fact736 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact738 : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1332 : Nonempty ℕ := condition704
  have _h1333 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact631 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact739 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic1 _ _ fact716 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
theorem fact740 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1338 : Nonempty ℕ := condition704
  have _h1339 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic97 _ _ _ fact739 («conditional_rule.product-strongly-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact741 : ¬(Subsingleton (ℕ × WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact723 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact742 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1344 : Nonempty ℕ := condition704
  have _h1345 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact630 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact743 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1348 : Nonempty ℕ := condition704
  have _h1349 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact685 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact744 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1352 : Nonempty ℕ := condition704
  have _h1353 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact668 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact745 : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1356 : Nonempty ℕ := condition704
  have _h1357 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact689 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact746 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1360 : Nonempty ℕ := condition704
  have _h1361 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact691 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact747 : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1364 : Nonempty ℕ := condition704
  have _h1365 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact693 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact748 : ¬(T25Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1368 : Nonempty ℕ := condition704
  have _h1369 : Nonempty (WithTopology Bool ⊤) := condition625
  propLogic33 _ _ _ fact695 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact749 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact701 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact750 : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic27 _ _ _ fact749 fact712 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact751 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact752 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact753 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact754 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact755 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact754 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact756 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact757 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact756 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact758 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact755 fact757 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact759 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic8 _ _ _ fact753 fact758 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact760 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic18 _ _ fact759 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact761 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact762 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic3 _ _ fact761 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact763 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact752 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact764 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact763 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact765 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic3 _ _ fact764 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact766 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact767 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact766 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition768 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1399 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1399
theorem fact769 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1400 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition768
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact770 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic109 _ _ fact769 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact771 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact772 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic22 _ _ fact756 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact773 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ _ fact753 fact757 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact774 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ _ fact754 fact773 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact775 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic131 _ _ _ _ fact767 fact774 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact776 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact752 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact777 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact751 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact778 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic131 _ _ _ _ fact767 fact774 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact779 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact780 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic4 _ _ fact779 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact781 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact782 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact781 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact783 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact784 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic36 _ _ fact783 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact785 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic52 _ _ _ fact780 fact784 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact786 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact787 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact788 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact789 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic34 _ _ _ fact779 fact788 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact790 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic54 _ _ _ fact789 fact785 («conditional_rule.open-extension-locally-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact791 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact792 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact791 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact793 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact779 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact794 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact795 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic35 _ _ _ fact792 fact794 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact796 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic16 _ _ fact795 («conditional_rule.open-extension-locally-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact797 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact788 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact798 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic28 _ _ _ fact797 fact793 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact799 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic16 _ _ fact798 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact800 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact801 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic36 _ _ fact781 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact802 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic13 _ _ fact801 («conditional_rule.open-extension-t0» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact803 : ¬(T1Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic1 _ _ fact802 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))))
theorem fact804 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition805 : Nontrivial TopologyByExample.HewittStarDoubledCircle := by
  have h1460 : Nontrivial TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1460
theorem fact806 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  have _h1461 : Nontrivial TopologyByExample.HewittStarDoubledCircle := condition805
  propLogic109 _ _ fact804 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact807 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition808 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h1466 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1466
theorem fact809 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1467 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact810 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact811 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
theorem fact812 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h1474 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic3 _ _ fact811 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact813 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact814 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact813 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact815 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact812 fact814 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact816 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic8 _ _ _ fact810 fact815 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact817 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact816 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact818 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic36 _ _ fact817 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact819 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1483 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact820 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact821 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact822 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ _ fact821 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))))
theorem fact823 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1492 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact824 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1495 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact825 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact826 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact827 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic136 _ _ _ fact826 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact828 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact829 : LocallyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact828 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact830 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic60 _ _ fact829 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact831 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic60 _ _ fact828 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact832 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1508 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact833 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact834 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic15 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact835 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact836 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1517 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact837 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1520 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact838 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact810 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact839 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic0 _ _ fact826 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact840 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic9 _ _ _ fact838 fact839 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact841 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic8 _ _ _ fact811 fact840 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact842 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic36 _ _ fact841 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact843 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact811 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact844 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic60 _ _ fact843 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact845 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1537 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact846 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1540 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact847 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1543 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact848 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1546 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact849 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1549 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact850 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1552 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact851 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1555 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition808
  propLogic12 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact852 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact853 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact852 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact854 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact855 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact854 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact856 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact855 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact857 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic0 _ _ fact856 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact858 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic30 _ _ _ fact853 fact857 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact859 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic36 _ _ fact858 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact860 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact861 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic60 _ _ fact860 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact862 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact860 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact863 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic60 _ _ fact862 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact864 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact865 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic60 _ _ fact864 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KhalimskyOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition866 : Nonempty TopologyByExample.KhalimskyOmegaOne := by
  have h1580 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  exact h1580
theorem fact867 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1581 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact868 : ¬(Subsingleton (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic1 _ _ fact867 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact869 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic8 _ _ _ fact865 fact868 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact870 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact871 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1588 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact872 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact873 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact874 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic36 _ _ fact873 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact875 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1595 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact876 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact877 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact878 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic3 _ _ fact877 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact879 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1604 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact880 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact881 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact882 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact883 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact881 fact882 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact884 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic0 _ _ fact883 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact885 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic136 _ _ _ fact884 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact886 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact887 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic60 _ _ fact886 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact888 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic36 _ _ fact883 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact889 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1619 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact890 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact891 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact892 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact893 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1628 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact894 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1631 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact895 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic15 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact896 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact864 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact897 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic60 _ _ fact896 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact898 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1640 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact899 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1643 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact900 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1646 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact901 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1649 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact902 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1652 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact903 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1655 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact904 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1658 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition866
  propLogic12 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition905 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := by
  have h1661 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1661
theorem fact906 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  have _h1662 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := condition905
  propLogic109 _ _ fact471 («conditional_rule.open-extension-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact907 : CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition908 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h1667 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1667
theorem fact909 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1668 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact910 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic60 _ _ fact446 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact911 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1673 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact912 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact913 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact914 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))))
theorem fact915 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1682 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact916 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1685 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact917 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact918 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact919 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic136 _ _ _ fact918 («conditional_rule.open-extension-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact920 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic60 _ _ fact434 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact921 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ fact440 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact922 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1698 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact923 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact924 : ParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ («conditional_rule.open-extension-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact925 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact926 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1707 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact927 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1710 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact928 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact929 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact930 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact929 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact931 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic17 _ _ _ fact928 fact930 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact932 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic13 _ _ fact931 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact933 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic36 _ _ fact932 («conditional_rule.open-extension-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact934 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic15 _ («conditional_rule.open-extension-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact935 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact936 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ fact935 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact937 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic60 _ _ fact936 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact938 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1729 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact939 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1732 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact940 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1735 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact941 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1738 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact942 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1741 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact943 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1744 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact944 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1747 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition908
  propLogic12 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact945 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact946 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact928 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact947 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ _ fact453 fact930 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact948 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact946 fact930 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact949 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact947 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact950 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ _ fact453 fact945 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact951 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem fact952 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
theorem fact953 : SecondCountableTopology TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instSecondCountableTopology
theorem fact954 : ¬(Countable TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_countable
theorem fact955 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ _ fact953 fact954 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact956 : ¬(DiscreteTopology TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.OverlappingInterval)))
theorem fact957 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic29 _ _ _ fact952 fact956 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.OverlappingInterval)))
theorem fact958 : CompactSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instCompactSpace
theorem fact959 : ¬(R0Space TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_r0Space
theorem fact960 : ¬(RegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact961 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact962 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact961 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact963 : PreirreducibleSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instPreirreducibleSpace
theorem fact964 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
theorem fact965 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact966 : ¬(CompletelyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic2 _ _ _ fact963 fact965 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact967 : ¬(CompletelyRegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact968 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact951 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact969 : PreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic3 _ _ fact968 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact970 : CountablyCompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact971 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact970 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact972 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic3 _ _ fact971 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact973 : ¬(Finite TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact954 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact974 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact963 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact975 : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OverlappingInterval)))
theorem fact976 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogic24 _ _ _ fact974 fact975 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact977 : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition978 : Nonempty TopologyByExample.OverlappingInterval := by
  have h1798 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  exact h1798
theorem fact979 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h1799 : Nonempty TopologyByExample.OverlappingInterval := condition978
  propLogic6 _ _ _ fact958 fact977 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact980 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact957 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact981 : LocallyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact963 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact982 : LocallyPathConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact952 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact983 : ¬(NormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic8 _ _ _ fact974 fact964 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact984 : ParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact985 : ¬(PerfectlyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic0 _ _ fact959 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact986 : ¬(T1Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact987 : ¬(T2Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact988 : ¬(TotallyDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact989 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact990 : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact987 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact991 : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact987 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact992 : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic9 _ _ _ fact981 fact985 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem fact993 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact994 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact993 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact995 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic4 _ _ fact994 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact996 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic4 _ _ fact995 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.Mysior)))
theorem fact997 : T2Space TopologyByExample.Mysior :=
  propLogic3 _ _ fact993 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition998 : Nonempty TopologyByExample.Mysior := by
  have h1839 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  exact h1839
theorem fact999 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  have _h1840 : Nonempty TopologyByExample.Mysior := condition998
  propLogic14 _ _ fact997 («conditional_rule.pathless-cone-not-biconnected» (X := (TopologyByExample.Mysior)))
theorem fact1000 : ¬(Subsingleton (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact999 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1001 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ _ fact996 fact1000 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1002 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1003 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact1004 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic0 _ _ fact1003 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact1005 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic36 _ _ fact1004 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.Mysior)))
theorem fact1006 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact1007 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1008 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic22 _ _ fact1007 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1009 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic0 _ _ fact1008 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1010 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic0 _ _ fact1009 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1011 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact1012 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact1011 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact1013 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic47 _ _ _ fact1012 fact1006 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1014 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic0 _ _ fact1013 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact1015 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic22 _ _ fact1014 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1016 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact1017 : ¬(CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic22 _ _ fact1016 («conditional_rule.pathless-cone-completely-regular-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1018 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic15 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.Mysior)))
theorem fact1019 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic22 _ _ fact1004 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1020 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic0 _ _ fact1019 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1021 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact993 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact1022 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic74 _ _ fact1021 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact1023 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic15 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.Mysior)))
theorem fact1024 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic0 _ _ fact1003 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact1025 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic30 _ _ _ fact994 fact1024 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact1026 : ¬(LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic22 _ _ fact1025 («conditional_rule.pathless-cone-locally-connected-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1027 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact1026 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1028 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic0 _ _ fact1027 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1029 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic22 _ _ fact1006 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1030 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1031 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic36 _ _ fact1030 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1032 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact1033 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic22 _ _ fact1032 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1034 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact1035 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic74 _ _ fact1034 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.Mysior)))
theorem fact1036 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact1037 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic74 _ _ fact1036 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.Mysior)))
theorem fact1038 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic9 _ _ _ fact1018 fact1020 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1039 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic8 _ _ _ fact1037 fact1038 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1040 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact1033 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1041 : T0Space TopologyByExample.Mysior :=
  propLogic3 _ _ fact1036 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact1042 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic74 _ _ fact1041 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.Mysior)))
theorem fact1043 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.Mysior)))
theorem fact1044 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact1038 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1045 : T25Space TopologyByExample.Mysior :=
  propLogic4 _ _ fact993 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact1046 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic74 _ _ fact1045 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact1047 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact1017 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1048 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1049 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1050 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1051 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1050 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1052 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic8 _ _ _ fact1049 fact1051 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1053 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1054 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1055 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1056 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1055 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1057 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1056 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1058 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1057 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1059 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1060 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1059 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1061 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic47 _ _ _ fact1060 fact1056 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1062 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1061 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1063 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1064 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1063 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1065 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1064 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1066 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1067 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1066 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1068 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1067 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1069 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact1070 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic31 _ _ _ fact1054 fact1069 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1071 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogic24 _ _ _ fact1064 fact1051 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1072 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1049 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1073 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1954 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1954
theorem fact1074 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h1955 : Nonempty TopologyByExample.PosetTwoZeros := condition1073
  propLogic6 _ _ _ fact1054 fact1072 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1075 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1050 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1076 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1053 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1077 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic30 _ _ _ fact1049 fact1070 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1078 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1063 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1079 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1048 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1080 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1081 : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1082 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic40 _ _ _ fact1080 fact1064 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1083 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1082 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1084 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic46 _ _ _ _ fact1059 fact1080 fact1056 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1085 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1076 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1086 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic17 _ _ _ fact1078 fact1070 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1087 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic10 _ _ _ fact1079 fact1070 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1088 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1089 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1090 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1091 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ _ fact1078 fact1056 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1092 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact1093 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1094 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact1093 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1095 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic0 _ _ fact1094 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1096 : Countable ℚ := inferInstance
theorem fact1097 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic3 _ _ fact1096 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact1098 : ¬(CompactSpace ℚ) :=
  propLogic0 _ _ fact1093 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1099 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact1100 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic58 _ _ _ fact1099 fact1092 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact1101 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ℚ) :=
  propLogic8 _ _ _ fact1096 fact1100 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (ℚ)))
theorem fact1102 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact1103 : PerfectlyNormalSpace ℚ :=
  propLogic4 _ _ fact1102 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact1104 : CompletelyNormalSpace ℚ :=
  propLogic3 _ _ fact1103 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact1105 : CompletelyRegularSpace ℚ :=
  propLogic4 _ _ fact1092 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact1106 : TopologyByExample.CountablyParacompactSpace ℚ :=
  propLogic3 _ _ fact1103 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℚ)))
theorem fact1107 : TopologyByExample.CountablyMetacompactSpace ℚ :=
  propLogic3 _ _ fact1106 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℚ)))
theorem fact1108 : ¬(DiscreteTopology ℚ) :=
  propLogic0 _ _ fact1093 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1109 : ZeroDimensionalSpace ℚ :=
  propLogic27 _ _ _ fact1096 fact1105 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1110 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact1102 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1111 : SecondCountableTopology ℚ :=
  propLogic40 _ _ _ fact1096 fact1110 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact1112 : T2Space ℚ :=
  propLogic4 _ _ fact1102 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact1113 : T1Space ℚ :=
  propLogic3 _ _ fact1112 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1114 : TopologyByExample.EmbeddableInRealLine ℚ :=
  propLogic56 _ _ _ _ fact1109 fact1111 fact1113 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℚ)))
theorem fact1115 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic4 _ _ fact1102 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
theorem fact1116 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic3 _ _ fact1115 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1117 : Nonempty ℚ := by
  have h2030 : Nonempty ℚ := inferInstance
  exact h2030
theorem fact1118 : TopologyByExample.HasClosedPoint ℚ :=
  have _h2031 : Nonempty ℚ := condition1117
  propLogic3 _ _ fact1113 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℚ)))
theorem fact1119 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic47 _ _ _ fact1097 fact1108 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact1120 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic30 _ _ _ fact1109 fact1095 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem fact1121 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic7 _ _ _ fact1112 fact1119 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact1122 : ParacompactSpace ℚ :=
  propLogic4 _ _ fact1102 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1123 : NormalSpace ℚ :=
  propLogic5 _ _ _ fact1122 fact1112 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1124 : RegularSpace ℚ :=
  propLogic4 _ _ fact1102 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact1125 : ¬(Subsingleton ℚ) :=
  have _h2046 : Nonempty ℚ := condition1117
  propLogic1 _ _ fact1099 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact1126 : T0Space ℚ :=
  propLogic3 _ _ fact1113 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1127 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic40 _ _ _ fact1096 fact1113 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
theorem fact1128 : TotallyDisconnectedSpace ℚ :=
  propLogic6 _ _ _ fact1114 fact1127 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (ℚ)))
theorem fact1129 : TotallySeparatedSpace ℚ :=
  propLogic32 _ _ _ fact1109 fact1126 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact1130 : T25Space ℚ :=
  propLogic4 _ _ fact1116 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℚ)))
theorem fact1131 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealsContinuumPower := TopologyByExample.realsContinuumPower_admitsTopologicalGroupStructure
theorem fact1132 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1133 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1134 : TopologyByExample.ArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic51 _ _ _ fact1132 fact1133 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1135 : BaireSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.baireSpace
theorem fact1136 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1131 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1137 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealsContinuumPower) := TopologyByExample.HomeoGroups.realsContinuumPower_not_compactOpenHomeoGroup
theorem fact1138 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1139 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1133 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1140 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1141 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1142 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1141 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1143 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1132 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1144 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1143 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1145 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RealsContinuumPower :=
  propLogic6 _ _ _ fact1138 fact1144 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1146 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2073 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2073
theorem fact1147 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2074 : Nonempty TopologyByExample.RealsContinuumPower := condition1146
  propLogic3 _ _ fact1143 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1148 : TopologyByExample.HomogeneousSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1136 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1149 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealsContinuumPower :=
  propLogic149 _ _ _ fact1148 fact1141 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (TopologyByExample.RealsContinuumPower)) (h2 := h2))
theorem fact1150 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1151 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic10 _ _ _ fact1150 fact1142 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1152 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealsContinuumPower) :=
  propLogic0 _ _ fact1151 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1153 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealsContinuumPower) :=
  propLogic150 _ _ _ _ _ _ fact1131 fact1132 fact1135 fact1149 fact1152 (fun _ _ _ _ _ ↦ «conditional_rule.group-baire-nowhere-locally-compact-cds-implies-punctiform» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1154 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic51 _ _ _ fact1132 fact1150 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1155 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1150 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1156 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1138 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1157 : ¬(Subsingleton TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1137 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1158 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic27 _ _ _ fact1144 fact1156 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1159 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact1160 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h2098 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h2098
  have h2099 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h2098
    exact (inferInstance))
  let : Nonempty ℝ := h2099
  have h2100 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h2100
  have h2101 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h2102 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h2098
    let h_nonempty := h2099
    let h_no_bot := h2100
    let h_embeds_in_reals := h2101
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h2098
    let h_nonempty := h2099
    let h_no_bot := h2100
    let h_embeds_in_reals := h2101
    let h_countable_coinitial := h2102
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1161 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic0 _ _ fact1160 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact1162 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem fact1163 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1164 : CompletelyNormalSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℝ)))
theorem fact1165 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1159 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1166 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1165 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1167 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h2112 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h2112
  have h2113 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h2112
    exact (inferInstance))
  let : Nonempty ℝ := h2113
  have h2114 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h2114
  have h2115 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h2116 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h2112
    let h_nonempty := h2113
    let h_no_bot := h2114
    let h_embeds_in_reals := h2115
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h2112
    let h_nonempty := h2113
    let h_no_bot := h2114
    let h_embeds_in_reals := h2115
    let h_countable_coinitial := h2116
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1168 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact1167 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact1169 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact1170 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1163 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact1171 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1163 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact1172 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic3 _ _ fact1171 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact1173 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact1174 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1173 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1175 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1176 : NormalSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1164 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℝ)))
theorem fact1177 : ¬(ParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact1168 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact1178 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1179 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h2138 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h2138
  (by
    let X := ℝ
    let h_nontrivial := h2138
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1180 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1181 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic10 _ _ _ fact1172 fact1160 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact1182 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic10 _ _ _ fact1174 fact1169 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem fact1183 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1184 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact1183 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1185 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := by
  have h2150 : (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
  have h2149 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) fact343 h2150
  exact h2149
theorem fact1186 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1187 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1188 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ _ fact351 fact1187 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1189 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic151 _ _ _ _ _ fact1187 fact349 fact364 fact343 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1190 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1191 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic51 _ _ _ fact328 fact333 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1192 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic17 _ _ _ fact1191 fact1186 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1193 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact350 fact1190 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1194 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact349 fact1193 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1195 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic9 _ _ _ fact332 fact1186 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1196 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact333 fact1186 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1197 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact1195 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1198 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ fact1188 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1199 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic9 _ _ _ fact364 fact344 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1200 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic72 _ _ _ fact630 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1201 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic15 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
theorem fact1202 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h2183 : Nonempty TopologyByExample.KirchSpace := condition513
  propLogic12 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1203 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic22 _ _ fact531 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1204 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic15 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1205 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic3 _ _ fact1204 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1206 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1207 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic22 _ _ fact542 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1208 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic22 _ _ fact530 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1209 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h2198 : Nonempty TopologyByExample.KirchSpace := condition513
  propLogic12 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1210 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic1 _ _ fact1202 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1211 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic47 _ _ _ fact1204 fact1210 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1212 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact1213 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact1212 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact1214 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact1215 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic8 _ _ _ fact1214 fact756 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1216 : Nontrivial TopologyByExample.HewittCondensedRudinArc := by
  have h2209 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2209
theorem fact1217 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h2210 : Nontrivial TopologyByExample.HewittCondensedRudinArc := condition1216
  propLogic152 _ _ _ _ _ _ fact769 fact281 fact1213 fact253 fact1215 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1218 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic87 _ _ _ _ _ fact769 fact281 fact1213 fact253 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1219 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic153 _ _ _ _ _ fact769 fact281 fact263 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1220 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic1 _ _ fact1217 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem fact1221 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic92 _ _ _ _ _ fact769 fact281 fact1214 fact259 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1222 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic88 _ _ _ _ _ fact769 fact281 fact756 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1223 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic92 _ _ _ _ _ fact769 fact281 fact1212 fact284 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1224 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic92 _ _ _ _ _ fact769 fact281 fact754 fact285 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1225 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic92 _ _ _ _ _ fact769 fact281 fact753 fact252 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1226 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1227 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1226 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1228 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h2232 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h2232
theorem fact1229 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h2233 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1228
  propLogic3 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1230 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1231 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact1230 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1232 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h2238 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2238
theorem fact1233 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h2239 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition1232
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1234 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1235 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1236 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1237 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1238 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1237 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1239 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic80 _ _ _ _ fact1227 fact1236 fact1238 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1240 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1239 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1241 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h2247 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2247
theorem fact1242 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  have _h2248 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition1241
  propLogic152 _ _ _ _ _ _ fact1229 fact1233 fact1234 fact1235 fact1240 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1243 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1244 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2253 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h2252 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1243 h2253
    exact h2252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1245 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2254 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h2251 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1244 h2254
    exact h2251
theorem fact1246 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1247 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1248 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact1247 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1249 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic87 _ _ _ _ _ fact1229 fact1233 fact1245 fact1248 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1250 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2264 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h2263 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1244 h2264
    exact h2263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1251 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2267 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2266 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1243 h2267
    exact h2266
theorem fact1252 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1251 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1253 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact1250 fact1252 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1254 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact1253 fact1252 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1255 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1256 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1257 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1256 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1258 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ fact1255 fact1257 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1259 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic87 _ _ _ _ _ fact1229 fact1233 fact1254 fact1258 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1260 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic87 _ _ _ _ _ fact1229 fact1233 fact1234 fact1235 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1261 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1262 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ _ fact1254 fact1261 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1263 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1264 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact1263 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1265 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic87 _ _ _ _ _ fact1229 fact1233 fact1262 fact1264 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1266 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic1 _ _ fact1242 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))))
theorem fact1267 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1268 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic90 _ _ _ _ _ fact1229 fact1233 fact1267 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1269 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact1245 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1270 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1271 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ _ fact1256 fact1270 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1272 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic92 _ _ _ _ _ fact1229 fact1233 fact1269 fact1271 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1273 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic92 _ _ _ _ _ fact1229 fact1233 fact1253 fact1255 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1274 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1275 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic92 _ _ _ _ _ fact1229 fact1233 fact1261 fact1274 («conditional_rule.wedge-t0» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1276 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic92 _ _ _ _ _ fact1229 fact1233 fact1227 fact1231 («conditional_rule.wedge-t1» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1277 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic92 _ _ _ _ _ fact1229 fact1233 fact1250 fact1270 («conditional_rule.wedge-t2» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1278 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic92 _ _ _ _ _ fact1229 fact1233 fact1226 fact1230 («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1279 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic27 _ _ _ fact1261 fact1253 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1280 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1264 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1281 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic92 _ _ _ _ _ fact1229 fact1233 fact1279 fact1280 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
