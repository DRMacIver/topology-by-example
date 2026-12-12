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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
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
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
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
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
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
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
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
import TopologyByExample.Theorems.UniformCone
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
  propLogic32 _ _ _ fact0 fact6 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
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
  propLogic35 _ _ _ fact17 fact24 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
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
theorem fact36 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact37 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact38 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition39 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h68 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h68
theorem fact40 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h69 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition39
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact41 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic13 _ _ _ fact36 fact40 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact42 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact43 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h74 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition39
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact44 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact45 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact46 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact47 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact48 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact49 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact50 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact51 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact52 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact53 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact54 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact55 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ _ fact52 fact54 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact56 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact57 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact58 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact59 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact60 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic27 _ _ _ fact59 fact44 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact61 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ fact60 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact62 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact63 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact64 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h109 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition39
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact65 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact66 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact67 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic132 _ _ _ _ _ fact65 fact52 fact66 fact60 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact68 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact69 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact70 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic14 _ _ _ fact36 fact61 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact71 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact73 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic69 _ _ _ fact63 fact40 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact74 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact56 fact61 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact75 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact77 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact69 fact44 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact56 fact68 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact79 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h139 : Countable ℕ := inferInstance
  let : Countable ℕ := h139
  have h140 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h140
  (by
    let X := ℕ
    let h_countable := h139
    let h_infinite := h140
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact80 : ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact79 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact81 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h143 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h143
  (by
    let X := ℕ
    let h_infinite := h143
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact82 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact83 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h148 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h148
  (by
    let X := ℕ
    let h_infinite := h148
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact84 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact85 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℕ)))
theorem fact86 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h155 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h155
  (by
    let X := ℕ
    let h_infinite := h155
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact87 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact88 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact89 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic15 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact90 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact91 : Countable (CofiniteTopology ℕ) :=
  have h163 : Countable ℕ := inferInstance
  let : Countable ℕ := h163
  (by
    let X := ℕ
    let h_countable := h163
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact92 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h166 : Countable ℕ := inferInstance
  let : Countable ℕ := h166
  (by
    let X := ℕ
    let h_countable := h166
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact93 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact94 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h169 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h169
  (by
    let X := ℕ
    let h_infinite := h169
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact95 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition96 : Nonempty (CofiniteTopology ℕ) := by
  have h171 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h171
  have h170 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h171
    exact (inferInstance))
  exact h170
theorem fact97 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h172 : Nonempty (CofiniteTopology ℕ) := condition96
  propLogic133 _ _ _ _ _ _ fact82 fact92 fact93 fact94 fact95 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact98 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact91 fact97 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact99 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h176 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h176
  (by
    let X := ℕ
    let h_infinite := h176
    exact (inferInstance))
theorem fact100 : TopologyByExample.MetacompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (CofiniteTopology ℕ)))
theorem fact101 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (CofiniteTopology ℕ)))
theorem fact102 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact103 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact104 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact105 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h188 : Nonempty (CofiniteTopology ℕ) := condition96
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact106 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact107 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ _ fact99 fact79 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact108 : ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact107 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact109 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact110 : ParacompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact111 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact112 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact113 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact112 fact103 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact114 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact115 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ fact114 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact116 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℕ)) :=
  propLogic53 _ _ _ fact112 fact115 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact117 : ¬(Subsingleton (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact118 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic12 _ _ _ fact99 fact102 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact119 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact120 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact121 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact122 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact123 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact124 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact125 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact126 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic27 _ _ _ fact122 fact125 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact127 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact128 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact129 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact121 fact123 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact130 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic15 _ _ _ fact128 fact129 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact131 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact127 fact130 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact132 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact133 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact134 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact130 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact135 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact136 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact137 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic14 _ _ _ fact127 fact123 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact138 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic33 _ _ _ _ fact135 fact136 fact137 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact139 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact140 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic134 _ _ _ _ fact127 fact121 fact123 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact141 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact142 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic27 _ _ _ fact128 fact125 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact143 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition144 : Nonempty TopologyByExample.DispersionCantorChain := by
  have h254 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  exact h254
theorem fact145 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h255 : Nonempty TopologyByExample.DispersionCantorChain := condition144
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact146 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact136 fact137 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact147 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact148 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact122 fact141 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact149 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic135 _ _ _ _ fact143 fact122 fact146 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact150 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic30 _ _ _ fact143 fact121 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact151 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic14 _ _ _ fact150 fact141 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact152 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic50 _ _ _ _ fact121 fact146 fact129 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact153 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact154 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact127 fact130 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact155 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact156 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact139 fact141 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact157 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact158 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact159 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact139 fact147 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact160 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact161 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition162 : Nonempty ℝ := by
  have h286 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition163 : Nonempty (WithTopology Bool ⊤) := by
  have h289 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h289
  have h288 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h289
    exact (inferInstance))
  exact h288
theorem fact164 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h287 : Nonempty ℝ := condition162
  have _h290 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic107 _ _ _ fact161 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact165 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact166 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact167 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h298 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h298
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h298
    exact (not_subsingleton X))
