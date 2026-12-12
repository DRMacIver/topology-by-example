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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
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
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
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
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GenericPoints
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
public import TopologyByExample.Theorems.IsolatedMore
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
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
public import TopologyByExample.Theorems.PointGames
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
public import TopologyByExample.Theorems.RightRayArcs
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
theorem fact50 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact51 : ¬(Subsingleton Bool) :=
  have h87 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h87
  (by
    let X := Bool
    let h_nontrivial := h87
    exact (not_subsingleton X))
theorem fact52 : ¬(PreconnectedSpace Bool) :=
  propLogic13 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact53 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact54 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ fact53 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact55 : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact56 : Finite Bool :=
  have h95 : Finite Bool := inferInstance
  let : Finite Bool := h95
  (by
    let X := Bool
    let h_finite := h95
    exact (inferInstance))
theorem fact57 : CompactSpace Bool :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact58 : CompactSpace (ℕ → Bool) :=
  propLogic15 _ _ fact57 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact59 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact60 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h99 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h98 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact59 h99
    exact h98
theorem fact61 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact62 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact63 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic15 _ _ fact62 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact64 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ fact52 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact65 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic16 _ _ fact57 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact66 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact67 : T2Space Bool :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact68 : T2Space (ℕ → Bool) :=
  propLogic15 _ _ fact67 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact69 : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact65 fact68 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem fact70 : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem fact71 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic17 _ _ fact51 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact72 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact73 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact74 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact75 : FirstCountableTopology (ℕ → Bool) :=
  propLogic15 _ _ fact74 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact76 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact77 : TotallySeparatedSpace Bool :=
  propLogic18 _ _ _ fact76 fact52 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact78 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact79 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic15 _ _ fact78 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact80 : TopologyByExample.DoorSpace Bool :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition81 : Nonempty Bool := by
  have h141 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h141
  have h140 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h141
    exact (inferInstance))
  exact h140
theorem fact82 : TopologyByExample.HasClosedPoint Bool :=
  have _h142 : Nonempty Bool := condition81
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem fact83 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic19 _ _ fact82 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact84 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic11 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact85 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic20 _ _ fact84 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact86 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic21 _ _ _ fact53 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact87 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact88 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic22 _ _ _ fact52 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact89 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic15 _ _ fact66 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact90 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact91 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact92 : RegularSpace Bool :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact93 : RegularSpace (ℕ → Bool) :=
  propLogic15 _ _ fact92 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact94 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic17 _ _ fact51 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact95 : SecondCountableTopology (ℕ → Bool) :=
  propLogic15 _ _ fact73 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact96 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact97 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ fact96 («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem fact98 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact99 : T0Space Bool :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact100 : T0Space (ℕ → Bool) :=
  propLogic15 _ _ fact99 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact101 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic4 _ _ _ fact50 fact56 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact102 : T1Space Bool :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact103 : T1Space (ℕ → Bool) :=
  propLogic15 _ _ fact102 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact104 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact105 : TotallyDisconnectedSpace Bool :=
  propLogic23 _ _ _ _ fact57 fact72 fact104 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact106 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic15 _ _ fact105 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact107 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact108 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic15 _ _ fact107 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact109 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic15 _ _ fact77 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact110 : T25Space Bool :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact111 : T25Space (ℕ → Bool) :=
  propLogic15 _ _ fact110 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact112 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic15 _ _ fact61 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition113 : Nonempty TopologyByExample.LongLine := by
  have h204 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h204
theorem fact114 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h205 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact115 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact116 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic25 _ _ fact115 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongLine)))
theorem fact117 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h212 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongLine)))
theorem fact118 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact117 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact119 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact120 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact121 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h220 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h219 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact120 h220
    exact h219
theorem fact122 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition123 : Nontrivial TopologyByExample.LongLine := by
  have h222 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h222
theorem fact124 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h223 : Nontrivial TopologyByExample.LongLine := condition123
  propLogic26 _ _ fact122 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.LongLine)))
theorem fact125 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact124 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact126 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h228 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongLine)))
theorem fact127 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact128 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact129 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact130 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact131 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact132 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic28 _ _ fact131 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact133 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact134 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact135 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h245 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact136 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact137 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact138 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic7 _ _ fact137 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact139 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h254 : Nonempty TopologyByExample.LongLine := condition113
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact140 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact141 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongLine)))
theorem fact142 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h260 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact143 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic10 _ _ _ fact132 fact116 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact144 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h265 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact145 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact146 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact147 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact148 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact149 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact150 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic29 _ _ _ fact147 fact149 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact151 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic11 _ _ _ fact145 fact150 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.LongLine)))
theorem fact152 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic25 _ _ fact151 («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.LongLine)))
theorem fact153 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact154 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact155 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic28 _ _ fact154 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongLine)))
theorem fact156 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h284 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongLine)))
theorem fact157 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h287 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact158 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact159 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h292 : Nonempty TopologyByExample.LongLine := condition113
  propLogic24 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition160 : Nonempty ℝ := by
  have h295 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h295
theorem fact161 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h296 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-arc-connected» (X := (ℝ)))
theorem fact162 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact163 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact162 («conditional_rule.closed-extension-compact» (X := (ℝ)))
theorem fact164 : ¬(T2Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h303 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
theorem fact165 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact166 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact167 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℝ)))
theorem fact168 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact169 : T2Space ℝ :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact170 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact171 : ¬(Subsingleton ℝ) :=
  have _h316 : Nonempty ℝ := condition160
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact172 : ¬(PreirreducibleSpace ℝ) :=
  propLogic30 _ _ _ fact169 fact171 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (ℝ)))
theorem fact173 : ¬(TopologyByExample.HereditarilyConnectedSpace ℝ) :=
  propLogic7 _ _ fact172 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (ℝ)))
theorem fact174 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact173 («conditional_rule.closed-extension-hereditarily-connected» (X := (ℝ)))
theorem fact175 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic31 _ _ _ fact167 fact174 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact176 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h324 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-regular» (X := (ℝ)))
theorem fact177 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact176 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact178 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
theorem fact179 : PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact180 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact181 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic32 _ _ _ fact180 fact162 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact182 : ¬(CountablyCompactSpace ℝ) :=
  propLogic7 _ _ fact181 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact183 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact182 («conditional_rule.closed-extension-countably-compact» (X := (ℝ)))
