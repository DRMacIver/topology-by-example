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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOpenHomeoProducts
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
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
public import TopologyByExample.Theorems.GenericPoints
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessCone
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
public import TopologyByExample.Theorems.TriageBatch9Theorems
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
theorem fact0 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact1 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact2 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition3 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h6 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h6
theorem fact4 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h7 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition3
  propLogic11 _ _ fact2 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact5 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic44 _ _ _ fact0 fact4 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact7 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h12 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition3
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact8 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact9 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact10 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ fact7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact11 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact12 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact13 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact14 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact15 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact16 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact17 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact18 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact19 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact16 fact18 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact20 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact21 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact22 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact23 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact24 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact23 fact8 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact25 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact26 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact27 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact28 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h47 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition3
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact29 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact30 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact31 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic71 _ _ _ _ _ fact29 fact16 fact30 fact24 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact32 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ fact9 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact33 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact34 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic38 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact35 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact36 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact37 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic46 _ _ _ fact27 fact4 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact38 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact20 fact25 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact39 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ fact38 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact40 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact41 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact33 fact8 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact42 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact20 fact32 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact43 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
theorem fact44 : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
theorem fact45 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact46 : ¬(DiscreteTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact47 : ¬(Subsingleton TopologyByExample.BingHBernsteinSpace) :=
  propLogic11 _ _ fact46 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact48 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic44 _ _ _ fact43 fact47 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact49 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact50 : ¬(CompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact51 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact52 : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
theorem fact53 : CompletelyNormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact54 : NormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact55 : R0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact56 : CompletelyRegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic5 _ _ _ fact54 fact55 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact57 : PreconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.preconnectedSpace
theorem fact58 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact59 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact60 : T2Space TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.t2Space
theorem fact61 : T1Space TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact62 : T0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact63 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic6 _ _ _ fact56 fact62 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition64 : Nonempty TopologyByExample.BingHBernsteinSpace := by
  have h108 : Nonempty TopologyByExample.BingHBernsteinSpace := inferInstance
  exact h108
theorem fact65 : TopologyByExample.HasClosedPoint TopologyByExample.BingHBernsteinSpace :=
  have _h109 : Nonempty TopologyByExample.BingHBernsteinSpace := condition64
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact66 : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
theorem fact67 : ¬(LocallyPathConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic38 _ _ _ fact43 fact46 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact68 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BingHBernsteinSpace) :=
  propLogic37 _ _ _ fact66 fact67 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact69 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact70 : RegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact71 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic10 _ _ _ fact57 fact46 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact72 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic37 _ _ _ fact61 fact71 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact73 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic8 _ _ _ fact65 fact50 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact74 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic9 _ _ _ fact54 fact73 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact75 : ¬(TotallySeparatedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic11 _ _ fact71 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact76 : T25Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact77 : ¬(ZeroDimensionalSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic10 _ _ _ fact66 fact44 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact78 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact79 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact80 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact81 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic103 _ _ _ _ fact78 fact79 fact80 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact82 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact83 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact84 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic45 _ _ _ fact80 fact83 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact85 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact86 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact87 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact88 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic45 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact89 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact90 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact91 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic39 _ _ _ fact78 fact90 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact92 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact93 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact94 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact95 : NormalSpace TopologyByExample.Butterfly :=
  propLogic39 _ _ _ fact78 fact94 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact96 : R0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact97 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact98 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact99 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact100 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact101 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact102 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact103 : IsGδ (Set.diagonal TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.Butterfly)))
theorem fact104 : ∀ x : TopologyByExample.Butterfly, IsGδ ({x} : Set TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact103 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact105 : T1Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact104 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.Butterfly)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition106 : Nonempty TopologyByExample.Butterfly := by
  have h172 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h172
theorem fact107 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h173 : Nonempty TopologyByExample.Butterfly := condition106
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact108 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic11 _ _ fact84 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact109 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact110 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact111 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact112 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic39 _ _ _ fact78 fact94 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact113 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic7 _ _ _ fact80 fact83 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact114 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact96 fact109 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact115 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact95 fact114 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact116 : T0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact117 : T25Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact118 : T2Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact117 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact119 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact98 fact83 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact120 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact110 fact83 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact121 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ fact119 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact122 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic10 _ _ _ fact98 fact109 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact123 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h207 : Countable ℕ := inferInstance
  let : Countable ℕ := h207
  have h208 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h208
  (by
    let X := ℕ
    let h_countable := h207
    let h_infinite := h208
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact124 : ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact125 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h211 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h211
  (by
    let X := ℕ
    let h_infinite := h211
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact126 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact127 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h216 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h216
  (by
    let X := ℕ
    let h_infinite := h216
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact128 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact129 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℕ)))
theorem fact130 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h223 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h223
  (by
    let X := ℕ
    let h_infinite := h223
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact131 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact132 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact123 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact133 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact131 fact132 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact134 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact135 : Countable (CofiniteTopology ℕ) :=
  have h231 : Countable ℕ := inferInstance
  let : Countable ℕ := h231
  (by
    let X := ℕ
    let h_countable := h231
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact136 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h234 : Countable ℕ := inferInstance
  let : Countable ℕ := h234
  (by
    let X := ℕ
    let h_countable := h234
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact137 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact138 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h237 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h237
  (by
    let X := ℕ
    let h_infinite := h237
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact139 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition140 : Nonempty (CofiniteTopology ℕ) := by
  have h239 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h239
  have h238 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h239
    exact (inferInstance))
  exact h238
theorem fact141 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h240 : Nonempty (CofiniteTopology ℕ) := condition140
  propLogic104 _ _ _ _ _ _ fact126 fact136 fact137 fact138 fact139 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact142 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic12 _ _ _ fact135 fact141 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact143 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h244 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h244
  (by
    let X := ℕ
    let h_infinite := h244
    exact (inferInstance))
theorem fact144 : TopologyByExample.MetacompactSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ _ fact135 fact137 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (CofiniteTopology ℕ)))
theorem fact145 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (CofiniteTopology ℕ)))
theorem fact146 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact139 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact147 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact127 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact148 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact149 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h256 : Nonempty (CofiniteTopology ℕ) := condition140
  propLogic3 _ _ fact137 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact150 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact125 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact151 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ _ fact143 fact123 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact152 : ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact153 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact154 : ParacompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact155 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact134 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact156 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact137 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact157 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic12 _ _ _ fact156 fact147 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact159 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact160 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℕ)) :=
  propLogic45 _ _ _ fact156 fact159 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact161 : ¬(Subsingleton (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact125 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact162 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact143 fact146 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact163 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ _ fact135 fact137 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact164 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact127 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact165 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact166 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact167 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact168 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact167 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact169 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact168 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact170 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact166 fact169 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact171 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact172 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact173 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact174 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact175 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic38 _ _ _ fact173 fact167 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact176 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic105 _ _ _ _ fact172 fact174 fact175 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact177 : ¬(TopologyByExample.DieudonneCompleteSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact176 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact178 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact179 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic8 _ _ _ fact165 fact167 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact180 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic37 _ _ _ fact171 fact179 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact181 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact182 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact183 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic106 _ _ _ _ fact173 fact165 fact167 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact184 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact185 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact171 fact169 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact186 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition187 : Nonempty TopologyByExample.DispersionCantorChain := by
  have h320 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  exact h320
theorem fact188 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h321 : Nonempty TopologyByExample.DispersionCantorChain := condition187
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact189 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact174 fact175 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact190 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact167 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact191 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact166 fact184 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact192 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic107 _ _ _ _ fact186 fact166 fact189 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact193 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic35 _ _ _ fact186 fact165 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact194 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic38 _ _ _ fact193 fact184 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact195 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact173 fact180 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact196 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact197 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic108 _ _ _ _ fact165 fact189 fact179 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact198 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact181 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact199 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact173 fact180 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact200 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact201 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact182 fact184 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact202 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact195 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact203 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ fact195 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact204 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact182 fact190 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact205 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact206 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact207 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ _ fact205 fact206 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact208 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact209 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact210 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact211 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact212 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic44 _ _ _ fact209 fact211 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact213 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic7 _ _ _ fact208 fact212 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact214 : ¬(CompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact215 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact216 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic37 _ _ _ fact215 fact210 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact217 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact218 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic8 _ _ _ fact217 fact211 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact219 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic37 _ _ _ fact209 fact218 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact220 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact221 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact222 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.countablyMetacompactSpace
theorem fact223 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact215 fact210 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact224 : ¬(DiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact225 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact226 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact209 fact225 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact227 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition228 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h386 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h386
theorem fact229 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h387 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition228
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact230 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic37 _ _ _ fact215 fact210 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact231 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact232 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic11 _ _ fact226 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact233 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact234 : ¬(ParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic42 _ _ _ fact205 fact219 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact235 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic11 _ _ fact220 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact236 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic9 _ _ _ fact207 fact225 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact237 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact238 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic41 _ _ _ fact206 fact225 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact239 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact240 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic11 _ _ fact226 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact241 : T25Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic35 _ _ _ fact237 fact208 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact242 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact243 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact244 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact245 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact246 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic1 _ _ _ fact244 fact245 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact247 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic99 _ _ _ _ fact243 fact246 fact244 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact248 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact249 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact250 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem fact251 : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic45 _ _ _ fact244 fact250 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact252 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic109 _ _ _ _ fact248 fact249 fact251 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact253 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact254 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ fact253 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact255 : ¬(SigmaCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic42 _ _ _ fact244 fact254 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact256 : ¬(CompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact257 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ fact253 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact258 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ fact257 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact259 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic2 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact260 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact261 : TopologyByExample.PseudocompactSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact262 : ¬(CountablyCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic2 _ _ fact257 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact263 : ¬(∀ s : Set TopologyByExample.HewittCondensedRudinArc, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic38 _ _ _ fact248 fact262 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.HewittCondensedRudinArc)) (h2 := h2))
theorem fact264 : ¬(NormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic42 _ _ _ fact261 fact263 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact265 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact266 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact267 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic12 _ _ _ fact242 fact250 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact268 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic45 _ _ _ fact266 fact267 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact269 : ¬(DiscreteTopology TopologyByExample.HewittCondensedRudinArc) :=
  propLogic46 _ _ _ fact243 fact250 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition270 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h460 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h460
theorem fact271 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h461 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition270
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact272 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ fact252 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact273 : ¬(ParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ fact257 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact274 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ _ fact243 fact245 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact275 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact276 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic10 _ _ _ fact243 fact250 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact277 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic37 _ _ _ fact248 fact276 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact278 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic8 _ _ _ fact245 fact269 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact279 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ fact267 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact280 : T25Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic35 _ _ _ fact266 fact275 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact281 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic41 _ _ _ fact266 fact279 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact282 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact283 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact284 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact285 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact286 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact287 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact288 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact289 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition290 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h491 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h491
theorem fact291 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h492 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact292 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic8 _ _ _ fact291 fact284 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact293 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic37 _ _ _ fact288 fact292 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact294 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact295 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact296 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic46 _ _ _ fact282 fact295 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact297 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic44 _ _ _ fact288 fact296 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact298 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact299 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
theorem fact300 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact301 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic11 _ _ fact285 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact302 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact303 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact304 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic8 _ _ _ fact303 fact300 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact305 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact289 fact304 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact306 : LocallyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact307 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact308 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic11 _ _ fact294 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact309 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact310 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact309 fact301 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact311 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact298 fact300 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact312 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic37 _ _ _ fact289 fact311 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact313 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic11 _ _ fact285 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact314 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic41 _ _ _ fact309 fact313 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact315 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact316 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h536 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h535 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact315 h536
    exact h535
theorem fact317 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition318 : Nonempty TopologyByExample.LongRay := by
  have h538 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h538
theorem fact319 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h539 : Nonempty TopologyByExample.LongRay := condition318
  propLogic3 _ _ fact317 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact320 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ fact319 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact321 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact322 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact323 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic47 _ _ _ fact320 fact322 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact324 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic25 _ _ fact320 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact325 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h550 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h549 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact315 h550
    exact h549
theorem fact326 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact327 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ _ _ fact325 fact316 fact326 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact328 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic50 _ _ _ fact320 fact327 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact329 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic30 _ _ _ _ fact316 fact326 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact330 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic50 _ _ _ fact320 fact329 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact331 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact332 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact333 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact334 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic31 _ _ _ fact331 fact333 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact335 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic50 _ _ _ fact320 fact334 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact336 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic51 _ _ fact320 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact337 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic11 _ _ fact336 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact338 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic11 _ _ fact337 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact339 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic11 _ _ fact338 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact340 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic2 _ _ fact339 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact341 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic26 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact342 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic11 _ _ fact324 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact343 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic51 _ _ fact320 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact344 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ _ fact334 fact321 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact345 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic49 _ _ _ fact320 fact344 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact346 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic30 _ _ _ _ fact316 fact326 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact347 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic48 _ _ _ fact320 fact346 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact348 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic49 _ _ _ fact320 fact321 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact349 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic30 _ _ _ _ fact316 fact326 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact350 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic48 _ _ _ fact320 fact349 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact351 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact352 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact353 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact354 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition355 : Nonempty TopologyByExample.WarsawCircle := by
  have h601 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h601
theorem fact356 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h602 : Nonempty TopologyByExample.WarsawCircle := condition355
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact357 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic25 _ _ fact356 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact358 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact359 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic62 _ _ _ fact356 fact358 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact360 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact361 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact362 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic62 _ _ _ fact356 fact361 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact363 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.WarsawCircle)))
theorem fact364 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact365 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic62 _ _ _ fact356 fact364 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact366 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact367 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact366 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact368 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic62 _ _ _ fact356 fact367 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact369 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact370 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact371 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact370 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact372 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic62 _ _ _ fact356 fact371 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact373 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic51 _ _ fact356 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact374 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic11 _ _ fact373 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact375 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic11 _ _ fact374 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact376 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic11 _ _ fact375 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact377 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic2 _ _ fact376 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact378 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic11 _ _ fact357 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact379 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact380 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic80 _ _ _ fact356 fact379 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact381 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic6 _ _ _ fact358 fact353 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact382 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic82 _ _ _ fact356 fact381 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact383 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact384 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic82 _ _ _ fact356 fact383 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact385 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact386 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic82 _ _ _ fact356 fact385 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact387 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact388 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h659 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h659
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h659
    exact (not_subsingleton X))
theorem fact389 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact387 fact388 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact390 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact391 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact392 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact393 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact392 fact388 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact394 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact395 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic37 _ _ _ fact387 fact394 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact396 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact397 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact398 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact399 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact398 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact400 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact401 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact391 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact402 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact403 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact404 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic37 _ _ _ fact392 fact388 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact405 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact406 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact405 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact407 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact406 fact388 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact408 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact409 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic38 _ _ _ fact408 fact389 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact410 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact411 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact412 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact413 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact412 fact389 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact414 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact413 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact415 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact416 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact391 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact417 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact418 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact419 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact393 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact420 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact400 fact404 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact421 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact410 fact404 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact422 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact413 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact423 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact413 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact424 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic26 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact425 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic25 _ _ fact424 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact426 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic25 _ _ fact424 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact427 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact428 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h738 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h737 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact427 h738
    exact h737
theorem fact429 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact428 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition430 : Nonempty TopologyByExample.OpenLongRay := by
  have h740 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h740
theorem fact431 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h741 : Nonempty TopologyByExample.OpenLongRay := condition430
  propLogic3 _ _ fact429 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact432 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ fact431 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact433 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact434 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h747 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h746 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact433 h747
    exact h746
theorem fact435 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact434 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition436 : Nonempty TopologyByExample.LongLine := by
  have h749 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h749
theorem fact437 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h750 : Nonempty TopologyByExample.LongLine := condition436
  propLogic3 _ _ fact435 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact438 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact439 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic87 _ _ _ _ _ fact432 fact437 fact438 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact440 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic47 _ _ _ fact424 fact439 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact441 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact442 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact443 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact444 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact443 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact445 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic88 _ _ _ _ _ fact432 fact437 fact441 fact444 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact446 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact424 fact445 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact447 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact448 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ _ _ fact432 fact437 fact447 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact449 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic49 _ _ _ fact424 fact448 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact450 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic37 _ _ _ fact446 fact449 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact451 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h772 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h771 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact427 h772
    exact h771
theorem fact452 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact453 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ _ fact451 fact428 fact452 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact454 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h775 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h774 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact433 h775
    exact h774
theorem fact455 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ _ _ fact432 fact437 fact453 fact454 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact456 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic50 _ _ _ fact424 fact455 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact457 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact458 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact457 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact459 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact460 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact459 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact461 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ fact458 fact460 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact462 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact463 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact464 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ _ _ fact432 fact437 fact461 fact463 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact465 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic50 _ _ _ fact424 fact464 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact466 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact467 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact466 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact468 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact467 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact469 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact468 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact470 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact471 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact470 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact472 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact471 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact473 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact472 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact474 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ _ _ fact432 fact437 fact469 fact473 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact475 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic50 _ _ _ fact424 fact474 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact476 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic51 _ _ fact424 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact477 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact478 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact479 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact480 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic88 _ _ _ _ _ fact432 fact437 fact479 fact462 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact481 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact424 fact480 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact482 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ _ fact481 fact425 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact483 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact482 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact484 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact483 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact485 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact426 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact486 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic51 _ _ fact424 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact487 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact488 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ fact487 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact489 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ _ _ fact432 fact437 fact488 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact490 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic49 _ _ _ fact424 fact489 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact491 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact492 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ _ _ fact428 fact452 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact493 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact494 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic88 _ _ _ _ _ fact432 fact437 fact492 fact493 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact495 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic48 _ _ _ fact424 fact494 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact496 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact471 fact438 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact497 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ _ _ fact432 fact437 fact496 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact498 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic49 _ _ _ fact424 fact497 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact499 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic51 _ _ fact424 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact500 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact499 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact501 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic51 _ _ fact424 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact502 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact499 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact503 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic51 _ _ fact424 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact504 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic2 _ _ fact503 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact505 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic11 _ _ fact482 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact506 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact507 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact506 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact508 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact509 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact508 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact510 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact511 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ _ fact509 fact510 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact512 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic1 _ _ _ fact507 fact511 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact513 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact507 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition514 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h875 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h875
theorem fact515 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h876 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition514
  propLogic3 _ _ fact513 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact516 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact510 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact517 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic3 _ _ fact513 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact518 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact519 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h885 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h884 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact518 h885
    exact h884
theorem fact520 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact519 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact521 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h890 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h889 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact518 h890
    exact h889
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact522 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h891 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h888 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact521 h891
    exact h888
theorem fact523 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact519 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact524 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact522 fact523 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact525 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact520 fact524 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact526 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact527 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact528 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact529 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact530 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ fact529 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact531 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic109 _ _ _ _ fact527 fact528 fact530 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact532 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h903 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h902 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact521 h903
    exact h902
theorem fact533 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact524 fact523 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact534 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact535 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact520 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact536 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact537 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ fact529 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact538 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic10 _ _ _ fact519 fact537 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact539 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic2 _ _ fact538 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact540 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact541 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact527 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact542 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic6 _ _ _ fact533 fact541 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition543 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h921 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h921
theorem fact544 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h922 : Nonempty TopologyByExample.LexicographicHilbertCube := condition543
  propLogic3 _ _ fact527 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact545 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ fact531 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact546 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ fact531 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact547 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic110 _ _ _ _ fact534 fact527 fact546 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact548 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ fact529 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact549 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact519 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact550 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ fact549 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact551 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic4 _ _ fact532 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact552 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic7 _ _ _ fact550 fact548 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact553 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic10 _ _ _ fact534 fact539 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact554 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic35 _ _ _ fact541 fact524 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact555 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact556 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact557 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact556 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact558 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact559 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact560 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact559 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact561 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ _ fact559 fact557 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact562 : T0Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact317 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact563 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact333 fact557 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact564 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ _ fact560 fact557 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact565 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ fact563 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact566 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact333 fact558 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact567 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact568 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact569 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact570 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic11 _ _ fact569 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact571 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact572 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ fact571 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem fact573 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact574 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic41 _ _ _ fact573 fact569 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact575 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ fact574 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact576 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact577 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact578 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact579 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact580 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic11 _ _ fact569 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact581 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic2 _ _ fact580 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact582 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact583 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact584 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact583 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact585 : SequentialSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact584 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.MADPsiSpace)))
theorem fact586 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ _ fact585 fact581 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact587 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic45 _ _ _ fact582 fact586 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact588 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact589 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact588 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact590 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogic6 _ _ _ fact577 fact589 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact591 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic42 _ _ _ fact588 fact581 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact592 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic45 _ _ _ fact576 fact570 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact593 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic11 _ _ fact592 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact594 : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic11 _ _ fact569 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact595 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact596 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic5 _ _ _ fact582 fact595 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact597 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ fact582 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact598 : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ _ fact588 fact597 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact599 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact598 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact600 : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogic39 _ _ _ fact576 fact589 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact601 : T25Space TopologyByExample.MADPsiSpace :=
  propLogic35 _ _ _ fact589 fact596 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact602 : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact603 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_countablyMetacompactSpace
theorem fact604 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact603 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.MixedRay)))
theorem fact605 : ¬(CountablyCompactSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact604 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact606 : ¬(CompactSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact605 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MixedRay)))
theorem fact607 : ¬(T1Space TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_t1Space
theorem fact608 : ¬(T2Space TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact607 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact609 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact608 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact610 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact609 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact611 : CompletelyNormalSpace TopologyByExample.MixedRay := inferInstance
theorem fact612 : T0Space TopologyByExample.MixedRay := inferInstance
theorem fact613 : ¬(R0Space TopologyByExample.MixedRay) :=
  propLogic37 _ _ _ fact612 fact607 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact614 : ¬(RegularSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact613 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.MixedRay)))