theorem fact168 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact169 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact168 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact170 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact165 fact169 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact171 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h302 : Nonempty ℝ := condition162
  have _h303 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact170 («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact172 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact173 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h307 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h306 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact172 h307
    exact h306
theorem fact174 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h308 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic46 _ _ _ fact166 fact173 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact175 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact176 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact177 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact178 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact179 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic30 _ _ _ fact176 fact178 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact180 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact181 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact182 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact183 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic30 _ _ _ fact181 fact182 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact184 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact185 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact184 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact186 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact187 : T2Space ℝ :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact188 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic8 _ _ _ fact185 fact187 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact189 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact190 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact191 : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic108 _ _ _ _ _ fact189 fact190 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact192 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact193 : ¬(Subsingleton ℝ) :=
  have _h338 : Nonempty ℝ := condition162
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact194 : ¬(DiscreteTopology ℝ) :=
  propLogic69 _ _ _ fact181 fact193 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact195 : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h341 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic25 _ _ fact194 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact196 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact197 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact198 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact197 fact167 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact199 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h350 : Nonempty ℝ := condition162
  have _h351 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact198 («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact201 : BaireSpace ℝ :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact202 : T1Space ℝ :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact203 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact204 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic14 _ _ _ fact204 fact194 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact206 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact207 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact182 fact206 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact208 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h368 : Nonempty ℝ := condition162
  have _h369 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic136 _ _ _ _ _ _ _ _ _ _ _ _ _ fact201 fact202 fact205 fact207 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact209 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact210 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact211 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact212 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact213 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact214 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic30 _ _ _ fact211 fact213 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact215 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact216 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact217 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic27 _ _ _ fact165 fact167 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact218 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact216 fact217 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact219 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact218 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact220 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h390 : Nonempty ℝ := condition162
  have _h391 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact219 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact221 : NormalSpace ℝ :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact222 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact223 : PerfectlyNormalSpace ℝ :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact224 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact225 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact226 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact227 : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic137 _ _ _ _ _ _ _ _ _ _ _ fact221 fact224 fact190 fact225 fact226 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact228 : ParacompactSpace ℝ :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact229 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic85 _ _ _ fact228 fact190 («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact230 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact231 : PerfectlyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h413 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic44 _ _ _ fact166 fact223 («conditional_rule.product-indiscrete-perfectly-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact232 : RegularSpace ℝ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact233 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic30 _ _ _ fact232 fact225 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact234 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h420 : Nonempty ℝ := condition162
  have _h421 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact169 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact235 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact236 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact237 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic30 _ _ _ fact236 fact226 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact238 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact239 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic14 _ _ _ fact238 fact161 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact240 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact241 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h432 : Nonempty ℝ := condition162
  have _h433 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic107 _ _ _ fact240 («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact242 : ¬(Subsingleton (ℝ × WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact243 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h438 : Nonempty ℝ := condition162
  have _h439 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact168 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact244 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact245 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h444 : Nonempty ℝ := condition162
  have _h445 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact244 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact246 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h448 : Nonempty ℝ := condition162
  have _h449 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact218 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact247 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h452 : Nonempty ℝ := condition162
  have _h453 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact207 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact248 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact212 fact206 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact249 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h458 : Nonempty ℝ := condition162
  have _h459 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact248 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact250 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact251 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h464 : Nonempty ℝ := condition162
  have _h465 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact250 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact252 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact253 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h470 : Nonempty ℝ := condition162
  have _h471 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic36 _ _ _ fact252 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact254 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact255 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic12 _ _ _ fact181 fact254 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact256 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h478 : Nonempty ℝ := condition162
  have _h479 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic107 _ _ _ fact255 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact257 : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
theorem fact258 : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) :=
  propLogic42 _ _ fact257 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1))
theorem fact259 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact260 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact261 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact262 : CompletelyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact263 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact264 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact265 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ _ fact263 fact264 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact266 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact267 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact268 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact269 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ _ fact265 fact268 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact270 : ¬(Countable TopologyByExample.ErdosNormExtension) :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact271 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact272 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact273 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact274 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact275 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact276 : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
theorem fact277 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) :=
  propLogic14 _ _ _ fact276 fact270 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact278 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact279 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact280 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact281 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic30 _ _ _ fact278 fact275 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact282 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic35 _ _ _ fact278 fact280 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact283 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition284 : Nonempty TopologyByExample.Gao.Space := by
  have h524 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h524
theorem fact285 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h525 : Nonempty TopologyByExample.Gao.Space := condition284
  propLogic7 _ _ fact283 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
theorem fact286 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_biconnected
theorem fact287 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact288 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact289 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ fact288 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact290 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ fact289 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact291 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact292 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact291 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact293 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact294 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact292 fact293 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact295 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ fact293 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact296 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic13 _ _ _ fact291 fact295 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact297 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact291 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact298 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic7 _ _ fact293 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact299 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic13 _ _ _ fact297 fact298 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact300 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact301 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact302 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact303 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact304 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact305 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic7 _ _ fact304 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact306 : ¬(Subsingleton TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem fact307 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Gao.Space) :=
  propLogic27 _ _ _ fact297 fact306 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact308 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ fact293 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact309 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact310 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact311 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic9 _ _ _ fact310 fact309 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact312 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ fact311 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact313 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact314 : ¬(ParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact315 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact316 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact317 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact316 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact318 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic32 _ _ _ fact317 fact288 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact319 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Gao.Space)))
theorem fact320 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact321 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic12 _ _ _ fact303 fact309 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact322 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic9 _ _ _ fact292 fact305 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact323 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic35 _ _ _ fact301 fact306 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact324 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact325 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact326 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic12 _ _ _ fact292 fact293 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact327 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
theorem fact328 : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.HewittBernsteinTPD.not_subsingleton
theorem fact329 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic13 _ _ _ fact327 fact328 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact330 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact331 : RegularSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.regularSpace
theorem fact332 : T1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact333 : T0Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact334 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
theorem fact335 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic27 _ _ _ fact334 fact328 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact336 : ¬(CompletelyRegularSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic53 _ _ _ fact333 fact335 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact337 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic9 _ _ _ fact331 fact336 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact338 : ¬(CompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic7 _ _ fact337 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact339 : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
theorem fact340 : PreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact341 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ _ fact340 fact329 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact342 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic15 _ _ _ fact339 fact341 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact343 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact344 : ¬(NormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic15 _ _ _ fact334 fact343 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact345 : ¬(CompletelyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic7 _ _ fact344 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact346 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
theorem fact347 : ¬(DiscreteTopology TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic69 _ _ _ fact340 fact328 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition348 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := by
  have h622 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := inferInstance
  exact h622
theorem fact349 : TopologyByExample.HasClosedPoint TopologyByExample.HewittBernsteinTPD.Space :=
  have _h623 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := condition348
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact350 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic15 _ _ _ fact339 fact329 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact351 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic7 _ _ fact341 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact352 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact335 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact353 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic7 _ _ fact352 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact354 : ¬(ParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic32 _ _ _ fact331 fact344 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact355 : ¬(PerfectlyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact345 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact356 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic12 _ _ _ fact340 fact328 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact357 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic15 _ _ _ fact332 fact356 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact358 : T25Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic30 _ _ _ fact333 fact331 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact359 : T2Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact360 : ¬(TotallySeparatedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact335 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact361 : ¬(ZeroDimensionalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic35 _ _ _ fact333 fact360 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact362 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact363 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact364 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic6 _ _ _ fact362 fact363 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact365 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact366 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact362 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact367 : T0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact368 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact369 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact370 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogic27 _ _ _ fact368 fact369 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact371 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogic53 _ _ _ fact367 fact370 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact372 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic9 _ _ _ fact365 fact371 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact373 : ¬(CompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact372 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact374 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact375 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact376 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact375 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact377 : R0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact378 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact379 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact378 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact380 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact381 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic10 _ _ _ fact377 fact380 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact382 : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic15 _ _ _ fact368 fact381 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact383 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact382 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact384 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact385 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
theorem fact386 : ¬(DiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact378 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition387 : Nonempty TopologyByExample.HewittCondensedComb := by
  have h686 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h686
theorem fact388 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h687 : Nonempty TopologyByExample.HewittCondensedComb := condition387
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact389 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic35 _ _ _ fact363 fact369 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact390 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedComb) :=
  propLogic27 _ _ _ fact366 fact389 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact391 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact392 : ¬(ParacompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic32 _ _ _ fact362 fact382 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact393 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact383 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact394 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ _ fact364 fact369 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact395 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact389 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact396 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact397 : T25Space TopologyByExample.HewittCondensedComb :=
  propLogic30 _ _ _ fact367 fact365 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact398 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic35 _ _ _ fact367 fact396 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact399 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem fact400 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem fact401 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact402 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic7 _ _ fact400 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact403 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic7 _ _ fact402 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact404 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem fact405 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem fact406 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact405 fact399 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact407 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogic15 _ _ _ fact404 fact406 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact408 : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic7 _ _ fact407 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact409 : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic32 _ _ _ fact405 fact399 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact410 : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogic13 _ _ _ fact404 fact409 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact411 : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact404 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact412 : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic7 _ _ fact402 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact413 : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact399 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact414 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTelophase) :=
  propLogic27 _ _ _ fact404 fact413 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact415 : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition416 : Nonempty TopologyByExample.HewittTelophase := by
  have h734 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  exact h734
theorem fact417 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h735 : Nonempty TopologyByExample.HewittTelophase := condition416
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem fact418 : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact419 : LocallyConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact420 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic4 _ _ _ fact411 fact418 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact421 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact422 : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogic138 _ _ _ _ fact420 fact405 fact399 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact423 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic12 _ _ _ fact411 fact413 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact424 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogic15 _ _ _ fact415 fact423 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact425 : T0Space TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem fact426 : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogic139 _ _ _ _ fact411 fact405 fact399 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact427 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact418 fact412 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact428 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact429 : ¬(T25Space TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact430 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic12 _ _ _ fact411 fact409 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact431 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact432 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h768 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h767 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact431 h768
    exact h767
theorem fact433 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition434 : Nonempty TopologyByExample.LongRay := by
  have h770 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h770
theorem fact435 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h771 : Nonempty TopologyByExample.LongRay := condition434
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact436 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ _ fact435 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact437 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact438 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic7 _ _ fact437 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact439 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic43 _ _ _ fact436 fact438 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact440 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic18 _ _ fact436 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact441 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h782 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h781 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact431 h782
    exact h781
theorem fact442 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact443 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic22 _ _ _ _ fact441 fact432 fact442 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact444 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic46 _ _ _ fact436 fact443 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact445 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic23 _ _ _ _ fact432 fact442 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact446 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic46 _ _ _ fact436 fact445 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact447 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact448 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact449 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact448 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact450 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic24 _ _ _ fact447 fact449 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact451 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic46 _ _ _ fact436 fact450 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact452 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic47 _ _ fact436 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact453 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact454 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact455 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact456 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic7 _ _ fact455 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact457 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic19 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact458 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact440 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact459 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic47 _ _ fact436 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact460 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic11 _ _ _ fact450 fact437 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact461 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic45 _ _ _ fact436 fact460 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact462 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic23 _ _ _ _ fact432 fact442 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact463 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic44 _ _ _ fact436 fact462 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact464 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic45 _ _ _ fact436 fact437 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact465 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic23 _ _ _ _ fact432 fact442 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact466 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic44 _ _ _ fact436 fact465 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact467 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact468 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h830 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h829 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact467 h830
    exact h829
theorem fact469 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition470 : Nonempty TopologyByExample.OpenLongRay := by
  have h832 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h832
theorem fact471 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h833 : Nonempty TopologyByExample.OpenLongRay := condition470
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact472 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ fact471 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact473 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact474 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact472 fact473 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact475 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic18 _ _ fact472 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact476 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact477 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact472 fact476 («conditional_rule.indiscrete-loop-blowup-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact478 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact479 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact472 fact478 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact480 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact481 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic45 _ _ _ fact472 fact480 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact482 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic15 _ _ _ fact479 fact481 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact483 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h852 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h851 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact467 h852
    exact h851
theorem fact484 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact485 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ _ fact483 fact468 fact484 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact486 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact472 fact485 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact487 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact468 fact484 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact488 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact472 fact487 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact489 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact490 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact489 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact491 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact492 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact491 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact493 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ _ fact490 fact492 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact494 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact472 fact493 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact495 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact496 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact495 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact497 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact496 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact498 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic46 _ _ _ fact472 fact497 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact499 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact472 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact500 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact499 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact501 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact472 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact502 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact501 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact503 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact502 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact504 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact505 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact504 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact506 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic19 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact507 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact472 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact508 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact509 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic21 _ _ fact508 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact510 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic45 _ _ _ fact472 fact509 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact511 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact510 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact512 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact468 fact484 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact513 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact472 fact512 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact514 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact515 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact472 fact514 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact516 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact517 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact472 fact516 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact518 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ _ fact468 fact484 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact519 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact472 fact518 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact520 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact501 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact521 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact472 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact522 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic47 _ _ fact472 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact523 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic7 _ _ fact522 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact524 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact523 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact525 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact526 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h929 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h928 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact525 h929
    exact h928
theorem fact527 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact526 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition528 : Nonempty TopologyByExample.LongLine := by
  have h931 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h931
theorem fact529 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h932 : Nonempty TopologyByExample.LongLine := condition528
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact530 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact531 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic140 _ _ _ fact529 fact530 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.LongLine)))
theorem fact532 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact533 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic128 _ _ _ fact529 fact532 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact534 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact533 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact535 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact534 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact536 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h943 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h942 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact525 h943
    exact h942
theorem fact537 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ fact529 fact536 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.LongLine)))
theorem fact538 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact539 : RegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact526 fact538 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact540 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact539 fact538 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact541 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ fact529 fact540 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact542 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact543 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact542 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact544 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ fact529 fact543 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.LongLine)))
theorem fact545 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact546 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact545 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact547 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact546 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact548 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact547 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact549 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic115 _ _ _ fact529 fact548 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact550 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic47 _ _ fact529 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact551 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact550 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact552 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact553 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact552 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact554 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic130 _ _ _ fact529 fact553 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact555 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic47 _ _ fact529 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact556 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic10 _ _ _ fact554 fact555 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact557 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact556 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact558 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact557 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact559 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact536 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact560 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic130 _ _ _ fact529 fact559 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.LongLine)))
theorem fact561 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact546 fact530 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact562 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic128 _ _ _ fact529 fact561 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact563 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic130 _ _ _ fact529 fact539 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.LongLine)))
theorem fact564 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic47 _ _ fact529 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.LongLine)))
theorem fact565 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact564 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact566 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic47 _ _ fact529 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.LongLine)))
theorem fact567 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact564 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact568 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic47 _ _ fact529 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact569 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact568 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact570 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact556 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact571 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact572 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact571 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition573 : Nonempty TopologyByExample.RudinArcSpace := by
  have h1007 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h1007