theorem fact184 : TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic27 _ («conditional_rule.closed-extension-isolated-point» (X := (ℝ)))
theorem fact185 : ¬ IsMeagre (Set.univ : Set (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact186 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic33 _ _ _ _ fact185 fact167 fact183 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.ClosedExtension (ℝ))) (h1 := h1))
theorem fact187 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic34 _ _ _ fact167 fact183 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact188 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h347 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
theorem fact189 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact190 : ¬(T25Space (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact191 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact192 : T1Space ℝ :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact193 : TopologyByExample.HasClosedPoint ℝ :=
  have _h358 : Nonempty ℝ := condition160
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact194 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (ℝ)))
theorem fact195 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h362 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (ℝ)))
theorem fact196 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact197 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact198 : ¬(TopologyByExample.UltraconnectedSpace ℝ) :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (ℝ)))
theorem fact199 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact198 («conditional_rule.closed-extension-ultraconnected» (X := (ℝ)))
theorem fact200 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic35 _ _ _ fact196 fact199 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact201 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact202 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h377 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℝ)))
theorem fact203 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact204 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic11 _ _ _ fact203 fact171 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact205 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact204 («conditional_rule.closed-extension-scattered» (X := (ℝ)))
theorem fact206 : T0Space ℝ :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact207 : T0Space (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic28 _ _ fact206 («conditional_rule.closed-extension-t0» (X := (ℝ)))
theorem fact208 : ¬(T1Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h388 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
theorem fact209 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h391 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℝ)))
theorem fact210 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact211 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h396 : Nonempty ℝ := condition160
  propLogic24 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℝ)))
theorem fact212 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact213 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact214 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact215 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact216 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact217 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact218 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic32 _ _ _ fact216 fact213 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact219 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic36 _ _ _ _ fact215 fact217 fact218 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact220 : ¬(TopologyByExample.DieudonneCompleteSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact221 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ fact220 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact222 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact223 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic32 _ _ _ fact222 fact218 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact224 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic34 _ _ _ fact215 fact223 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact225 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact226 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact227 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact228 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact229 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic12 _ _ _ fact226 fact228 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact230 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact231 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact232 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact233 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic13 _ _ _ fact214 fact232 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition234 : Nonempty TopologyByExample.CofiniteRealChain := by
  have h433 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  exact h433
theorem fact235 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h434 : Nonempty TopologyByExample.CofiniteRealChain := condition234
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact236 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact237 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact217 fact218 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact238 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact239 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic10 _ _ _ fact238 fact213 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact240 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic37 _ _ _ _ fact236 fact237 fact239 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact241 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact242 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact243 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact244 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact216 fact224 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact245 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact246 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact247 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact216 fact224 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact248 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact212 fact232 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact249 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact250 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic12 _ _ _ fact226 fact232 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact251 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic29 _ _ _ fact236 fact232 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact252 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact253 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact254 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
theorem fact255 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
theorem fact256 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
theorem fact257 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact258 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact259 : ¬(DiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact258 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact260 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic30 _ _ _ fact255 fact259 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact261 : ¬(CountablyCompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact257 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact262 : ¬(CompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact261 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact263 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact264 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact263 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact265 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact264 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact266 : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
theorem fact267 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact268 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact269 : T1Space TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.t1Space
theorem fact270 : ¬(∀ s : Set TopologyByExample.CofiniteWithDiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic32 _ _ _ fact269 fact261 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)) (h2 := h2))
theorem fact271 : ¬(NormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic34 _ _ _ fact268 fact270 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact272 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact271 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact273 : ¬(IndiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic7 _ _ fact263 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact274 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic31 _ _ _ fact267 fact273 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact275 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2 _ _ fact254 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact276 : PreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact277 : ¬(Subsingleton TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact278 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic13 _ _ _ fact267 fact277 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition279 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := by
  have h511 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := inferInstance
  exact h511
theorem fact280 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteWithDiscreteTail :=
  have _h512 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := condition279
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact281 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact282 : LocallyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact283 : LocallyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact284 : ¬(ParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact285 : ¬(RegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic12 _ _ _ fact266 fact273 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact286 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic9 _ _ _ fact255 fact259 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact287 : ¬(T2Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic12 _ _ _ fact266 fact277 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact288 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic12 _ _ _ fact276 fact259 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic10 _ _ _ fact283 fact259 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact290 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact291 : ¬(T25Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact292 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic12 _ _ _ fact282 fact263 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact293 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact294 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact295 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact296 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact297 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact298 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic13 _ _ _ fact294 fact297 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact299 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact300 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact301 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact302 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact303 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic32 _ _ _ fact301 fact295 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact304 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic36 _ _ _ _ fact300 fact302 fact303 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact305 : ¬(TopologyByExample.DieudonneCompleteSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact306 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact305 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact307 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact293 fact295 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact308 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic35 _ _ _ fact299 fact307 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact309 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact308 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact310 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact311 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic38 _ _ _ _ fact301 fact293 fact295 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact312 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact311 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact313 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic13 _ _ _ fact299 fact297 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact314 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition315 : Nonempty TopologyByExample.DispersionCantorChain := by
  have h573 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  exact h573
theorem fact316 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h574 : Nonempty TopologyByExample.DispersionCantorChain := condition315
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact317 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact302 fact303 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact318 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact319 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact294 fact312 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact320 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic39 _ _ _ _ fact314 fact294 fact317 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact321 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic40 _ _ _ fact314 fact293 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact322 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic32 _ _ _ fact321 fact312 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact323 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact301 fact308 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact324 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ fact323 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact325 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic41 _ _ _ _ fact293 fact317 fact307 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact326 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact327 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact301 fact308 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact328 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact329 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact310 fact312 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact330 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact331 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact332 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact310 fact318 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact333 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h610 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h610
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h610
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact334 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact333 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact335 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h613 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h613
  have h614 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h613
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h614
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h613
    let h_infinite := h614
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
  propLogic42 _ _ fact335 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact346 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h634 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h634
  have h635 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h634
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h635
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h634
    let h_infinite := h635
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
  propLogic34 _ _ _ fact351 fact345 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact353 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ _ fact340 fact334 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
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
  propLogic40 _ _ _ fact349 fact358 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact364 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact365 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact366 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic6 _ _ _ fact364 fact365 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact367 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact368 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact369 : T0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact370 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact371 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact372 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogic13 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact373 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogic30 _ _ _ fact369 fact372 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact374 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic9 _ _ _ fact367 fact373 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact375 : ¬(CompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact376 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact377 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact376 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact378 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact377 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact379 : R0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact380 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact381 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact382 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact381 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact383 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic10 _ _ _ fact379 fact382 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact384 : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic35 _ _ _ fact370 fact383 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact385 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact384 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact386 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact387 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
theorem fact388 : ¬(DiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact380 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition389 : Nonempty TopologyByExample.HewittCondensedComb := by
  have h706 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h706
theorem fact390 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h707 : Nonempty TopologyByExample.HewittCondensedComb := condition389
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact391 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic29 _ _ _ fact365 fact371 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact392 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedComb) :=
  propLogic13 _ _ _ fact368 fact391 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact393 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact381 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact394 : ¬(ParacompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic34 _ _ _ fact364 fact384 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact395 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact385 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact396 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedComb) :=
  propLogic11 _ _ _ fact366 fact371 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact397 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic7 _ _ fact391 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact398 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact399 : T25Space TopologyByExample.HewittCondensedComb :=
  propLogic40 _ _ _ fact369 fact367 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact400 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic29 _ _ _ fact369 fact398 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact401 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact402 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem fact403 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact404 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact405 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact406 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact407 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact406 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact408 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic31 _ _ _ fact405 fact407 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact409 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact410 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact406 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact411 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic31 _ _ _ fact409 fact410 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact412 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact413 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact412 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact414 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact415 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact414 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact416 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic34 _ _ _ fact405 fact403 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact417 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact418 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact419 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact417 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact420 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic29 _ _ _ fact415 fact416 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact421 : ¬(ParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact422 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact423 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ fact422 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact424 : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact425 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact422 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact426 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact427 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact428 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact429 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact430 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact431 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact432 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact431 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact433 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact434 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ _ fact432 fact433 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact435 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic6 _ _ _ fact430 fact434 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact436 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition437 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h780 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h780
theorem fact438 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h781 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := condition437
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact439 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact440 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact441 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact442 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h790 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h789 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact441 h790
    exact h789
theorem fact443 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact444 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h795 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h794 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact441 h795
    exact h794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact445 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h796 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h793 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact444 h796
    exact h793
theorem fact446 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact447 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact445 fact446 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact448 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact443 fact447 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact449 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact450 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact451 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact452 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact453 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact454 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic43 _ _ _ _ fact450 fact451 fact453 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact455 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h808 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h807 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact444 h808
    exact h807
theorem fact456 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact447 fact446 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact457 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact458 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact459 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact458 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact460 : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicHilbertCube) := TopologyByExample.ProximalSpace.not_lex_cube
theorem fact461 : ¬(TopologicalSpace.PseudoMetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.pseudometrizable-implies-proximal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact462 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic7 _ _ fact461 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact463 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic7 _ _ fact462 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact464 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact465 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact450 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact466 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ _ fact456 fact465 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition467 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h826 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h826
theorem fact468 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h827 : Nonempty TopologyByExample.LexicographicHilbertCube := condition467
  propLogic0 _ _ fact450 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact469 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact470 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact471 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic44 _ _ _ _ fact457 fact450 fact470 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact472 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact473 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact474 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact473 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact475 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact476 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ _ fact474 fact472 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact477 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic12 _ _ _ fact457 fact463 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact478 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic40 _ _ _ fact465 fact447 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact479 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact480 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic7 _ _ fact479 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact481 : ¬(FirstCountableTopology TopologyByExample.Mysior) := TopologyByExample.Mysior.not_firstCountableTopology
theorem fact482 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Mysior)))
theorem fact483 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Mysior) :=
  propLogic7 _ _ fact482 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Mysior)))
theorem fact484 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact485 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact486 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact487 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic29 _ _ _ fact485 fact486 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact488 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic7 _ _ fact487 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact489 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact490 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact491 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact492 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic7 _ _ fact479 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact493 : ¬(PreconnectedSpace TopologyByExample.Mysior) :=
  propLogic30 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact494 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact495 : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
theorem fact496 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Mysior) :=
  propLogic34 _ _ _ fact495 fact492 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact497 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic34 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact498 : ¬(LocallyPathConnectedSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact497 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Mysior)))
theorem fact499 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact500 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact501 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact500 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Mysior)))
theorem fact502 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Mysior) :=
  propLogic35 _ _ _ fact495 fact501 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem fact503 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact504 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact505 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact506 : T0Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact507 : T2Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
