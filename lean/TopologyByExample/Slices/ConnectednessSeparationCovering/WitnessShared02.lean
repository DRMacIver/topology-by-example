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
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ContinuumCube
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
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
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessCone
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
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
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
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
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact3 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h6 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact5 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h11 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact7 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact8 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact9 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact10 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact11 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact12 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact13 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact14 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact15 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic44 _ _ _ fact13 fact14 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact16 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact17 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact18 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic44 _ _ _ fact15 fact17 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact19 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact20 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact21 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact22 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact23 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact24 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact25 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact26 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact27 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h46 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact28 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact29 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact30 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic120 _ _ _ _ _ fact28 fact15 fact29 fact23 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact31 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact32 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact33 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic15 _ _ _ fact0 fact24 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact34 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact35 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact36 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic21 _ _ _ fact26 fact3 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact37 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ _ fact19 fact24 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact38 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact39 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact40 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ _ fact32 fact7 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact41 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ _ fact19 fact31 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact42 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact43 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact44 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact45 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact46 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact47 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact48 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic15 _ _ _ fact44 fact43 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact49 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic15 _ _ _ fact47 fact48 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact50 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic20 _ _ _ fact46 fact49 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact51 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic16 _ _ _ fact44 fact50 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact53 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact54 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact55 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact56 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic121 _ _ _ _ fact46 fact55 fact48 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact57 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact58 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact59 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact60 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ _ fact57 fact59 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact61 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact62 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact63 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact64 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact45 fact63 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact65 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h111 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact66 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact67 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic16 _ _ _ fact55 fact48 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact68 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact69 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic8 _ _ _ fact68 fact43 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact70 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic122 _ _ _ _ fact66 fact67 fact69 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact71 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact72 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact73 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact74 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact75 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic16 _ _ _ fact44 fact50 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact76 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic5 _ _ _ fact42 fact63 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact77 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact78 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7 _ _ _ fact57 fact63 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ _ fact66 fact63 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact80 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact81 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact82 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact83 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact84 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact85 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact86 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact87 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact88 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact89 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact90 : T2Space TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact91 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic44 _ _ _ fact88 fact90 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact92 : T1Space TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact93 : R0Space TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact94 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic44 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact95 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact96 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact97 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact98 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic19 _ _ _ fact95 fact97 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact99 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact100 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact101 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CompleteErdos)))
theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
theorem fact103 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic20 _ _ _ fact95 fact97 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact104 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact105 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact106 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact107 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact85 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact108 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic21 _ _ _ fact85 fact96 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact109 : ¬(Subsingleton TopologyByExample.CompleteErdos) :=
  have _h189 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompleteErdos)))
theorem fact110 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic21 _ _ _ fact101 fact109 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CompleteErdos)))
theorem fact111 : T0Space TopologyByExample.CompleteErdos :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact112 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact113 : T25Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact114 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact115 : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact116 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact117 : CompletelyRegularSpace ℝ :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact118 : RegularSpace ℝ :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact119 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact120 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact121 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact122 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact123 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact118 fact122 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact124 : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ _ fact123 («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact125 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact126 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact127 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact128 : SigmaCompactSpace ℝ :=
  propLogic3 _ _ fact127 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact129 : LindelofSpace ℝ :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact130 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic14 _ _ _ fact126 fact129 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact131 : SecondCountableTopology ℝ :=
  propLogic2 _ _ _ fact126 fact130 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact132 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact133 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact131 fact132 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact134 : SecondCountableTopology (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ _ fact133 («conditional_rule.countable-power-second-countable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact135 : HereditarilyLindelofSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact136 : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic17 _ _ _ fact124 fact135 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact137 : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact138 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h240 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h240
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h240
    exact (not_subsingleton X))
theorem fact139 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact119 fact138 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact140 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h242 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h244 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h244
  have _h243 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h244
    exact (inferInstance))
  propLogic54 _ _ _ fact139 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact141 : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic55 _ _ fact140 («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact142 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact143 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact119 fact138 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact142 fact143 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h255 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h257 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h257
  have _h256 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h257
    exact (inferInstance))
  propLogic54 _ _ _ fact144 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic55 _ _ fact145 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact147 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact148 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact149 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact150 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic100 _ _ _ fact147 fact149 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact151 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact152 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact153 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact154 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact155 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic102 _ _ _ fact152 fact154 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact156 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact157 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic87 _ _ _ fact156 fact153 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact158 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact159 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic59 _ _ fact158 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact160 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact161 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact162 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic59 _ _ fact161 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact163 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact164 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact163 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact165 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact166 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact167 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact168 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact164 fact167 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact169 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact170 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact171 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic8 _ _ _ fact163 fact165 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact172 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact170 fact171 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact173 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic16 _ _ _ fact169 fact172 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact174 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact175 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact176 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact177 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact178 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact179 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic15 _ _ _ fact169 fact165 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact180 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic121 _ _ _ _ fact177 fact178 fact179 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact181 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact182 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic123 _ _ _ _ fact169 fact163 fact165 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact183 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact184 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact170 fact167 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact185 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
theorem fact186 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h321 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact187 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic16 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact188 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact189 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact164 fact183 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact190 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic124 _ _ _ _ fact185 fact164 fact187 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact191 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic14 _ _ _ fact185 fact163 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact192 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic15 _ _ _ fact191 fact183 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact193 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic125 _ _ _ _ fact163 fact187 fact171 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact194 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact195 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic16 _ _ _ fact169 fact172 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact196 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact197 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact181 fact183 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact198 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact199 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact200 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7 _ _ _ fact181 fact188 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact201 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h353 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h353
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h353
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact202 : ¬(AlexandrovDiscrete (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact203 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h356 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h356
  have h357 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h356
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h357
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h356
    let h_infinite := h357
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact204 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact205 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact206 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact207 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact208 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact209 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact210 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact211 : TopologyByExample.CountablyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact212 : TopologyByExample.CountablyMetacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact211 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact213 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic41 _ _ fact203 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact214 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h377 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h377
  have h378 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h377
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h378
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h377
    let h_infinite := h378
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact215 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact216 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact215 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact217 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact218 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact209 fact217 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact219 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact220 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact219 fact213 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact221 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact208 fact202 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact222 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact223 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact204 fact215 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact224 : ParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact225 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact210 fact201 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact226 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact227 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact228 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact219 fact216 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact229 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact228 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact230 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact208 fact217 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact231 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact217 fact226 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact232 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
theorem fact233 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h413 : Nonempty TopologyByExample.Gao.Space := inferInstance
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
theorem fact234 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_biconnected
theorem fact235 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact236 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact237 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact238 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact239 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact240 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact241 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact242 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic9 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact243 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact244 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic10 _ _ _ fact239 fact243 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact245 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact246 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact247 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic10 _ _ _ fact245 fact246 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact248 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact249 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact250 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact251 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact252 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact253 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact252 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact254 : ¬(Subsingleton TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem fact255 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact245 fact254 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact256 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact257 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact258 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact251 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact259 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic16 _ _ _ fact258 fact257 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact260 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact261 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact262 : ¬(ParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact263 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact264 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact265 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact266 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic20 _ _ _ fact265 fact236 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact267 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Gao.Space)))
theorem fact268 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact269 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact251 fact257 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact270 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic16 _ _ _ fact240 fact253 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact271 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact249 fact254 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact272 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact273 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact274 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact275 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
theorem fact276 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact275 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem fact277 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem fact278 : T2Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
theorem fact279 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
theorem fact280 : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc :=
  propLogic18 _ _ _ fact278 fact279 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact281 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
theorem fact282 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact283 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic9 _ _ _ fact279 fact282 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact284 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
theorem fact285 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact286 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
theorem fact287 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
theorem fact288 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
theorem fact289 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact290 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact291 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
theorem fact292 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic50 _ _ _ fact291 fact284 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact293 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
theorem fact294 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact295 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact296 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.countablyMetacompactSpace
theorem fact297 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic50 _ _ _ fact291 fact284 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact298 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact299 : T1Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
theorem fact300 : TopologyByExample.HasClosedPoint TopologyByExample.HalfDisc :=
  have _h516 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HalfDisc)))