theorem fact574 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h1008 : Nonempty TopologyByExample.RudinArcSpace := condition573
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact575 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact576 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact577 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ _ fact575 fact576 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact578 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ _ fact571 fact577 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact579 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic115 _ _ _ fact574 fact578 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact580 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic18 _ _ fact574 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact581 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact582 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact581 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact583 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic32 _ _ _ fact571 fact582 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact584 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact583 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact585 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic140 _ _ _ fact574 fact584 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact586 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact587 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact588 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic128 _ _ _ fact574 fact587 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact589 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact588 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact590 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact589 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact591 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic140 _ _ _ fact574 fact586 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact592 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact593 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact594 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ _ fact592 fact593 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact595 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic115 _ _ _ fact574 fact594 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact596 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic115 _ _ _ fact574 fact575 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact597 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic140 _ _ _ fact574 fact581 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact598 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact599 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact598 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact600 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact576 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact601 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact602 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic10 _ _ _ fact600 fact601 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact603 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact604 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact603 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact605 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic19 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact606 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact580 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact607 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact576 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact608 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact607 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact609 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact592 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact610 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact581 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact611 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact610 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact612 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic128 _ _ _ fact574 fact611 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact613 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact577 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact614 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ fact594 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact615 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact614 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact616 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact617 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact616 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact618 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact619 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact616 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact620 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact621 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact620 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact622 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact623 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact618 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact624 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic18 _ _ fact574 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact625 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic18 _ _ fact574 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact626 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic140 _ _ _ fact574 fact584 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact627 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic128 _ _ _ fact574 fact587 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact628 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact627 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact629 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact628 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact630 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic140 _ _ _ fact574 fact586 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact631 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic115 _ _ _ fact574 fact594 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact632 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic115 _ _ _ fact574 fact575 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact633 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic140 _ _ _ fact574 fact581 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact634 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact635 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact634 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact636 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact577 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact637 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic10 _ _ _ fact636 fact624 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact638 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact639 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact638 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact640 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact625 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact641 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact642 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact607 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact643 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact592 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact644 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic128 _ _ _ fact574 fact611 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact645 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic130 _ _ _ fact574 fact614 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact646 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact647 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact646 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact648 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact649 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact650 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic47 _ _ fact574 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact651 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic7 _ _ fact650 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact652 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact653 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact654 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact653 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact655 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact654 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact656 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact655 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition657 : Nonempty TopologyByExample.WarsawCircle := by
  have h1163 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1163