theorem fact508 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic2 _ _ fact491 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact509 : T25Space TopologyByExample.Mysior :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact510 : ¬(ZeroDimensionalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact489 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Mysior)))
theorem fact511 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact512 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact513 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact514 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact515 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact514 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact516 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact517 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic7 _ _ fact516 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact518 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact515 fact517 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact519 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic35 _ _ _ fact513 fact518 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact520 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic45 _ _ fact519 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact521 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact522 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact521 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact523 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact512 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact524 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact523 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact525 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact526 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact527 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact526 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition528 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h917 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h917
theorem fact529 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h918 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition528
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact530 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic19 _ _ fact529 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact531 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact532 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic20 _ _ fact516 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact533 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic31 _ _ _ fact513 fact517 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact534 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic9 _ _ _ fact514 fact533 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact535 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic46 _ _ _ _ fact527 fact534 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact536 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact512 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact537 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact511 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact538 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic46 _ _ _ _ fact527 fact534 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact539 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact540 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic14 _ _ fact427 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact541 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic47 _ _ _ fact539 fact540 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact542 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact543 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact544 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic48 _ _ _ fact401 fact417 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact545 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic49 _ _ _ fact544 fact541 («conditional_rule.open-extension-locally-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact546 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic50 _ _ _ fact418 fact413 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact547 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic28 _ _ fact546 («conditional_rule.open-extension-locally-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact548 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic51 _ _ _ fact419 fact412 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact549 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic28 _ _ fact548 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact550 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact551 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic14 _ _ fact422 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact552 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic25 _ _ fact551 («conditional_rule.open-extension-t0» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact553 : ¬(T1Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))))
theorem fact554 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact555 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact556 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact557 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h973 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h973
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h973
    exact (not_subsingleton X))
theorem fact558 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact555 fact557 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact559 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact556 fact558 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition560 : Nonempty (WithTopology Bool ⊤) := by
  have h978 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h978
  have h977 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h978
    exact (inferInstance))
  exact h977
