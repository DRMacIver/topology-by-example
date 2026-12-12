/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SineCurves
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FortSpaces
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
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialCountablyMetacompact
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact2 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact3 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact5 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact6 : T0Space TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact7 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic3 _ _ _ fact2 fact6 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact8 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact9 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact10 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact11 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact12 : T1Space TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact13 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ _ fact5 fact12 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact14 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact15 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic5 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact16 : T25Space TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact17 : T2Space TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.t2Space
theorem fact18 : PreconnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.preconnectedSpace
theorem fact19 : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
theorem fact20 : TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact21 : TopologyByExample.ArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ _ fact17 fact20 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact22 : ¬(ParacompactSpace TopologyByExample.BingHArcSpace) := TopologyByExample.BingHArcSpace.not_paracompactSpace
theorem fact23 : ¬(CompactSpace TopologyByExample.BingHArcSpace) :=
  propLogic7 _ _ fact22 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact24 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic7 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact25 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic7 _ _ fact24 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact26 : PerfectlyNormalSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.perfectlyNormalSpace
theorem fact27 : CompletelyNormalSpace TopologyByExample.BingHArcSpace :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact28 : NormalSpace TopologyByExample.BingHArcSpace :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact29 : R0Space TopologyByExample.BingHArcSpace :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact30 : CompletelyRegularSpace TopologyByExample.BingHArcSpace :=
  propLogic8 _ _ _ fact28 fact29 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact31 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact32 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact33 : ¬(DiscreteTopology TopologyByExample.BingHArcSpace) :=
  propLogic7 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact34 : T1Space TopologyByExample.BingHArcSpace :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHArcSpace)))
theorem fact35 : T0Space TopologyByExample.BingHArcSpace :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact36 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ _ fact30 fact35 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition37 : Nonempty TopologyByExample.BingHArcSpace := by
  have h56 : Nonempty TopologyByExample.BingHArcSpace := inferInstance
  exact h56
theorem fact38 : TopologyByExample.HasClosedPoint TopologyByExample.BingHArcSpace :=
  have _h57 : Nonempty TopologyByExample.BingHArcSpace := condition37
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHArcSpace)))
theorem fact39 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ _ fact17 fact19 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact40 : LocallyConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact41 : RegularSpace TopologyByExample.BingHArcSpace :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact42 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHArcSpace) :=
  propLogic9 _ _ _ fact39 fact33 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact43 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic10 _ _ _ fact38 fact23 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact44 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic11 _ _ _ fact28 fact43 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact45 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic12 _ _ _ fact18 fact33 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact46 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic10 _ _ _ fact19 fact33 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact47 : ¬(TotallySeparatedSpace TopologyByExample.BingHArcSpace) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact48 : T25Space TopologyByExample.BingHArcSpace :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHArcSpace)))
theorem fact49 : ¬(ZeroDimensionalSpace TopologyByExample.BingHArcSpace) :=
  propLogic12 _ _ _ fact40 fact22 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition50 : Nonempty TopologyByExample.LongLine := by
  have h82 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h82
theorem fact51 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h83 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact52 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact53 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic14 _ _ fact52 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongLine)))
theorem fact54 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h90 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongLine)))
theorem fact55 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact56 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact55 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact57 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact58 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h98 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h97 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact57 h98
    exact h97
theorem fact59 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition60 : Nontrivial TopologyByExample.LongLine := by
  have h100 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h100
theorem fact61 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h101 : Nontrivial TopologyByExample.LongLine := condition60
  propLogic15 _ _ fact59 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.LongLine)))
theorem fact62 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact61 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact63 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h106 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongLine)))
theorem fact64 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact63 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact65 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact66 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact67 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact68 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact69 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic17 _ _ fact68 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact70 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact71 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact72 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h123 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact73 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact74 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact75 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact76 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h132 : Nonempty TopologyByExample.LongLine := condition50
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact77 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact78 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic16 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongLine)))
theorem fact79 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h138 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact80 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic10 _ _ _ fact69 fact53 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact81 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h143 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact82 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact83 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact84 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact85 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact86 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ _ fact82 fact85 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact87 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic14 _ _ fact86 («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.LongLine)))
theorem fact88 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact89 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact90 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic17 _ _ fact89 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongLine)))
theorem fact91 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h160 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongLine)))
theorem fact92 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h163 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact93 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact94 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h168 : Nonempty TopologyByExample.LongLine := condition50
  propLogic13 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition95 : Nonempty ℝ := by
  have h171 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h171
theorem fact96 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h172 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-arc-connected» (X := (ℝ)))
theorem fact97 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact98 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic14 _ _ fact97 («conditional_rule.closed-extension-compact» (X := (ℝ)))
theorem fact99 : ¬(T2Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h179 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
theorem fact100 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact101 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact100 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact102 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic16 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℝ)))
theorem fact103 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact104 : T2Space ℝ :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact105 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact106 : ¬(Subsingleton ℝ) :=
  have _h192 : Nonempty ℝ := condition95
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact107 : ¬(PreirreducibleSpace ℝ) :=
  propLogic18 _ _ _ fact104 fact106 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (ℝ)))
theorem fact108 : ¬(TopologyByExample.HereditarilyConnectedSpace ℝ) :=
  propLogic7 _ _ fact107 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (ℝ)))
theorem fact109 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic14 _ _ fact108 («conditional_rule.closed-extension-hereditarily-connected» (X := (ℝ)))
theorem fact110 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic19 _ _ _ fact102 fact109 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact111 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h200 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-regular» (X := (ℝ)))
theorem fact112 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact111 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact113 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
theorem fact114 : PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact115 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact116 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic20 _ _ _ fact115 fact97 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact117 : ¬(CountablyCompactSpace ℝ) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact118 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic14 _ _ fact117 («conditional_rule.closed-extension-countably-compact» (X := (ℝ)))
theorem fact119 : TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic16 _ («conditional_rule.closed-extension-isolated-point» (X := (ℝ)))
theorem fact120 : ¬ IsMeagre (Set.univ : Set (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact121 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic21 _ _ _ _ fact120 fact102 fact118 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.ClosedExtension (ℝ))) (h1 := h1))
theorem fact122 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic22 _ _ _ fact102 fact118 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact123 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h223 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
theorem fact124 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact123 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact125 : ¬(T25Space (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact126 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact127 : T1Space ℝ :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact128 : TopologyByExample.HasClosedPoint ℝ :=
  have _h234 : Nonempty ℝ := condition95
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact129 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (ℝ)))
theorem fact130 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h238 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (ℝ)))
theorem fact131 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact132 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact133 : ¬(TopologyByExample.UltraconnectedSpace ℝ) :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (ℝ)))
theorem fact134 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic14 _ _ fact133 («conditional_rule.closed-extension-ultraconnected» (X := (ℝ)))
theorem fact135 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic23 _ _ _ fact131 fact134 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact136 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact137 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h253 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℝ)))
theorem fact138 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact139 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic11 _ _ _ fact138 fact106 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact140 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic14 _ _ fact139 («conditional_rule.closed-extension-scattered» (X := (ℝ)))
theorem fact141 : T0Space ℝ :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact142 : T0Space (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic17 _ _ fact141 («conditional_rule.closed-extension-t0» (X := (ℝ)))
theorem fact143 : ¬(T1Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h264 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
theorem fact144 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h267 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℝ)))
theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact146 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h272 : Nonempty ℝ := condition95
  propLogic13 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℝ)))
