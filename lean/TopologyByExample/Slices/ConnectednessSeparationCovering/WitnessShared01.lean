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
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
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
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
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
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact1 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact2 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact3 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact4 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact5 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact6 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact2 fact1 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact7 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact5 fact6 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact8 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic32 _ _ _ fact4 fact7 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact9 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic19 _ _ _ fact2 fact8 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact10 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact11 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact10 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact12 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact8 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact13 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact14 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic83 _ _ _ _ fact4 fact13 fact6 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact15 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact16 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact17 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact18 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact15 fact17 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact19 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact20 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact21 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact22 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic26 _ _ _ fact3 fact21 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition23 : Nonempty TopologyByExample.CofiniteRealChain := by
  have h38 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  exact h38
theorem fact24 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h39 : Nonempty TopologyByExample.CofiniteRealChain := condition23
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact25 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact26 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic19 _ _ _ fact13 fact6 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact27 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact28 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic12 _ _ _ fact27 fact1 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact29 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic76 _ _ _ _ fact25 fact26 fact28 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact30 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact31 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact32 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact33 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact34 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic19 _ _ _ fact2 fact8 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact35 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic13 _ _ _ fact0 fact21 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact36 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact37 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact15 fact21 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact38 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic42 _ _ _ fact25 fact21 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact39 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact40 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact41 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h72 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h72
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact42 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h74 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h75 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h74
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h75
  have h76 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h74
    let h_uncountable := h75
    exact (inferInstance))
  let : Infinite ℝ := h76
  (by
    let X := ℝ
    let h_continuum := h74
    let h_uncountable := h75
    let h_infinite := h76
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact43 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact44 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h81 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h82 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h81
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h82
  have h83 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h81
    let h_uncountable := h82
    exact (inferInstance))
  let : Infinite ℝ := h83
  (by
    let X := ℝ
    let h_continuum := h81
    let h_uncountable := h82
    let h_infinite := h83
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact45 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact46 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact47 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact48 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact49 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact50 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact51 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact52 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact53 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h98 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h99 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h98
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h99
  (by
    let X := ℝ
    let h_continuum := h98
    let h_uncountable := h99
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact54 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic11 _ _ _ fact52 fact53 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact55 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic84 _ _ _ _ _ fact48 fact50 fact51 fact54 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact56 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact57 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact58 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact59 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic26 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact60 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact61 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h112 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h113 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h112
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h113
  have h114 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h112
    let h_uncountable := h113
    exact (inferInstance))
  let : Infinite ℝ := h114
  (by
    let X := ℝ
    let h_continuum := h112
    let h_uncountable := h113
    let h_infinite := h114
    exact (inferInstance))
theorem fact62 : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact63 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem fact64 : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact65 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition66 : Nonempty (CofiniteTopology ℝ) := by
  have h125 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h126 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h125
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h126
  have h127 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h125
    let h_uncountable := h126
    exact (inferInstance))
  let : Infinite ℝ := h127
  have h124 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h125
    let h_uncountable := h126
    let h_infinite := h127
    exact (inferInstance))
  exact h124
theorem fact67 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h128 : Nonempty (CofiniteTopology ℝ) := condition66
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact68 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact69 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h133 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h134 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h133
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h134
  have h135 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h133
    let h_uncountable := h134
    exact (inferInstance))
  let : Infinite ℝ := h135
  (by
    let X := ℝ
    let h_continuum := h133
    let h_uncountable := h134
    let h_infinite := h135
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact70 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h137 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h137
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact71 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact72 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact73 : ParacompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact74 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact75 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact76 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact77 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic31 _ _ _ fact57 fact76 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact78 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact79 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact80 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic11 _ _ _ fact61 fact79 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact81 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic42 _ _ _ fact74 fact79 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact82 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact83 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic42 _ _ _ fact57 fact82 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact84 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact85 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact86 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact87 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact88 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact89 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact90 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact91 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact85 fact90 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact92 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact93 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact94 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact95 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact96 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact97 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact98 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact99 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic13 _ _ _ fact85 fact98 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact100 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact101 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact102 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact103 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact92 fact102 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition104 : Nonempty TopologyByExample.ContinuumCube := by
  have h192 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h192
theorem fact105 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h193 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact106 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact107 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact108 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact109 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ _ fact85 fact90 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact110 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact85 fact98 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact111 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic13 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact112 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact108 fact111 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact113 : ParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact114 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact115 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic8 _ _ _ fact90 fact114 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact116 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact94 fact100 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact117 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact107 fact100 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact118 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact119 : T25Space TopologyByExample.ContinuumCube :=
  propLogic29 _ _ _ fact102 fact115 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact120 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact108 fact87 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact121 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact122 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact123 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact124 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact125 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact126 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic26 _ _ _ fact122 fact125 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact127 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact128 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact129 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact121 fact123 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact130 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact128 fact129 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact131 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic19 _ _ _ fact127 fact130 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact132 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact133 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact134 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact135 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact136 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact137 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact127 fact123 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact138 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic83 _ _ _ _ fact135 fact136 fact137 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact139 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact140 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic85 _ _ _ _ fact127 fact121 fact123 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact141 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic6 _ _ fact140 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact142 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic26 _ _ _ fact128 fact125 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact143 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition144 : Nonempty TopologyByExample.DispersionCantorChain := by
  have h260 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  exact h260
theorem fact145 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h261 : Nonempty TopologyByExample.DispersionCantorChain := condition144
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact146 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic19 _ _ _ fact136 fact137 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact147 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact148 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact122 fact141 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact149 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic86 _ _ _ _ fact143 fact122 fact146 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact150 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic29 _ _ _ fact143 fact121 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact151 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact150 fact141 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact152 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic45 _ _ _ _ fact121 fact146 fact129 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact153 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact154 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic19 _ _ _ fact127 fact130 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact155 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact156 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact139 fact141 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact157 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact158 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact159 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact139 fact147 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact160 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact161 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition162 : Nonempty ℝ := by
  have h292 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition163 : Nonempty (WithTopology Bool ⊤) := by
  have h295 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h295
  have h294 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h295
    exact (inferInstance))
  exact h294
theorem fact164 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h293 : Nonempty ℝ := condition162
  have _h296 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic87 _ _ _ fact161 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact165 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact166 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact167 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h304 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h304
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h304
    exact (not_subsingleton X))