theorem fact561 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h976 : Nonempty ℝ := condition160
  have _h979 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic52 _ _ _ fact559 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact562 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic47 _ _ _ fact554 fact561 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact563 : CompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition564 : Nonempty (ℝ × WithTopology Bool ⊤) := by
  have h986 : Nonempty ℝ := condition160
  let : Nonempty ℝ := h986
  have h987 : Nonempty (WithTopology Bool ⊤) := condition560
  let : Nonempty (WithTopology Bool ⊤) := h987
  have h985 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  exact h985
theorem fact565 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h988 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact566 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact567 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h993 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h992 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact566 h993
    exact h992
theorem fact568 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h994 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic53 _ _ _ fact555 fact567 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact569 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact568 («conditional_rule.open-extension-completely-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact570 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h998 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact571 : PreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact572 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact573 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))))
theorem fact574 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1007 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact575 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1010 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact576 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact577 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact578 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact577 fact558 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact579 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1020 : Nonempty ℝ := condition160
  have _h1021 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic52 _ _ _ fact578 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact580 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic54 _ _ fact579 («conditional_rule.open-extension-dispersion-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact581 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact582 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic49 _ _ _ fact581 fact562 («conditional_rule.open-extension-locally-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact583 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact584 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact583 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact585 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact556 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact586 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic40 _ _ _ fact584 fact585 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact587 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact586 («conditional_rule.open-extension-locally-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact588 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact581 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact589 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact588 («conditional_rule.open-extension-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact590 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1039 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact591 : NormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact592 : ParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact593 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact594 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1048 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact595 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1051 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact596 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact555 fact557 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact597 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact596 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact598 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1059 : Nonempty ℝ := condition160
  have _h1060 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic52 _ _ _ fact597 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact599 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic25 _ _ fact598 («conditional_rule.open-extension-scattered» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact600 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1065 : Nonempty ℝ := condition160
  have _h1066 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic52 _ _ _ fact596 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact601 : ¬(T0Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic25 _ _ fact600 («conditional_rule.open-extension-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact602 : ¬(T1Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1070 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact603 : ¬(T2Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1073 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact604 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1076 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact605 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1079 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact606 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1082 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact607 : ¬(T25Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1085 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact608 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h1088 : Nonempty (ℝ × WithTopology Bool ⊤) := condition564
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact609 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact610 : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact609 («conditional_rule.open-extension-countable» (X := (WithTopology Bool ⊤)))
theorem fact611 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1095 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-discrete» (X := (WithTopology Bool ⊤)))
theorem fact612 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic1 _ _ fact611 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact613 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic13 _ _ _ fact610 fact612 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact614 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1100 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact615 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact616 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact617 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact616 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact618 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1109 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact619 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact620 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact621 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact620 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem fact622 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1118 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (WithTopology Bool ⊤)))
theorem fact623 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact624 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact625 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact609 fact557 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact626 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic32 _ _ _ fact624 fact625 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact627 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic55 _ _ _ fact626 («conditional_rule.open-extension-locally-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact628 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact585 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact629 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact556 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact630 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1135 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact631 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact632 : ParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact633 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact634 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1144 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact635 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1147 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact636 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic25 _ _ fact596 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact637 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1152 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact638 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1155 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact639 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1158 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact640 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1161 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact641 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1164 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact642 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1167 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact643 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1170 : Nonempty (WithTopology Bool ⊤) := condition560
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact644 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact645 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact644 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact646 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact647 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact646 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact648 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact647 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact649 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic7 _ _ fact648 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact650 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic34 _ _ _ fact645 fact649 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact651 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic14 _ _ fact650 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact652 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact653 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic15 _ _ fact652 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact654 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact652 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact655 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic15 _ _ fact654 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact656 : Countable ℚ := inferInstance
theorem fact657 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact658 : T2Space ℚ :=
  propLogic2 _ _ fact657 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact659 : T1Space ℚ :=
  propLogic0 _ _ fact658 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact660 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic4 _ _ _ fact656 fact659 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition661 : Nonempty ℚ := by
  have h1197 : Nonempty ℚ := inferInstance
  exact h1197
theorem fact662 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1198 : Nonempty ℚ := condition661
  propLogic26 _ _ fact660 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (ℚ)))
theorem fact663 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1201 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℚ)))
theorem fact664 : PerfectlyNormalSpace ℚ :=
  propLogic2 _ _ fact657 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact665 : CompletelyNormalSpace ℚ :=
  propLogic0 _ _ fact664 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact666 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic28 _ _ fact665 («conditional_rule.open-extension-completely-normal» (X := (ℚ)))
theorem fact667 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1210 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
theorem fact668 : PreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
theorem fact669 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1215 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
theorem fact670 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1218 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℚ)))
theorem fact671 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (ℚ)))
theorem fact672 : TopologicalSpace.PseudoMetrizableSpace ℚ :=
  propLogic2 _ _ fact657 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (ℚ)))
theorem fact673 : TopologyByExample.EmbedsInWGroup ℚ :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (ℚ)))
theorem fact674 : CompletelyRegularSpace ℚ :=
  propLogic0 _ _ fact673 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (ℚ)))
theorem fact675 : ZeroDimensionalSpace ℚ :=
  propLogic40 _ _ _ fact656 fact674 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact676 : T0Space ℚ :=
  propLogic0 _ _ fact659 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact677 : TotallySeparatedSpace ℚ :=
  propLogic5 _ _ _ fact675 fact676 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact678 : TotallyDisconnectedSpace ℚ :=
  propLogic0 _ _ fact677 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact679 : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic56 _ _ fact678 («conditional_rule.open-extension-dispersion-point» (X := (ℚ)))
theorem fact680 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic0 _ _ fact656 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact681 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact682 : ¬(DiscreteTopology ℚ) :=
  propLogic7 _ _ fact681 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact683 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic29 _ _ _ fact680 fact682 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact684 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic55 _ _ _ fact683 («conditional_rule.open-extension-locally-arc-connected» (X := (ℚ)))