theorem fact615 : ¬(CompletelyRegularSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact614 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MixedRay)))
theorem fact616 : TopologyByExample.PathPreconnectedSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact602 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact617 : PreconnectedSpace TopologyByExample.MixedRay :=
  propLogic3 _ _ fact616 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MixedRay)))
theorem fact618 : ¬(DiscreteTopology TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact609 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact619 : ¬(T25Space TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact608 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact620 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MixedRay) :=
  propLogic2 _ _ fact619 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MixedRay)))
theorem fact621 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay := inferInstance
theorem fact622 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact623 : LocallyPathConnectedSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact622 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact624 : LocallyConnectedSpace TopologyByExample.MixedRay :=
  propLogic3 _ _ fact623 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MixedRay)))
theorem fact625 : NormalSpace TopologyByExample.MixedRay :=
  propLogic4 _ _ fact611 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MixedRay)))
theorem fact626 : ¬(ParacompactSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact604 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact627 : ¬(PerfectlyNormalSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact604 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact628 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MixedRay) :=
  propLogic7 _ _ _ fact622 fact618 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MixedRay)))
theorem fact629 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.MixedRay) :=
  propLogic8 _ _ _ fact621 fact606 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.MixedRay)))
theorem fact630 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MixedRay) :=
  propLogic9 _ _ _ fact625 fact629 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.MixedRay)))