theorem fact168 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact169 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact170 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact165 fact169 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact171 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h308 : Nonempty ℝ := condition162
  have _h309 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact170 («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact172 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact173 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h313 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h312 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact172 h313
    exact h312
theorem fact174 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h314 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic48 _ _ _ fact166 fact173 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact175 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact176 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact177 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact178 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact179 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic29 _ _ _ fact176 fact178 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact180 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact181 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact182 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact183 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic29 _ _ _ fact181 fact182 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact184 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact185 : PerfectlyNormalSpace ℝ :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (ℝ)))
theorem fact186 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact187 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact188 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact189 : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic88 _ _ _ _ _ fact187 fact188 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact190 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact191 : ¬(Subsingleton ℝ) :=
  have _h342 : Nonempty ℝ := condition162
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact192 : ¬(DiscreteTopology ℝ) :=
  propLogic33 _ _ _ fact181 fact191 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact193 : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h345 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic24 _ _ fact192 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact194 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact195 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact196 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact195 fact167 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact197 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h354 : Nonempty ℝ := condition162
  have _h355 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact196 («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact198 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact199 : BaireSpace ℝ :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact200 : T2Space ℝ :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact201 : T1Space ℝ :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact202 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact203 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic9 _ _ _ fact203 fact192 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact205 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact206 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact182 fact205 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact207 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h374 : Nonempty ℝ := condition162
  have _h375 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ _ _ fact199 fact201 fact204 fact206 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact208 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact209 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact210 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact211 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact212 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact213 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic29 _ _ _ fact210 fact212 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact214 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact215 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact216 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic26 _ _ _ fact165 fact167 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact217 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact218 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact219 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h396 : Nonempty ℝ := condition162
  have _h397 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact218 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact220 : NormalSpace ℝ :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact221 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact222 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact223 : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ fact220 fact186 fact188 fact221 fact222 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact224 : ParacompactSpace ℝ :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (ℝ)))
theorem fact225 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic75 _ _ _ fact224 fact188 («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact226 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact227 : PerfectlyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h413 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic91 _ _ _ fact166 fact185 («conditional_rule.product-indiscrete-perfectly-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact228 : RegularSpace ℝ :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact229 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic29 _ _ _ fact228 fact221 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact230 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h420 : Nonempty ℝ := condition162
  have _h421 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact169 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact231 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact232 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact233 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic29 _ _ _ fact232 fact222 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact234 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact235 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic9 _ _ _ fact234 fact161 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact236 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact237 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h432 : Nonempty ℝ := condition162
  have _h433 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic87 _ _ _ fact236 («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact238 : ¬(Subsingleton (ℝ × WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact239 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h438 : Nonempty ℝ := condition162
  have _h439 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact168 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact240 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact241 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h444 : Nonempty ℝ := condition162
  have _h445 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact240 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact242 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h448 : Nonempty ℝ := condition162
  have _h449 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact217 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact243 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h452 : Nonempty ℝ := condition162
  have _h453 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact206 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact244 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact211 fact205 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact245 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h458 : Nonempty ℝ := condition162
  have _h459 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact244 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact246 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact247 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h464 : Nonempty ℝ := condition162
  have _h465 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact246 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact248 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact249 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h470 : Nonempty ℝ := condition162
  have _h471 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic34 _ _ _ fact248 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact250 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact251 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic11 _ _ _ fact181 fact250 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact252 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h478 : Nonempty ℝ := condition162
  have _h479 : Nonempty (WithTopology Bool ⊤) := condition163
  propLogic87 _ _ _ fact251 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact253 : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
theorem fact254 : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) :=
  propLogic40 _ _ fact253 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1))
theorem fact255 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact256 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact257 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact258 : CompletelyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact259 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact260 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact261 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ _ fact259 fact260 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact262 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact263 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact264 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact265 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ _ fact261 fact264 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact266 : ¬(Countable TopologyByExample.ErdosNormExtension) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact267 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact268 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact269 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact270 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact271 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact272 : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
theorem fact273 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) :=
  propLogic9 _ _ _ fact272 fact266 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact274 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact275 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact276 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact277 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic29 _ _ _ fact274 fact271 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact278 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic42 _ _ _ fact274 fact276 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact279 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
theorem fact280 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem fact281 : T25Space TopologyByExample.HalfDisc :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem fact282 : T2Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
theorem fact283 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
theorem fact284 : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc :=
  propLogic46 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact285 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
theorem fact286 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact287 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic10 _ _ _ fact283 fact286 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact288 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
theorem fact289 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact285 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact290 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
theorem fact291 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
theorem fact292 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
theorem fact293 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact294 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact295 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
theorem fact296 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic92 _ _ _ fact295 fact288 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact297 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact296 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
theorem fact298 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact299 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact300 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.countablyMetacompactSpace
theorem fact301 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic92 _ _ _ fact295 fact288 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact302 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact303 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition304 : Nonempty TopologyByExample.HalfDisc := by
  have h560 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h560
theorem fact305 : TopologyByExample.HasClosedPoint TopologyByExample.HalfDisc :=
  have _h561 : Nonempty TopologyByExample.HalfDisc := condition304
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HalfDisc)))
theorem fact306 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.locallyArcConnectedSpace
theorem fact307 : LocallyPathConnectedSpace TopologyByExample.HalfDisc :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact308 : LocallyConnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact309 : ¬(ParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact301 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact310 : ¬(PerfectlyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact301 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact311 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HalfDisc) :=
  propLogic13 _ _ _ fact283 fact286 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact312 : T0Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
theorem fact313 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic11 _ _ _ fact299 fact302 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact314 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic12 _ _ _ fact307 fact302 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact315 : ¬(TotallySeparatedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HalfDisc)))
theorem fact316 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact317 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem fact318 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem fact319 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact320 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact321 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact322 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem fact323 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem fact324 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic12 _ _ _ fact323 fact317 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact325 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact322 fact324 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact326 : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact325 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact327 : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic32 _ _ _ fact323 fact317 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact328 : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogic7 _ _ _ fact322 fact327 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact329 : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact330 : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact331 : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact332 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTelophase) :=
  propLogic26 _ _ _ fact322 fact331 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact333 : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition334 : Nonempty TopologyByExample.HewittTelophase := by
  have h608 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  exact h608