theorem fact658 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h1164 : Nonempty TopologyByExample.WarsawCircle := condition657
  propLogic0 _ _ fact656 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact659 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact654 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact660 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact661 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact658 fact660 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact662 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact654 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact663 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact664 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact663 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact665 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ _ fact662 fact664 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact666 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact658 fact665 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact667 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact668 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact667 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact669 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact658 fact668 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact670 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact663 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact671 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact670 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact672 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact671 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact673 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic115 _ _ _ fact658 fact672 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact674 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic19 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact675 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact676 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic128 _ _ _ fact658 fact675 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact677 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ fact663 fact655 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact678 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic130 _ _ _ fact658 fact677 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact679 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact663 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact680 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic130 _ _ _ fact658 fact679 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact681 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact682 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact681 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact683 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic130 _ _ _ fact658 fact682 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact684 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic130 _ _ _ fact658 fact662 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact685 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact686 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact687 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact686 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact688 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic27 _ _ _ fact685 fact687 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact689 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) := TopologyByExample.IntegerBroom.not_not_isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition690 : Nonempty TopologyByExample.IntegerBroom := by
  have h1214 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h1214
theorem fact691 : ¬(BaireSpace TopologyByExample.IntegerBroom) :=
  have _h1215 : Nonempty TopologyByExample.IntegerBroom := condition690
  propLogic7 _ _ fact689 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.IntegerBroom)))