theorem fact301 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.locallyArcConnectedSpace
theorem fact302 : LocallyPathConnectedSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact301 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact303 : LocallyConnectedSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact302 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact304 : ¬(ParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact305 : ¬(PerfectlyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact306 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HalfDisc) :=
  propLogic5 _ _ _ fact279 fact282 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact307 : T0Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
theorem fact308 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact295 fact298 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact309 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic8 _ _ _ fact302 fact298 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact310 : ¬(TotallySeparatedSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HalfDisc)))
theorem fact311 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact312 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
theorem fact313 : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.HewittBernsteinTPD.not_subsingleton
theorem fact314 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic10 _ _ _ fact312 fact313 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact315 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact316 : RegularSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.regularSpace
theorem fact317 : T1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact312 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact318 : T0Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact317 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact319 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
theorem fact320 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic11 _ _ _ fact319 fact313 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact321 : ¬(CompletelyRegularSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic19 _ _ _ fact318 fact320 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact322 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic16 _ _ _ fact316 fact321 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact323 : ¬(CompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact322 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact324 : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
theorem fact325 : PreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact319 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact326 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic5 _ _ _ fact325 fact314 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact327 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic9 _ _ _ fact324 fact326 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact328 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact329 : ¬(NormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic9 _ _ _ fact319 fact328 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact330 : ¬(CompletelyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact331 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
theorem fact332 : ¬(DiscreteTopology TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic21 _ _ _ fact325 fact313 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact333 : TopologyByExample.HasClosedPoint TopologyByExample.HewittBernsteinTPD.Space :=
  have _h569 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := inferInstance
  propLogic3 _ _ fact317 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact334 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic9 _ _ _ fact324 fact314 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact335 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact336 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact337 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact338 : ¬(ParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic20 _ _ _ fact316 fact329 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact339 : ¬(PerfectlyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact340 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic7 _ _ _ fact325 fact313 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact341 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic9 _ _ _ fact317 fact340 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact342 : T25Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic14 _ _ _ fact318 fact316 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact343 : T2Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact344 : ¬(TotallySeparatedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact345 : ¬(ZeroDimensionalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic6 _ _ _ fact318 fact344 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact346 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact347 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h600 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h599 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact346 h600
    exact h599
theorem fact348 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact349 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic24 _ _ fact348 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact350 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  have _h603 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact351 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact352 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact353 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic37 _ _ _ fact350 fact352 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact354 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic26 _ _ fact350 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact355 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h613 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h612 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact346 h613
    exact h612
theorem fact356 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact357 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic30 _ _ _ _ fact355 fact347 fact356 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact358 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ _ _ fact350 fact357 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact359 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic31 _ _ _ _ fact347 fact356 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact360 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ _ _ fact350 fact359 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact361 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact362 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact363 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact364 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ _ fact361 fact363 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact365 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ _ _ fact350 fact364 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact366 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic33 _ _ fact350 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact367 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact368 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact369 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact370 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact371 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic27 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact372 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact373 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic33 _ _ fact350 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact374 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic5 _ _ _ fact364 fact351 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact375 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic29 _ _ _ fact350 fact374 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact376 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic31 _ _ _ _ fact347 fact356 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact377 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ _ fact350 fact376 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact378 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogic29 _ _ _ fact350 fact351 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact379 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic31 _ _ _ _ fact347 fact356 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact380 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ _ fact350 fact379 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact381 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact382 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact383 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h658 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  propLogic2 _ _ _ fact381 fact382 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact384 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic26 _ _ fact383 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact385 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic45 _ _ _ fact383 fact381 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact386 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact387 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic42 _ _ _ fact383 fact386 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact388 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact389 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact390 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact389 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact391 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic42 _ _ _ fact383 fact390 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact392 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact393 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact394 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact395 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic45 _ _ _ fact383 fact394 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact396 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact397 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact398 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact399 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic45 _ _ _ fact383 fact398 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact400 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact401 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic46 _ _ _ fact383 fact400 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact402 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic43 _ _ _ fact383 fact389 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact403 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic20 _ _ _ fact401 fact402 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact404 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact405 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact404 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact406 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic27 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact407 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact408 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact409 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic43 _ _ _ fact383 fact408 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact410 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact411 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic46 _ _ _ fact383 fact410 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact412 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact413 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic46 _ _ _ fact383 fact412 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact414 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic33 _ _ fact383 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact415 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic0 _ _ fact414 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact416 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact417 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h719 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h718 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact416 h719
    exact h718
theorem fact418 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact417 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact419 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h721 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact420 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact421 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic42 _ _ _ fact419 fact420 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.LongLine)))
theorem fact422 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact423 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic43 _ _ _ fact419 fact422 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact424 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact425 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact426 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h732 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h731 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact416 h732
    exact h731
theorem fact427 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic45 _ _ _ fact419 fact426 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.LongLine)))
theorem fact428 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact429 : RegularSpace TopologyByExample.LongLine :=
  propLogic44 _ _ _ fact417 fact428 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact430 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic44 _ _ _ fact429 fact428 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact431 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic45 _ _ _ fact419 fact430 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact432 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact433 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact432 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact434 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic45 _ _ _ fact419 fact433 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.LongLine)))