theorem fact685 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic32 _ _ _ fact658 fact683 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact686 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic30 _ _ _ fact675 fact685 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact687 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic25 _ _ fact686 («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
theorem fact688 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic25 _ _ fact685 («conditional_rule.open-extension-locally-path-connected» (X := (ℚ)))
theorem fact689 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1255 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
theorem fact690 : NormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (ℚ)))
theorem fact691 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (ℚ)))
theorem fact692 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1262 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℚ)))
theorem fact693 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1265 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (ℚ)))
theorem fact694 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact695 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact696 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic57 _ _ _ fact694 fact695 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact697 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic25 _ _ fact696 («conditional_rule.open-extension-scattered» (X := (ℚ)))
theorem fact698 : T0Space (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic28 _ _ fact676 («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem fact699 : ¬(T1Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1274 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact700 : ¬(T2Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1277 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem fact701 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1280 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℚ)))
theorem fact702 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1283 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
theorem fact703 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1286 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
theorem fact704 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogic27 _ («conditional_rule.open-extension-ultraconnected» (X := (ℚ)))
theorem fact705 : ¬(T25Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1291 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (ℚ)))
theorem fact706 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h1294 : Nonempty ℚ := condition661
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
theorem fact707 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem fact708 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OverlappingInterval) := TopologyByExample.IsolatedMore.overlapping
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition709 : Nonempty TopologyByExample.OverlappingInterval := by
  have h1298 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  exact h1298
theorem fact710 : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  have _h1299 : Nonempty TopologyByExample.OverlappingInterval := condition709
  propLogic1 _ _ fact708 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact711 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic58 _ _ _ fact707 fact710 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact712 : CompactSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instCompactSpace
theorem fact713 : ¬(R0Space TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_r0Space
theorem fact714 : ¬(RegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact713 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact715 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact714 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact716 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact715 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact717 : PreirreducibleSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instPreirreducibleSpace
theorem fact718 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
theorem fact719 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact718 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact720 : ¬(CompletelyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic31 _ _ _ fact717 fact719 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact721 : ¬(CompletelyRegularSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact714 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem fact722 : TopologyByExample.FixedPointProperty TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.fixedPointProperty
theorem fact723 : PreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic0 _ _ fact722 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact724 : ¬(Countable TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_countable
theorem fact725 : CountablyCompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact712 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact726 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact725 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact727 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic0 _ _ fact726 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact728 : SecondCountableTopology TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instSecondCountableTopology
theorem fact729 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OverlappingInterval) :=
  propLogic32 _ _ _ fact728 fact724 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact730 : ¬(DiscreteTopology TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact729 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.OverlappingInterval)))
theorem fact731 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact717 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact732 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogic13 _ _ _ fact731 fact710 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact733 : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
theorem fact734 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h1331 : Nonempty TopologyByExample.OverlappingInterval := condition709
  propLogic3 _ _ _ fact712 fact733 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem fact735 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact711 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact736 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
theorem fact737 : LocallyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact717 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact738 : LocallyPathConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact736 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact739 : ¬(NormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic35 _ _ _ fact731 fact718 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact740 : ParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact712 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem fact741 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2 _ _ fact707 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact742 : ¬(PerfectlyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogic7 _ _ fact713 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact743 : ¬(T1Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact713 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact744 : ¬(T2Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact743 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact745 : ¬(TotallyDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact743 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact746 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact743 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact747 : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact748 : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact749 : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic12 _ _ _ fact737 fact742 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem fact750 : ¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic59 _ _ fact470 fact470 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact751 : CompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact442 fact442 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact752 : ¬(CompletelyNormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic61 _ _ _ _ _ fact476 fact450 fact464 fact463 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact753 : CompletelyRegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact456 fact456 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact754 : PreconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact457 fact457 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact755 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic62 _ _ _ fact442 fact459 («conditional_rule.product-countably-metacompact-compact-factor» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact756 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact466 fact466 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact757 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  have _h1376 : Nonempty TopologyByExample.LexicographicHilbertCube := condition467
  have _h1377 : Nonempty TopologyByExample.LexicographicHilbertCube := condition467
  propLogic63 _ _ _ _ _ _ _ fact448 fact450 fact471 fact477 («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact758 : ¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))) :=
  propLogic1 _ _ fact750 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact759 : LocallyConnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact451 fact451 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact760 : T2Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact445 fact445 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact761 : NormalSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic3 _ _ _ fact751 fact760 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube))))
theorem fact762 : RegularSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact447 fact447 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact763 : T0Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact465 fact465 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact764 : T1Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact450 fact450 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact765 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact449 fact449 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact766 : T25Space ((TopologyByExample.LexicographicHilbertCube) × (TopologyByExample.LexicographicHilbertCube)) :=
  propLogic60 _ _ fact478 fact478 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.LexicographicHilbertCube)))
theorem fact767 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact768 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact769 : BaireSpace ℝ :=
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact770 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact771 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic31 _ _ _ fact169 fact770 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
theorem fact772 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact767 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact773 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact774 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact775 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact774 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact776 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact777 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact776 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact778 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic8 _ _ _ fact777 fact169 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact779 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic0 _ _ fact778 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact780 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact768 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact781 : PerfectlyNormalSpace ℝ :=
  propLogic2 _ _ fact780 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact782 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic0 _ _ fact781 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact783 : ¬(DiscreteTopology ℝ) :=
  propLogic58 _ _ _ fact775 fact171 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact784 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact785 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact784 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact786 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact785 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact787 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2 _ _ fact780 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact788 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic0 _ _ fact787 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact789 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic1 _ _ fact771 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
theorem fact790 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact772 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact791 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic32 _ _ _ fact790 fact783 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact792 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact793 : TopologyByExample.LocallyArcConnectedSpace ℝ := TopologyByExample.locallyArcConnectedSpace_of_normedSpace
theorem fact794 : NormalSpace ℝ :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact795 : ParacompactSpace ℝ :=
  propLogic2 _ _ fact780 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact796 : RegularSpace ℝ :=
  propLogic2 _ _ fact773 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact797 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact798 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic29 _ _ _ fact774 fact171 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact799 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact800 : T25Space ℝ :=
  propLogic2 _ _ fact788 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact801 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic12 _ _ _ fact775 fact792 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact802 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h1455 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h1455
  have h1456 : Countable ℕ := inferInstance
  let : Countable ℕ := h1456
  have h1457 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h1455
    let h_countable := h1456
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h1455
    let h_countable := h1456
    let h_countable_cofinal := h1457
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition803 : Nonempty (Topology.WithUpper ℕ) := by
  have h1459 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h1460 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h1459
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h1460
  have h1458 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h1459
    let h_nonempty := h1460
    exact (inferInstance))
  exact h1458