theorem fact335 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h609 : Nonempty TopologyByExample.HewittTelophase := condition334
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem fact336 : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic2 _ _ fact323 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact337 : LocallyConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact338 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic4 _ _ _ fact329 fact336 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact339 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact340 : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogic93 _ _ _ _ fact338 fact323 fact317 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact341 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ _ fact329 fact331 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact342 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact333 fact341 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact343 : T0Space TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem fact344 : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogic94 _ _ _ _ fact329 fact323 fact317 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic12 _ _ _ fact336 fact330 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact346 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact347 : ¬(T25Space TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact348 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ _ fact329 fact327 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact349 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact350 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact351 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact352 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact353 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact354 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact355 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact354 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact356 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact355 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact357 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact358 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact359 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact360 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic13 _ _ _ fact359 fact351 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact361 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact357 fact360 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact362 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact363 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact358 fact362 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact364 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact363 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact365 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact366 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact367 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic26 _ _ _ fact358 fact350 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact368 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic31 _ _ _ fact366 fact367 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact369 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic33 _ _ _ fact359 fact350 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition370 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h670 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h670
theorem fact371 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h671 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := condition370
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact372 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact357 fact351 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact373 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact374 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact375 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact376 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact377 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact378 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic11 _ _ _ fact359 fact350 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact379 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact365 fact378 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact380 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic29 _ _ _ fact366 fact377 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact381 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact382 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact383 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic42 _ _ _ fact366 fact382 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact384 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact385 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition386 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h699 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h699
theorem fact387 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h700 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition386
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact388 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact389 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact390 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic95 _ _ _ fact387 fact389 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact391 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact392 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic91 _ _ _ fact387 fact391 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact393 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact394 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic26 _ _ _ fact393 fact388 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact395 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact394 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact396 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact384 fact395 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact397 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic96 _ _ _ fact387 fact396 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact398 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic10 _ _ _ fact392 fact397 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact399 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact400 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact401 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact402 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic48 _ _ _ fact387 fact401 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact403 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact404 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact405 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic48 _ _ _ fact387 fact404 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact406 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact407 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact406 fact388 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact408 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic96 _ _ _ fact387 fact407 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact409 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic6 _ _ fact408 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact410 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic97 _ _ fact387 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact411 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact410 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact412 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact413 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact414 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic6 _ _ fact413 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact415 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic97 _ _ fact387 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact416 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic6 _ _ fact412 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact417 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact418 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact419 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ _ fact417 fact418 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact420 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic91 _ _ _ fact387 fact419 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact421 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic91 _ _ _ fact387 fact417 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact422 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic6 _ _ fact410 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact423 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic97 _ _ fact387 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact424 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic6 _ _ fact423 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact425 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact426 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic97 _ _ fact387 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact427 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic48 _ _ _ fact105 fact84 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact428 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic95 _ _ _ fact105 fact86 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact429 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic97 _ _ fact105 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact430 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic91 _ _ _ fact105 fact108 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact431 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic91 _ _ _ fact105 fact107 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact432 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic97 _ _ fact105 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact433 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))))
theorem fact434 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic97 _ _ fact105 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact435 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact436 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h792 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h791 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact435 h792
    exact h791
theorem fact437 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition438 : Nonempty TopologyByExample.OpenLongRay := by
  have h794 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h794
theorem fact439 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h795 : Nonempty TopologyByExample.OpenLongRay := condition438
  propLogic0 _ _ fact437 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact440 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ fact439 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact441 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact442 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact441 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact443 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic16 _ _ fact440 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact444 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic17 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact445 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact444 («conditional_rule.indiscrete-loop-blowup-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact446 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact447 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic91 _ _ _ fact440 fact446 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact448 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact449 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic96 _ _ _ fact440 fact448 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact450 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic10 _ _ _ fact447 fact449 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact451 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h814 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h813 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact435 h814
    exact h813
theorem fact452 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact453 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic21 _ _ _ _ fact451 fact436 fact452 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact454 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact453 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact455 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ _ fact436 fact452 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact456 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact455 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact457 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact458 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact457 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact459 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact460 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact461 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic23 _ _ _ fact458 fact460 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact462 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact461 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact463 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact464 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact463 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact465 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact464 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact466 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact465 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact467 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic97 _ _ fact440 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact468 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact469 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic97 _ _ fact440 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact470 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact469 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact471 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact472 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact471 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact473 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact472 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact474 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic17 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact475 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic97 _ _ fact440 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact476 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact477 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic20 _ _ fact476 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact478 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic96 _ _ _ fact440 fact477 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact479 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact478 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact480 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ _ fact436 fact452 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact481 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic91 _ _ _ fact440 fact480 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact482 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact483 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic91 _ _ _ fact440 fact482 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact484 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact441 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact485 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic91 _ _ _ fact440 fact484 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact486 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ _ fact436 fact452 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact487 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic91 _ _ _ fact440 fact486 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact488 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact469 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact489 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic97 _ _ fact440 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact490 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic97 _ _ fact440 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact491 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact490 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact492 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact491 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact493 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact494 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h891 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h890 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact493 h891
    exact h890
theorem fact495 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact494 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition496 : Nonempty TopologyByExample.LongLine := by
  have h893 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h893
theorem fact497 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h894 : Nonempty TopologyByExample.LongLine := condition496
  propLogic0 _ _ fact495 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact498 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact499 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic98 _ _ _ fact497 fact498 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.LongLine)))
theorem fact500 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact501 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic99 _ _ _ fact497 fact500 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact502 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact503 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic6 _ _ fact502 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact504 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h905 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h904 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact493 h905
    exact h904
theorem fact505 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ fact497 fact504 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.LongLine)))
theorem fact506 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact507 : RegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact494 fact506 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact508 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic8 _ _ _ fact507 fact506 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact509 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ fact497 fact508 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact510 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact511 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact512 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ fact497 fact511 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.LongLine)))
theorem fact513 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact514 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact513 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact515 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact514 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact516 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact517 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic100 _ _ _ fact497 fact516 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact518 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic97 _ _ fact497 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact519 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic6 _ _ fact518 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact520 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact521 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact520 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact522 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic101 _ _ _ fact497 fact521 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact523 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic97 _ _ fact497 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact524 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic12 _ _ _ fact522 fact523 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact525 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact524 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact526 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic6 _ _ fact525 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact527 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact504 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact528 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic101 _ _ _ fact497 fact527 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.LongLine)))
theorem fact529 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact514 fact498 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact530 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic99 _ _ _ fact497 fact529 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact531 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic101 _ _ _ fact497 fact507 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.LongLine)))
theorem fact532 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic97 _ _ fact497 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.LongLine)))
theorem fact533 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic6 _ _ fact532 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact534 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic97 _ _ fact497 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.LongLine)))
theorem fact535 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact536 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic97 _ _ fact497 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact537 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic6 _ _ fact536 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact538 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact524 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact539 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact540 : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum := TopologyByExample.IndiscreteCardinality.real_continuum
theorem fact541 : ¬(Cardinal.mk (WithTopology (ℝ) ⊤) < Cardinal.continuum) :=
  propLogic40 _ _ fact540 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (WithTopology (ℝ) ⊤)) (h1 := h1))
theorem fact542 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact543 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact544 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact543 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact545 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h975 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h975
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h975
    exact (not_subsingleton X))