theorem fact435 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact436 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact435 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact437 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact438 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact437 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact439 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic45 _ _ _ fact419 fact438 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact440 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic33 _ _ fact419 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact441 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact440 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact442 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact443 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact444 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic46 _ _ _ fact419 fact443 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact445 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic33 _ _ fact419 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact446 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic8 _ _ _ fact444 fact445 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact447 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic0 _ _ fact446 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact448 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact449 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact426 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact450 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic46 _ _ _ fact419 fact449 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.LongLine)))
theorem fact451 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact436 fact420 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact452 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic43 _ _ _ fact419 fact451 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact453 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic46 _ _ _ fact419 fact429 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.LongLine)))
theorem fact454 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic33 _ _ fact419 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.LongLine)))
theorem fact455 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact456 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic33 _ _ fact419 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.LongLine)))
theorem fact457 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic0 _ _ fact454 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact458 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic33 _ _ fact419 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact459 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact460 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic0 _ _ fact446 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact461 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact462 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact463 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h794 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact464 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact461 fact463 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact465 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact466 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact467 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic126 _ _ _ _ fact465 fact466 fact463 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact468 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic3 _ _ fact461 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact469 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact470 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact471 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact472 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic127 _ _ _ _ fact469 fact465 fact471 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact473 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact472 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact474 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact471 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact475 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact474 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact476 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact465 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact477 : R0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact476 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact478 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact471 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact479 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact477 fact478 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact480 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact481 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact482 : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ _ fact461 fact476 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact483 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact484 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic21 _ _ _ fact481 fact463 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact485 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact486 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact485 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact487 : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h830 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic3 _ _ fact476 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact488 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact489 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact468 fact484 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact490 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact461 fact476 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact491 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact490 fact484 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact492 : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact465 fact479 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact493 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact465 fact464 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact494 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact495 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact462 fact463 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact496 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact481 fact461 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact497 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact476 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact498 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact481 fact463 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact499 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact485 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact500 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact501 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
theorem fact502 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact503 : T2Space TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.t2Space
theorem fact504 : T1Space TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ fact503 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact505 : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact506 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := by
  have h866 : (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
  have h865 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) fact505 h866
  exact h865
theorem fact507 : ¬(Finite TopologyByExample.KnasterRudinBouquet) :=
  propLogic19 _ _ _ fact504 fact506 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact508 : ¬(Subsingleton TopologyByExample.KnasterRudinBouquet) :=
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact509 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ _ fact502 fact508 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact510 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
theorem fact511 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact512 : ¬(SigmaCompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic20 _ _ _ fact503 fact511 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact513 : ¬(CompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact512 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact514 : ¬(PerfectlyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact515 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact514 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact516 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact517 : NormalSpace TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.normalSpace
theorem fact518 : R0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact519 : CompletelyRegularSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic44 _ _ _ fact517 fact518 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact520 : PreconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic4 _ _ fact502 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact521 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact522 : ¬(DiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact523 : T0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact524 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic2 _ _ _ fact519 fact523 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact525 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterRudinBouquet :=
  have _h897 : Nonempty TopologyByExample.KnasterRudinBouquet := inferInstance
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact526 : ¬(IndiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact514 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact527 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ _ fact502 fact522 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact528 : ¬(LocallyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic128 _ _ _ _ _ fact523 fact517 fact501 fact505 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact529 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact530 : ¬(ParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic0 _ _ fact521 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact531 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic14 _ _ _ fact504 fact502 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact532 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic10 _ _ _ fact531 fact508 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact533 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ _ fact520 fact522 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact534 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic9 _ _ _ fact504 fact533 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact535 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic8 _ _ _ fact518 fact526 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact536 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic5 _ _ _ fact517 fact535 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact537 : ¬(TotallySeparatedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact538 : T25Space TopologyByExample.KnasterRudinBouquet :=
  propLogic4 _ _ fact524 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact539 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic7 _ _ _ fact520 fact526 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact540 : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem fact541 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact540 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact542 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact543 : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact542 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact544 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact545 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact544 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem fact546 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact547 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic6 _ _ _ fact546 fact542 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact548 : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact547 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact549 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact550 : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ fact549 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact551 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact542 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact552 : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem fact553 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact554 : T0Space TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact553 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact555 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogic2 _ _ _ fact550 fact554 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact556 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic20 _ _ _ fact553 fact552 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem fact557 : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic19 _ _ _ fact549 fact543 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact558 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact559 : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogic0 _ _ fact542 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact560 : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem fact561 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact562 : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogic44 _ _ _ fact560 fact561 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact563 : T1Space TopologyByExample.MADPsiSpace :=
  propLogic3 _ _ fact560 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact564 : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic13 _ _ _ fact553 fact563 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact565 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic4 _ _ fact564 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact566 : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogic17 _ _ _ fact549 fact554 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact567 : T25Space TopologyByExample.MADPsiSpace :=
  propLogic14 _ _ _ fact554 fact562 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact568 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact569 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact570 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact571 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact570 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact572 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact573 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h974 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h973 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic3 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact572 h974
    exact h973
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact574 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h978 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h977 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact572 h978
    exact h977
theorem fact575 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact576 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic44 _ _ _ fact574 fact575 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact577 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic44 _ _ _ fact576 fact575 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact578 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact579 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact578 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact580 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact581 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact580 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact582 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact570 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact583 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact568 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact584 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact585 : T0Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact584 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact586 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ _ fact577 fact585 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact587 : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact569 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact588 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic20 _ _ _ fact584 fact582 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact589 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact590 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact584 fact589 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact591 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic20 _ _ _ fact590 fact582 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact592 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic15 _ _ _ fact574 fact588 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact593 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact573 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact594 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact579 fact568 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact595 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic6 _ _ _ fact577 fact587 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact596 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact583 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact597 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact590 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact598 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic68 _ _ _ _ fact574 fact590 fact575 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact599 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic17 _ _ _ fact598 fact585 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact600 : T25Space TopologyByExample.OmegaOne :=
  propLogic14 _ _ _ fact585 fact576 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact601 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_biconnectedSpace
theorem fact602 : ¬(CompactSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_compactSpace
theorem fact603 : CountablyCompactSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.countablyCompactSpace
theorem fact604 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic8 _ _ _ fact603 fact602 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact605 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact604 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact606 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact605 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact607 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.ultraconnectedSpace
theorem fact608 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic3 _ _ fact607 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact609 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact602 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact610 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic10 _ _ _ fact608 fact609 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact611 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic3 _ _ fact607 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact612 : PreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic3 _ _ fact611 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact613 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic4 _ _ fact603 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact614 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic3 _ _ fact613 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact615 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_locallyConnectedSpace
theorem fact616 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact615 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact617 : ¬(Subsingleton TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact601 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact618 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic11 _ _ _ fact608 fact617 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact619 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic15 _ _ _ fact607 fact602 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact620 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact621 : ¬(R0Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic15 _ _ _ fact607 fact609 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact622 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic1 _ _ fact621 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact623 : ¬(RegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact621 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact624 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.scatteredSpace
theorem fact625 : T0Space TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.t0Space
theorem fact626 : ¬(T1Space TopologyByExample.OmegaOneTailOmegaOne) :=
  have _h1060 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.nonempty
  propLogic0 _ _ fact619 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact627 : ¬(T2Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact626 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact628 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact626 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact629 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic6 _ _ _ fact611 fact617 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact630 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact618 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact631 : ¬(T25Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact627 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact632 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic0 _ _ fact610 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact633 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem fact634 : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_hasIsolatedPoint
theorem fact635 : ¬(Subsingleton (OnePoint ℚ)) :=
  have _h1076 : Nonempty (OnePoint ℚ) := inferInstance
  propLogic0 _ _ fact634 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (OnePoint ℚ)))
theorem fact636 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint ℚ)) :=
  propLogic11 _ _ _ fact633 fact635 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (OnePoint ℚ)))
theorem fact637 : CompactSpace (OnePoint ℚ) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact638 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact639 : ¬(TopologicalSpace.MetrizableSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact638 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact640 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact639 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint ℚ)))
theorem fact641 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact642 : T2Space ℚ :=
  propLogic4 _ _ fact641 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact643 : T1Space ℚ :=
  propLogic3 _ _ fact642 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact644 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact645 : ¬(NormalSpace (OnePoint ℚ)) :=
  propLogic53 _ _ _ _ fact643 fact644 («conditional_rule.one-point-compactification-normal» (X := (ℚ)))
theorem fact646 : ¬(CompletelyNormalSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint ℚ)))
theorem fact647 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic53 _ _ _ _ fact643 fact644 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
theorem fact648 : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) := TopologyByExample.OpcRationals.stronglyConnectedSpace
theorem fact649 : PreconnectedSpace (OnePoint ℚ) :=
  propLogic3 _ _ fact648 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (OnePoint ℚ)))
theorem fact650 : T1Space (OnePoint ℚ) :=
  propLogic24 _ _ fact643 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact651 : TopologyByExample.MetacompactSpace (OnePoint ℚ) :=
  propLogic2 _ _ _ fact633 fact650 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (OnePoint ℚ)))