theorem fact631 : ¬(TotallyDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact607 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact632 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact607 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact633 : ¬(TotallySeparatedSpace TopologyByExample.MixedRay) :=
  propLogic11 _ _ fact608 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact634 : ¬(ZeroDimensionalSpace TopologyByExample.MixedRay) :=
  propLogic41 _ _ _ fact612 fact633 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MixedRay)))
theorem fact635 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact636 : Cardinal.mk (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact635 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact637 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1073 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1073
  have h1074 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1073
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1074
  have h1075 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1075
  have h1076 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1076
  have h1077 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1073
    let h_nonempty := h1074
    let h_no_bot := h1075
    let h_countable := h1076
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1073
    let h_nonempty := h1074
    let h_no_bot := h1075
    let h_countable := h1076
    let h_countable_coinitial := h1077
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact638 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact637 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition639 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h1080 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1080
  have h1081 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1080
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1081
  have h1079 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1080
    let h_nonempty := h1081
    exact (inferInstance))
  exact h1079
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition640 : Nonempty (WithTopology Bool ⊤) := by
  have h1084 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1084
  have h1083 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1084
    exact (inferInstance))
  exact h1083
theorem fact641 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1082 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1085 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic111 _ _ _ fact638 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact642 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1088 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1089 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact395 («conditional_rule.product-completely-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact643 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact644 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact643 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact645 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1095 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic50 _ _ _ fact392 fact644 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact646 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact647 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact648 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1105 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1105
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1105
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact649 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic45 _ _ _ fact647 fact648 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact650 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic10 _ _ _ fact646 fact649 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact651 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact650 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact652 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1109 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1110 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic111 _ _ _ fact651 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact653 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact654 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact653 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact655 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact654 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact656 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact655 fact400 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact657 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1122 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1122
  have h1123 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1122
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1123
  have h1124 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1124
  have h1125 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1125
  have h1126 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1122
    let h_nonempty := h1123
    let h_no_bot := h1124
    let h_countable := h1125
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1122
    let h_nonempty := h1123
    let h_no_bot := h1124
    let h_countable := h1125
    let h_countable_coinitial := h1126
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact658 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1127 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic19 _ _ fact657 («conditional_rule.product-countably-metacompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact659 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact660 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic113 _ _ _ fact659 fact648 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact661 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic37 _ _ _ fact660 fact648 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact662 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1134 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic19 _ _ fact661 («conditional_rule.product-discrete-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact663 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1137 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1138 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact407 («conditional_rule.product-functionally-hausdorff» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact664 : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic41 _ _ _ fact636 fact662 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact665 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact666 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact665 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact667 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact666 fact411 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact668 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact665 fact410 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact669 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1151 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1152 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact414 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact670 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact644 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact671 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h1157 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic48 _ _ _ fact392 fact670 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact672 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact657 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact673 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact672 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact674 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1164 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic19 _ _ fact673 («conditional_rule.product-paracompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact675 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact654 fact412 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact676 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact672 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact677 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1171 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic19 _ _ fact676 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact678 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1174 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1175 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic111 _ _ _ fact650 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact679 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1178 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1179 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact394 («conditional_rule.product-scattered» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact680 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic4 _ _ fact646 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact681 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic6 _ _ _ fact680 fact406 (fun _ _ ↦ «conditional_rule.product-strongly-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact682 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact662 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact683 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1188 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1189 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact393 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact684 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1192 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1193 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact419 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact685 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1196 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1197 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact413 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact686 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1200 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1201 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact420 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact687 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1204 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1205 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact421 («conditional_rule.product-totally-path-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact688 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1208 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1209 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact422 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact689 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1212 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1213 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic112 _ _ _ fact423 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact690 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic10 _ _ _ fact666 fact676 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact691 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h1218 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition639
  have _h1219 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic111 _ _ _ fact690 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact692 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact693 : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact692 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact694 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact695 : ¬(Finite ℕ) :=
  have h1227 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1227
  (by
    let X := ℕ
    let h_infinite := h1227
    exact (Infinite.not_finite))
theorem fact696 : ¬(CompactSpace ℕ) :=
  propLogic12 _ _ _ fact694 fact695 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition697 : Nonempty ℕ := by
  have h1230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1230
  have h1229 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1230
    exact (inferInstance))
  exact h1229
theorem fact698 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1231 : Nonempty ℕ := condition697
  have _h1232 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic114 _ _ _ fact696 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact699 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1235 : Nonempty ℕ := condition697
  have _h1236 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact395 («conditional_rule.product-completely-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact700 : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) :=
  have _h1239 : Nonempty ℕ := condition697
  propLogic50 _ _ _ fact694 fact397 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact701 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact702 : CompletelyRegularSpace ℕ :=
  propLogic3 _ _ fact701 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact703 : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic35 _ _ _ fact702 fact399 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact704 : ¬(Subsingleton ℕ) :=
  propLogic11 _ _ fact695 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact705 : ¬(PreconnectedSpace ℕ) :=
  propLogic12 _ _ _ fact694 fact704 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact706 : ¬(PreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1252 : Nonempty ℕ := condition697
  have _h1253 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic114 _ _ _ fact705 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact707 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact708 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic3 _ _ fact707 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact709 : TopologyByExample.CountablyMetacompactSpace ℕ :=
  propLogic3 _ _ fact708 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ)))
theorem fact710 : TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic115 _ _ _ _ _ fact709 fact391 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact711 : ¬(DiscreteTopology (ℕ × WithTopology Bool ⊤)) :=
  have _h1264 : Nonempty ℕ := condition697
  propLogic19 _ _ fact404 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact712 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1267 : Nonempty ℕ := condition697
  have _h1268 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact407 («conditional_rule.product-functionally-hausdorff» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact713 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic41 _ _ _ fact693 fact711 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact714 : ¬(TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1273 : Nonempty ℕ := condition697
  have _h1274 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact414 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact715 : NormalSpace (ℕ × WithTopology Bool ⊤) :=
  have _h1277 : Nonempty ℕ := condition697
  propLogic48 _ _ _ fact694 fact415 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact716 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact717 : ParacompactSpace ℕ :=
  propLogic4 _ _ fact716 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact718 : ParacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic116 _ _ _ fact717 fact391 («conditional_rule.product-paracompact-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact719 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic11 _ _ fact705 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact720 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1288 : Nonempty ℕ := condition697
  have _h1289 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic114 _ _ _ fact719 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact721 : RegularSpace ℕ :=
  propLogic4 _ _ fact716 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact722 : RegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic35 _ _ _ fact721 fact417 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact723 : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1296 : Nonempty ℕ := condition697
  have _h1297 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact394 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact724 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic11 _ _ fact705 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
theorem fact725 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1302 : Nonempty ℕ := condition697
  have _h1303 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic114 _ _ _ fact724 («conditional_rule.product-strongly-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact726 : ¬(Subsingleton (ℕ × WithTopology Bool ⊤)) :=
  propLogic11 _ _ fact711 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact727 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1308 : Nonempty ℕ := condition697
  have _h1309 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact393 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact728 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1312 : Nonempty ℕ := condition697
  have _h1313 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact419 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact729 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1316 : Nonempty ℕ := condition697
  have _h1317 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact413 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact730 : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1320 : Nonempty ℕ := condition697
  have _h1321 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact420 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact731 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1324 : Nonempty ℕ := condition697
  have _h1325 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact421 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact732 : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h1328 : Nonempty ℕ := condition697
  have _h1329 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact422 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact733 : ¬(T25Space (ℕ × WithTopology Bool ⊤)) :=
  have _h1332 : Nonempty ℕ := condition697
  have _h1333 : Nonempty (WithTopology Bool ⊤) := condition640
  propLogic55 _ _ _ fact423 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact734 : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic35 _ _ _ fact701 fact398 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact735 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact736 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact737 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact736 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact738 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact737 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact739 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact740 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1342 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1341 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic3 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact739 h1342
    exact h1341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact741 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1346 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1345 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact739 h1346
    exact h1345
theorem fact742 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact743 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact741 fact742 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact744 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact743 fact742 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact745 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact741 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact746 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact747 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact748 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic11 _ _ fact747 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact749 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic113 _ _ _ fact746 fact748 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact750 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic52 _ _ _ _ fact745 fact749 fact748 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact751 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact752 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact751 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact753 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact752 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact754 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact753 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact755 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact756 : T0Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact757 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ _ fact744 fact756 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact758 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic42 _ _ _ fact746 fact755 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact759 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ _ fact746 fact745 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact760 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic42 _ _ _ fact759 fact755 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact761 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic38 _ _ _ fact741 fact758 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact762 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact740 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact763 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact752 fact735 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact764 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ fact750 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact765 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact759 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact766 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic70 _ _ _ _ fact741 fact759 fact742 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact767 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic39 _ _ _ fact766 fact756 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact768 : T25Space TopologyByExample.OmegaOne :=
  propLogic35 _ _ _ fact756 fact743 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact769 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact770 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact771 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic28 _ _ fact219 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact772 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact773 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic3 _ _ fact772 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact774 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact770 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact775 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact774 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact776 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic3 _ _ fact775 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact777 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic18 _ _ fact229 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact778 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact779 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic19 _ _ fact210 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact780 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic92 _ _ _ _ fact227 fact213 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact781 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact770 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact782 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4 _ _ fact769 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact783 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic92 _ _ _ _ fact227 fact213 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact784 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem fact785 : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition786 : Nonempty (OnePoint ℚ) := by
  have h1417 : Nonempty (OnePoint ℚ) := inferInstance
  exact h1417
theorem fact787 : ¬(Subsingleton (OnePoint ℚ)) :=
  have _h1418 : Nonempty (OnePoint ℚ) := condition786
  propLogic11 _ _ fact785 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (OnePoint ℚ)))
theorem fact788 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint ℚ)) :=
  propLogic12 _ _ _ fact784 fact787 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (OnePoint ℚ)))
theorem fact789 : CompactSpace (OnePoint ℚ) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact790 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact791 : ¬(TopologicalSpace.MetrizableSpace (OnePoint ℚ)) :=
  propLogic11 _ _ fact790 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact792 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint ℚ)))