theorem fact546 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic11 _ _ _ fact544 fact545 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact547 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ fact546 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact548 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ fact547 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (WithTopology (ℝ) ⊤)))
theorem fact549 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact550 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact549 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact551 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact552 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact553 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact543 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact554 : ¬(Countable (WithTopology (ℝ) ⊤)) := TopologyByExample.IndiscreteCardinality.real_not_countable
theorem fact555 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact549 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact556 : TopologyByExample.CountablyMetacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact555 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact557 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic10 _ _ _ fact543 fact545 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact558 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact544 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact559 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic26 _ _ _ fact558 fact545 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact560 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact561 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact560 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact562 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact561 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact563 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact564 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact563 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact565 : ParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact542 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact566 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact539 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact567 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact552 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact568 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact569 : ¬(TopologyByExample.ScatteredSpace (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact568 fact554 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact570 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic11 _ _ _ fact543 fact545 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact571 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact570 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact572 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic11 _ _ _ fact553 fact557 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact573 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact561 fact557 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact574 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact546 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact575 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact546 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact576 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact577 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact576 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition578 : Nonempty TopologyByExample.RudinArcSpace := by
  have h1032 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h1032
theorem fact579 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h1033 : Nonempty TopologyByExample.RudinArcSpace := condition578
  propLogic0 _ _ fact577 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact580 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic16 _ _ fact579 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact581 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic16 _ _ fact579 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact582 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact583 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact582 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact584 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic32 _ _ _ fact576 fact583 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact585 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic6 _ _ fact584 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact586 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic98 _ _ _ fact579 fact585 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact587 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact588 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact587 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact589 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic99 _ _ _ fact579 fact588 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact590 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact591 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact590 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact592 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic98 _ _ _ fact579 fact587 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact593 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact594 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact577 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact595 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ _ fact593 fact594 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact596 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic100 _ _ _ fact579 fact595 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact597 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact598 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic100 _ _ _ fact579 fact597 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact599 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic98 _ _ _ fact579 fact582 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact600 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic97 _ _ fact579 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact601 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact600 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact602 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact603 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ _ fact597 fact602 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact604 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic101 _ _ _ fact579 fact603 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact605 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic12 _ _ _ fact604 fact580 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact606 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact605 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact607 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact606 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact608 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact581 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact609 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic97 _ _ fact579 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact610 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact602 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact611 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic101 _ _ _ fact579 fact610 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact612 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic101 _ _ _ fact579 fact593 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact613 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact582 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact614 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact613 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact615 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic99 _ _ _ fact579 fact614 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact616 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ fact595 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact617 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic101 _ _ _ fact579 fact616 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact618 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic97 _ _ fact579 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact619 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact618 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact620 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic97 _ _ fact579 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact621 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact618 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact622 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic97 _ _ fact579 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact623 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact622 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact624 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact605 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact625 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact626 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact625 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact627 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact626 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact628 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact629 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact628 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact630 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact629 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact631 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact630 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact632 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact633 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact632 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact634 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact635 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact636 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic29 _ _ _ fact634 fact635 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact637 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact632 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact638 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact629 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact639 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact638 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact640 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic102 _ _ _ _ _ fact633 fact636 fact637 fact639 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact641 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact640 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact642 : Countable TopologyByExample.IrregularLattice :=
  propLogic46 _ _ _ fact634 fact635 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact643 : TopologyByExample.MetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic8 _ _ _ fact636 fact633 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact644 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact645 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact634 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
theorem fact646 : ¬(ParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic103 _ _ _ _ fact633 fact635 fact639 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact647 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic26 _ _ _ fact645 fact646 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact648 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact630 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact649 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact632 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.IrregularLattice)))
theorem fact650 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic32 _ _ _ fact635 fact648 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact651 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic32 _ _ _ fact637 fact648 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact652 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact637 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact653 : ¬(LocallyPathConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ _ fact652 fact648 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact654 : ¬(PerfectlyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact641 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact655 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact635 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact656 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact633 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact657 : T25Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact632 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact658 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem fact659 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact658 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact660 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem fact661 : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact660 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact662 : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact661 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact663 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic26 _ _ _ fact659 fact662 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact664 : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact665 : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact664 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact666 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem fact667 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact668 : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2 _ _ fact667 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact669 : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact668 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact670 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2 _ _ fact667 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact671 : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic2 _ _ fact667 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact672 : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic8 _ _ _ fact670 fact671 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact673 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact674 : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact673 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact675 : R0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact674 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact676 : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic8 _ _ _ fact672 fact675 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact677 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem fact678 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact668 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact679 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact678 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact680 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.KnasterKuratowskiFan) :=
  propLogic13 _ _ _ fact677 fact660 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact681 : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2 _ _ fact667 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact682 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact681 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition683 : Nonempty TopologyByExample.KnasterKuratowskiFan := by
  have h1207 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  exact h1207
theorem fact684 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h1208 : Nonempty TopologyByExample.KnasterKuratowskiFan := condition683
  propLogic0 _ _ fact674 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact685 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact686 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic6 _ _ fact685 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact687 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic12 _ _ _ fact658 fact665 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact688 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic45 _ _ _ _ fact658 fact685 fact687 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem fact689 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2 _ _ fact667 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact690 : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact691 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic26 _ _ _ fact690 fact664 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact692 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic13 _ _ _ fact672 fact687 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact693 : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic0 _ _ fact674 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact694 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic11 _ _ _ fact677 fact661 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact695 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact694 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact696 : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic2 _ _ fact682 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact697 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic19 _ _ _ fact667 fact666 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact698 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic104 _ _ _ _ fact690 fact674 fact680 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact699 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact700 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1239 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1238 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact699 h1239
    exact h1238
theorem fact701 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact700 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact702 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1244 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1243 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact699 h1244
    exact h1243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact703 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1245 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1242 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact702 h1245
    exact h1242
theorem fact704 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact700 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact705 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact703 fact704 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact706 : BaireSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact701 fact705 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact707 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact708 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact707 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact709 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact710 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact711 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact710 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact712 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic55 _ _ _ _ fact708 fact709 fact711 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact713 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1257 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1256 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact702 h1257
    exact h1256
theorem fact714 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact705 fact704 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact715 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact716 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact701 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact717 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact716 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact718 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact710 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact719 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ _ fact700 fact718 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact720 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ fact719 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact721 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
theorem fact722 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact708 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact723 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ _ fact714 fact722 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition724 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1275 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1275
theorem fact725 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1276 : Nonempty TopologyByExample.LexicographicHilbertCube := condition724
  propLogic0 _ _ fact708 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact726 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact712 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact727 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact712 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact728 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic60 _ _ _ _ fact715 fact708 fact727 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact729 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact710 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact730 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact700 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact731 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact730 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact732 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact713 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact733 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic19 _ _ _ fact731 fact729 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact734 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ _ fact715 fact720 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact735 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic29 _ _ _ fact722 fact705 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact736 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact737 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic6 _ _ fact736 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact738 : ¬(FirstCountableTopology TopologyByExample.Mysior) := TopologyByExample.Mysior.not_firstCountableTopology
theorem fact739 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact738 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Mysior)))
theorem fact740 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Mysior) :=
  propLogic6 _ _ fact739 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Mysior)))