theorem fact147 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact148 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic7 _ _ fact147 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact149 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact150 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact151 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic24 _ _ fact150 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact152 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact153 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact154 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact155 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h286 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h285 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact154 h286
    exact h285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact156 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h288 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h287 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact154 h288
    exact h287
theorem fact157 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact158 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic25 _ _ _ _ fact155 fact156 fact157 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact159 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ _ _ _ fact156 fact157 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact160 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact161 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact162 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact163 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ _ fact160 fact162 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact164 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact165 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact166 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact167 : ¬(DiscreteTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ fact160 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.LongRay)))
theorem fact168 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact169 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact170 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic17 _ _ fact169 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact171 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ _ fact159 fact170 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition172 : Nonempty TopologyByExample.LongRay := by
  have h314 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h314
theorem fact173 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h315 : Nonempty TopologyByExample.LongRay := condition172
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact174 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic29 _ _ fact173 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact175 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic17 _ _ fact168 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact176 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact177 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact178 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact179 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic7 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact180 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact177 fact179 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact181 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic24 _ _ fact180 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact182 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ fact175 fact181 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact183 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact184 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic31 _ _ _ fact156 fact157 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact185 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic32 _ _ _ _ fact163 fact184 fact148 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact186 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h337 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h336 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic33 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact183 fact163 h337
    exact h336