theorem fact793 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact794 : T2Space ℚ :=
  propLogic4 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact795 : T1Space ℚ :=
  propLogic3 _ _ fact794 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact796 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact797 : ¬(NormalSpace (OnePoint ℚ)) :=
  propLogic92 _ _ _ _ fact795 fact796 («conditional_rule.one-point-compactification-normal» (X := (ℚ)))
theorem fact798 : ¬(CompletelyNormalSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact797 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint ℚ)))
theorem fact799 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic92 _ _ _ _ fact795 fact796 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
theorem fact800 : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) := TopologyByExample.OpcRationals.stronglyConnectedSpace
theorem fact801 : PreconnectedSpace (OnePoint ℚ) :=
  propLogic3 _ _ fact800 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (OnePoint ℚ)))
theorem fact802 : T1Space (OnePoint ℚ) :=
  propLogic27 _ _ fact795 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact803 : TopologyByExample.MetacompactSpace (OnePoint ℚ) :=
  propLogic6 _ _ _ fact784 fact802 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (OnePoint ℚ)))
theorem fact804 : TopologyByExample.CountablyMetacompactSpace (OnePoint ℚ) :=
  propLogic3 _ _ fact803 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (OnePoint ℚ)))
theorem fact805 : ¬(CompactSpace ℚ) :=
  propLogic2 _ _ fact796 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact806 : ¬(DiscreteTopology (OnePoint ℚ)) :=
  propLogic19 _ _ fact805 («conditional_rule.one-point-compactification-not-discrete» (X := (ℚ)))