theorem fact692 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact693 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact691 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact694 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact695 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact696 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact695 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact697 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact696 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact698 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact699 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact698 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact700 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact699 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact701 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact692 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact702 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact701 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact703 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact702 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact704 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact705 : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact704 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact706 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact698 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact707 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) :=
  propLogic27 _ _ _ fact706 fact687 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact708 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact709 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h1240 : Nonempty TopologyByExample.IntegerBroom := condition690
  propLogic3 _ _ _ fact692 fact708 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact710 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact686 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact711 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact712 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact711 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact713 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ fact696 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact714 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact698 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact715 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact692 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact716 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact694 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact717 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact691 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem fact718 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic83 _ _ _ _ fact685 fact714 fact716 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact719 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact692 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact720 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic32 _ _ _ fact719 fact696 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact721 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact718 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact722 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic35 _ _ _ fact699 fact687 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact723 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact720 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact724 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact720 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact725 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact697 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact726 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic6 _ _ _ fact526 fact542 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact727 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ fact532 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact728 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact727 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact729 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLine) :=
  propLogic53 _ _ _ fact552 fact728 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact730 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ fact727 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact731 : ¬(Finite TopologyByExample.LongLine) :=
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact732 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact733 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogic3 _ _ _ fact540 fact732 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact734 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LongLine) :=
  propLogic1 _ _ fact729 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LongLine)))
theorem fact735 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact532 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact736 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact553 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact737 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ _ fact552 fact728 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact738 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic35 _ _ _ fact540 fact735 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact739 : ¬(Subsingleton TopologyByExample.LongLine) :=
  propLogic1 _ _ fact731 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.LongLine)))
theorem fact740 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact543 fact728 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact741 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact553 fact728 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact742 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact740 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact743 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLine) :=
  propLogic10 _ _ _ fact529 fact530 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact744 : T25Space TopologyByExample.LongLine :=
  propLogic30 _ _ _ fact732 fact539 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact745 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact543 fact735 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact746 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact747 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ fact746 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact748 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic7 _ _ fact747 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact749 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic7 _ _ fact746 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact750 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact751 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact750 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact752 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ _ fact750 fact748 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact753 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact754 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact449 fact748 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact755 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact751 fact748 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact756 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact754 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact757 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact449 fact749 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact758 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact759 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact758 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact760 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact761 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact760 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact762 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact761 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact763 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact762 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem fact764 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact765 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic35 _ _ _ fact764 fact760 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact766 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact765 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact767 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact768 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact767 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact769 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact770 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact769 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact771 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact760 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact772 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact771 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact773 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact774 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact775 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact774 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact776 : SequentialSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact775 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MADPsiSpace)))
theorem fact777 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic9 _ _ _ fact776 fact772 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact778 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic53 _ _ _ fact773 fact777 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact779 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact780 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact779 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact781 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ _ fact768 fact780 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact782 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic32 _ _ _ fact779 fact772 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact783 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic53 _ _ _ fact767 fact761 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact784 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact785 : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact760 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact786 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact787 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic8 _ _ _ fact773 fact786 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact788 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact773 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact789 : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ _ fact779 fact788 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact790 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact789 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact791 : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogic5 _ _ _ fact767 fact780 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact792 : T25Space TopologyByExample.MADPsiSpace :=
  propLogic30 _ _ _ fact780 fact787 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact793 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