theorem fact652 : TopologyByExample.CountablyMetacompactSpace (OnePoint ℚ) :=
  propLogic3 _ _ fact651 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (OnePoint ℚ)))
theorem fact653 : ¬(CompactSpace ℚ) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact654 : ¬(DiscreteTopology (OnePoint ℚ)) :=
  propLogic52 _ _ fact653 («conditional_rule.one-point-compactification-not-discrete» (X := (ℚ)))
theorem fact655 : ¬(T25Space (OnePoint ℚ)) :=
  propLogic81 _ _ _ fact644 («conditional_rule.one-point-compactification-urysohn» (X := (ℚ)))
theorem fact656 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (OnePoint ℚ)))
theorem fact657 : TopologyByExample.HasClosedPoint (OnePoint ℚ) :=
  have _h1112 : Nonempty (OnePoint ℚ) := inferInstance
  propLogic3 _ _ fact650 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint ℚ)))
theorem fact658 : Countable ℚ := inferInstance
theorem fact659 : ParacompactSpace ℚ :=
  propLogic4 _ _ fact641 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact660 : NormalSpace ℚ :=
  propLogic44 _ _ _ fact659 fact642 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact661 : RegularSpace ℚ :=
  propLogic4 _ _ fact641 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact662 : R0Space ℚ :=
  propLogic3 _ _ fact661 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact663 : CompletelyRegularSpace ℚ :=
  propLogic44 _ _ _ fact660 fact662 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact664 : ZeroDimensionalSpace ℚ :=
  propLogic14 _ _ _ fact658 fact663 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact665 : T0Space ℚ :=
  propLogic3 _ _ fact643 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact666 : TotallySeparatedSpace ℚ :=
  propLogic17 _ _ _ fact664 fact665 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact667 : TotallyDisconnectedSpace ℚ :=
  propLogic3 _ _ fact666 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact668 : TopologyByExample.HasDispersionPoint (OnePoint ℚ) :=
  propLogic114 _ _ _ fact649 fact667 («conditional_rule.one-point-compactification-dispersion-point» (X := (ℚ)))
theorem fact669 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic3 _ _ fact658 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact670 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact671 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic6 _ _ _ fact669 fact670 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact672 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic15 _ _ _ fact642 fact671 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact673 : ¬(LocallyPathConnectedSpace (OnePoint ℚ)) :=
  propLogic34 _ _ fact672 («conditional_rule.one-point-compactification-locally-path-connected» (X := (ℚ)))
theorem fact674 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact673 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint ℚ)))
theorem fact675 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic19 _ _ _ fact664 fact672 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact676 : ¬(LocallyConnectedSpace (OnePoint ℚ)) :=
  propLogic34 _ _ fact675 («conditional_rule.one-point-compactification-locally-connected» (X := (ℚ)))
theorem fact677 : ParacompactSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact637 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint ℚ)))
theorem fact678 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact645 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (OnePoint ℚ)))
theorem fact679 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint ℚ)) :=
  propLogic125 _ _ _ _ fact668 fact673 fact678 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (OnePoint ℚ)) (h3 := h3))