theorem fact187 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic11 _ _ _ fact163 fact147 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact188 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ _ _ _ fact156 fact157 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact189 : ParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact190 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ _ _ _ fact156 fact157 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact191 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ _ fact176 fact179 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact192 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic14 _ _ fact191 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
theorem fact193 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact194 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic11 _ _ _ fact188 fact193 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact195 : ¬(Subsingleton (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact196 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact162 fact179 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact197 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic24 _ _ fact196 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact198 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact199 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic24 _ _ fact198 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact200 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic34 _ _ _ fact156 fact157 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact201 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic7 _ _ fact150 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact202 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact162 fact201 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact203 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic24 _ _ fact202 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact204 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact205 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact206 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact207 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact208 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact209 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact210 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic20 _ _ _ fact206 fact205 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact211 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic20 _ _ _ fact209 fact210 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact212 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic22 _ _ _ fact208 fact211 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact213 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact206 fact212 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact214 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ fact213 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact215 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ fact214 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact216 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact217 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact218 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic35 _ _ _ _ fact208 fact217 fact210 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact219 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact220 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact221 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact222 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic12 _ _ _ fact219 fact221 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact223 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ fact222 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact224 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact225 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact226 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic30 _ _ _ fact207 fact225 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition227 : Nonempty TopologyByExample.CofiniteRealChain := by
  have h409 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  exact h409
theorem fact228 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h410 : Nonempty TopologyByExample.CofiniteRealChain := condition227
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact229 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact230 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact217 fact210 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact231 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact232 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic10 _ _ _ fact231 fact205 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact233 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic36 _ _ _ _ fact229 fact230 fact232 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact234 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact235 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact236 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact237 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact238 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact206 fact212 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact239 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact204 fact225 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact240 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact241 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic12 _ _ _ fact219 fact225 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact242 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic37 _ _ _ fact229 fact225 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact243 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact244 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact245 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact246 : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact247 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact248 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact249 : RegularSpace ℝ :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact250 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact251 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact252 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact253 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact254 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic33 _ _ _ fact249 fact253 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact255 : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact254 («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact256 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact257 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact258 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact259 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic33 _ _ _ fact257 fact258 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact260 : SecondCountableTopology (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact259 («conditional_rule.countable-power-second-countable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact261 : HereditarilyLindelofSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact262 : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ fact255 fact261 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact263 : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact264 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h476 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h476
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h476
    exact (not_subsingleton X))
theorem fact265 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact250 fact264 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition266 : Nonempty (WithTopology Bool ⊤) := by
  have h480 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h480
  have h479 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h480
    exact (inferInstance))
  exact h479
theorem fact267 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h478 : Nonempty ℝ := condition95
  have _h481 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic38 _ _ _ fact265 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact268 : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic14 _ _ fact267 («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact269 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact270 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic23 _ _ _ fact250 fact264 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact271 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact269 fact270 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact272 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h492 : Nonempty ℝ := condition95
  have _h493 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic38 _ _ _ fact271 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact273 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic14 _ _ fact272 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact274 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact275 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact276 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact277 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic39 _ _ _ fact274 fact276 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact278 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact279 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact280 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact281 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact282 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic40 _ _ _ fact279 fact281 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact283 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact276 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact284 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic34 _ _ _ fact283 fact280 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact285 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact286 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic41 _ _ fact285 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact287 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact288 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic41 _ _ fact288 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact290 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact291 : Finite Bool :=
  have h522 : Finite Bool := inferInstance
  let : Finite Bool := h522
  (by
    let X := Bool
    let h_finite := h522
    exact (inferInstance))
theorem fact292 : CompactSpace Bool :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact293 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact294 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact295 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h529 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h528 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact293 h529
    exact h528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact296 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h530 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h527 : CompletelyNormalSpace Bool := propLogic0 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact295 h530
    exact h527
theorem fact297 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact290 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact298 : ¬(Subsingleton Bool) :=
  have h535 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h535
  (by
    let X := Bool
    let h_nontrivial := h535
    exact (not_subsingleton X))
theorem fact299 : ¬(PreconnectedSpace Bool) :=
  propLogic30 _ _ _ fact293 fact298 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact300 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact301 : TopologyByExample.FullyT4Space Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact302 : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem fact303 : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem fact304 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact305 : ExtremallyDisconnected Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact306 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact307 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact308 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact309 : TotallySeparatedSpace Bool :=
  propLogic42 _ _ _ fact308 fact299 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact310 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact311 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact312 : T0Space Bool :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition313 : Nonempty Bool := by
  have h563 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h563
  have h562 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h563
    exact (inferInstance))
  exact h562
theorem fact314 : TopologyByExample.HasClosedPoint Bool :=
  have _h564 : Nonempty Bool := condition313
  propLogic3 _ _ _ fact292 fact312 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact315 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic11 _ _ _ fact293 fact298 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact316 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic1 _ _ fact299 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact317 : ¬(PreirreducibleSpace Bool) :=
  propLogic7 _ _ fact316 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact318 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact319 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact320 : LocallyPathConnectedSpace Bool :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact321 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact322 : NormalSpace Bool :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact323 : ParacompactSpace Bool :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem fact324 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact299 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact325 : RegularSpace Bool :=
  propLogic2 _ _ fact297 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact326 : T2Space Bool :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact327 : T1Space Bool :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact328 : TotallyDisconnectedSpace Bool :=
  propLogic43 _ _ _ _ fact292 fact304 fact300 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact329 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact330 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact331 : T25Space Bool :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact332 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact333 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h604 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h604
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h604
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact334 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact333 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact335 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h607 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h607
  have h608 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h607
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h608
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h607
    let h_infinite := h608
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact336 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact337 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact338 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact337 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact339 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact340 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact341 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact342 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact343 : TopologyByExample.CountablyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact344 : TopologyByExample.CountablyMetacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact343 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact345 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic44 _ _ fact335 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact346 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h628 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h628
  have h629 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h628
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h629
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h628
    let h_infinite := h629
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact347 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact348 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact349 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact350 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact341 fact349 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact351 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact352 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact351 fact345 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact353 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact340 fact334 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact354 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact355 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact336 fact347 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact356 : ParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact357 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact342 fact333 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact358 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact359 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact346 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact360 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ _ fact351 fact348 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact361 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact360 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact362 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact340 fact349 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact363 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact349 fact358 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact364 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact365 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition366 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h667 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h667
theorem fact367 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h668 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition366
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact368 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact369 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ fact368 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact370 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic45 _ _ _ fact367 fact369 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact371 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact372 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic46 _ _ _ fact367 fact371 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact373 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact374 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic30 _ _ _ fact373 fact368 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact375 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact376 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact364 fact375 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact377 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact367 fact376 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact378 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic23 _ _ _ fact372 fact377 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact379 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact380 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact381 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact382 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic48 _ _ _ fact367 fact381 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact383 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact384 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact385 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic48 _ _ _ fact367 fact384 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact386 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact387 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact388 : ¬(LocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic49 _ _ _ _ fact387 fact379 fact368 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact389 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact386 fact388 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact390 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic47 _ _ _ fact367 fact389 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact391 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact390 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact392 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic50 _ _ fact367 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact393 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact394 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact395 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact394 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact396 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact395 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact397 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic50 _ _ fact367 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact398 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact394 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact399 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact400 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact401 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ _ fact399 fact400 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact402 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic46 _ _ _ fact367 fact401 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact403 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic46 _ _ _ fact367 fact399 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact404 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact392 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact405 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic50 _ _ fact367 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact406 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact405 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact407 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact408 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic50 _ _ fact367 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact409 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact410 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact409 fact264 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact411 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact409 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact412 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact413 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact265 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact414 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic23 _ _ _ fact409 fact413 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact415 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact416 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact417 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact418 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact419 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact420 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact421 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact422 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact423 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact422 fact264 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact424 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact425 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact424 fact410 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact426 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact427 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact428 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact427 fact410 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact429 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact428 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact430 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact431 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact432 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact433 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact417 fact270 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact434 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact428 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact435 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact428 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact436 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem fact437 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact438 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact437 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact439 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact440 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact439 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact441 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic19 _ _ _ fact278 fact440 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact442 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact443 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact439 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact444 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic19 _ _ _ fact442 fact443 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact445 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact446 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact447 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic22 _ _ _ fact278 fact437 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact448 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic37 _ _ _ fact446 fact447 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact449 : ¬(ParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact450 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact451 : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact452 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact453 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact454 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact455 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact454 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact456 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact455 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact457 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact458 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact459 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact458 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact460 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact459 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact461 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact462 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact461 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact463 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact464 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact465 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic33 _ _ _ fact463 fact464 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact466 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact461 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact467 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact458 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact468 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact469 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic51 _ _ _ _ _ fact462 fact465 fact466 fact468 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact470 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact469 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact471 : Countable TopologyByExample.IrregularLattice :=
  propLogic6 _ _ _ fact463 fact464 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact472 : TopologyByExample.MetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic8 _ _ _ fact465 fact462 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact473 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact474 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact463 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
theorem fact475 : ¬(ParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic52 _ _ _ _ fact462 fact464 fact468 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact476 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic30 _ _ _ fact474 fact475 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact477 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact459 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact478 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact461 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.IrregularLattice)))
theorem fact479 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic22 _ _ _ fact464 fact477 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact480 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic22 _ _ _ fact466 fact477 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact481 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact466 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact482 : ¬(LocallyPathConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic20 _ _ _ fact481 fact477 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact483 : ¬(PerfectlyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact484 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact485 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact486 : T25Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact487 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact488 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition489 : Nonempty TopologyByExample.KirchSpace := by
  have h878 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h878
theorem fact490 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h879 : Nonempty TopologyByExample.KirchSpace := condition489
  propLogic1 _ _ fact488 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact491 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic30 _ _ _ fact487 fact490 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact492 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact493 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact494 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic53 _ _ _ _ fact492 fact493 fact490 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact495 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact496 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact497 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact498 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact497 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact499 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic54 _ _ _ _ fact496 fact492 fact498 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact500 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact499 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact501 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact498 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact502 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact501 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact503 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact504 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact505 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact498 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact506 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ _ fact504 fact505 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact507 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact506 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact508 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact509 : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ _ fact487 fact503 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact510 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact511 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic55 _ _ _ fact508 fact490 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact512 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact513 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact512 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact514 : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h915 : Nonempty TopologyByExample.KirchSpace := condition489
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact515 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact494 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact516 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic37 _ _ _ fact495 fact511 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact517 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact487 fact503 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact518 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact517 fact511 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact519 : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic22 _ _ _ fact492 fact506 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact520 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact492 fact491 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact521 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact507 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact522 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic56 _ _ _ fact488 fact490 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact523 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact508 fact487 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact524 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact525 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact508 fact490 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact526 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact512 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact527 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact505 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact528 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
theorem fact529 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact530 : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) := TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
theorem fact531 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic7 _ _ fact530 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact532 : ¬(DiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic7 _ _ fact531 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact533 : ¬(Subsingleton TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact534 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic30 _ _ _ fact529 fact533 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact535 : ¬(CompactSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic7 _ _ fact530 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact536 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic7 _ _ fact531 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact537 : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
theorem fact538 : CompletelyNormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact539 : NormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic2 _ _ fact538 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact540 : R0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic2 _ _ fact537 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact541 : CompletelyRegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic8 _ _ _ fact539 fact540 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact542 : PreconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic2 _ _ fact529 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact543 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact544 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact543 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact545 : T2Space TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.t2Space
theorem fact546 : T1Space TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact545 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact547 : T0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact548 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ _ fact541 fact547 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterBingHBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition549 : Nonempty TopologyByExample.KnasterBingHBouquet := by
  have h978 : Nonempty TopologyByExample.KnasterBingHBouquet := inferInstance
  exact h978
theorem fact550 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterBingHBouquet :=
  have _h979 : Nonempty TopologyByExample.KnasterBingHBouquet := condition549
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact551 : ¬(IndiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact535 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact552 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic12 _ _ _ fact529 fact532 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact553 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic33 _ _ _ fact546 fact529 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact554 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic20 _ _ _ fact553 fact532 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact555 : ¬(LocallyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic11 _ _ _ fact528 fact554 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact556 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic10 _ _ _ fact528 fact535 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact557 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic11 _ _ _ fact539 fact556 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact558 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic11 _ _ _ fact529 fact557 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact559 : RegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic2 _ _ fact541 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact560 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic12 _ _ _ fact542 fact532 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact561 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic23 _ _ _ fact546 fact560 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact562 : ¬(TotallySeparatedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact560 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact563 : T25Space TopologyByExample.KnasterBingHBouquet :=
  propLogic2 _ _ fact548 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact564 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic12 _ _ _ fact542 fact551 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact565 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
theorem fact566 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact565 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact567 : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact568 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := by
  have h1015 : (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
  have h1014 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) fact567 h1015
  exact h1014
theorem fact569 : ¬(DiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact568 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact570 : ¬(Subsingleton TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact569 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact571 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic30 _ _ _ fact566 fact570 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact572 : T2Space TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.t2Space
theorem fact573 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
theorem fact574 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact575 : ¬(SigmaCompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic22 _ _ _ fact572 fact574 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact576 : ¬(CompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact575 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact577 : ¬(PerfectlyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact567 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact578 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact577 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact579 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact578 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact580 : NormalSpace TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.normalSpace
theorem fact581 : T1Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact582 : R0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact581 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact583 : CompletelyRegularSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic8 _ _ _ fact580 fact582 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact584 : PreconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic2 _ _ fact566 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact585 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact586 : T0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact581 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact587 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ _ fact583 fact586 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterRudinBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition588 : Nonempty TopologyByExample.KnasterRudinBouquet := by
  have h1046 : Nonempty TopologyByExample.KnasterRudinBouquet := inferInstance
  exact h1046
theorem fact589 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterRudinBouquet :=
  have _h1047 : Nonempty TopologyByExample.KnasterRudinBouquet := condition588
  propLogic0 _ _ fact581 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact590 : ¬(IndiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ fact577 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact591 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic12 _ _ _ fact566 fact569 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact592 : ¬(LocallyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic57 _ _ _ _ _ fact586 fact580 fact565 fact567 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact593 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic33 _ _ _ fact581 fact566 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact594 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic20 _ _ _ fact593 fact569 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact595 : ¬(ParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact585 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact596 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic10 _ _ _ fact582 fact590 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact597 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic58 _ _ _ _ fact565 fact594 fact596 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)) (h3 := h3))
theorem fact598 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic12 _ _ _ fact584 fact569 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact599 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic23 _ _ _ fact581 fact598 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact600 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ _ fact580 fact596 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact601 : ¬(TotallySeparatedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact598 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact602 : T25Space TopologyByExample.KnasterRudinBouquet :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact603 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic12 _ _ _ fact584 fact590 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact604 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact605 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact604 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact606 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact607 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact606 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact608 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact607 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact609 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact608 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem fact610 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact611 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic37 _ _ _ fact610 fact606 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact612 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact611 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact613 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact614 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact613 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact615 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact616 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem fact617 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact606 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact618 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic7 _ _ fact617 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact619 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact620 : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem fact621 : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact620 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact622 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic10 _ _ _ fact621 fact618 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact623 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogic18 _ _ _ fact619 fact622 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact624 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact625 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact624 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact626 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ _ fact614 fact625 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact627 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic22 _ _ _ fact624 fact618 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact628 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic18 _ _ _ fact613 fact607 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact629 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact628 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact630 : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact606 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact631 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact632 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic8 _ _ _ fact619 fact631 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact633 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact619 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact634 : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ _ fact624 fact633 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact635 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact634 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact636 : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogic5 _ _ _ fact613 fact625 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact637 : T25Space TopologyByExample.MADPsiSpace :=
  propLogic33 _ _ _ fact625 fact632 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact638 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact639 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic7 _ _ fact638 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact640 : ¬(FirstCountableTopology TopologyByExample.Mysior) := TopologyByExample.Mysior.not_firstCountableTopology
theorem fact641 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact640 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Mysior)))
theorem fact642 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Mysior) :=
  propLogic7 _ _ fact641 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Mysior)))
theorem fact643 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact644 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact645 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact646 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic37 _ _ _ fact644 fact645 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact647 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic7 _ _ fact646 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact648 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact649 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact650 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact649 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact651 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic7 _ _ fact638 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact652 : ¬(PreconnectedSpace TopologyByExample.Mysior) :=
  propLogic18 _ _ _ fact650 fact651 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact653 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact649 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact654 : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
theorem fact655 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Mysior) :=
  propLogic22 _ _ _ fact654 fact651 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact656 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic22 _ _ _ fact650 fact651 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact657 : ¬(LocallyPathConnectedSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact656 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Mysior)))
theorem fact658 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact659 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact660 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact659 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Mysior)))
theorem fact661 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Mysior) :=
  propLogic23 _ _ _ fact654 fact660 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem fact662 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact663 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact664 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact665 : T0Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact664 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact666 : T2Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact649 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
theorem fact667 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic2 _ _ fact650 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact668 : T25Space TopologyByExample.Mysior :=
  propLogic2 _ _ fact649 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact669 : ¬(ZeroDimensionalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact648 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Mysior)))