theorem fact741 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact742 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact741 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact743 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact744 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic42 _ _ _ fact742 fact743 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact745 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic6 _ _ fact744 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact746 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact747 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact748 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact747 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact749 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic6 _ _ fact736 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact750 : ¬(PreconnectedSpace TopologyByExample.Mysior) :=
  propLogic31 _ _ _ fact748 fact749 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact751 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact747 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact752 : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
theorem fact753 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Mysior) :=
  propLogic32 _ _ _ fact752 fact749 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact754 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic32 _ _ _ fact748 fact749 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact755 : ¬(LocallyPathConnectedSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact754 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Mysior)))
theorem fact756 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact743 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact757 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact758 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact757 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Mysior)))
theorem fact759 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Mysior) :=
  propLogic10 _ _ _ fact752 fact758 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem fact760 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact743 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact761 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact762 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact763 : T0Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact762 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact764 : T2Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact747 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
theorem fact765 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic2 _ _ fact748 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact766 : T25Space TopologyByExample.Mysior :=
  propLogic2 _ _ fact747 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact767 : ¬(ZeroDimensionalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact746 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Mysior)))
theorem fact768 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
theorem fact769 : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
theorem fact770 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
theorem fact771 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
theorem fact772 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic10 _ _ _ fact770 fact771 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact773 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
theorem fact774 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
theorem fact775 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact774 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact776 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact769 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact777 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic7 _ _ _ fact775 fact776 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact778 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact774 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact779 : PreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact778 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact780 : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
theorem fact781 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic2 _ _ fact780 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact782 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact781 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact783 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact770 fact771 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact784 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic6 _ _ fact783 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact785 : ¬(Subsingleton TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact768 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact786 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic26 _ _ _ fact775 fact785 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact787 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact774 fact769 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact788 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact773 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact789 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic6 _ _ fact788 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact790 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic12 _ _ _ fact780 fact769 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact791 : ¬(R0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact774 fact776 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact792 : ¬(RegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact791 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact793 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
theorem fact794 : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition795 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := by
  have h1379 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nonempty
  exact h1379
theorem fact796 : ¬(T1Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  have _h1380 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := condition795
  propLogic1 _ _ fact787 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact797 : ¬(T2Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact796 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact798 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact796 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact799 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic42 _ _ _ fact778 fact785 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact800 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact786 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact801 : ¬(T25Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition802 : Nontrivial TopologyByExample.ContinuumCube := by
  have h1393 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  exact h1393
theorem fact803 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  have _h1394 : Nontrivial TopologyByExample.ContinuumCube := condition802
  propLogic105 _ _ fact84 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact804 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact805 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1399 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact806 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic37 _ _ fact86 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact807 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1404 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact808 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic17 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact809 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact808 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))))
theorem fact810 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1411 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact811 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1414 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
theorem fact812 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic17 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact813 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic106 _ _ _ fact106 fact803 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact814 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ fact108 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact815 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ fact107 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact816 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1425 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact817 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic17 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact818 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic17 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact819 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1432 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact820 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1435 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact821 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic37 _ _ fact99 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact822 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ fact102 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact823 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1442 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact824 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1445 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact825 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1448 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact826 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1451 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact827 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1454 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact828 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1457 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact829 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1460 : Nonempty TopologyByExample.ContinuumCube := condition104
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact830 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact831 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact832 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact831 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact833 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact834 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic107 _ _ _ fact830 fact833 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition835 : Nonempty TopologyByExample.InterlockingInterval := by
  have h1469 : Nonempty TopologyByExample.InterlockingInterval := inferInstance
  exact h1469
theorem fact836 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1470 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact837 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact838 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact839 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact838 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact840 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ _ fact837 fact839 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact841 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic37 _ _ fact840 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact842 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1479 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact843 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact844 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic17 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact845 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic0 _ _ fact844 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))))
theorem fact846 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1488 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact847 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1491 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.InterlockingInterval)))
theorem fact848 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic17 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact849 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact850 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic49 _ _ fact849 («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact851 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact852 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic106 _ _ _ fact851 fact834 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact853 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact837 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact854 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic73 _ _ fact853 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact855 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact851 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact856 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic73 _ _ fact855 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact857 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1510 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact858 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic17 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact859 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic17 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact860 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic17 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact861 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1519 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact862 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1522 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact863 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact831 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact864 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic37 _ _ fact863 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.InterlockingInterval)))
theorem fact865 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic17 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact866 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic37 _ _ fact831 («conditional_rule.open-extension-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact867 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1533 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact868 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1536 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact869 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1539 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact870 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1542 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact871 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1545 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.InterlockingInterval)))
theorem fact872 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1548 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.InterlockingInterval)))
theorem fact873 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1551 : Nonempty TopologyByExample.InterlockingInterval := condition835
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.InterlockingInterval)))
theorem fact874 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact875 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact876 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic17 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact877 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic0 _ _ fact876 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))))
theorem fact878 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic17 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact879 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic37 _ _ fact651 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact880 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))) :=
  propLogic37 _ _ fact879 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact881 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic17 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact882 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic73 _ _ fact635 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact883 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic73 _ _ fact882 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact884 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic17 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact885 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic73 _ _ fact655 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact886 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic73 _ _ fact885 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact887 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact888 : TopologyByExample.ArcConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact887 fact539 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition889 : Nonempty TopologyByExample.WarsawCircle := by
  have h1583 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1583
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition890 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h1586 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1586
  have h1585 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1586
    exact (inferInstance))
  exact h1585