theorem fact804 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h1461 : Nonempty (Topology.WithUpper ℕ) := condition803
  propLogic7 _ _ fact802 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact805 : CompactSpace (Topology.WithUpper ℕ) :=
  have h1464 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h1464
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact806 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact807 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact806 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact808 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact805 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact809 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ _ fact808 fact804 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact810 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact809 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact811 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact806 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact812 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact811 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact813 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact814 : Countable (Topology.WithUpper ℕ) :=
  have h1481 : Countable ℕ := inferInstance
  let : Countable ℕ := h1481
  (by
    let X := ℕ
    let h_countable := h1481
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact815 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact816 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact808 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact817 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact816 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact818 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact819 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact806 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact820 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact819 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact821 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h1494 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h1494
  (by
    let X := ℕ
    let h_nontrivial := h1494
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact822 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ _ fact820 fact821 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact823 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact824 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have _h1498 : Nonempty (Topology.WithUpper ℕ) := condition803
  propLogic3 _ _ _ fact805 fact823 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact825 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact807 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact826 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact806 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact827 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact826 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact828 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact804 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact829 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic64 _ _ _ _ _ fact823 fact825 fact827 fact828 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact830 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic30 _ _ _ fact823 fact821 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact831 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact805 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact832 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic32 _ _ _ fact811 fact830 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact833 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact832 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact834 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic10 _ _ _ fact826 fact818 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact835 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ _ fact814 fact834 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact836 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic12 _ _ _ fact819 fact821 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact837 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact836 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact838 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact839 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h1528 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1528
  have h1529 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1528
    exact (inferInstance))
  let : Nonempty ℝ := h1529
  have h1530 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1530
  have h1531 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1532 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1528
    let h_nonempty := h1529
    let h_no_bot := h1530
    let h_embeds_in_reals := h1531
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1528
    let h_nonempty := h1529
    let h_no_bot := h1530
    let h_embeds_in_reals := h1531
    let h_countable_coinitial := h1532
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact840 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ fact839 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact841 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem fact842 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact843 : CompletelyNormalSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact842 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℝ)))
theorem fact844 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact838 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact845 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact844 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact846 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h1542 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1542
  have h1543 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1542
    exact (inferInstance))
  let : Nonempty ℝ := h1543
  have h1544 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1544
  have h1545 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1546 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1542
    let h_nonempty := h1543
    let h_no_bot := h1544
    let h_embeds_in_reals := h1545
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1542
    let h_nonempty := h1543
    let h_no_bot := h1544
    let h_embeds_in_reals := h1545
    let h_countable_coinitial := h1546
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact847 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact846 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact848 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact841 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact849 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact842 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact850 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact842 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact851 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact850 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact852 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact853 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact854 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact853 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
theorem fact855 : NormalSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact843 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℝ)))
theorem fact856 : ¬(ParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact847 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact857 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact849 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℝ)))
theorem fact858 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h1568 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1568
  (by
    let X := ℝ
    let h_nontrivial := h1568
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact859 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact860 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic10 _ _ _ fact851 fact839 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact861 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic10 _ _ _ fact853 fact848 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem fact862 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1576 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1576
  have h1577 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1576
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1577
  have h1578 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1578
  have h1579 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1579
  have h1580 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1576
    let h_nonempty := h1577
    let h_no_bot := h1578
    let h_countable := h1579
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1576
    let h_nonempty := h1577
    let h_no_bot := h1578
    let h_countable := h1579
    let h_countable_coinitial := h1580
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact863 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact862 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact864 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact865 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact864 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact866 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact864 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact867 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact868 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1592 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1592
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1592
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact869 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic30 _ _ _ fact867 fact868 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact870 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ _ fact866 fact869 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact871 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact870 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact872 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact864 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact873 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact874 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact873 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact875 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1603 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1603
  have h1604 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1603
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1604
  have h1605 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1605
  have h1606 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1606
  have h1607 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1603
    let h_nonempty := h1604
    let h_no_bot := h1605
    let h_countable := h1606
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1603
    let h_nonempty := h1604
    let h_no_bot := h1605
    let h_countable := h1606
    let h_countable_coinitial := h1607
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact876 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact875 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact877 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact878 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic65 _ _ _ fact877 fact868 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact879 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35 _ _ _ fact878 fact868 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact880 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact864 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact881 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact880 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact882 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact865 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact883 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact876 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact884 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact876 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact885 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h1625 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h1625
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h1625
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
theorem fact886 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact866 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact887 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic12 _ _ _ fact881 fact884 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact888 : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space := TopologyByExample.RoyLattice.hasDispersionPoint
theorem fact889 : TopologyByExample.BiconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact888 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact890 : Countable TopologyByExample.RoyLattice.Space := inferInstance
theorem fact891 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_hasIsolatedPoint
theorem fact892 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RoyLattice.Space) :=
  propLogic57 _ _ _ fact891 fact888 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (TopologyByExample.RoyLattice.Space)) (h2 := h2))
theorem fact893 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic35 _ _ _ fact890 fact892 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact894 : SigmaCompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic2 _ _ fact890 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact895 : T25Space TopologyByExample.RoyLattice.Space := inferInstance
theorem fact896 : T2Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RoyLattice.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition897 : Nonempty TopologyByExample.RoyLattice.Space := by
  have h1643 : Nonempty TopologyByExample.RoyLattice.Space := inferInstance
  exact h1643