theorem fact670 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic59 _ _ _ fact245 fact272 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact671 : CompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition672 : Nonempty (ℝ × WithTopology Bool ⊤) := by
  have h1177 : Nonempty ℝ := condition95
  let : Nonempty ℝ := h1177
  have h1178 : Nonempty (WithTopology Bool ⊤) := condition266
  let : Nonempty (WithTopology Bool ⊤) := h1178
  have h1176 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  exact h1176
theorem fact673 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1179 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact674 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact675 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1184 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1183 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact674 h1184
    exact h1183
theorem fact676 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h1185 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic48 _ _ _ fact250 fact675 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact677 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact676 («conditional_rule.open-extension-completely-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact678 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1189 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact679 : PreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact680 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-countably-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact681 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact680 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))))
theorem fact682 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1198 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact683 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1201 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact684 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-has-closed-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact685 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1207 : Nonempty ℝ := condition95
  have _h1208 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic38 _ _ _ fact433 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact686 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic60 _ _ fact685 («conditional_rule.open-extension-dispersion-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact687 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact688 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic61 _ _ _ fact687 fact670 («conditional_rule.open-extension-locally-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact689 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact690 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact689 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact691 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic33 _ _ _ fact690 fact426 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact692 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact691 («conditional_rule.open-extension-locally-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact693 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact687 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact694 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact693 («conditional_rule.open-extension-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact695 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1224 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact696 : NormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact697 : ParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact698 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact699 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1233 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact700 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1236 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact701 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1240 : Nonempty ℝ := condition95
  have _h1241 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic38 _ _ _ fact413 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact702 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic14 _ _ fact701 («conditional_rule.open-extension-scattered» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact703 : ¬(T0Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic14 _ _ fact267 («conditional_rule.open-extension-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact704 : ¬(T1Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1247 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact705 : ¬(T2Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1250 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact706 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1253 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact707 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1256 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact708 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1259 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact709 : ¬(T25Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1262 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-urysohn» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact710 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1265 : Nonempty (ℝ × WithTopology Bool ⊤) := condition672
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact711 : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact409 («conditional_rule.open-extension-countable» (X := (WithTopology Bool ⊤)))
theorem fact712 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1272 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-discrete» (X := (WithTopology Bool ⊤)))
theorem fact713 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact712 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact714 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic30 _ _ _ fact711 fact713 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact715 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1277 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact716 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact416 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact717 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1282 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact718 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact719 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact720 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact719 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact721 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1291 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (WithTopology Bool ⊤)))
theorem fact722 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact723 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic62 _ _ _ fact425 («conditional_rule.open-extension-locally-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact724 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact426 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact725 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic17 _ _ fact269 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact726 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1302 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact727 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact728 : ParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact729 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic16 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact730 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1311 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact731 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1314 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact732 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic14 _ _ fact265 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact733 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1319 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact734 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1322 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact735 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1325 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact736 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1328 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact737 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1331 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact738 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1334 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact739 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1337 : Nonempty (WithTopology Bool ⊤) := condition266
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact740 : Countable ℚ := inferInstance
theorem fact741 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact742 : T2Space ℚ :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact743 : T1Space ℚ :=
  propLogic0 _ _ fact742 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact744 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic4 _ _ _ fact740 fact743 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition745 : Nonempty ℚ := by
  have h1346 : Nonempty ℚ := inferInstance
  exact h1346
theorem fact746 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1347 : Nonempty ℚ := condition745
  propLogic15 _ _ fact744 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (ℚ)))
theorem fact747 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1350 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℚ)))
theorem fact748 : PerfectlyNormalSpace ℚ :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact749 : CompletelyNormalSpace ℚ :=
  propLogic0 _ _ fact748 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact750 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic17 _ _ fact749 («conditional_rule.open-extension-completely-normal» (X := (ℚ)))
theorem fact751 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1359 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
theorem fact752 : PreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
theorem fact753 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1364 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
theorem fact754 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1367 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℚ)))
theorem fact755 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic16 _ («conditional_rule.open-extension-has-closed-point» (X := (ℚ)))
theorem fact756 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact757 : CompletelyRegularSpace ℚ :=
  propLogic2 _ _ fact756 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact758 : ZeroDimensionalSpace ℚ :=
  propLogic33 _ _ _ fact740 fact757 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact759 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact741 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact760 : SecondCountableTopology ℚ :=
  propLogic4 _ _ _ fact740 fact759 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact761 : TopologyByExample.EmbeddableInRealLine ℚ :=
  propLogic63 _ _ _ _ fact758 fact760 fact743 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℚ)))