theorem fact807 : ¬(T25Space (OnePoint ℚ)) :=
  propLogic20 _ _ _ fact796 («conditional_rule.one-point-compactification-urysohn» (X := (ℚ)))
theorem fact808 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact807 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (OnePoint ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition809 : Nonempty ℚ := by
  have h1455 : Nonempty ℚ := inferInstance
  exact h1455
theorem fact810 : TopologyByExample.HasClosedPoint ℚ :=
  have _h1456 : Nonempty ℚ := condition809
  propLogic3 _ _ fact795 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℚ)))
theorem fact811 : TopologyByExample.HasClosedPoint (OnePoint ℚ) :=
  propLogic32 _ _ fact810 («conditional_rule.one-point-compactification-has-closed-point» (X := (ℚ)))
theorem fact812 : Countable ℚ := inferInstance
theorem fact813 : ParacompactSpace ℚ :=
  propLogic4 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact814 : NormalSpace ℚ :=
  propLogic5 _ _ _ fact813 fact794 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact815 : RegularSpace ℚ :=
  propLogic4 _ _ fact793 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact816 : R0Space ℚ :=
  propLogic3 _ _ fact815 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact817 : CompletelyRegularSpace ℚ :=
  propLogic5 _ _ _ fact814 fact816 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact818 : ZeroDimensionalSpace ℚ :=
  propLogic35 _ _ _ fact812 fact817 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact819 : T0Space ℚ :=
  propLogic3 _ _ fact795 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact820 : TotallySeparatedSpace ℚ :=
  propLogic39 _ _ _ fact818 fact819 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact821 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ fact820 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact822 : TopologyByExample.HasDispersionPoint (OnePoint ℚ) :=
  propLogic117 _ _ _ fact801 fact821 («conditional_rule.one-point-compactification-dispersion-point» (X := (ℚ)))