theorem fact680 : ¬(PerfectlyNormalSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact646 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (OnePoint ℚ)))
theorem fact681 : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_semiregularSpace
theorem fact682 : ¬(RegularSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact681 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (OnePoint ℚ)))
theorem fact683 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact684 : ¬(Subsingleton ℚ) :=
  have _h1163 : Nonempty ℚ := inferInstance
  propLogic0 _ _ fact683 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact685 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic12 _ _ _ fact683 fact684 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (ℚ)) (h2 := h2))
theorem fact686 : ¬(TopologyByExample.ScatteredSpace (OnePoint ℚ)) :=
  propLogic55 _ _ fact685 («conditional_rule.one-point-compactification-scattered» (X := (ℚ)))
theorem fact687 : T0Space (OnePoint ℚ) :=
  propLogic24 _ _ fact665 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact688 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic129 _ _ _ fact644 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact689 : ¬(TotallyDisconnectedSpace (OnePoint ℚ)) :=
  propLogic7 _ _ _ fact649 fact654 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint ℚ)))
theorem fact690 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ) :=
  propLogic13 _ _ _ fact633 fact650 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℚ)))
theorem fact691 : ¬(TotallySeparatedSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact688 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (OnePoint ℚ)))
theorem fact692 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact647 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
theorem fact693 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact694 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  have _h1180 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  propLogic103 _ _ fact693 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact695 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact696 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1185 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact697 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact698 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ fact697 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact699 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1190 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact700 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact701 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact700 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))))
theorem fact702 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1197 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact703 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1200 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
theorem fact704 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact705 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact706 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic61 _ _ _ fact705 fact694 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact707 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact705 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact708 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact707 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact709 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic51 _ _ fact708 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact710 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic51 _ _ fact707 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact711 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1215 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact712 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact713 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact714 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1222 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact715 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1225 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact716 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact717 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact718 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact719 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic94 _ _ _ _ fact716 fact717 fact718 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact720 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic59 _ _ fact719 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact721 : T1Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact717 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact722 : T0Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact721 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact723 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic51 _ _ fact722 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact724 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1238 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact725 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1241 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact726 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1244 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact727 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1247 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact728 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1250 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact729 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1253 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact730 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1256 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact731 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic56 _ _ _ fact114 fact145 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact732 : CompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact733 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1264 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1264
  have h1266 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1266
  have h1265 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1266
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1265
  have _h1263 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact734 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact735 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1271 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1270 : CompletelyNormalSpace ℝ := propLogic3 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact734 h1271
    exact h1270
theorem fact736 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have h1273 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1273
  have _h1272 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1273
    exact (inferInstance))
  propLogic25 _ _ _ fact119 fact735 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact737 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ _ fact736 («conditional_rule.open-extension-completely-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact738 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1278 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1278
  have h1280 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1280
  have h1279 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1280
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1279
  have _h1277 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact739 : PreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact740 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact741 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact740 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))))