theorem fact762 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ _ fact761 fact744 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (ℚ)))
theorem fact763 : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic64 _ _ fact762 («conditional_rule.open-extension-dispersion-point» (X := (ℚ)))
theorem fact764 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic0 _ _ fact740 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact765 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact766 : ¬(DiscreteTopology ℚ) :=
  propLogic7 _ _ fact765 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact767 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic37 _ _ _ fact764 fact766 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact768 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic62 _ _ _ fact767 («conditional_rule.open-extension-locally-arc-connected» (X := (ℚ)))
theorem fact769 : ¬(LocallyCompactSpace ℚ) :=
  propLogic7 _ _ fact765 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact770 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic7 _ _ fact769 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact771 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic22 _ _ _ fact758 fact770 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem fact772 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic14 _ _ fact771 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
theorem fact773 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic20 _ _ _ fact742 fact767 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact774 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic14 _ _ fact773 («conditional_rule.open-extension-locally-path-connected» (X := (ℚ)))
theorem fact775 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1406 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
theorem fact776 : NormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic16 _ («conditional_rule.open-extension-normal» (X := (ℚ)))
theorem fact777 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic16 _ («conditional_rule.open-extension-path-connected» (X := (ℚ)))
theorem fact778 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1413 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℚ)))
theorem fact779 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1416 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-regular» (X := (ℚ)))
theorem fact780 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact781 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic65 _ _ _ fact780 fact756 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact782 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic14 _ _ fact781 («conditional_rule.open-extension-scattered» (X := (ℚ)))
theorem fact783 : T0Space ℚ :=
  propLogic0 _ _ fact743 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact784 : T0Space (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic17 _ _ fact783 («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem fact785 : ¬(T1Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1427 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact786 : ¬(T2Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1430 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem fact787 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1433 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℚ)))
theorem fact788 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1436 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
theorem fact789 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1439 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
theorem fact790 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic16 _ («conditional_rule.open-extension-ultraconnected» (X := (ℚ)))
theorem fact791 : ¬(T25Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1444 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-urysohn» (X := (ℚ)))
theorem fact792 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1447 : Nonempty ℚ := condition745
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
theorem fact793 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact794 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact793 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact795 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition796 : Nonempty TopologyByExample.WarsawCircle := by
  have h1454 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1454
theorem fact797 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1455 : Nonempty TopologyByExample.WarsawCircle := condition796
  propLogic1 _ _ fact795 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact798 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic37 _ _ _ fact794 fact797 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact799 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic59 _ _ _ fact793 fact798 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact800 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact801 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact800 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact802 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact801 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact803 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact804 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic17 _ _ fact803 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact805 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact806 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic16 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact807 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact808 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact807 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact809 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact810 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact809 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact811 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic12 _ _ _ fact808 fact810 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact812 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic60 _ _ fact811 («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact813 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic14 _ _ fact809 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact814 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic16 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact815 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic16 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact816 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact801 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact817 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact816 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact818 : T0Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact819 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic17 _ _ fact818 («conditional_rule.open-extension-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact820 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact821 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact820 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact822 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact823 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact824 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact825 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic66 _ _ _ _ fact821 fact822 fact824 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact826 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact825 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact827 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic67 _ _ fact826 fact826 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact828 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact829 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1505 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1504 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact828 h1505
    exact h1504
theorem fact830 : CompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact829 fact829 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact831 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact832 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact833 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact834 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ _ fact832 fact833 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact835 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact836 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact837 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic12 _ _ _ fact829 fact836 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact838 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic7 _ _ fact837 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact839 : ¬(CompletelyNormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic69 _ _ _ _ _ fact834 fact821 fact835 fact838 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact840 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1528 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1527 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact828 h1528
    exact h1527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact841 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1529 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1526 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact840 h1529
    exact h1526
theorem fact842 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact843 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact841 fact842 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact844 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact843 fact842 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact845 : CompletelyRegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact844 fact844 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact846 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact847 : PreconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact846 fact846 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact848 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact849 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact848 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact850 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact849 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact851 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic70 _ _ _ fact829 fact850 («conditional_rule.product-countably-metacompact-compact-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact852 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact821 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact853 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ _ fact844 fact852 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact854 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact853 fact853 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact855 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact848 fact843 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact856 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic71 _ _ _ _ fact846 fact821 fact826 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact857 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic12 _ _ _ fact846 fact838 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition858 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1558 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1558
theorem fact859 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1559 : Nonempty TopologyByExample.LexicographicHilbertCube := condition858
  have _h1560 : Nonempty TopologyByExample.LexicographicHilbertCube := condition858
  propLogic72 _ _ _ _ _ _ _ fact855 fact821 fact856 fact857 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact860 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic1 _ _ fact827 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact861 : LocallyConnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact822 fact822 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact862 : T2Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact841 fact841 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact863 : NormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic3 _ _ _ fact830 fact862 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact864 : RegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact843 fact843 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact865 : T0Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact852 fact852 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact866 : T1Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact821 fact821 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact867 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact820 fact820 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact868 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic33 _ _ _ fact852 fact843 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact869 : T25Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic68 _ _ fact868 fact868 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact870 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact871 : TopologyByExample.ArcConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact870 fact138 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition872 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h1585 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1585
theorem fact873 : ¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h1586 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition872
  have _h1587 : Nonempty ℝ := condition95
  propLogic73 _ _ _ fact97 («conditional_rule.product-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact874 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact875 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic24 _ _ fact874 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact876 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact877 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact878 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact877 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact879 : ¬(DiscreteTopology ℝ) :=
  propLogic55 _ _ _ fact878 fact106 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact880 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  propLogic74 _ _ _ _ _ _ _ _ _ fact875 fact127 fact876 fact879 («conditional_rule.product-first-countable-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact881 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact882 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1602 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1601 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact881 h1602
    exact h1601
theorem fact883 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact884 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ _ fact882 fact883 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact885 : CompletelyRegularSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact884 fact248 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact886 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact887 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact886 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact888 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact889 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact888 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact890 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic27 _ _ _ fact887 fact889 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact891 : PreconnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact890 fact878 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact892 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact893 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact894 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact893 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact895 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic8 _ _ _ fact894 fact104 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact896 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact897 : TopologyByExample.CountablyMetacompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic75 _ _ _ _ _ fact892 fact896 («conditional_rule.product-countably-metacompact-compact-factor» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact898 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact882 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition899 : Nonempty TopologyByExample.OpenLongRay := by
  have h1628 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h1628
theorem fact900 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h1629 : Nonempty TopologyByExample.OpenLongRay := condition899
  propLogic0 _ _ fact898 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact901 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ fact900 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact902 : TopologyByExample.HasClosedPoint ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact901 fact128 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact903 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact904 : LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact903 fact690 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact905 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact906 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h1636 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition872
  have _h1637 : Nonempty ℝ := condition95
  propLogic76 _ _ _ fact905 («conditional_rule.product-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact907 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact908 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact909 : ParacompactSpace ℝ :=
  propLogic2 _ _ fact908 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact910 : ParacompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic77 _ _ _ fact892 fact909 («conditional_rule.product-compact-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact911 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ fact882 fact883 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact912 : T2Space ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact911 fact104 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact913 : NormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact910 fact912 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))))
theorem fact914 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact915 : TopologyByExample.PathPreconnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact914 fact877 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact916 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h1656 : Nonempty ℝ := condition95
  propLogic24 _ _ fact875 («conditional_rule.product-perfectly-normal-first-factor» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact917 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ _ fact882 fact883 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact918 : RegularSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact917 fact249 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact919 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact920 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact919 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact921 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem fact922 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact921 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact923 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic23 _ _ _ fact920 fact922 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact924 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact925 : ¬(CountablyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic7 _ _ fact921 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact926 : ¬(CompactSpace TopologyByExample.RadialPlane) :=
  propLogic7 _ _ fact925 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialPlane)))
theorem fact927 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact928 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic7 _ _ fact927 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact929 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic7 _ _ fact928 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact930 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic7 _ _ fact929 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact931 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact932 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogic78 _ _ _ fact931 fact924 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem fact933 : ¬(CompletelyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic7 _ _ fact932 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialPlane)))
theorem fact934 : ¬(CompletelyRegularSpace TopologyByExample.RadialPlane) :=
  propLogic7 _ _ fact928 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact935 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact920 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact936 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem fact937 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem fact938 : ¬(DiscreteTopology TopologyByExample.RadialPlane) :=
  propLogic7 _ _ fact929 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact939 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact940 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact939 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact941 : T25Space TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact940 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact942 : T2Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact941 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact943 : T1Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact942 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition944 : Nonempty TopologyByExample.RadialPlane := by
  have h1699 : Nonempty TopologyByExample.RadialPlane := inferInstance
  exact h1699
theorem fact945 : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  have _h1700 : Nonempty TopologyByExample.RadialPlane := condition944
  propLogic0 _ _ fact943 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)))