theorem fact891 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1584 : Nonempty TopologyByExample.WarsawCircle := condition889
  have _h1587 : Nonempty (WithTopology (ℝ) ⊤) := condition890
  propLogic62 _ _ _ fact573 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact892 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic107 _ _ _ fact888 fact891 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact893 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact894 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact893 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact895 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact896 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact897 : CompletelyNormalSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  have _h1598 : Nonempty (WithTopology (ℝ) ⊤) := condition890
  propLogic100 _ _ _ fact543 fact896 («conditional_rule.product-indiscrete-completely-normal» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact898 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic73 _ _ fact897 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition899 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := by
  have h1603 : Nonempty TopologyByExample.WarsawCircle := condition889
  let : Nonempty TopologyByExample.WarsawCircle := h1603
  have h1604 : Nonempty (WithTopology (ℝ) ⊤) := condition890
  let : Nonempty (WithTopology (ℝ) ⊤) := h1604
  have h1602 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  exact h1602
theorem fact900 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1605 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition899
  propLogic14 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact901 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact902 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic17 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact903 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact904 : ¬(LocallyConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1613 : Nonempty TopologyByExample.WarsawCircle := condition889
  have _h1614 : Nonempty (WithTopology (ℝ) ⊤) := condition890
  propLogic65 _ _ _ fact903 («conditional_rule.product-locally-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact905 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic37 _ _ fact904 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact906 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact907 : ¬(LocallyPathConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1621 : Nonempty TopologyByExample.WarsawCircle := condition889
  have _h1622 : Nonempty (WithTopology (ℝ) ⊤) := condition890
  propLogic65 _ _ _ fact906 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact908 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic37 _ _ fact907 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact909 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic17 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact910 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic17 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact911 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1630 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition899
  propLogic14 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact912 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have _h1633 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := condition899
  propLogic14 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact913 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact914 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact915 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact914 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact916 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic32 _ _ _ fact913 fact915 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact917 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact916 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact918 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic15 _ _ fact917 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact919 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact920 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact919 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact921 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic20 _ _ fact920 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact922 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact921 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact923 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact922 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact924 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic20 _ _ fact919 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact925 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact926 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact913 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact927 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact928 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic8 _ _ _ fact925 fact927 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact929 : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact928 (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact930 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic17 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact931 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic20 _ _ fact914 («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact932 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic24 _ _ fact917 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact933 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact932 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact934 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact935 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ _ fact928 fact934 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact936 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic53 _ _ fact935 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact937 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic17 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact938 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact939 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact938 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact940 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic9 _ _ _ fact939 fact933 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact941 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact940 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact942 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact943 : LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic25 _ _ fact942 («conditional_rule.pathless-cone-locally-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact944 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact914 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact945 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic24 _ _ fact944 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact946 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact944 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact947 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic15 _ _ fact946 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact948 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact944 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact949 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact926 fact948 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact950 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic19 _ _ _ fact925 fact949 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact951 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic20 _ _ fact950 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact952 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ fact928 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact953 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic53 _ _ fact952 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact954 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact951 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact955 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic108 _ _ _ _ fact930 fact943 fact954 (fun _ _ _ ↦ «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact956 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic53 _ _ fact934 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact957 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic53 _ _ fact926 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact958 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact913 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact959 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic11 _ _ _ fact930 fact933 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact960 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact961 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ fact935 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact962 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic53 _ _ fact961 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact963 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic11 _ _ _ fact943 fact921 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact964 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact965 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact964 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact966 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact965 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition967 : Nonempty (ℕ → Bool) := by
  have h1730 : Nonempty (ℕ → Bool) := inferInstance
  exact h1730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition968 : Nonempty TopologyByExample.OmegaOne := by
  have h1732 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1732
theorem fact969 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1731 : Nonempty (ℕ → Bool) := condition967
  have _h1733 : Nonempty TopologyByExample.OmegaOne := condition968
  propLogic69 _ _ _ fact966 («conditional_rule.product-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact970 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact971 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact970 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact972 : T2Space Bool :=
  propLogic2 _ _ fact971 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact973 : T1Space Bool :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact974 : T1Space (ℕ → Bool) :=
  propLogic73 _ _ fact973 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact975 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact976 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact975 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact977 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact976 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact978 : FirstCountableTopology (ℕ → Bool) :=
  propLogic73 _ _ fact977 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact979 : ¬(Subsingleton Bool) :=
  have h1753 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1753
  (by
    let X := Bool
    let h_nontrivial := h1753
    exact (not_subsingleton X))
theorem fact980 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic109 _ _ fact979 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact981 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  propLogic110 _ _ _ _ _ _ _ _ _ fact964 fact974 fact978 fact980 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact982 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact983 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact982 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact984 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic73 _ _ fact983 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact985 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact986 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1764 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1763 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact985 h1764
    exact h1763
theorem fact987 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact988 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact986 fact987 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact989 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact988 fact987 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact990 : CompletelyRegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact984 fact989 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact991 : Finite Bool :=
  have h1772 : Finite Bool := inferInstance
  let : Finite Bool := h1772
  (by
    let X := Bool
    let h_finite := h1772
    exact (inferInstance))
theorem fact992 : CompactSpace Bool :=
  propLogic0 _ _ fact991 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact993 : CompactSpace (ℕ → Bool) :=
  propLogic73 _ _ fact992 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact994 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact995 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact994 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact996 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact995 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact997 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact996 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact998 : TopologyByExample.CountablyMetacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic111 _ _ _ _ _ fact993 fact997 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact999 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact970 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1000 : ¬(PreconnectedSpace Bool) :=
  propLogic26 _ _ _ fact970 fact979 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1001 : TotallySeparatedSpace Bool :=
  propLogic38 _ _ _ fact999 fact1000 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1002 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact1003 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic73 _ _ fact1002 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact1004 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1005 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1004 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1006 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ _ fact989 fact1005 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact1007 : TopologyByExample.FunctionallyHausdorffSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact1003 fact1006 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1008 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1799 : Nonempty (ℕ → Bool) := condition967
  have _h1800 : Nonempty TopologyByExample.OmegaOne := condition968
  propLogic69 _ _ _ fact965 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1009 : RegularSpace Bool :=
  propLogic2 _ _ fact983 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact1010 : RegularSpace (ℕ → Bool) :=
  propLogic73 _ _ fact1009 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact1011 : SecondCountableTopology (ℕ → Bool) :=
  propLogic73 _ _ fact976 («conditional_rule.countable-power-second-countable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1012 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1811 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1810 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact985 h1811
    exact h1810
theorem fact1013 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1012 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1014 : NormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ fact993 fact1010 fact1011 fact1013 fact996 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1015 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1016 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ _ fact995 fact1015 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1017 : ¬(ParacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1817 : Nonempty (ℕ → Bool) := condition967
  propLogic20 _ _ fact1016 («conditional_rule.product-paracompact-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1018 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1820 : Nonempty (ℕ → Bool) := condition967
  propLogic20 _ _ fact964 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1019 : RegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact1010 fact988 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1020 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact970 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact1021 : T0Space Bool :=
  propLogic2 _ _ fact1020 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact1022 : T0Space (ℕ → Bool) :=
  propLogic73 _ _ fact1021 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1023 : T0Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact1022 fact1005 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1024 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact986 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1025 : T1Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact974 fact1024 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1026 : T2Space (ℕ → Bool) :=
  propLogic73 _ _ fact972 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1027 : T2Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact1026 fact986 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1028 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1029 : TotallyDisconnectedSpace Bool :=
  propLogic39 _ _ _ _ fact992 fact975 fact1028 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1030 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic73 _ _ fact1029 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1031 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ _ fact1004 fact1024 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1032 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact1030 fact1031 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1033 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact1029 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact1034 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic73 _ _ fact1033 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact1035 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1031 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1036 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact1034 fact1035 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1037 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic73 _ _ fact1001 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact1038 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic43 _ _ _ _ fact986 fact1031 fact987 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1039 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact1038 fact1005 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1040 : TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact1037 fact1039 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1041 : T25Space Bool :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1042 : T25Space (ℕ → Bool) :=
  propLogic73 _ _ fact1041 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1043 : T25Space TopologyByExample.OmegaOne :=
  propLogic29 _ _ _ fact1005 fact988 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1044 : T25Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ _ fact1042 fact1043 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1045 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact1046 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1045 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1047 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem fact1048 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1047 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1049 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic10 _ _ _ fact1046 fact1048 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1050 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact1051 : ¬(CountablyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact1047 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1052 : ¬(CompactSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact1051 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialPlane)))
theorem fact1053 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact1054 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact1053 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact1055 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact1054 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1056 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact1055 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact1057 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact1058 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogic92 _ _ _ fact1057 fact1050 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem fact1059 : ¬(CompletelyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact1058 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialPlane)))
theorem fact1060 : ¬(CompletelyRegularSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact1054 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1061 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1046 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1062 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem fact1063 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1064 : ¬(DiscreteTopology TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact1055 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact1065 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact1066 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1065 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact1067 : T25Space TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1066 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1068 : T2Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1067 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact1069 : T1Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1068 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1070 : Nonempty TopologyByExample.RadialPlane := by
  have h1911 : Nonempty TopologyByExample.RadialPlane := inferInstance
  exact h1911
theorem fact1071 : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  have _h1912 : Nonempty TopologyByExample.RadialPlane := condition1070
  propLogic0 _ _ fact1069 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)))
theorem fact1072 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact1073 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact1074 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1073 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1075 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1074 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1076 : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1063 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1077 : ¬(PerfectlyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1063 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1078 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogic13 _ _ _ fact1046 fact1048 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1079 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact1080 : T0Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact1069 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact1081 : ¬(TotallyDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic11 _ _ _ fact1061 fact1064 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact1082 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic12 _ _ _ fact1074 fact1064 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact1083 : ¬(TotallySeparatedSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1081 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact1084 : ¬(ZeroDimensionalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1060 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1085 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h1940 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h1940
  have h1941 : Countable ℕ := inferInstance
  let : Countable ℕ := h1941
  have h1942 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h1940
    let h_countable := h1941
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h1940
    let h_countable := h1941
    let h_countable_cofinal := h1942
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1086 : Nonempty (Topology.WithUpper ℕ) := by
  have h1944 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h1945 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h1944
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h1945
  have h1943 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h1944
    let h_nonempty := h1945
    exact (inferInstance))
  exact h1943
theorem fact1087 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h1946 : Nonempty (Topology.WithUpper ℕ) := condition1086
  propLogic6 _ _ fact1085 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact1088 : CompactSpace (Topology.WithUpper ℕ) :=
  have h1949 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h1949
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1089 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1090 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1089 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1091 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1088 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact1092 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic19 _ _ _ fact1091 fact1087 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1093 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1092 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact1094 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1089 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1095 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1094 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1096 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1095 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1097 : Countable (Topology.WithUpper ℕ) :=
  have h1966 : Countable ℕ := inferInstance
  let : Countable ℕ := h1966
  (by
    let X := ℕ
    let h_countable := h1966
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1098 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact1099 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1091 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1100 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1099 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact1101 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1098 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact1102 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1089 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1103 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1102 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1104 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h1979 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h1979
  (by
    let X := ℕ
    let h_nontrivial := h1979
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1105 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic26 _ _ _ fact1103 fact1104 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1106 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1107 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have _h1983 : Nonempty (Topology.WithUpper ℕ) := condition1086
  propLogic3 _ _ _ fact1088 fact1106 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact1108 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1090 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1109 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1089 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1110 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1109 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1111 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1112 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic113 _ _ _ _ _ fact1106 fact1108 fact1110 fact1111 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact1113 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic31 _ _ _ fact1106 fact1104 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1114 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1088 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1115 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ _ fact1094 fact1113 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact1116 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1115 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1117 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic12 _ _ _ fact1109 fact1101 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact1118 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ _ fact1097 fact1117 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1119 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ _ fact1102 fact1104 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1120 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1119 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact1121 : CompletelyNormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact550 fact504 («conditional_rule.sum-completely-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1122 : CompletelyRegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact552 fact508 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1123 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic70 _ _ _ fact559 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1124 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact560 fact520 («conditional_rule.sum-locally-arc-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1125 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact521 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1126 : LocallyConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact562 fact1125 («conditional_rule.sum-locally-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1127 : LocallyPathConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact561 fact521 («conditional_rule.sum-locally-path-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1128 : NormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact564 fact527 («conditional_rule.sum-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1129 : RegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic71 _ _ _ fact567 fact507 («conditional_rule.sum-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1130 : ¬(T0Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic70 _ _ _ fact570 («conditional_rule.sum-t0» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1131 : ¬(T1Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic70 _ _ _ fact571 («conditional_rule.sum-t1» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1132 : ¬(T2Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic70 _ _ _ fact546 («conditional_rule.sum-t2» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1133 : ¬(T25Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic70 _ _ _ fact575 («conditional_rule.sum-urysohn» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1134 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1135 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact1136 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic42 _ _ _ fact1134 fact1135 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1137 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic20 _ _ fact1136 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1138 : ¬(CompletelyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic65 _ _ _ fact1137 («conditional_rule.sum-completely-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1139 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact1140 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1141 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic22 _ _ _ _ fact1139 fact1140 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1142 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1143 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1142 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1144 : CompletelyRegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1141 fact1143 («conditional_rule.sum-completely-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1145 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact1146 : ¬(TopologyByExample.CountablyMetacompactSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic62 _ _ _ fact1145 («conditional_rule.sum-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1147 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1148 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ fact1147 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1149 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic18 _ _ fact1148 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1150 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic3 _ _ _ fact1141 fact1149 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1151 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1152 : T0Space TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1151 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact1153 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic3 _ _ _ fact1143 fact1152 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact1154 : TopologyByExample.FunctionallyHausdorffSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1150 fact1153 («conditional_rule.sum-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1155 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic22 _ _ _ _ fact1139 fact1140 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1156 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1157 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1156 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact1158 : NormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1155 fact1157 («conditional_rule.sum-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1159 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic1 _ _ fact1145 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1160 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic1 _ _ fact1159 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1161 : ¬(PerfectlyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic62 _ _ _ fact1160 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1162 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic22 _ _ _ _ fact1139 fact1140 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1163 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1143 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1164 : RegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1162 fact1163 («conditional_rule.sum-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1165 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic18 _ _ fact1147 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1166 : TopologyByExample.ScatteredSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1165 fact1151 («conditional_rule.sum-scattered» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1167 : T0Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1149 fact1152 («conditional_rule.sum-t0» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1168 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic0 _ _ fact1139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1169 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic18 _ _ fact1168 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1170 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact1171 : T1Space TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact1170 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact1172 : T1Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1169 fact1171 («conditional_rule.sum-t1» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1173 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic27 _ _ _ fact1139 fact1140 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1174 : T2Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1173 fact1170 («conditional_rule.sum-t2» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1175 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ _ fact1165 fact1169 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1176 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ _ fact1151 fact1171 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1177 : TotallyDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1175 fact1176 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1178 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1179 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1176 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1180 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1178 fact1179 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1181 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact1182 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic115 _ _ _ fact1181 fact1140 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1183 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic5 _ _ _ fact1182 fact1149 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1184 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic5 _ _ _ fact1142 fact1152 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact1185 : TotallySeparatedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1183 fact1184 («conditional_rule.sum-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1186 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic30 _ _ _ fact1139 fact1140 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1187 : T25Space TopologyByExample.Balogh.Space :=
  propLogic2 _ _ fact1184 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact1188 : T25Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic114 _ _ _ fact1186 fact1187 («conditional_rule.sum-urysohn» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1189 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_semiregularSpace
theorem fact1190 : ¬(RegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ fact1189 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1191 : ¬(CompletelyRegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ fact1190 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1192 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1193 : ¬(T25Space TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1192 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1194 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ fact1193 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1195 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1196 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1197 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact1196 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1198 : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
theorem fact1199 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TwoLimitSequence :=
  propLogic2 _ _ fact1198 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1200 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1192 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1201 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact1202 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact1203 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact1204 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact1205 : ¬(DiscreteTopology unitInterval) :=
  propLogic1 _ _ fact1204 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact1206 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic31 _ _ _ fact1203 fact1205 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
theorem fact1207 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact1208 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact1209 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact1207 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact1210 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic8 _ _ _ fact1208 fact1209 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact1211 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1212 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h2148 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h2147 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact1211 h2148
    exact h2147
theorem fact1213 : RegularSpace unitInterval :=
  propLogic2 _ _ fact1208 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact1214 : CompletelyRegularSpace unitInterval :=
  propLogic8 _ _ _ fact1213 fact1209 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact1215 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact1216 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact1215 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact1217 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact1207 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact1218 : PerfectlyNormalSpace unitInterval :=
  propLogic2 _ _ fact1208 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
theorem fact1219 : TopologyByExample.CountablyParacompactSpace unitInterval :=
  propLogic0 _ _ fact1218 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (unitInterval)))
theorem fact1220 : TopologyByExample.CountablyMetacompactSpace unitInterval :=
  propLogic0 _ _ fact1219 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (unitInterval)))
theorem fact1221 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact1222 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact1223 : FirstCountableTopology unitInterval :=
  propLogic0 _ _ fact1208 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact1224 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2 _ _ fact1208 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact1225 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic0 _ _ fact1224 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact1226 : T2Space unitInterval :=
  propLogic2 _ _ fact1208 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact1227 : T1Space unitInterval :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1228 : Nonempty unitInterval := by
  have h2174 : Nonempty unitInterval := inferInstance
  exact h2174
theorem fact1229 : TopologyByExample.HasClosedPoint unitInterval :=
  have _h2175 : Nonempty unitInterval := condition1228
  propLogic0 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (unitInterval)))
theorem fact1230 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic1 _ _ fact1206 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
theorem fact1231 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact1221 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact1232 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact1203 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact1233 : NormalSpace unitInterval :=
  propLogic2 _ _ fact1212 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact1234 : ParacompactSpace unitInterval :=
  propLogic2 _ _ fact1208 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (unitInterval)))
theorem fact1235 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact1202 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact1236 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact1237 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic19 _ _ _ fact1203 fact1205 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact1238 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact1222 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact1239 : ¬(Subsingleton unitInterval) :=
  propLogic1 _ _ fact1201 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact1240 : ¬(TopologyByExample.StronglyConnectedSpace unitInterval) :=
  propLogic33 _ _ _ fact1225 fact1239 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (unitInterval)))
theorem fact1241 : T0Space unitInterval :=
  propLogic0 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact1242 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic1 _ _ fact1236 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact1243 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic12 _ _ _ fact1232 fact1205 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact1244 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic1 _ _ fact1242 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact1245 : T25Space unitInterval :=
  propLogic2 _ _ fact1225 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact1246 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic42 _ _ _ fact1241 fact1244 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact1247 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic17 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1248 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic17 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1249 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic16 _ _ fact440 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1250 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic116 _ _ _ _ _ fact1247 fact1248 fact1249 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1251 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact453 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1252 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact1253 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1252 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact1254 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h2226 : Nonempty TopologyByExample.WarsawCircle := condition889
  propLogic0 _ _ fact1253 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1255 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic100 _ _ _ fact1254 fact896 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1256 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic117 _ _ _ _ _ fact1247 fact1248 fact1251 fact1255 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1257 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact455 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1258 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1259 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact1260 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1259 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1261 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ _ fact1258 fact1260 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1262 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic100 _ _ _ fact1254 fact1261 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1263 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic117 _ _ _ _ _ fact1247 fact1248 fact1257 fact1262 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1264 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic48 _ _ _ fact440 fact461 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1265 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact1266 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact1265 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1267 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic100 _ _ _ fact1254 fact1266 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1268 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic117 _ _ _ _ _ fact1247 fact1248 fact1264 fact1267 («conditional_rule.wedge-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1269 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic91 _ _ _ fact440 fact484 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1270 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic12 _ _ _ fact1269 fact1249 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1271 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact1270 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1272 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact1271 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1273 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic116 _ _ _ _ _ fact1247 fact1248 fact1272 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1274 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic17 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1275 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic97 _ _ fact440 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1276 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact1247 fact1248 fact1275 («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1277 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic99 _ _ _ fact1254 fact903 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1278 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic119 _ _ _ _ _ fact1247 fact1248 fact1277 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1279 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic96 _ _ _ fact440 fact448 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1280 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact1247 fact1248 fact1279 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1281 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic91 _ _ _ fact440 fact480 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1282 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ fact1259 fact1252 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1283 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic101 _ _ _ fact1254 fact1282 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1284 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic120 _ _ _ _ _ fact1247 fact1248 fact1281 fact1283 («conditional_rule.wedge-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1285 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact887 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1286 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic101 _ _ _ fact1254 fact1285 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1287 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic120 _ _ _ _ _ fact1247 fact1248 fact1269 fact1286 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1288 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic91 _ _ _ fact440 fact486 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1289 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic101 _ _ _ fact1254 fact1258 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1290 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic120 _ _ _ _ _ fact1247 fact1248 fact1288 fact1289 («conditional_rule.wedge-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1291 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic97 _ _ fact440 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1292 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact1247 fact1248 fact1291 («conditional_rule.wedge-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1293 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact1291 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1294 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact1247 fact1248 fact1293 («conditional_rule.wedge-t1» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1295 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact1247 fact1248 fact1270 («conditional_rule.wedge-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1296 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact1247 fact1248 fact1271 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared01