theorem fact794 : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
theorem fact795 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
theorem fact796 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
theorem fact797 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic15 _ _ _ fact795 fact796 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact798 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
theorem fact799 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
theorem fact800 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact799 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact801 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact794 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact802 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic13 _ _ _ fact800 fact801 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact803 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact799 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact804 : PreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact803 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact805 : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
theorem fact806 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic2 _ _ fact805 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact807 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact806 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact808 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic12 _ _ _ fact795 fact796 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact809 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic7 _ _ fact808 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact810 : ¬(Subsingleton TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact811 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic27 _ _ _ fact800 fact810 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact812 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic14 _ _ _ fact799 fact794 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact813 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact798 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact814 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic7 _ _ fact813 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact815 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic10 _ _ _ fact805 fact794 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact816 : ¬(R0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic14 _ _ _ fact799 fact801 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact817 : ¬(RegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact816 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact818 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
theorem fact819 : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition820 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := by
  have h1423 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nonempty
  exact h1423
theorem fact821 : ¬(T1Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  have _h1424 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := condition820
  propLogic1 _ _ fact812 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact822 : ¬(T2Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact821 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact823 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact821 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact824 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic35 _ _ _ fact803 fact810 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact825 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact811 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact826 : ¬(T25Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact822 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact827 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedComb := TopologyByExample.OpcHewittCondensedComb.arcConnectedSpace
theorem fact828 : CompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact829 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic21 _ _ fact382 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact830 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedComb := TopologyByExample.OpcHewittCondensedComb.stronglyConnectedSpace
theorem fact831 : PreconnectedSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic0 _ _ fact830 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact832 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic2 _ _ fact828 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact833 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic2 _ _ fact832 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact834 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic0 _ _ fact833 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact835 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedComb :=
  propLogic112 _ _ fact388 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact836 : ¬(LocallyConnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic25 _ _ fact378 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact837 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic25 _ _ fact379 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact838 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogic109 _ _ _ _ fact366 fact372 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact839 : ParacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic2 _ _ fact828 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact840 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic2 _ _ fact827 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact841 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition842 : Nontrivial TopologyByExample.ContinuumCube := by
  have h1461 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  exact h1461
theorem fact843 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  have _h1462 : Nontrivial TopologyByExample.ContinuumCube := condition842
  propLogic112 _ _ fact841 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact844 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition845 : Nonempty TopologyByExample.ContinuumCube := by
  have h1467 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1467
theorem fact846 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1468 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact847 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact848 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic39 _ _ fact847 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact849 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1473 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact850 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact851 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact850 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))))
theorem fact852 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1480 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact853 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1483 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
theorem fact854 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact855 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact856 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic141 _ _ _ fact855 fact843 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact857 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact855 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact858 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact857 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact859 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic82 _ _ fact858 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact860 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic82 _ _ fact857 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact861 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1498 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact862 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact863 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact864 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1505 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact865 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1508 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact866 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact867 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact868 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact866 fact867 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact869 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic39 _ _ fact868 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact870 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact871 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact870 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact872 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact871 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact873 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic82 _ _ fact872 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact874 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1521 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact875 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1524 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact876 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1527 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact877 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1530 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact878 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1533 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact879 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1536 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact880 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1539 : Nonempty TopologyByExample.ContinuumCube := condition845
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact881 : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact882 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic17 _ _ fact249 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact883 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic54 _ _ _ fact881 fact882 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact884 : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact233 («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact885 : SecondCountableTopology (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic20 _ _ fact237 («conditional_rule.countable-power-second-countable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact886 : HereditarilyLindelofSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact885 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact887 : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ fact884 fact886 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact888 : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact887 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact889 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic20 _ _ fact888 («conditional_rule.open-extension-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact890 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact891 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact892 : NormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact893 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact894 : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic17 _ _ fact243 («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact895 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) :=
  propLogic17 _ _ fact894 («conditional_rule.open-extension-t0» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact896 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact897 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact898 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact897 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact899 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact898 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact900 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic114 _ _ _ fact896 fact899 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition901 : Nonempty TopologyByExample.InterlockingInterval := by
  have h1578 : Nonempty TopologyByExample.InterlockingInterval := inferInstance
  exact h1578
theorem fact902 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1579 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact903 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact904 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact905 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact904 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact906 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic13 _ _ _ fact903 fact905 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact907 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic39 _ _ fact906 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact908 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1588 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact909 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact910 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact911 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic0 _ _ fact910 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))))
theorem fact912 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1597 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact913 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1600 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.InterlockingInterval)))
theorem fact914 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact915 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact898 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact916 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic55 _ _ fact915 («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact917 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact918 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic141 _ _ _ fact917 fact900 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact919 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact903 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact920 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic82 _ _ fact919 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact921 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact917 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact922 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic82 _ _ fact921 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact923 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1619 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact924 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact925 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic19 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact926 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact927 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1628 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact928 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1631 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact929 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact897 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact930 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic39 _ _ fact929 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.InterlockingInterval)))
theorem fact931 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic19 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact932 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic39 _ _ fact897 («conditional_rule.open-extension-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact933 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1642 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact934 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1645 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact935 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1648 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact936 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1651 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact937 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1654 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.InterlockingInterval)))
theorem fact938 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1657 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.InterlockingInterval)))
theorem fact939 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1660 : Nonempty TopologyByExample.InterlockingInterval := condition901
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.InterlockingInterval)))
theorem fact940 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact941 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact942 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact941 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact943 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic32 _ _ _ fact940 fact942 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact944 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact943 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact945 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic17 _ _ fact944 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact946 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact947 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact946 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact948 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic21 _ _ fact947 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact949 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic7 _ _ fact948 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact950 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic7 _ _ fact949 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact951 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic21 _ _ fact946 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact952 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact953 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact940 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact954 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact953 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact955 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic8 _ _ _ fact952 fact954 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact956 : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact957 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic19 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact958 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic21 _ _ fact941 («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact959 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic25 _ _ fact944 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact960 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic7 _ _ fact959 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact961 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact953 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact962 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ _ fact955 fact961 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact963 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic59 _ _ fact962 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact964 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic19 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact965 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact966 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact965 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact967 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic14 _ _ _ fact966 fact960 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact968 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic7 _ _ fact967 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact969 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact970 : LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic26 _ _ fact969 («conditional_rule.pathless-cone-locally-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact971 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact941 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact972 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic25 _ _ fact971 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact973 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact974 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic17 _ _ fact973 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact975 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact971 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact976 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic14 _ _ _ fact953 fact975 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact977 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic9 _ _ _ fact952 fact976 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact978 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic21 _ _ fact977 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact979 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ fact955 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact980 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic59 _ _ fact979 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact981 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact982 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic142 _ _ _ _ fact957 fact970 fact981 (fun _ _ _ ↦ «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact983 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic59 _ _ fact961 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact984 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic59 _ _ fact953 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact985 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact940 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact986 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic12 _ _ _ fact957 fact960 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact987 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact988 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ fact962 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact989 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic59 _ _ fact988 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact990 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic12 _ _ _ fact970 fact948 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact991 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact992 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact993 : ¬(LocallyCompactSpace ℚ) :=
  propLogic7 _ _ fact992 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact994 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic7 _ _ fact993 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact995 : Countable ℚ := inferInstance
theorem fact996 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact997 : ¬(CompactSpace ℚ) :=
  propLogic7 _ _ fact992 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact998 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact999 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic60 _ _ _ fact998 fact991 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact1000 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ℚ) :=
  propLogic15 _ _ _ fact995 fact999 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (ℚ)))