theorem fact946 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact947 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact948 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact949 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact948 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact950 : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact937 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact951 : ¬(PerfectlyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact937 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact952 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogic11 _ _ _ fact920 fact922 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact953 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact954 : T0Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact943 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact955 : ¬(TotallyDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic12 _ _ _ fact935 fact938 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact956 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic10 _ _ _ fact948 fact938 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact957 : ¬(TotallySeparatedSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact955 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact958 : ¬(ZeroDimensionalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact934 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact959 : BaireSpace ℝ :=
  propLogic0 _ _ fact907 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact960 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact961 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic19 _ _ _ fact104 fact960 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
theorem fact962 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact963 : PerfectlyNormalSpace ℝ :=
  propLogic2 _ _ fact908 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact964 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic0 _ _ fact963 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact965 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2 _ _ fact908 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact966 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic0 _ _ fact965 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact967 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic1 _ _ fact961 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
theorem fact968 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact962 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact969 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic20 _ _ _ fact968 fact879 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact970 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact971 : TopologyByExample.LocallyArcConnectedSpace ℝ := TopologyByExample.locallyArcConnectedSpace_of_normedSpace
theorem fact972 : NormalSpace ℝ :=
  propLogic2 _ _ fact675 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact973 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic1 _ _ fact960 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact974 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic37 _ _ _ fact877 fact106 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact975 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact976 : T25Space ℝ :=
  propLogic2 _ _ fact966 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact977 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic12 _ _ _ fact878 fact970 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact978 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1762 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1762
  have h1763 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1762
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1763
  have h1764 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1764
  have h1765 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1765
  have h1766 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1762
    let h_nonempty := h1763
    let h_no_bot := h1764
    let h_countable := h1765
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1762
    let h_nonempty := h1763
    let h_no_bot := h1764
    let h_countable := h1765
    let h_countable_coinitial := h1766
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact979 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact978 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact980 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact981 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact980 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact982 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact980 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact983 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact984 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1778 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1778
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1778
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact985 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic18 _ _ _ fact983 fact984 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact986 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ _ fact982 fact985 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact987 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact986 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact988 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact980 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact989 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact988 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact990 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact989 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact991 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1789 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1789
  have h1790 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1789
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1790
  have h1791 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1791
  have h1792 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1792
  have h1793 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1789
    let h_nonempty := h1790
    let h_no_bot := h1791
    let h_countable := h1792
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1789
    let h_nonempty := h1790
    let h_no_bot := h1791
    let h_countable := h1792
    let h_countable_coinitial := h1793
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact992 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact993 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact994 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic79 _ _ _ fact993 fact984 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact995 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic23 _ _ _ fact994 fact984 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact996 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact980 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact997 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact996 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact998 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact981 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact999 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1000 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1001 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h1811 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h1811
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h1811
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
theorem fact1002 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact982 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1003 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ _ fact997 fact1000 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1004 : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space := TopologyByExample.RoyLattice.hasDispersionPoint
theorem fact1005 : TopologyByExample.BiconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact1004 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1006 : Countable TopologyByExample.RoyLattice.Space := inferInstance
theorem fact1007 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_hasIsolatedPoint
theorem fact1008 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RoyLattice.Space) :=
  propLogic65 _ _ _ fact1007 fact1004 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (TopologyByExample.RoyLattice.Space)) (h2 := h2))
theorem fact1009 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic23 _ _ _ fact1006 fact1008 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1010 : SigmaCompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic2 _ _ fact1006 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1011 : T25Space TopologyByExample.RoyLattice.Space := inferInstance
theorem fact1012 : T2Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact1011 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RoyLattice.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1013 : Nonempty TopologyByExample.RoyLattice.Space := by
  have h1829 : Nonempty TopologyByExample.RoyLattice.Space := inferInstance
  exact h1829
theorem fact1014 : ¬(Subsingleton TopologyByExample.RoyLattice.Space) :=
  have _h1830 : Nonempty TopologyByExample.RoyLattice.Space := condition1013
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1015 : ¬(NormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic80 _ _ _ _ _ fact1010 fact1012 fact1005 fact1014 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1016 : ¬(CompletelyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact1015 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1017 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_semiregular
theorem fact1018 : ¬(RegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact1017 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1019 : ¬(CompletelyRegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact1018 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1020 : PreconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic2 _ _ fact1005 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1021 : TopologyByExample.MetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic8 _ _ _ fact1010 fact1012 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1022 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact1021 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1023 : ¬(DiscreteTopology TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact1008 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1024 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ _ fact1020 fact1006 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1025 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RoyLattice.Space) :=
  propLogic30 _ _ _ fact1024 fact1014 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1026 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact1018 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1027 : ¬(ParacompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogic22 _ _ _ fact1012 fact1015 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1028 : ¬(PerfectlyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact1016 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1029 : T1Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact1012 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1030 : T0Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact1029 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1031 : ¬(TotallyDisconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic12 _ _ _ fact1020 fact1023 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1032 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ _ fact1005 fact1012 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1033 : ¬(TotallySeparatedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact1031 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1034 : ¬(ZeroDimensionalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact1019 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact1035 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1036 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact1037 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1036 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1038 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic22 _ _ _ fact1035 fact1037 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1039 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact1038 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1040 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact1041 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1040 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1042 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact1041 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1043 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact1042 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1044 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1045 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact1035 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1046 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact1045 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1047 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic8 _ _ _ fact1044 fact1046 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1048 : PreconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1049 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1036 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1050 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact1049 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1051 : ¬(∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) := by
  have h1892 : (∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace)
  have h1891 : ¬(∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) (∃ o : LinearOrder TopologyByExample.RudinBernsteinSpace, @OrderTopology TopologyByExample.RudinBernsteinSpace _ o.toPreorder) fact1040 h1892
  exact h1891
theorem fact1052 : ¬(DiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact1051 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1053 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact1045 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1054 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ _ fact1047 fact1053 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1055 : Nonempty TopologyByExample.RudinBernsteinSpace := by
  have h1899 : Nonempty TopologyByExample.RudinBernsteinSpace := inferInstance
  exact h1899
theorem fact1056 : TopologyByExample.HasClosedPoint TopologyByExample.RudinBernsteinSpace :=
  have _h1900 : Nonempty TopologyByExample.RudinBernsteinSpace := condition1055
  propLogic0 _ _ fact1045 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1057 : ¬(IndiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact1041 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1058 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic20 _ _ _ fact1045 fact1050 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact1059 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1060 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic20 _ _ _ fact1059 fact1052 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1061 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7 _ _ fact1060 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1062 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact1063 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1064 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic9 _ _ _ fact1044 fact1058 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1065 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ fact1047 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1066 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic12 _ _ _ fact1048 fact1052 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1067 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic23 _ _ _ fact1045 fact1066 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1068 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic10 _ _ _ fact1046 fact1057 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1069 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic11 _ _ _ fact1044 fact1068 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1070 : ¬(TotallySeparatedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact1066 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1071 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ fact1054 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1072 : ¬(ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic12 _ _ _ fact1062 fact1041 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact1073 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1074 : ¬(CompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic81 _ _ _ fact1073 («conditional_rule.sum-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1075 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact414 («conditional_rule.sum-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1076 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1077 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1938 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1937 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1076 h1938
    exact h1937
theorem fact1078 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1079 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact1077 fact1078 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1080 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact1079 fact1078 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1081 : CompletelyRegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic83 _ _ _ fact252 fact1080 («conditional_rule.sum-completely-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1082 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1083 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1082 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1084 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1083 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1085 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1084 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1086 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic83 _ _ _ fact420 fact1085 («conditional_rule.sum-countably-metacompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1087 : ¬(DiscreteTopology ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact270 («conditional_rule.sum-discrete» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1088 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact423 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1089 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact429 («conditional_rule.sum-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1090 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1959 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1958 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1076 h1959
    exact h1958
theorem fact1091 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1090 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1092 : NormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic83 _ _ _ fact430 fact1091 («conditional_rule.sum-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1093 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact1083 fact1073 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1094 : ¬(ParacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic81 _ _ _ fact1093 («conditional_rule.sum-paracompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1095 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1096 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic81 _ _ _ fact1095 («conditional_rule.sum-perfectly-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1097 : RegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic83 _ _ _ fact253 fact1079 («conditional_rule.sum-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1098 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact265 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1099 : ¬(T1Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact432 («conditional_rule.sum-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1100 : ¬(T2Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact428 («conditional_rule.sum-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1101 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact433 («conditional_rule.sum-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1102 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact271 («conditional_rule.sum-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1103 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact434 («conditional_rule.sum-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1104 : ¬(T25Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic82 _ _ _ fact435 («conditional_rule.sum-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1105 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1106 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1077 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1107 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ _ fact1105 fact1106 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1108 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic84 _ _ _ _ fact1077 fact1107 fact1078 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1109 : ZeroDimensionalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic83 _ _ _ fact251 fact1108 («conditional_rule.sum-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1110 : Nonempty TopologyByExample.IntegerBroom := by
  have h1993 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h1993
theorem fact1111 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  have _h1994 : Nonempty TopologyByExample.IntegerBroom := condition1110
  propLogic13 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1112 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact1113 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  have _h1997 : Nonempty TopologyByExample.IntegerBroom := condition1110
  propLogic2 _ _ fact1112 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1114 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic16 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1115 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic0 _ _ fact1114 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1116 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact1112 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1117 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact1116 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1118 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1117 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1119 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic85 _ _ fact1118 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1120 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact1121 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic28 _ _ fact1120 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.IntegerBroom)))
theorem fact1122 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact1112 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1123 : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic86 _ _ fact1122 («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1124 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  have _h2018 : Nonempty TopologyByExample.IntegerBroom := condition1110
  propLogic13 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1125 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact1111 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1126 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact1127 : T0Space (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic85 _ _ fact1126 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact1128 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact1129 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact1130 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1129 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1131 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact1132 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1131 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1133 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic87 _ _ _ _ fact1128 fact1130 fact1132 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1134 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic88 _ _ fact1133 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact1135 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact1134 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1136 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact1137 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic28 _ _ fact1136 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1138 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact1139 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic28 _ _ fact1138 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1140 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact1141 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic7 _ _ fact1140 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1142 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic88 _ _ fact1141 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1143 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic16 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1144 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic0 _ _ fact1143 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))))
theorem fact1145 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact1146 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic2 _ _ fact1145 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1147 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact1146 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1148 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic85 _ _ fact1147 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1149 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic16 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1150 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact1151 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic2 _ _ fact1150 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1152 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact1153 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic28 _ _ fact1152 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1154 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact1155 : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact1154 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1156 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic89 _ _ _ fact1155 fact1146 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1157 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic10 _ _ _ fact1145 fact1136 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1158 : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic41 _ _ fact1157 («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1159 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact1138 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1160 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic41 _ _ fact1159 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1161 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic28 _ _ fact1140 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1162 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1163 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1162 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1164 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2076 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2076
theorem fact1165 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2077 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1164
  propLogic0 _ _ fact1163 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1166 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact1167 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact1166 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1168 : Nonempty TopologyByExample.HewittCondensedComb := by
  have h2082 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h2082
theorem fact1169 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h2083 : Nonempty TopologyByExample.HewittCondensedComb := condition1168
  propLogic0 _ _ fact1167 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1170 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1171 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1170 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1172 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1173 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic6 _ _ _ fact1162 fact1172 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1174 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic90 _ _ _ _ fact1171 fact1173 fact1162 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1175 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact1176 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic6 _ _ _ fact1166 fact1175 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1177 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic91 _ _ _ _ _ fact1165 fact1169 fact1174 fact1176 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1178 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact1175 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1179 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1172 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1180 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem fact1181 : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic18 _ _ _ fact1162 fact1180 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1182 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic66 _ _ _ _ fact1163 fact1179 fact1181 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1183 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact1182 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1184 : Nontrivial TopologyByExample.HewittCondensedComb := by
  have h2105 : Nontrivial TopologyByExample.HewittCondensedComb := inferInstance
  exact h2105
theorem fact1185 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  have _h2106 : Nontrivial TopologyByExample.HewittCondensedComb := condition1184
  propLogic92 _ _ _ _ _ _ fact1165 fact1169 fact1171 fact1178 fact1183 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1186 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic91 _ _ _ _ _ fact1165 fact1169 fact1171 fact1178 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1187 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1188 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic93 _ _ _ _ _ fact1165 fact1169 fact1187 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1189 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic16 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1190 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic1 _ _ fact1185 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))))
theorem fact1191 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact1192 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic94 _ _ _ _ _ fact1165 fact1169 fact1191 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1193 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact1191 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1194 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic94 _ _ _ _ _ fact1165 fact1169 fact1193 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1195 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ _ fact1171 fact1172 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1196 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic95 _ _ _ _ _ fact1165 fact1169 fact1195 fact1175 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1197 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact1198 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact1199 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic95 _ _ _ _ _ fact1165 fact1169 fact1197 fact1198 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1200 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact1201 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic95 _ _ _ _ _ fact1165 fact1169 fact1170 fact1200 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