theorem fact898 : ¬(Subsingleton TopologyByExample.RoyLattice.Space) :=
  have _h1644 : Nonempty TopologyByExample.RoyLattice.Space := condition897
  propLogic1 _ _ fact891 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact899 : ¬(NormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic66 _ _ _ _ _ fact894 fact896 fact889 fact898 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact900 : ¬(CompletelyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact899 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact901 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_semiregular
theorem fact902 : ¬(RegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact901 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact903 : ¬(CompletelyRegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact902 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact904 : PreconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic2 _ _ fact889 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact905 : TopologyByExample.MetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic8 _ _ _ fact894 fact896 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact906 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact905 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact907 : ¬(DiscreteTopology TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact892 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact908 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ _ fact904 fact890 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact909 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RoyLattice.Space) :=
  propLogic13 _ _ _ fact908 fact898 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact910 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ fact902 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact911 : ¬(ParacompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogic34 _ _ _ fact896 fact899 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact912 : ¬(PerfectlyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact900 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact913 : T1Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact914 : T0Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact913 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact915 : ¬(TotallyDisconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic12 _ _ _ fact904 fact907 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact916 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ _ fact889 fact896 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact917 : ¬(TotallySeparatedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact915 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact918 : ¬(ZeroDimensionalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact919 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact920 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact921 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact922 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ _ fact920 fact921 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact923 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ _ fact919 fact922 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact924 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact925 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact924 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact926 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic34 _ _ _ fact919 fact925 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact927 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact926 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact928 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact929 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact928 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact930 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact929 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact931 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact930 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact932 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact933 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact919 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
theorem fact934 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact933 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact935 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ _ fact932 fact934 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact936 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact924 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact937 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := by
  have h1708 : (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
  have h1707 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) fact928 h1708
  exact h1707
theorem fact938 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact937 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact939 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact933 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact940 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ _ fact935 fact939 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition941 : Nonempty TopologyByExample.RudinArcSpace := by
  have h1715 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h1715
theorem fact942 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h1716 : Nonempty TopologyByExample.RudinArcSpace := condition941
  propLogic0 _ _ fact933 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact943 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact921 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact944 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic67 _ _ _ _ _ fact939 fact932 fact943 fact928 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact945 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ fact929 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact946 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ _ fact919 fact921 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact947 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact948 : TopologyByExample.PseudonormalSpace TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ fact932 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact949 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic5 _ _ _ fact933 fact948 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact950 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic9 _ _ _ fact946 fact938 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact951 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact934 fact945 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact952 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact932 fact951 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact953 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact920 fact938 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact954 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic10 _ _ _ fact921 fact938 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact955 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact953 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact956 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic40 _ _ _ fact939 fact949 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact957 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact943 fact929 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact958 : Finite Prop := inferInstance
theorem fact959 : T0Space Prop := inferInstance
theorem fact960 : TopologyByExample.ScatteredSpace Prop :=
  propLogic3 _ _ _ fact958 fact959 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact961 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact962 : ¬(TopologyByExample.HasCofiniteTopology Prop) :=
  propLogic7 _ _ fact961 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Prop)))
theorem fact963 : ¬(DiscreteTopology Prop) :=
  propLogic35 _ _ _ fact958 fact962 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Prop)))
theorem fact964 : ¬(Subsingleton Prop) :=
  propLogic1 _ _ fact963 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Prop)))
theorem fact965 : ¬(TopologyByExample.ArcConnectedSpace Prop) :=
  propLogic35 _ _ _ fact960 fact964 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Prop)))
theorem fact966 : CompactSpace Prop :=
  propLogic0 _ _ fact958 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact967 : ¬(T2Space Prop) :=
  propLogic1 _ _ fact961 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact968 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic7 _ _ fact967 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact969 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace Prop) :=
  propLogic7 _ _ fact968 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (Prop)))
theorem fact970 : CompletelyNormalSpace Prop := inferInstance
theorem fact971 : ¬(R0Space Prop) :=
  propLogic35 _ _ _ fact959 fact961 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact972 : ¬(RegularSpace Prop) :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact973 : ¬(CompletelyRegularSpace Prop) :=
  propLogic7 _ _ fact972 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact974 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact975 : PreconnectedSpace Prop :=
  propLogic0 _ _ fact974 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact976 : NormalSpace Prop :=
  propLogic2 _ _ fact970 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact977 : TopologyByExample.HasDispersionPoint Prop := TopologyByExample.DispersionExamples.sierpinski_dispersion
theorem fact978 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact979 : LocallyConnectedSpace Prop :=
  propLogic0 _ _ fact978 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact980 : TopologyByExample.CountablyMetacompactSpace Prop :=
  propLogic68 _ _ _ _ _ fact959 fact976 fact977 fact979 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (Prop)))
theorem fact981 : ¬(T25Space Prop) :=
  propLogic1 _ _ fact967 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact982 : ¬(TopologyByExample.FunctionallyHausdorffSpace Prop) :=
  propLogic7 _ _ fact981 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition983 : Nonempty Prop := by
  have h1785 : Nonempty Prop := inferInstance
  exact h1785
theorem fact984 : TopologyByExample.HasClosedPoint Prop :=
  have _h1786 : Nonempty Prop := condition983
  propLogic3 _ _ _ fact966 fact959 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Prop)))
theorem fact985 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
theorem fact986 : ¬(TopologyByExample.LocallyArcConnectedSpace Prop) :=
  propLogic34 _ _ _ fact960 fact963 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Prop)))
theorem fact987 : ParacompactSpace Prop :=
  propLogic2 _ _ fact966 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Prop)))
theorem fact988 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic7 _ _ fact971 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact989 : TopologyByExample.StronglyConnectedSpace Prop :=
  propLogic2 _ _ fact985 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Prop)))
theorem fact990 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic1 _ _ fact961 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact991 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Prop) :=
  propLogic1 _ _ fact961 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Prop)))
theorem fact992 : ¬(TotallySeparatedSpace Prop) :=
  propLogic1 _ _ fact967 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact993 : TopologyByExample.UltraconnectedSpace Prop :=
  propLogic4 _ _ _ fact976 fact989 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Prop)))