theorem fact823 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic3 _ _ fact812 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact824 : ¬(DiscreteTopology ℚ) :=
  propLogic2 _ _ fact796 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact825 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic41 _ _ _ fact823 fact824 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact826 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic38 _ _ _ fact794 fact825 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact827 : ¬(LocallyPathConnectedSpace (OnePoint ℚ)) :=
  propLogic28 _ _ fact826 («conditional_rule.one-point-compactification-locally-path-connected» (X := (ℚ)))
theorem fact828 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact827 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint ℚ)))
theorem fact829 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic45 _ _ _ fact818 fact826 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact830 : ¬(LocallyConnectedSpace (OnePoint ℚ)) :=
  propLogic28 _ _ fact829 («conditional_rule.one-point-compactification-locally-connected» (X := (ℚ)))
theorem fact831 : ParacompactSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact789 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint ℚ)))
theorem fact832 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint ℚ)) :=
  propLogic11 _ _ fact797 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (OnePoint ℚ)))
theorem fact833 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint ℚ)) :=
  propLogic108 _ _ _ _ fact822 fact827 fact832 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (OnePoint ℚ)) (h3 := h3))
theorem fact834 : ¬(PerfectlyNormalSpace (OnePoint ℚ)) :=
  propLogic11 _ _ fact798 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (OnePoint ℚ)))
theorem fact835 : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_semiregularSpace
theorem fact836 : ¬(RegularSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact835 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (OnePoint ℚ)))
theorem fact837 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact838 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact839 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic65 _ _ _ fact837 fact838 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact840 : ¬(TopologyByExample.ScatteredSpace (OnePoint ℚ)) :=
  propLogic24 _ _ fact839 («conditional_rule.one-point-compactification-scattered» (X := (ℚ)))
theorem fact841 : T0Space (OnePoint ℚ) :=
  propLogic27 _ _ fact819 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact842 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic118 _ _ _ fact796 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact843 : ¬(TotallyDisconnectedSpace (OnePoint ℚ)) :=
  propLogic10 _ _ _ fact801 fact806 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint ℚ)))
theorem fact844 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ) :=
  propLogic0 _ _ _ fact784 fact802 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℚ)))
theorem fact845 : ¬(TotallySeparatedSpace (OnePoint ℚ)) :=
  propLogic11 _ _ fact842 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (OnePoint ℚ)))
theorem fact846 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic11 _ _ fact799 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
theorem fact847 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact848 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic4 _ _ fact847 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact849 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact850 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact849 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact851 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic11 _ _ fact850 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact852 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic13 _ _ fact851 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact853 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic56 _ _ _ fact848 fact852 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact854 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact855 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact856 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact857 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic119 _ _ _ fact847 fact856 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact858 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic58 _ _ _ fact857 fact853 («conditional_rule.open-extension-locally-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact859 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact860 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact861 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact847 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact862 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic3 _ _ fact861 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact863 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic120 _ _ _ fact860 fact862 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact864 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic27 _ _ fact863 («conditional_rule.open-extension-locally-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact865 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact856 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact866 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic36 _ _ _ fact865 fact861 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact867 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic27 _ _ fact866 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact868 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact869 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic13 _ _ fact849 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact870 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic24 _ _ fact869 («conditional_rule.open-extension-t0» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact871 : ¬(T1Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic11 _ _ fact870 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition872 : Nontrivial TopologyByExample.HewittStarDoubledCircle := by
  have h1564 : Nontrivial TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h1564
theorem fact873 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  have _h1565 : Nontrivial TopologyByExample.HewittStarDoubledCircle := condition872
  propLogic18 _ _ fact282 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact874 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact875 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1570 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact876 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic13 _ _ fact294 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact877 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1575 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact878 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact879 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact880 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ _ fact879 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))))