theorem fact742 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1290 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1290
  have h1292 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1292
  have h1291 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1292
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1291
  have _h1289 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact743 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1296 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1296
  have h1298 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1298
  have h1297 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1298
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1297
  have _h1295 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact744 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact745 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact746 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact745 fact143 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact747 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1308 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1310 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1310
  have _h1309 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1310
    exact (inferInstance))
  propLogic54 _ _ _ fact746 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact748 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic60 _ _ fact747 («conditional_rule.open-extension-dispersion-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact749 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact750 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic101 _ _ _ fact749 fact731 («conditional_rule.open-extension-locally-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact751 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact752 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact751 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact753 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact142 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact754 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact752 fact753 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact755 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ _ fact754 («conditional_rule.open-extension-locally-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact756 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic4 _ _ fact749 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact757 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ _ fact756 («conditional_rule.open-extension-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact758 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1329 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1329
  have h1331 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1331
  have h1330 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1331
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1330
  have _h1328 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact759 : NormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact760 : ParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact761 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact762 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1341 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1341
  have h1343 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1343
  have h1342 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1343
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1342
  have _h1340 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact763 : ¬(RegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1347 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1347
  have h1349 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1349
  have h1348 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1349
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1348
  have _h1346 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact764 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact765 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1355 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h1357 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1357
  have _h1356 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1357
    exact (inferInstance))
  propLogic54 _ _ _ fact764 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact766 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic55 _ _ fact765 («conditional_rule.open-extension-scattered» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact767 : ¬(T0Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic55 _ _ fact140 («conditional_rule.open-extension-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact768 : ¬(T1Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1364 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1364
  have h1366 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1366
  have h1365 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1366
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1365
  have _h1363 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact769 : ¬(T2Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1370 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1370
  have h1372 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1372
  have h1371 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1372
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1371
  have _h1369 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact770 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1376 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1376
  have h1378 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1378
  have h1377 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1378
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1377
  have _h1375 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact771 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1382 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1382
  have h1384 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1384
  have h1383 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1384
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1383
  have _h1381 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact772 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1388 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1388
  have h1390 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1390
  have h1389 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1390
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1389
  have _h1387 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-separated» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact773 : ¬(T25Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1394 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1394
  have h1396 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1396
  have h1395 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1396
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1395
  have _h1393 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-urysohn» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact774 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have h1400 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h1400
  have h1402 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1402
  have h1401 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1402
    exact (inferInstance))
  let : Nonempty (WithTopology Bool ⊤) := h1401
  have _h1399 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact775 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact776 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic51 _ _ fact775 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact777 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1409 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact778 : ¬(Subsingleton (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic0 _ _ fact777 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact779 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic9 _ _ _ fact776 fact778 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact780 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact781 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1416 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact782 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact783 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact784 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic59 _ _ fact783 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact785 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1423 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact786 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact787 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact788 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic3 _ _ fact787 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact789 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1432 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact790 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact791 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact792 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact793 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic5 _ _ _ fact791 fact792 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact794 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact795 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic104 _ _ _ fact794 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact796 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact797 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic51 _ _ fact796 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact798 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic59 _ _ fact793 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact799 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1447 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact800 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact801 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact802 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact803 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1456 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact804 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1459 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact805 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact806 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact807 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic51 _ _ fact806 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact808 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1468 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact809 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1471 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact810 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1474 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact811 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1477 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact812 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1480 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact813 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1483 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact814 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1486 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact815 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact816 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact815 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact817 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem fact818 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1493 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact819 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ _ fact816 fact818 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact820 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic56 _ _ _ fact815 fact819 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact821 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact822 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact821 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact823 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact824 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact823 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact825 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic24 _ _ fact824 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact826 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact827 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact828 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact829 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact828 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact830 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact831 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic1 _ _ fact830 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact832 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ _ fact829 fact831 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact833 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic60 _ _ fact832 («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact834 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic55 _ _ fact830 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact835 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact836 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact837 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact838 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact837 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact839 : T0Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact840 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic24 _ _ fact839 («conditional_rule.open-extension-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact841 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact842 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact843 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact842 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact844 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic20 _ _ _ fact841 fact843 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact845 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact844 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact846 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic55 _ _ fact845 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact847 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact848 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact847 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact849 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic34 _ _ fact848 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact850 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact849 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact851 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact850 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact852 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic34 _ _ fact847 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact853 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact854 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact841 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact855 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact854 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact856 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic44 _ _ _ fact853 fact855 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact857 : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic3 _ _ fact856 (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact858 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic27 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact859 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic34 _ _ fact842 («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact860 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic52 _ _ fact845 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact861 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact862 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ fact854 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact863 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ _ fact856 fact862 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact864 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact863 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact865 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic27 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact866 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact867 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic3 _ _ fact866 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact868 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic15 _ _ _ fact867 fact861 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact869 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact868 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact870 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact871 : LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic130 _ _ fact870 («conditional_rule.pathless-cone-locally-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact872 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact842 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact873 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic52 _ _ fact872 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact874 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact875 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic55 _ _ fact874 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact876 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact872 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact877 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic15 _ _ _ fact854 fact876 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact878 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic16 _ _ _ fact853 fact877 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact879 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic34 _ _ fact878 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact880 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ fact856 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact881 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact880 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact882 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic0 _ _ fact879 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact883 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic131 _ _ _ _ fact858 fact871 fact882 (fun _ _ _ ↦ «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact884 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact862 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact885 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact854 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact886 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic3 _ _ fact841 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact887 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic7 _ _ _ fact858 fact861 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact888 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic0 _ _ fact887 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact889 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic4 _ _ fact863 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact890 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic62 _ _ fact889 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact891 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic7 _ _ _ fact871 fact849 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact892 : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space := TopologyByExample.RoyLattice.hasDispersionPoint
theorem fact893 : TopologyByExample.BiconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact892 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact894 : Countable TopologyByExample.RoyLattice.Space := inferInstance
theorem fact895 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_hasIsolatedPoint
theorem fact896 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RoyLattice.Space) :=
  propLogic132 _ _ _ fact895 fact892 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (TopologyByExample.RoyLattice.Space)) (h2 := h2))
theorem fact897 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic9 _ _ _ fact894 fact896 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact898 : SigmaCompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact899 : T25Space TopologyByExample.RoyLattice.Space := inferInstance
theorem fact900 : T2Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact899 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact901 : ¬(Subsingleton TopologyByExample.RoyLattice.Space) :=
  have _h1634 : Nonempty TopologyByExample.RoyLattice.Space := inferInstance
  propLogic0 _ _ fact895 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact902 : ¬(NormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic133 _ _ _ _ _ fact898 fact900 fact893 fact901 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact903 : ¬(CompletelyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact902 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact904 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_semiregular
theorem fact905 : ¬(RegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact906 : ¬(CompletelyRegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact905 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact907 : PreconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic4 _ _ fact893 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact908 : TopologyByExample.MetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic44 _ _ _ fact898 fact900 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact909 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact908 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact910 : ¬(DiscreteTopology TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact896 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact911 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic13 _ _ _ fact907 fact894 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact912 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RoyLattice.Space) :=
  propLogic11 _ _ _ fact911 fact901 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact913 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact905 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact914 : ¬(ParacompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogic20 _ _ _ fact900 fact902 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact915 : ¬(PerfectlyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic0 _ _ fact903 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact916 : T1Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact900 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact917 : T0Space TopologyByExample.RoyLattice.Space :=
  propLogic3 _ _ fact916 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact918 : ¬(TotallyDisconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7 _ _ _ fact907 fact910 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact919 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic13 _ _ _ fact893 fact900 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact920 : ¬(TotallySeparatedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic0 _ _ fact918 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact921 : ¬(ZeroDimensionalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic0 _ _ fact906 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact922 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact923 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact924 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact925 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic13 _ _ _ fact923 fact924 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact926 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic18 _ _ _ fact922 fact925 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact927 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact928 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact927 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact929 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic20 _ _ _ fact922 fact928 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact930 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact929 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact931 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact932 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact931 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact933 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact932 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact934 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact933 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact935 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact936 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact922 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
theorem fact937 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact938 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic44 _ _ _ fact935 fact937 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact939 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact927 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact940 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact933 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact941 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact942 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ _ fact938 fact941 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
theorem fact943 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h1703 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact944 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact924 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact945 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic134 _ _ _ _ _ fact941 fact935 fact944 fact931 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact946 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact932 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact947 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic18 _ _ _ fact922 fact924 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact948 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact939 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact949 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ fact938 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact950 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic16 _ _ _ fact947 fact940 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact951 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic8 _ _ _ fact937 fact946 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact952 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ _ fact935 fact951 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact953 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ _ fact923 fact940 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact954 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic8 _ _ _ fact924 fact940 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact955 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact953 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact956 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact957 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic7 _ _ _ fact944 fact932 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact958 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact959 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact960 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic19 _ _ _ fact958 fact959 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact961 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact962 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic0 _ _ fact961 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact963 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact962 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact964 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact963 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact965 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact966 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact967 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact966 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact968 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic44 _ _ _ fact965 fact967 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact969 : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinDowker.Space := inferInstance
theorem fact970 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact971 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact970 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact972 : ¬(Subsingleton TopologyByExample.RudinDowker.Space) :=
  propLogic0 _ _ fact971 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact973 : ¬(PreconnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic126 _ _ _ _ fact966 fact969 fact972 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact974 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact975 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic10 _ _ _ fact965 fact974 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact976 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact966 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact977 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ _ fact968 fact976 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact978 : TopologyByExample.HasClosedPoint TopologyByExample.RudinDowker.Space :=
  have _h1760 : Nonempty TopologyByExample.RudinDowker.Space := inferInstance
  propLogic3 _ _ fact966 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact979 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact980 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic2 _ _ _ fact979 fact966 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact981 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact980 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact982 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic15 _ _ _ fact981 fact971 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact983 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact982 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact984 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact968 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact985 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic13 _ _ _ fact979 fact984 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact986 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic19 _ _ _ fact985 fact962 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact987 : ¬(ParacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic0 _ _ fact974 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact988 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic0 _ _ fact973 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact989 : TotallySeparatedSpace TopologyByExample.RudinDowker.Space :=
  propLogic14 _ _ _ fact979 fact977 (fun _ _ ↦ «conditional_rule.p-space-functionally-hausdorff-totally-separated» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact990 : TotallyDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact991 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact992 : Finite Prop := inferInstance
theorem fact993 : T0Space Prop := inferInstance
theorem fact994 : TopologyByExample.ScatteredSpace Prop :=
  propLogic2 _ _ _ fact992 fact993 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact995 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact996 : ¬(T2Space Prop) :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact997 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic1 _ _ fact996 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact998 : ¬(DiscreteTopology Prop) :=
  propLogic1 _ _ fact997 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
theorem fact999 : ¬(Subsingleton Prop) :=
  propLogic0 _ _ fact998 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Prop)))
theorem fact1000 : ¬(TopologyByExample.ArcConnectedSpace Prop) :=
  propLogic9 _ _ _ fact994 fact999 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Prop)))
theorem fact1001 : CompactSpace Prop :=
  propLogic3 _ _ fact992 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1002 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace Prop) :=
  propLogic1 _ _ fact997 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (Prop)))
theorem fact1003 : CompletelyNormalSpace Prop := inferInstance
theorem fact1004 : ¬(R0Space Prop) :=
  propLogic9 _ _ _ fact993 fact995 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1005 : ¬(RegularSpace Prop) :=
  propLogic0 _ _ fact1004 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1006 : ¬(CompletelyRegularSpace Prop) :=
  propLogic1 _ _ fact1005 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1007 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1008 : PreconnectedSpace Prop :=
  propLogic3 _ _ fact1007 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1009 : NormalSpace Prop :=
  propLogic4 _ _ fact1003 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1010 : TopologyByExample.HasDispersionPoint Prop := TopologyByExample.DispersionExamples.sierpinski_dispersion
theorem fact1011 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1012 : LocallyConnectedSpace Prop :=
  propLogic3 _ _ fact1011 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1013 : TopologyByExample.CountablyMetacompactSpace Prop :=
  propLogic135 _ _ _ _ _ fact993 fact1009 fact1010 fact1012 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (Prop)))
theorem fact1014 : ¬(T25Space Prop) :=
  propLogic0 _ _ fact996 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1015 : ¬(TopologyByExample.FunctionallyHausdorffSpace Prop) :=
  propLogic1 _ _ fact1014 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Prop)))
theorem fact1016 : TopologyByExample.HasClosedPoint Prop :=
  have _h1821 : Nonempty Prop := inferInstance
  propLogic2 _ _ _ fact1001 fact993 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Prop)))
theorem fact1017 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
theorem fact1018 : ¬(TopologyByExample.LocallyArcConnectedSpace Prop) :=
  propLogic20 _ _ _ fact994 fact998 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Prop)))
theorem fact1019 : ParacompactSpace Prop :=
  propLogic4 _ _ fact1001 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Prop)))
theorem fact1020 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic1 _ _ fact1004 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1021 : TopologyByExample.StronglyConnectedSpace Prop :=
  propLogic4 _ _ fact1017 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Prop)))