theorem fact994 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic29 _ _ _ fact959 fact992 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact995 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact596 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact996 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact997 : ¬(CompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic70 _ _ _ fact996 («conditional_rule.sum-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact998 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic35 _ _ _ fact609 fact597 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact999 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact998 («conditional_rule.sum-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1000 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact1001 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1000 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact1002 : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem fact1003 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1002 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1004 : CompletelyRegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic71 _ _ _ fact1001 fact1003 («conditional_rule.sum-completely-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1005 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact1006 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1005 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact1007 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1008 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1007 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1009 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1008 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1010 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1009 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1011 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic71 _ _ _ fact1006 fact1010 («conditional_rule.sum-countably-metacompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1012 : ¬(DiscreteTopology ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact558 («conditional_rule.sum-discrete» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1013 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1014 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1013 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact1015 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic13 _ _ _ fact1014 fact557 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1016 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact1015 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1017 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1018 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact1017 fact625 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact1019 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ fact1018 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1020 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact1019 («conditional_rule.sum-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1021 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact624 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1022 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1023 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1857 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1856 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1022 h1857
    exact h1856
theorem fact1024 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1023 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1025 : NormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic71 _ _ _ fact1021 fact1024 («conditional_rule.sum-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1026 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact1008 fact996 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1027 : ¬(ParacompactSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic70 _ _ _ fact1026 («conditional_rule.sum-paracompact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1028 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1029 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic70 _ _ _ fact1028 («conditional_rule.sum-perfectly-normal» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1030 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact1031 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1003 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1032 : RegularSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic71 _ _ _ fact1030 fact1031 («conditional_rule.sum-regular» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1033 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact596 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1034 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1035 : ¬(T1Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact1034 («conditional_rule.sum-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1036 : ¬(T2Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact1018 («conditional_rule.sum-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1037 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact578 («conditional_rule.sum-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1038 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact559 («conditional_rule.sum-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1039 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact1018 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1040 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact1039 («conditional_rule.sum-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1041 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact1018 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1042 : ¬(T25Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic69 _ _ _ fact1041 («conditional_rule.sum-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1043 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1895 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1894 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1022 h1895
    exact h1894
theorem fact1044 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1045 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1043 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1046 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ _ fact1044 fact1045 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1047 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1048 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic72 _ _ _ _ fact1043 fact1046 fact1047 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1049 : ZeroDimensionalSpace ((WithTopology Bool ⊤) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic71 _ _ _ fact1000 fact1048 («conditional_rule.sum-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1050 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1051 : Nonempty TopologyByExample.KirchSpace := by
  have h1905 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1905
theorem fact1052 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1906 : Nonempty TopologyByExample.KirchSpace := condition1051
  propLogic24 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1053 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact1054 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact1053 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact1055 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact1056 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact1055 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact1057 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.KirchSpace) :=
  propLogic31 _ _ _ fact1054 fact1056 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1058 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact1057 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KirchSpace)))
theorem fact1059 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ fact1058 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1060 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic20 _ _ fact1059 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1061 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1062 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact1061 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1063 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact1064 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic2 _ _ fact1063 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1065 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact1066 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact1065 fact1054 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1067 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact1068 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) := TopologyByExample.ArithProgSpace.not_fixedPointProperty
theorem fact1069 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1932 : Nonempty TopologyByExample.KirchSpace := condition1051
  propLogic1 _ _ fact1068 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KirchSpace)))
theorem fact1070 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic58 _ _ _ fact1067 fact1069 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1071 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic32 _ _ _ fact1066 fact1070 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact1072 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic20 _ _ fact1071 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1073 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic20 _ _ fact1058 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1074 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h1940 : Nonempty TopologyByExample.KirchSpace := condition1051
  propLogic24 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1075 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic1 _ _ fact1052 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1076 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic29 _ _ _ fact1061 fact1075 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1077 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact1078 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1079 : Nonempty TopologyByExample.WarsawCircle := by
  have h1948 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1948
theorem fact1080 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1949 : Nonempty TopologyByExample.WarsawCircle := condition1079
  propLogic1 _ _ fact1078 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1081 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic58 _ _ _ fact1077 fact1080 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1082 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact1083 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact1084 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1083 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact1085 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1086 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1085 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1087 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1083 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1088 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1087 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1089 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact1090 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1089 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1091 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1082 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1092 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1091 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1093 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1092 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1094 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact1095 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact1094 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1096 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact1097 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1096 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem fact1098 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact1099 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1098 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact1100 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h1981 : Nonempty TopologyByExample.WarsawCircle := condition1079
  propLogic0 _ _ fact1099 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1101 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1081 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1102 : ¬(TopologyByExample.HasFocalPoint TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1078 (fun _ ↦ «conditional_rule.has-focal-point-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact1103 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1104 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact1103 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1105 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact1103 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1106 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ fact1082 fact1098 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1107 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1082 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1108 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1077 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1109 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1110 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ _ fact1077 fact1080 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1111 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic29 _ _ _ fact1088 fact1104 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1112 : T0Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1099 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact1113 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic12 _ _ _ fact1090 fact1095 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1114 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic29 _ _ _ fact1108 fact1080 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact1115 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact1113 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1116 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h2014 : Nonempty TopologyByExample.WarsawCircle := condition1079
  propLogic12 _ _ _ fact1082 fact1102 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-has-focal-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1117 : T25Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1097 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem fact1118 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic12 _ _ _ fact1090 fact1104 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact1119 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1120 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1121 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2024 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2024
theorem fact1122 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2025 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1121
  propLogic0 _ _ fact1120 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1123 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact1124 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact1123 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact1125 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1126 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1125 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1127 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact1128 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic35 _ _ _ fact1127 fact516 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1129 : Nontrivial TopologyByExample.HewittCondensedRudinArc := by
  have h2033 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2033
theorem fact1130 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h2034 : Nontrivial TopologyByExample.HewittCondensedRudinArc := condition1129
  propLogic73 _ _ _ _ _ _ fact529 fact1122 fact1124 fact1126 fact1128 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1131 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic74 _ _ _ _ _ fact529 fact1122 fact1124 fact1126 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1132 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1133 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic75 _ _ _ _ _ fact529 fact1122 fact1132 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1134 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic1 _ _ fact1130 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem fact1135 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1136 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1135 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1137 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic76 _ _ _ _ _ fact529 fact1122 fact1127 fact1136 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1138 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic77 _ _ _ _ _ fact529 fact1122 fact516 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1139 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ _ fact1126 fact1135 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1140 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic76 _ _ _ _ _ fact529 fact1122 fact1123 fact1139 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1141 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact1142 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic76 _ _ _ _ _ fact529 fact1122 fact514 fact1141 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1143 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic76 _ _ _ _ _ fact529 fact1122 fact513 fact1125 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1144 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1145 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1144 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1146 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h2060 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2060
theorem fact1147 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h2061 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition1146
  propLogic0 _ _ fact1145 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1148 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1149 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h2063 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h2063
theorem fact1150 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  have _h2064 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition1149
  propLogic73 _ _ _ _ _ _ fact468 fact1147 fact457 fact1148 fact469 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1151 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1152 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1151 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1153 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1152 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1154 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic74 _ _ _ _ _ fact468 fact1147 fact455 fact1153 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1155 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1151 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1156 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1157 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1156 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1158 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ _ fact1155 fact1157 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1159 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic74 _ _ _ _ _ fact468 fact1147 fact456 fact1158 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1160 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic74 _ _ _ _ _ fact468 fact1147 fact457 fact1148 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1161 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1151 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1162 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1161 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1163 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic74 _ _ _ _ _ fact468 fact1147 fact466 fact1162 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1164 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic1 _ _ fact1150 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))))
theorem fact1165 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1166 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic78 _ _ _ _ _ fact468 fact1147 fact1165 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1167 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1151 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1168 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ _ fact1156 fact1167 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1169 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact468 fact1147 fact475 fact1168 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1170 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact468 fact1147 fact447 fact1155 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1171 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1145 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1172 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact468 fact1147 fact465 fact1171 («conditional_rule.wedge-t0» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1173 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact468 fact1147 fact450 fact1145 («conditional_rule.wedge-t1» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1174 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact468 fact1147 fact445 fact1167 («conditional_rule.wedge-t2» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1175 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact468 fact1147 fact449 fact1144 («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1176 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1162 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1177 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic76 _ _ _ _ _ fact468 fact1147 fact478 fact1176 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