theorem fact881 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1584 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact882 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1587 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact883 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact884 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic95 _ _ _ fact295 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact885 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic14 _ _ fact306 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact886 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic14 _ _ fact303 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact887 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1598 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact888 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact889 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic26 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact890 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact891 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1607 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact892 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1610 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact893 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic13 _ _ fact312 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact894 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic14 _ _ fact309 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact895 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1617 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact896 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1620 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact897 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1623 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact898 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1626 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact899 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1629 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact900 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1632 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact901 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1635 : Nonempty TopologyByExample.HewittStarDoubledCircle := condition290
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact902 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact903 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact902 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact904 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact905 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact904 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact906 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact905 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact907 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact908 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic42 _ _ _ fact903 fact907 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact909 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic13 _ _ fact908 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact910 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact911 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic14 _ _ fact910 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact912 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact910 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact913 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic14 _ _ fact912 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact914 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact915 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic14 _ _ fact914 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KhalimskyOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition916 : Nonempty TopologyByExample.KhalimskyOmegaOne := by
  have h1660 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  exact h1660
theorem fact917 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1661 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact918 : ¬(Subsingleton (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic11 _ _ fact917 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact919 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic37 _ _ _ fact915 fact918 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact920 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact921 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1668 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact922 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact923 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact922 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact924 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic13 _ _ fact923 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact925 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1675 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact926 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact927 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact928 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic3 _ _ fact927 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact929 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1684 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact930 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact931 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact932 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact933 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact931 fact932 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact934 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact933 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact935 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic95 _ _ _ fact934 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact936 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact937 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic14 _ _ fact936 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact938 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic13 _ _ fact933 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact939 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1699 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact940 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact941 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact942 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact943 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1708 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact944 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1711 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact945 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic26 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact946 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact947 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic14 _ _ fact946 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact948 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1720 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact949 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1723 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact950 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1726 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact951 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1729 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact952 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1732 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact953 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1735 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact954 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1738 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition916
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition955 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := by
  have h1741 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1741
theorem fact956 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  have _h1742 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := condition955
  propLogic18 _ _ fact478 («conditional_rule.open-extension-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact957 : CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition958 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h1747 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1747
theorem fact959 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1748 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact960 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ _ fact453 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact961 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1753 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact962 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact963 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact964 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ _ fact963 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))))
theorem fact965 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1762 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact966 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1765 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact967 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact968 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact447 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact969 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic95 _ _ _ fact968 («conditional_rule.open-extension-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact970 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ _ fact441 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact971 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic13 _ _ fact447 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact972 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1778 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact973 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact974 : ParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact975 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact976 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1787 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact977 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1790 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact978 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact979 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact980 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact979 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact981 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ _ fact978 fact980 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact982 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ _ fact981 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact983 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic13 _ _ fact982 («conditional_rule.open-extension-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact984 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic26 _ («conditional_rule.open-extension-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact985 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact429 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact986 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic27 _ _ fact985 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact987 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ _ fact986 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact988 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1809 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact989 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1812 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact990 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1815 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact991 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1818 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact992 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1821 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact993 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1824 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact994 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1827 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition958
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact995 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact996 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact997 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic4 _ _ fact996 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact998 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.Mysior)))
theorem fact999 : T2Space TopologyByExample.Mysior :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1000 : Nonempty TopologyByExample.Mysior := by
  have h1841 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  exact h1841
theorem fact1001 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  have _h1842 : Nonempty TopologyByExample.Mysior := condition1000
  propLogic25 _ _ fact999 («conditional_rule.pathless-cone-not-biconnected» (X := (TopologyByExample.Mysior)))
theorem fact1002 : ¬(Subsingleton (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic11 _ _ fact1001 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1003 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic44 _ _ _ fact998 fact1002 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1004 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact1003 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1005 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact1006 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic2 _ _ fact1005 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact1007 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic13 _ _ fact1006 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.Mysior)))
theorem fact1008 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact1009 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ fact1008 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1010 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic19 _ _ fact1009 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1011 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact1010 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1012 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact1011 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1013 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact1014 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact1013 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact1015 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic41 _ _ _ fact1014 fact1008 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1016 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact1017 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic19 _ _ fact1016 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1018 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact1019 : ¬(CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic19 _ _ fact1018 («conditional_rule.pathless-cone-completely-regular-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1020 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic26 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.Mysior)))
theorem fact1021 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic19 _ _ fact1006 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1022 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact1021 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1023 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact1024 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic121 _ _ fact1023 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact1025 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic26 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.Mysior)))
theorem fact1026 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic2 _ _ fact1005 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact1027 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic42 _ _ _ fact996 fact1026 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact1028 : ¬(LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic19 _ _ fact1027 («conditional_rule.pathless-cone-locally-connected-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1029 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic11 _ _ fact1028 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1030 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic2 _ _ fact1029 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1031 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic19 _ _ fact1008 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1032 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic11 _ _ fact1008 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1033 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic13 _ _ fact1032 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1034 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact1035 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic19 _ _ fact1034 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1036 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact1037 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic121 _ _ fact1036 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.Mysior)))
theorem fact1038 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact1039 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic121 _ _ fact1038 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.Mysior)))
theorem fact1040 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic10 _ _ _ fact1020 fact1022 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1041 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic37 _ _ _ fact1039 fact1040 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1042 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic11 _ _ fact1035 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1043 : T0Space TopologyByExample.Mysior :=
  propLogic3 _ _ fact1038 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact1044 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic121 _ _ fact1043 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.Mysior)))
theorem fact1045 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic4 _ _ fact999 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.Mysior)))
theorem fact1046 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic11 _ _ fact1040 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1047 : T25Space TopologyByExample.Mysior :=
  propLogic4 _ _ fact995 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact1048 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic121 _ _ fact1047 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact1049 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic11 _ _ fact1019 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1050 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealsContinuumPower := TopologyByExample.realsContinuumPower_admitsTopologicalGroupStructure
theorem fact1051 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1052 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1053 : TopologyByExample.ArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ _ fact1051 fact1052 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1054 : BaireSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.baireSpace
theorem fact1055 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1050 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1056 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealsContinuumPower) := TopologyByExample.HomeoGroups.realsContinuumPower_not_compactOpenHomeoGroup
theorem fact1057 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1058 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1052 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1059 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1060 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1061 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic2 _ _ fact1060 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1062 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1051 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1063 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1062 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1064 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RealsContinuumPower :=
  propLogic6 _ _ _ fact1057 fact1063 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1065 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h1938 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h1938
theorem fact1066 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h1939 : Nonempty TopologyByExample.RealsContinuumPower := condition1065
  propLogic3 _ _ fact1062 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1067 : TopologyByExample.HomogeneousSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1055 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1068 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealsContinuumPower :=
  propLogic122 _ _ _ fact1067 fact1060 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (TopologyByExample.RealsContinuumPower)) (h2 := h2))