theorem fact1022 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1023 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Prop) :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Prop)))
theorem fact1024 : ¬(TotallySeparatedSpace Prop) :=
  propLogic0 _ _ fact996 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1025 : TopologyByExample.UltraconnectedSpace Prop :=
  propLogic13 _ _ _ fact1009 fact1021 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Prop)))
theorem fact1026 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic6 _ _ _ fact993 fact1024 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1027 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact1028 : T2Space TopologyByExample.SolomonScattered :=
  propLogic3 _ _ fact1027 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact1029 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact1030 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic19 _ _ _ fact1028 fact1029 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1031 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact1032 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact1033 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact1031 fact1032 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1034 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1033 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact1035 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1029 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1036 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact1037 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact1038 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic0 _ _ fact1037 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1039 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1032 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1040 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic3 _ _ fact1027 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact1041 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic20 _ _ _ fact1031 fact1039 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1042 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic3 _ _ fact1027 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1043 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic20 _ _ _ fact1042 fact1039 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1044 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic0 _ _ fact1043 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1045 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic0 _ _ fact1038 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1046 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic0 _ _ fact1035 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1047 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact1036 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact1048 : T0Space TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact1031 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact1049 : T1Space TopologyByExample.SolomonScattered :=
  propLogic3 _ _ fact1028 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact1050 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact1042 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1051 : T25Space TopologyByExample.SolomonScattered :=
  propLogic4 _ _ fact1027 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact1052 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic110 _ _ _ fact571 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1053 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact1054 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact1053 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1055 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1056 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1057 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic44 _ _ _ fact1055 fact1056 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1058 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact1059 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact1058 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1060 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact1059 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1061 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic44 _ _ _ fact1057 fact1060 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1062 : CompletelyRegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1061 fact577 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1063 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1064 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact1063 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1065 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact1064 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1066 : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1065 fact581 («conditional_rule.sum-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1067 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1068 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact1067 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1069 : TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1068 fact586 («conditional_rule.sum-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1070 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic110 _ _ _ fact570 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1071 : NormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1057 fact593 («conditional_rule.sum-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1072 : ¬(ParacompactSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic110 _ _ _ fact594 («conditional_rule.sum-paracompact» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1073 : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic110 _ _ _ fact569 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1074 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1075 : RegularSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1074 fact576 («conditional_rule.sum-regular» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1076 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic3 _ _ fact1059 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1077 : T0Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1076 fact585 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1078 : T1Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1059 fact589 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1079 : T2Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1056 fact574 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1080 : TotallyDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1058 fact590 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1081 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic4 _ _ fact1058 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1082 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1081 fact597 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1083 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact1084 : ¬(TotallySeparatedSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic113 _ _ _ fact1083 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1085 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic14 _ _ _ fact1076 fact1074 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1086 : T25Space ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne)) :=
  propLogic136 _ _ _ fact1085 fact600 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1087 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic6 _ _ _ fact1076 fact1083 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact1088 : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosNormExtension) ⊕ (TopologyByExample.OmegaOne))) :=
  propLogic113 _ _ _ fact1087 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosNormExtension)) (Y := (TopologyByExample.OmegaOne)))