theorem fact1001 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact1002 : PerfectlyNormalSpace ℚ :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact1003 : CompletelyNormalSpace ℚ :=
  propLogic0 _ _ fact1002 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact1004 : CompletelyRegularSpace ℚ :=
  propLogic2 _ _ fact991 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact1005 : TopologyByExample.CountablyParacompactSpace ℚ :=
  propLogic0 _ _ fact1002 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℚ)))
theorem fact1006 : TopologyByExample.CountablyMetacompactSpace ℚ :=
  propLogic0 _ _ fact1005 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℚ)))
theorem fact1007 : ¬(DiscreteTopology ℚ) :=
  propLogic7 _ _ fact992 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1008 : ZeroDimensionalSpace ℚ :=
  propLogic30 _ _ _ fact995 fact1004 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1009 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1010 : SecondCountableTopology ℚ :=
  propLogic4 _ _ _ fact995 fact1009 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact1011 : T2Space ℚ :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact1012 : T1Space ℚ :=
  propLogic0 _ _ fact1011 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1013 : TopologyByExample.EmbeddableInRealLine ℚ :=
  propLogic58 _ _ _ _ fact1008 fact1010 fact1012 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℚ)))
theorem fact1014 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
theorem fact1015 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic0 _ _ fact1014 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1016 : Nonempty ℚ := by
  have h1793 : Nonempty ℚ := inferInstance
  exact h1793
theorem fact1017 : TopologyByExample.HasClosedPoint ℚ :=
  have _h1794 : Nonempty ℚ := condition1016
  propLogic0 _ _ fact1012 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℚ)))
theorem fact1018 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic35 _ _ _ fact996 fact1007 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact1019 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic32 _ _ _ fact1008 fact994 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem fact1020 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic14 _ _ _ fact1011 fact1018 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact1021 : ParacompactSpace ℚ :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1022 : NormalSpace ℚ :=
  propLogic8 _ _ _ fact1021 fact1011 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1023 : RegularSpace ℚ :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact1024 : ¬(Subsingleton ℚ) :=
  have _h1809 : Nonempty ℚ := condition1016
  propLogic1 _ _ fact998 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact1025 : T0Space ℚ :=
  propLogic0 _ _ fact1012 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1026 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic4 _ _ _ fact995 fact1012 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
theorem fact1027 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ _ fact1013 fact1026 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (ℚ)))
theorem fact1028 : TotallySeparatedSpace ℚ :=
  propLogic5 _ _ _ fact1008 fact1025 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact1029 : T25Space ℚ :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℚ)))
theorem fact1030 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact587 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1031 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact1030 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1032 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := by
  have h1827 : (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
  have h1826 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) fact586 h1827
  exact h1826