theorem fact1069 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1070 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic8 _ _ _ fact1069 fact1061 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1071 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealsContinuumPower) :=
  propLogic2 _ _ fact1070 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1072 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealsContinuumPower) :=
  propLogic123 _ _ _ _ _ _ fact1050 fact1051 fact1054 fact1068 fact1071 (fun _ _ _ _ _ ↦ «conditional_rule.group-baire-nowhere-locally-compact-cds-implies-punctiform» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1073 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ _ fact1051 fact1069 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1074 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ fact1069 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1075 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1057 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1076 : ¬(Subsingleton TopologyByExample.RealsContinuumPower) :=
  propLogic11 _ _ fact1056 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1077 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic35 _ _ _ fact1063 fact1075 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1078 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact1079 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h1963 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1963
  have h1964 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1963
    exact (inferInstance))
  let : Nonempty ℝ := h1964
  have h1965 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1965
  have h1966 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1967 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1963
    let h_nonempty := h1964
    let h_no_bot := h1965
    let h_embeds_in_reals := h1966
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1963
    let h_nonempty := h1964
    let h_no_bot := h1965
    let h_embeds_in_reals := h1966
    let h_countable_coinitial := h1967
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1080 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact1079 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact1081 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem fact1082 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1083 : CompletelyNormalSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1082 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℝ)))
theorem fact1084 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1078 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1085 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1084 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1086 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h1977 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1977
  have h1978 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1977
    exact (inferInstance))
  let : Nonempty ℝ := h1978
  have h1979 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1979
  have h1980 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1981 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1977
    let h_nonempty := h1978
    let h_no_bot := h1979
    let h_embeds_in_reals := h1980
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1977
    let h_nonempty := h1978
    let h_no_bot := h1979
    let h_embeds_in_reals := h1980
    let h_countable_coinitial := h1981
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1087 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact1086 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact1088 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact1081 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact1089 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1082 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact1090 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1082 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact1091 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic3 _ _ fact1090 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact1092 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact1093 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1092 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1094 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1093 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1095 : NormalSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1083 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℝ)))
theorem fact1096 : ¬(ParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact1087 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact1097 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1089 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1098 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h2003 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h2003
  (by
    let X := ℝ
    let h_nontrivial := h2003
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1099 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1100 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ _ fact1091 fact1079 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact1101 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ _ fact1093 fact1088 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem fact1102 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact393 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1103 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic26 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1104 : Nonempty TopologyByExample.KirchSpace := by
  have h2014 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h2014
theorem fact1105 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h2015 : Nonempty TopologyByExample.KirchSpace := condition1104
  propLogic23 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1106 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact1107 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact1106 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact1108 : R0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact1109 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact1110 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact1109 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact1111 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact1110 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1112 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic42 _ _ _ fact1108 fact1111 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1113 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact1112 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1114 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic19 _ _ fact1113 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1115 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1116 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic3 _ _ fact1115 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1117 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact1118 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic4 _ _ fact1117 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1119 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact1120 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ _ fact1119 fact1107 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1121 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact1122 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact1123 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h2043 : Nonempty TopologyByExample.KirchSpace := condition1104
  propLogic11 _ _ fact1122 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact1124 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic46 _ _ _ fact1121 fact1123 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1125 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic38 _ _ _ fact1120 fact1124 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact1126 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic19 _ _ fact1125 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1127 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic19 _ _ fact1112 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1128 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h2051 : Nonempty TopologyByExample.KirchSpace := condition1104
  propLogic23 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1129 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic11 _ _ fact1105 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1130 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic41 _ _ _ fact1115 fact1129 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1131 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact1132 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem fact1133 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h2059 : Nonempty TopologyByExample.WarsawCircle := condition355
  propLogic11 _ _ fact1132 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1134 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic46 _ _ _ fact1131 fact1133 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1135 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1136 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact1137 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact1136 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact1138 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ fact1134 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1139 : ¬(TopologyByExample.HasFocalPoint TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ fact1132 (fun _ ↦ «conditional_rule.has-focal-point-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1140 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ fact379 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1141 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic2 _ _ fact1140 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1142 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic2 _ _ fact1140 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1143 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact1131 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1144 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact1131 fact1133 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1145 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic41 _ _ _ fact364 fact1141 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1146 : T0Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact1147 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic10 _ _ _ fact367 fact1135 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic41 _ _ _ fact1143 fact1133 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1149 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ fact1147 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1150 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h2093 : Nonempty TopologyByExample.WarsawCircle := condition355
  propLogic10 _ _ _ fact358 fact1139 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-has-focal-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1151 : T25Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact1137 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact1152 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic10 _ _ _ fact367 fact1141 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1153 : Nontrivial TopologyByExample.HewittCondensedRudinArc := by
  have h2100 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2100
theorem fact1154 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h2101 : Nontrivial TopologyByExample.HewittCondensedRudinArc := condition1153
  propLogic124 _ _ _ _ _ _ fact229 fact271 fact221 fact243 fact230 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1155 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic78 _ _ _ _ _ fact229 fact271 fact221 fact243 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1156 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic125 _ _ _ _ _ fact229 fact271 fact253 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1157 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic11 _ _ fact1154 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem fact1158 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic83 _ _ _ _ _ fact229 fact271 fact215 fact249 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1159 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic79 _ _ _ _ _ fact229 fact271 fact210 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1160 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic83 _ _ _ _ _ fact229 fact271 fact206 fact274 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1161 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic83 _ _ _ _ _ fact229 fact271 fact208 fact275 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1162 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic83 _ _ _ _ _ fact229 fact271 fact209 fact242 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1163 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1164 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1165 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h2123 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2123
theorem fact1166 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h2124 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition1165
  propLogic3 _ _ fact1164 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1167 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1168 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h2126 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2126
theorem fact1169 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  have _h2127 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition1168
  propLogic124 _ _ _ _ _ _ fact544 fact1166 fact534 fact1167 fact545 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1170 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1171 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1172 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact1171 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1173 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact544 fact1166 fact532 fact1172 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1174 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1175 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1176 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1175 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1177 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic5 _ _ _ fact1174 fact1176 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1178 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact544 fact1166 fact533 fact1177 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1179 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact544 fact1166 fact534 fact1167 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1180 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1181 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact1180 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1182 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic78 _ _ _ _ _ fact544 fact1166 fact542 fact1181 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1183 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic11 _ _ fact1169 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))))
theorem fact1184 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1185 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic81 _ _ _ _ _ fact544 fact1166 fact1184 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1186 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1187 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic6 _ _ _ fact1175 fact1186 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1188 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic83 _ _ _ _ _ fact544 fact1166 fact551 fact1187 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1189 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic83 _ _ _ _ _ fact544 fact1166 fact524 fact1174 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1190 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ fact1164 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1191 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic83 _ _ _ _ _ fact544 fact1166 fact541 fact1190 («conditional_rule.wedge-t0» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1192 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic83 _ _ _ _ _ fact544 fact1166 fact527 fact1164 («conditional_rule.wedge-t1» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1193 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic83 _ _ _ _ _ fact544 fact1166 fact522 fact1186 («conditional_rule.wedge-t2» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1194 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic83 _ _ _ _ _ fact544 fact1166 fact526 fact1163 («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1195 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic4 _ _ fact1181 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1196 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic83 _ _ _ _ _ fact544 fact1166 fact554 fact1195 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