theorem fact1089 : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogic34 _ _ fact547 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1090 : ¬(CompletelyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic113 _ _ _ fact1089 («conditional_rule.sum-completely-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1091 : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic31 _ _ _ _ fact560 fact561 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1092 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1093 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic3 _ _ fact1092 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1094 : CompletelyRegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1091 fact1093 («conditional_rule.sum-completely-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1095 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact1096 : ¬(TopologyByExample.CountablyMetacompactSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic110 _ _ _ fact1095 («conditional_rule.sum-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1097 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic24 _ _ fact554 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1098 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2 _ _ _ fact1091 fact1097 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1099 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1100 : T0Space TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact1099 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact1101 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic2 _ _ _ fact1093 fact1100 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact1102 : TopologyByExample.FunctionallyHausdorffSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1098 fact1101 («conditional_rule.sum-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1103 : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic31 _ _ _ _ fact560 fact561 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1104 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact1105 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact1104 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact1106 : NormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1103 fact1105 («conditional_rule.sum-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1107 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic0 _ _ fact1095 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1108 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic0 _ _ fact1107 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact1109 : ¬(PerfectlyNormalSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space))) :=
  propLogic110 _ _ _ fact1108 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1110 : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic31 _ _ _ _ fact560 fact561 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1111 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact1112 : RegularSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1110 fact1111 («conditional_rule.sum-regular» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1113 : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic24 _ _ fact553 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1114 : TopologyByExample.ScatteredSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1113 fact1099 («conditional_rule.sum-scattered» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1115 : T0Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1097 fact1100 («conditional_rule.sum-t0» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1116 : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic24 _ _ fact563 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1117 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact1118 : T1Space TopologyByExample.Balogh.Space :=
  propLogic3 _ _ fact1117 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact1119 : T1Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1116 fact1118 («conditional_rule.sum-t1» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1120 : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic85 _ _ _ fact560 fact561 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1121 : T2Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1120 fact1117 («conditional_rule.sum-t2» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1122 : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic13 _ _ _ fact1113 fact1116 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1123 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic13 _ _ _ fact1099 fact1118 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1124 : TotallyDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1122 fact1123 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1125 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4 _ _ fact1122 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1126 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact1123 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact1127 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1125 fact1126 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1128 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic97 _ _ _ fact549 fact561 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1129 : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic17 _ _ _ fact1128 fact1097 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact1130 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic17 _ _ _ fact1092 fact1100 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact1131 : TotallySeparatedSpace ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1129 fact1130 («conditional_rule.sum-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1132 : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic87 _ _ _ fact560 fact561 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem fact1133 : T25Space TopologyByExample.Balogh.Space :=
  propLogic4 _ _ fact1130 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact1134 : T25Space ((OnePoint (TopologyByExample.MADPsiSpace)) ⊕ (TopologyByExample.Balogh.Space)) :=
  propLogic136 _ _ _ fact1132 fact1133 («conditional_rule.sum-urysohn» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (Y := (TopologyByExample.Balogh.Space)))
theorem fact1135 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  have _h2030 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  propLogic58 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1136 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  have _h2033 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1137 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1138 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic3 _ _ fact1137 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1139 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic64 _ _ fact398 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1140 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic52 _ _ fact408 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.IntegerBroom)))
theorem fact1141 : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic51 _ _ fact412 («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1142 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  have _h2046 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  propLogic58 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1143 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic0 _ _ fact1135 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1144 : T0Space (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic64 _ _ fact382 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact1145 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact1146 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic0 _ _ fact386 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1147 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic47 _ _ _ _ fact1145 fact410 fact1146 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1148 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic137 _ _ fact1147 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact1149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic0 _ _ fact1148 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1150 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact1151 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic52 _ _ fact1150 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1152 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact1153 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic52 _ _ fact1152 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1154 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact1155 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact1154 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1156 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic137 _ _ fact1155 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1157 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1158 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic3 _ _ fact1157 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))))
theorem fact1159 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact1160 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic4 _ _ fact1159 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1161 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact1160 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1162 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic64 _ _ fact1161 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1163 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1164 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact1165 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic4 _ _ fact1164 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1166 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact1167 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic52 _ _ fact1166 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1168 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact1169 : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact1168 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1170 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic92 _ _ _ fact1169 fact1160 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1171 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic8 _ _ _ fact1159 fact1150 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1172 : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic59 _ _ fact1171 («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1173 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic0 _ _ fact1152 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1174 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic59 _ _ fact1173 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1175 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic52 _ _ fact1154 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1176 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1177 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1176 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1178 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2102 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  propLogic3 _ _ fact1177 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1179 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact1180 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact1179 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1181 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h2107 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  propLogic3 _ _ fact1180 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1182 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1183 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1182 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1184 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1185 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic18 _ _ _ fact1176 fact1184 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1186 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic69 _ _ _ _ fact1183 fact1185 fact1176 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1187 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact1188 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic18 _ _ _ fact1179 fact1187 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1189 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic73 _ _ _ _ _ fact1178 fact1181 fact1186 fact1188 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1190 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic3 _ _ fact1187 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1191 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic3 _ _ fact1184 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1192 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem fact1193 : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic19 _ _ _ fact1176 fact1192 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1194 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic93 _ _ _ _ fact1177 fact1191 fact1193 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1195 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogic0 _ _ fact1194 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1196 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  have _h2129 : Nontrivial TopologyByExample.HewittCondensedComb := inferInstance
  propLogic138 _ _ _ _ _ _ fact1178 fact1181 fact1183 fact1190 fact1195 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1197 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic73 _ _ _ _ _ fact1178 fact1181 fact1183 fact1190 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1198 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1199 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic139 _ _ _ _ _ fact1178 fact1181 fact1198 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1200 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic27 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1201 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic0 _ _ fact1196 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))))
theorem fact1202 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact1203 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic140 _ _ _ _ _ fact1178 fact1181 fact1202 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1204 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic0 _ _ fact1202 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact1205 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic140 _ _ _ _ _ fact1178 fact1181 fact1204 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1206 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic13 _ _ _ fact1183 fact1184 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1207 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic74 _ _ _ _ _ fact1178 fact1181 fact1206 fact1187 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1208 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact1209 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact1210 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic74 _ _ _ _ _ fact1178 fact1181 fact1208 fact1209 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1211 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact1212 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic74 _ _ _ _ _ fact1178 fact1181 fact1182 fact1211 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