theorem fact1033 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact1032 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1034 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1035 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ _ fact594 fact1034 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1036 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic143 _ _ _ _ _ fact1034 fact592 fact607 fact586 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1037 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact587 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1038 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ _ fact571 fact576 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1039 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic9 _ _ _ fact1038 fact1033 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1040 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact593 fact1037 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1041 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact592 fact1040 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1042 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact575 fact1033 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1043 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact576 fact1033 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1044 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact1042 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1045 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ fact1035 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1046 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact607 fact587 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1047 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1048 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1049 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic53 _ _ _ fact1047 fact1048 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1050 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1051 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1050 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1052 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic7 _ _ fact1051 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1053 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic7 _ _ fact1052 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1054 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1055 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1047 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1056 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1057 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic8 _ _ _ fact1054 fact1056 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1058 : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1059 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1060 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic7 _ _ fact1059 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1061 : ¬(Subsingleton TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1060 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1062 : ¬(PreconnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic102 _ _ _ _ fact1055 fact1058 fact1061 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1063 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1064 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic13 _ _ _ fact1054 fact1063 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1065 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1066 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ _ fact1057 fact1065 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1067 : Nonempty TopologyByExample.RudinDowker.Space := by
  have h1882 : Nonempty TopologyByExample.RudinDowker.Space := inferInstance
  exact h1882
theorem fact1068 : TopologyByExample.HasClosedPoint TopologyByExample.RudinDowker.Space :=
  have _h1883 : Nonempty TopologyByExample.RudinDowker.Space := condition1067
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1069 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1070 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ _ fact1069 fact1055 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1071 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact1070 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1072 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic14 _ _ _ fact1071 fact1060 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1073 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic7 _ _ fact1072 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1074 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact1057 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1075 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ _ fact1069 fact1074 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1076 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic53 _ _ _ fact1075 fact1051 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1077 : ¬(ParacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1063 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1078 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1079 : TotallySeparatedSpace TopologyByExample.RudinDowker.Space :=
  propLogic30 _ _ _ fact1069 fact1066 (fun _ _ ↦ «conditional_rule.p-space-functionally-hausdorff-totally-separated» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1080 : TotallyDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1081 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ fact1066 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1082 : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.arcConnectedSpace
theorem fact1083 : CompactSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.compactSpace
theorem fact1084 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic2 _ _ fact1082 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1085 : PreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic0 _ _ fact1084 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1086 : CountablyCompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic2 _ _ fact1083 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1087 : TopologyByExample.CountablyParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic2 _ _ fact1086 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1088 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic0 _ _ fact1087 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1089 : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.hasClosedPoint
theorem fact1090 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
theorem fact1091 : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
theorem fact1092 : LocallyConnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1093 : ParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic2 _ _ fact1083 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact1094 : T0Space TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.t0Space
theorem fact1095 : ¬(T1Space TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_t1Space
theorem fact1096 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1097 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ fact1096 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1098 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ fact1097 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1099 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic68 _ _ _ fact1098 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1100 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1101 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1933 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1932 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1100 h1933
    exact h1932
theorem fact1102 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1103 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact1101 fact1102 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1104 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact1103 fact1102 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1105 : CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact269 fact1104 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1106 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1107 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1106 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1108 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1107 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1109 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1108 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1110 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact272 fact1109 («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1111 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1112 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1111 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1113 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ _ fact1104 fact1112 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact1114 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact274 fact1113 («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1115 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic68 _ _ _ fact1097 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1116 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1956 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1955 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1100 h1956
    exact h1955
theorem fact1117 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1116 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1118 : NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact265 fact1117 («conditional_rule.sum-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1119 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1120 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact1107 fact1119 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1121 : ¬(ParacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic68 _ _ _ fact1120 («conditional_rule.sum-paracompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1122 : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic68 _ _ _ fact1096 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1123 : RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact275 fact1103 («conditional_rule.sum-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1124 : T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact278 fact1112 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1125 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1101 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1126 : T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact267 fact1125 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1127 : T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact264 fact1101 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1128 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ _ fact1111 fact1125 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1129 : TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact266 fact1128 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1130 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1128 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1131 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact279 fact1130 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1132 : ¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic72 _ _ _ fact280 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1133 : T25Space TopologyByExample.OmegaOne :=
  propLogic30 _ _ _ fact1112 fact1103 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1134 : T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ fact281 fact1133 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1135 : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic72 _ _ _ fact282 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1136 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1137 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1138 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h1995 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h1995
theorem fact1139 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h1996 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1138
  propLogic0 _ _ fact1137 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1140 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact1141 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1140 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1142 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1141 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1143 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h2003 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h2003
theorem fact1144 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h2004 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition1143
  propLogic0 _ _ fact1142 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1145 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1146 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1145 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1147 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1148 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic6 _ _ _ fact1136 fact1147 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1149 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic86 _ _ _ _ fact1146 fact1148 fact1136 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1150 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact1151 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1150 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1152 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact1153 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ _ fact1151 fact1152 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1154 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic6 _ _ _ fact1141 fact1153 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1155 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic126 _ _ _ _ _ fact1139 fact1144 fact1149 fact1154 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1156 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic126 _ _ _ _ _ fact1139 fact1144 fact1146 fact1151 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1157 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1158 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space))) :=
  propLogic125 _ _ _ _ _ fact1139 fact1144 fact1157 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1159 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic19 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1160 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1147 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1161 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1152 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1162 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic131 _ _ _ _ _ fact1139 fact1144 fact1160 fact1161 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1163 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ _ fact1146 fact1147 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1164 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic131 _ _ _ _ _ fact1139 fact1144 fact1163 fact1153 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1165 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic131 _ _ _ _ _ fact1139 fact1144 fact1145 fact1150 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1166 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1137 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1167 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact1142 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1168 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic131 _ _ _ _ _ fact1139 fact1144 fact1166 fact1167 («conditional_rule.wedge-t0» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1169 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic131 _ _ _ _ _ fact1139 fact1144 fact1137 fact1142 («conditional_rule.wedge-t1» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1170 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
  propLogic131 _ _ _ _ _ fact1139 fact1144 fact1136 fact1141 («conditional_rule.wedge-t2» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact1171 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ _ _ fact472 fact529 fact473 fact726 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1172 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic97 _ _ _ _ _ fact472 fact529 fact530 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1173 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ _ _ fact472 fact529 fact485 fact536 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1174 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ _ _ fact472 fact529 fact493 fact543 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1175 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ _ _ fact472 fact529 fact497 fact548 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1176 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic19 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1177 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic98 _ _ _ _ _ fact472 fact529 fact478 fact736 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1178 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic99 _ _ _ _ _ fact472 fact529 fact480 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1179 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic98 _ _ _ _ _ fact472 fact529 fact512 fact559 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1180 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic101 _ _ _ _ _ fact472 fact529 fact561 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1181 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic98 _ _ _ _ _ fact472 fact529 fact516 fact542 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1182 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic99 _ _ _ _ _ fact472 fact529 fact509 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact1183 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic87 _ _ _ _ _ fact891 fact529 fact883 fact726 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1184 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic87 _ _ _ _ _ fact891 fact529 fact889 fact536 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1185 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic87 _ _ _ _ _ fact891 fact529 fact890 fact543 («conditional_rule.wedge-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1186 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic19 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1187 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic91 _ _ _ _ _ fact891 fact529 fact892 fact559 («conditional_rule.wedge-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1188 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogic91 _ _ _ _ _ fact891 fact529 fact893 fact542 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem fact1189 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine))) :=
  propLogic144 _ _ _ _ _ fact891 fact529 fact895 («conditional_rule.wedge-t0» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
