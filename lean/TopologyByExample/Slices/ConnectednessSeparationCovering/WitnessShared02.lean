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
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact3 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h6 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact5 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h11 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact7 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact8 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact9 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact10 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact11 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact12 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact13 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact14 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact15 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ _ fact13 fact14 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact16 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact17 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact18 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic8 _ _ _ fact15 fact17 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact19 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact20 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact21 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact22 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact23 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic14 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact24 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact25 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact26 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact27 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h46 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact28 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact29 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact30 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic109 _ _ _ _ _ fact28 fact15 fact29 fact23 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact31 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact32 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact33 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact0 fact24 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact34 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact35 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact36 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic73 _ _ _ fact26 fact3 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact37 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact19 fact24 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact38 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact39 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact40 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact32 fact7 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact41 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact19 fact31 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact42 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem fact43 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem fact44 : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact45 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem fact46 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact47 : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact48 : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic9 _ _ _ fact44 fact43 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact49 : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact47 fact48 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem fact50 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic41 _ _ _ fact46 fact49 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact51 : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogic29 _ _ _ fact44 fact50 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact53 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact54 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact50 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact55 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact56 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic110 _ _ _ _ fact46 fact55 fact48 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact57 : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact58 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact59 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact60 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact57 fact59 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact61 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact62 : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact63 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact64 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogic14 _ _ _ fact45 fact63 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact65 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h111 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact66 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact67 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic29 _ _ _ fact55 fact48 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact68 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact69 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic12 _ _ _ fact68 fact43 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact70 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogic111 _ _ _ _ fact66 fact67 fact69 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem fact71 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem fact72 : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact73 : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact74 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact75 : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogic29 _ _ _ fact44 fact50 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact76 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogic13 _ _ _ fact42 fact63 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact77 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact78 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic11 _ _ _ fact57 fact63 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic52 _ _ _ fact66 fact63 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact80 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact81 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact82 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact83 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact84 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem fact85 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact86 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact87 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic14 _ _ _ fact83 fact86 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact88 : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem fact89 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact90 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic12 _ _ _ fact82 fact84 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact91 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic10 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact92 : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogic29 _ _ _ fact88 fact91 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact93 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact94 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact95 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic6 _ _ fact91 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact96 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact97 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact98 : ¬(CountablyCompactSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact88 fact84 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact99 : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic110 _ _ _ _ fact96 fact97 fact98 (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact100 : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact101 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogic112 _ _ _ _ fact88 fact82 fact84 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact102 : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact103 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogic14 _ _ _ fact89 fact86 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact104 : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
theorem fact105 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h180 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact106 : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic29 _ _ _ fact97 fact98 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact107 : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact108 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact83 fact102 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact109 : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic113 _ _ _ _ fact104 fact83 fact106 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact110 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogic38 _ _ _ fact104 fact82 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact111 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic9 _ _ _ fact110 fact102 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact112 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic54 _ _ _ _ fact82 fact106 fact90 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact113 : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact114 : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogic29 _ _ _ fact88 fact91 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact115 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact116 : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact100 fact102 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact117 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact118 : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact119 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic11 _ _ _ fact100 fact107 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact120 : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
theorem fact121 : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) :=
  propLogic43 _ _ fact120 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1))
theorem fact122 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact123 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact124 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact125 : CompletelyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact126 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact127 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact128 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact129 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact130 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact131 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact132 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic8 _ _ _ fact128 fact131 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact133 : ¬(Countable TopologyByExample.ErdosNormExtension) :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact134 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact135 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact136 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact137 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact138 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact139 : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
theorem fact140 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) :=
  propLogic9 _ _ _ fact139 fact133 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact141 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact142 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact143 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact144 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic38 _ _ _ fact141 fact138 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact145 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic52 _ _ _ fact141 fact143 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact146 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
theorem fact147 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h253 : Nonempty TopologyByExample.Gao.Space := inferInstance
  propLogic6 _ _ fact146 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
theorem fact148 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_biconnected
theorem fact149 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact150 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact151 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact152 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact153 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact154 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact155 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact156 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic10 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact157 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact158 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact153 fact157 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact159 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact160 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact161 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact159 fact160 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact162 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact163 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact164 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact165 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact166 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact167 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact168 : ¬(Subsingleton TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem fact169 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Gao.Space) :=
  propLogic14 _ _ _ fact159 fact168 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact170 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact171 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact172 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact173 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic29 _ _ _ fact172 fact171 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact174 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact175 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact176 : ¬(ParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact177 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact178 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact179 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact180 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic41 _ _ _ fact179 fact150 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact181 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Gao.Space)))
theorem fact182 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact183 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact165 fact171 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact184 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic29 _ _ _ fact154 fact167 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact185 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic52 _ _ _ fact163 fact168 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact186 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact187 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact188 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact189 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
theorem fact190 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem fact191 : T25Space TopologyByExample.HalfDisc :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem fact192 : T2Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
theorem fact193 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
theorem fact194 : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc :=
  propLogic57 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact195 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
theorem fact196 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact197 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic10 _ _ _ fact193 fact196 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact198 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
theorem fact199 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact195 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact200 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
theorem fact201 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
theorem fact202 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact201 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
theorem fact203 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact202 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact204 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact205 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
theorem fact206 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic92 _ _ _ fact205 fact198 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact207 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
theorem fact208 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact202 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact209 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact210 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.countablyMetacompactSpace
theorem fact211 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic92 _ _ _ fact205 fact198 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem fact212 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact203 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact213 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
theorem fact214 : TopologyByExample.HasClosedPoint TopologyByExample.HalfDisc :=
  have _h356 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HalfDisc)))
theorem fact215 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.locallyArcConnectedSpace
theorem fact216 : LocallyPathConnectedSpace TopologyByExample.HalfDisc :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact217 : LocallyConnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact218 : ¬(ParacompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact219 : ¬(PerfectlyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact220 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HalfDisc) :=
  propLogic13 _ _ _ fact193 fact196 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact221 : T0Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
theorem fact222 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic11 _ _ _ fact209 fact212 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic12 _ _ _ fact216 fact212 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact224 : ¬(TotallySeparatedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HalfDisc)))
theorem fact225 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact226 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact227 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact228 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic57 _ _ _ fact226 fact227 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact229 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact230 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact231 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact232 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact233 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic7 _ _ _ fact230 fact232 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact234 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic29 _ _ _ fact229 fact233 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact235 : ¬(CompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact236 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact237 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact236 fact231 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact238 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact239 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact238 fact232 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact240 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact230 fact239 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact241 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact242 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact243 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.countablyMetacompactSpace
theorem fact244 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic11 _ _ _ fact236 fact231 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact245 : ¬(DiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ fact244 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact246 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact247 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic14 _ _ _ fact230 fact246 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact248 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact249 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h409 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact250 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact236 fact231 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact251 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact252 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact253 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ fact252 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact254 : ¬(ParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic41 _ _ _ fact226 fact240 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact255 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact256 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic13 _ _ _ fact228 fact246 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact257 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact258 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic52 _ _ _ fact227 fact246 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact259 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact260 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact261 : T25Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic38 _ _ _ fact257 fact229 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact262 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact263 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact264 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact265 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact266 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic57 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact267 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic102 _ _ _ _ fact263 fact266 fact264 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact268 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact269 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact270 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem fact271 : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic40 _ _ _ fact264 fact270 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact272 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic56 _ _ _ _ fact268 fact269 fact271 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact273 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact274 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact275 : ¬(SigmaCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic41 _ _ _ fact264 fact274 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact276 : ¬(CompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact277 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact278 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact279 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact280 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact281 : TopologyByExample.PseudocompactSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact282 : ¬(CountablyCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact277 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact283 : ¬(∀ s : Set TopologyByExample.HewittCondensedRudinArc, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact268 fact282 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.HewittCondensedRudinArc)) (h2 := h2))
theorem fact284 : ¬(NormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic41 _ _ _ fact281 fact283 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact285 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic6 _ _ fact284 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact286 : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact287 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic14 _ _ _ fact262 fact270 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact288 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic40 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact289 : ¬(DiscreteTopology TopologyByExample.HewittCondensedRudinArc) :=
  propLogic73 _ _ _ fact263 fact270 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact290 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h482 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact291 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact292 : ¬(ParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact293 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ _ fact263 fact265 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact294 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact295 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic11 _ _ _ fact263 fact270 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact296 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic10 _ _ _ fact268 fact295 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact297 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic12 _ _ _ fact265 fact289 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact298 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact299 : T25Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic38 _ _ _ fact286 fact294 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact300 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic52 _ _ _ fact286 fact298 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact301 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact302 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact303 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact302 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact304 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem fact305 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact306 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact307 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact308 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
theorem fact309 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h512 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact310 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact309 fact303 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact311 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact307 fact310 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact312 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact313 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact314 : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic73 _ _ _ fact301 fact313 (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact315 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ _ fact307 fact314 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact316 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact317 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
theorem fact318 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact319 : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact320 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact321 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact322 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic12 _ _ _ fact321 fact318 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact323 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittStarDoubledCircle) :=
  propLogic14 _ _ _ fact308 fact322 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact324 : LocallyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact325 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact326 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact327 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact328 : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic14 _ _ _ fact327 fact319 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact329 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic11 _ _ _ fact316 fact318 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact330 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic10 _ _ _ fact308 fact329 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact331 : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact332 : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic52 _ _ _ fact327 fact331 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact333 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact334 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact335 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic7 _ _ _ fact333 fact334 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact336 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact335 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact337 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact338 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact339 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact340 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact339 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact341 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact342 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact343 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact344 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic13 _ _ _ fact343 fact335 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact345 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact341 fact344 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact346 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact335 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact347 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact342 fact346 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact348 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact349 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact350 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact351 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact342 fact334 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact352 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic40 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact353 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic73 _ _ _ fact343 fact334 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact354 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h584 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact355 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact341 fact335 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact356 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact344 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact357 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact358 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact359 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact360 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact361 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic11 _ _ _ fact343 fact334 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact362 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact349 fact361 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact363 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic38 _ _ _ fact350 fact360 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact364 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact365 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact366 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic52 _ _ _ fact350 fact365 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact367 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact368 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact369 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h610 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  propLogic3 _ _ _ fact367 fact368 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact370 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic26 _ _ fact369 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact371 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic50 _ _ _ fact369 fact367 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact372 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact373 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic48 _ _ _ fact369 fact372 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact374 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact375 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact376 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact377 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic48 _ _ _ fact369 fact376 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact378 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact379 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact378 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact380 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact381 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic50 _ _ _ fact369 fact380 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact382 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact383 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact382 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact384 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact385 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic50 _ _ _ fact369 fact384 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact386 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact387 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic51 _ _ _ fact369 fact386 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact388 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic49 _ _ _ fact369 fact375 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact389 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic41 _ _ _ fact387 fact388 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact390 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact389 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact391 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact392 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic27 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact393 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact394 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact395 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic49 _ _ _ fact369 fact394 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact396 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact378 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact397 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic51 _ _ _ fact369 fact396 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact398 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact399 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic51 _ _ _ fact369 fact398 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact400 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic46 _ _ fact369 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact401 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact402 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact403 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact404 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact405 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact404 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact406 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h675 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact407 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic26 _ _ fact406 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact408 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact409 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact406 fact408 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact410 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact411 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact412 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact406 fact411 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact413 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact414 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact415 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ _ fact413 fact414 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact416 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact406 fact415 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact417 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact418 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact417 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact419 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact406 fact418 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact420 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact421 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact422 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact423 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact406 fact422 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact424 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic46 _ _ fact406 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact425 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact426 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact427 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact428 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic6 _ _ fact427 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact429 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact430 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact431 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic49 _ _ _ fact406 fact430 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact432 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ fact408 fact404 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact433 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic51 _ _ _ fact406 fact432 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact434 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact435 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic51 _ _ _ fact406 fact434 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact436 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic51 _ _ _ fact406 fact413 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact437 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic27 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact438 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact437 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact439 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact437 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact440 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact441 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h742 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h741 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact440 h742
    exact h741
theorem fact442 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact443 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h744 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact444 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic35 _ _ fact443 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact445 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact446 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h750 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h749 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact445 h750
    exact h749
theorem fact447 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact446 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact448 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h752 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic0 _ _ fact447 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact449 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact450 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic87 _ _ _ _ _ fact444 fact448 fact449 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact451 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic45 _ _ _ fact437 fact450 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact452 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact453 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact454 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact453 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact455 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact454 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact456 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic88 _ _ _ _ _ fact444 fact448 fact452 fact455 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact457 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact437 fact456 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact458 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact459 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ _ _ fact444 fact448 fact458 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact460 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic85 _ _ _ fact437 fact459 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact461 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ _ fact457 fact460 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact462 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h774 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h773 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact440 h774
    exact h773
theorem fact463 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact464 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ _ fact462 fact441 fact463 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact465 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h777 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h776 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact445 h777
    exact h776
theorem fact466 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ _ _ fact444 fact448 fact464 fact465 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact467 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact437 fact466 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact468 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact469 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact468 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact470 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact471 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact472 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ fact469 fact471 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact473 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact474 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact473 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact475 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ _ _ fact444 fact448 fact472 fact474 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact476 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact437 fact475 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact477 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact478 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact477 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact479 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact478 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact480 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact479 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact481 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact482 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact481 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact483 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact482 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact484 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact485 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ _ _ fact444 fact448 fact480 fact484 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact486 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic44 _ _ _ fact437 fact485 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact487 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic46 _ _ fact437 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact488 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact487 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact489 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact490 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact489 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact491 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic88 _ _ _ _ _ fact444 fact448 fact490 fact473 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact492 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact437 fact491 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact493 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ _ fact492 fact438 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact494 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact495 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact494 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact496 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact497 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic46 _ _ fact437 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact498 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact499 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ fact498 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact500 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ _ _ fact444 fact448 fact499 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact501 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic85 _ _ _ fact437 fact500 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact502 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact503 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ _ fact441 fact463 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact504 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact465 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact505 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic88 _ _ _ _ _ fact444 fact448 fact503 fact504 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact506 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic47 _ _ _ fact437 fact505 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact507 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic12 _ _ _ fact482 fact449 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact508 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ _ _ fact444 fact448 fact507 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact509 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic85 _ _ _ fact437 fact508 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact510 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic46 _ _ fact437 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact511 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact510 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact512 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic46 _ _ fact437 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact513 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact510 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact514 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic46 _ _ fact437 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact515 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact516 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact517 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact518 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact517 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact519 : ¬(CompactSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact518 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact520 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact521 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact520 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact522 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact521 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact523 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact524 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact525 : T2Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact526 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact527 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact528 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic38 _ _ _ fact526 fact527 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact529 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact530 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact521 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact531 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact532 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic114 _ _ _ _ _ fact525 fact528 fact529 fact531 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact533 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact532 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact534 : Countable TopologyByExample.IrregularLattice :=
  propLogic57 _ _ _ fact526 fact527 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact535 : TopologyByExample.MetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic8 _ _ _ fact528 fact525 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact536 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact537 : LindelofSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact526 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrregularLattice)))
theorem fact538 : ¬(ParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic115 _ _ _ _ fact525 fact527 fact531 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact539 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.IrregularLattice) :=
  propLogic14 _ _ _ fact537 fact538 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact540 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact541 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.IrregularLattice)))
theorem fact542 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic41 _ _ _ fact527 fact540 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact543 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic41 _ _ _ fact529 fact540 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact544 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact529 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact545 : ¬(LocallyPathConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic9 _ _ _ fact544 fact540 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact546 : ¬(PerfectlyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact533 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact547 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact527 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact548 : T1Space TopologyByExample.IrregularLattice :=
  propLogic0 _ _ fact525 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact549 : T25Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact550 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem fact551 : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact552 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem fact553 : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact552 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact554 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem fact555 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic4 _ _ _ fact553 fact554 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact556 : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic57 _ _ _ fact551 fact555 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact557 : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact558 : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h933 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact559 : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact554 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact560 : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact561 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact562 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact563 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact564 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact563 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact565 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic10 _ _ _ fact562 fact564 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact566 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact567 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ fact566 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact568 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ fact567 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact569 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact570 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact571 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact572 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ _ fact570 fact571 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact573 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact574 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic10 _ _ _ fact572 fact573 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact575 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic29 _ _ _ fact569 fact574 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact576 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ fact575 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact577 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ fact576 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact578 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ fact574 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact579 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact562 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact580 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ _ fact572 fact564 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact581 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic40 _ _ _ fact579 fact580 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact582 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact583 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact582 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact584 : ¬(DiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic73 _ _ _ fact570 fact564 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact585 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact586 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact563 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact587 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ fact573 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact588 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact571 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact589 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic41 _ _ _ fact562 fact584 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact590 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact561 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact591 : LocallyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact592 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ _ fact570 fact590 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact593 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact578 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact594 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic52 _ _ _ fact588 fact574 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact595 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact570 fact564 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact596 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ _ fact562 fact595 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact597 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ _ fact590 fact584 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact598 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact595 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact599 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact600 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact570 fact587 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact601 : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact602 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_countablyMetacompactSpace
theorem fact603 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.MixedRay)))
theorem fact604 : ¬(CountablyCompactSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact603 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact605 : ¬(CompactSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact604 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MixedRay)))
theorem fact606 : ¬(T1Space TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_t1Space
theorem fact607 : ¬(T2Space TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact606 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact608 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact607 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact609 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact608 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact610 : CompletelyNormalSpace TopologyByExample.MixedRay := inferInstance
theorem fact611 : T0Space TopologyByExample.MixedRay := inferInstance
theorem fact612 : ¬(R0Space TopologyByExample.MixedRay) :=
  propLogic10 _ _ _ fact611 fact606 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact613 : ¬(RegularSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact612 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.MixedRay)))
theorem fact614 : ¬(CompletelyRegularSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact613 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MixedRay)))
theorem fact615 : TopologyByExample.PathPreconnectedSpace TopologyByExample.MixedRay :=
  propLogic2 _ _ fact601 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact616 : PreconnectedSpace TopologyByExample.MixedRay :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MixedRay)))
theorem fact617 : ¬(DiscreteTopology TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact608 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem fact618 : ¬(T25Space TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact619 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MixedRay) :=
  propLogic6 _ _ fact618 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MixedRay)))
theorem fact620 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay := inferInstance
theorem fact621 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem fact622 : LocallyPathConnectedSpace TopologyByExample.MixedRay :=
  propLogic2 _ _ fact621 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.MixedRay)))
theorem fact623 : LocallyConnectedSpace TopologyByExample.MixedRay :=
  propLogic0 _ _ fact622 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MixedRay)))
theorem fact624 : NormalSpace TopologyByExample.MixedRay :=
  propLogic2 _ _ fact610 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MixedRay)))
theorem fact625 : ¬(ParacompactSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact626 : ¬(PerfectlyNormalSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact627 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MixedRay) :=
  propLogic29 _ _ _ fact621 fact617 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MixedRay)))
theorem fact628 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.MixedRay) :=
  propLogic12 _ _ _ fact620 fact605 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.MixedRay)))
theorem fact629 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MixedRay) :=
  propLogic13 _ _ _ fact624 fact628 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.MixedRay)))
theorem fact630 : ¬(TotallyDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact606 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact631 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact606 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact632 : ¬(TotallySeparatedSpace TopologyByExample.MixedRay) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact633 : ¬(ZeroDimensionalSpace TopologyByExample.MixedRay) :=
  propLogic52 _ _ _ fact611 fact632 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MixedRay)))
theorem fact634 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact635 : Cardinal.mk (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact634 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact636 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1060 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1060
  have h1061 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1060
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1061
  have h1062 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1062
  have h1063 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1063
  have h1064 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1060
    let h_nonempty := h1061
    let h_no_bot := h1062
    let h_countable := h1063
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1060
    let h_nonempty := h1061
    let h_no_bot := h1062
    let h_countable := h1063
    let h_countable_coinitial := h1064
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact637 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact636 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact638 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1067 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1067
  have h1068 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1067
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1068
  have _h1066 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1067
    let h_nonempty := h1068
    exact (inferInstance))
  have h1070 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1070
  have _h1069 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1070
    exact (inferInstance))
  propLogic116 _ _ _ fact637 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact639 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact640 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact641 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1078 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1078
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1078
    exact (not_subsingleton X))
theorem fact642 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact640 fact641 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact643 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact642 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact644 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact639 fact643 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact645 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1083 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1083
  have h1084 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1083
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1084
  have _h1082 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1083
    let h_nonempty := h1084
    exact (inferInstance))
  have h1086 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1086
  have _h1085 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1086
    exact (inferInstance))
  propLogic117 _ _ _ fact644 («conditional_rule.product-completely-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact646 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact647 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact646 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact648 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have h1093 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1093
  have _h1092 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1093
    exact (inferInstance))
  propLogic44 _ _ _ fact640 fact647 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact649 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact646 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact650 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact651 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1103 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1103
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1103
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact652 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic40 _ _ _ fact650 fact651 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact653 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ _ fact649 fact652 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact654 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact653 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact655 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1108 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1108
  have h1109 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1108
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1109
  have _h1107 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1108
    let h_nonempty := h1109
    exact (inferInstance))
  have h1111 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1111
  have _h1110 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1111
    exact (inferInstance))
  propLogic116 _ _ _ fact654 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact656 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact646 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact657 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact656 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact658 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact657 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact659 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact640 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact660 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic3 _ _ _ fact658 fact659 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact661 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1125 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1125
  have h1126 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1125
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1126
  have h1127 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1127
  have h1128 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1128
  have h1129 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1125
    let h_nonempty := h1126
    let h_no_bot := h1127
    let h_countable := h1128
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1125
    let h_nonempty := h1126
    let h_no_bot := h1127
    let h_countable := h1128
    let h_countable_coinitial := h1129
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact662 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1131 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1131
  have _h1130 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1131
    exact (inferInstance))
  propLogic34 _ _ fact661 («conditional_rule.product-countably-metacompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact663 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact664 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic118 _ _ _ fact663 fact651 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact665 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic10 _ _ _ fact664 fact651 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact666 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1139 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1139
  have _h1138 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1139
    exact (inferInstance))
  propLogic34 _ _ fact665 («conditional_rule.product-discrete-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact667 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact640 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact668 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact667 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact669 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact668 fact641 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact670 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1149 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1149
  have h1150 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1149
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1150
  have _h1148 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1149
    let h_nonempty := h1150
    exact (inferInstance))
  have h1152 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1152
  have _h1151 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1152
    exact (inferInstance))
  propLogic117 _ _ _ fact669 («conditional_rule.product-functionally-hausdorff» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact671 : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic52 _ _ _ fact635 fact666 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact672 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact646 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact673 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact672 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact674 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact675 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact674 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact676 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic3 _ _ _ fact673 fact675 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact677 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic3 _ _ _ fact672 fact674 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact678 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact679 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact639 fact641 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact680 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact678 fact679 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact681 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact680 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact682 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1178 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1178
  have h1179 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1178
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1179
  have _h1177 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1178
    let h_nonempty := h1179
    exact (inferInstance))
  have h1181 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1181
  have _h1180 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1181
    exact (inferInstance))
  propLogic117 _ _ _ fact681 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact683 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact647 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact684 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have h1187 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1187
  have _h1186 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1187
    exact (inferInstance))
  propLogic47 _ _ _ fact640 fact683 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact685 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact661 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact686 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact685 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact687 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1195 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1195
  have _h1194 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1195
    exact (inferInstance))
  propLogic34 _ _ fact686 («conditional_rule.product-paracompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact688 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic3 _ _ _ fact657 fact678 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact689 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact685 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact690 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1203 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1203
  have _h1202 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1203
    exact (inferInstance))
  propLogic34 _ _ fact689 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact691 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1207 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1207
  have h1208 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1207
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1208
  have _h1206 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1207
    let h_nonempty := h1208
    exact (inferInstance))
  have h1210 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1210
  have _h1209 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1210
    exact (inferInstance))
  propLogic116 _ _ _ fact653 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact692 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1214 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1214
  have h1215 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1214
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1215
  have _h1213 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1214
    let h_nonempty := h1215
    exact (inferInstance))
  have h1217 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1217
  have _h1216 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1217
    exact (inferInstance))
  propLogic117 _ _ _ fact643 («conditional_rule.product-scattered» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact693 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact649 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact694 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic3 _ _ _ fact693 fact668 (fun _ _ ↦ «conditional_rule.product-strongly-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact695 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact666 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact696 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1227 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1227
  have h1228 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1227
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1228
  have _h1226 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1227
    let h_nonempty := h1228
    exact (inferInstance))
  have h1230 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1230
  have _h1229 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1230
    exact (inferInstance))
  propLogic117 _ _ _ fact642 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact697 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact642 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact698 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1236 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1236
  have h1237 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1236
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1237
  have _h1235 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1236
    let h_nonempty := h1237
    exact (inferInstance))
  have h1239 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1239
  have _h1238 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1239
    exact (inferInstance))
  propLogic117 _ _ _ fact697 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact699 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1243 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1243
  have h1244 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1243
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1244
  have _h1242 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1243
    let h_nonempty := h1244
    exact (inferInstance))
  have h1246 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1246
  have _h1245 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1246
    exact (inferInstance))
  propLogic117 _ _ _ fact680 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact700 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact640 fact641 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact701 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact659 fact700 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact702 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1254 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1254
  have h1255 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1254
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1255
  have _h1253 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1254
    let h_nonempty := h1255
    exact (inferInstance))
  have h1257 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1257
  have _h1256 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1257
    exact (inferInstance))
  propLogic117 _ _ _ fact701 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact703 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact674 fact700 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact704 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1263 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1263
  have h1264 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1263
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1264
  have _h1262 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1263
    let h_nonempty := h1264
    exact (inferInstance))
  have h1266 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1266
  have _h1265 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1266
    exact (inferInstance))
  propLogic117 _ _ _ fact703 («conditional_rule.product-totally-path-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact705 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact680 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact706 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1272 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1272
  have h1273 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1272
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1273
  have _h1271 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1272
    let h_nonempty := h1273
    exact (inferInstance))
  have h1275 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1275
  have _h1274 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1275
    exact (inferInstance))
  propLogic117 _ _ _ fact705 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact707 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact680 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact708 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1281 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1281
  have h1282 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1281
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1282
  have _h1280 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1281
    let h_nonempty := h1282
    exact (inferInstance))
  have h1284 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1284
  have _h1283 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1284
    exact (inferInstance))
  propLogic117 _ _ _ fact707 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact709 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ _ fact673 fact689 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact710 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have h1290 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1290
  have h1291 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1290
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1291
  have _h1289 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1290
    let h_nonempty := h1291
    exact (inferInstance))
  have h1293 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1293
  have _h1292 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1293
    exact (inferInstance))
  propLogic116 _ _ _ fact709 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact711 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact712 : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact711 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact713 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact714 : ¬(Finite ℕ) :=
  have h1301 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1301
  (by
    let X := ℕ
    let h_infinite := h1301
    exact (Infinite.not_finite))
theorem fact715 : ¬(CompactSpace ℕ) :=
  propLogic14 _ _ _ fact713 fact714 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact716 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1304 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1304
  have _h1303 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1304
    exact (inferInstance))
  have h1306 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1306
  have _h1305 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1306
    exact (inferInstance))
  propLogic119 _ _ _ fact715 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact717 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1310 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1310
  have _h1309 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1310
    exact (inferInstance))
  have h1312 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1312
  have _h1311 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1312
    exact (inferInstance))
  propLogic58 _ _ _ fact644 («conditional_rule.product-completely-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact718 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact719 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact718 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact720 : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) :=
  have h1320 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1320
  have _h1319 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1320
    exact (inferInstance))
  propLogic44 _ _ _ fact713 fact719 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact721 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact713 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact722 : CompletelyRegularSpace ℕ :=
  propLogic0 _ _ fact721 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact723 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact724 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact723 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact725 : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact722 fact724 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact726 : ¬(Subsingleton ℕ) :=
  propLogic1 _ _ fact714 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact727 : ¬(PreconnectedSpace ℕ) :=
  propLogic14 _ _ _ fact713 fact726 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact728 : ¬(PreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1338 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1338
  have _h1337 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1338
    exact (inferInstance))
  have h1340 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1340
  have _h1339 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1340
    exact (inferInstance))
  propLogic119 _ _ _ fact727 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact729 : TopologyByExample.FullyT4Space ℕ :=
  propLogic2 _ _ fact713 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact730 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic0 _ _ fact729 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact731 : TopologyByExample.CountablyMetacompactSpace ℕ :=
  propLogic0 _ _ fact730 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ)))
theorem fact732 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact733 : TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic120 _ _ _ _ _ fact731 fact732 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact734 : ¬(DiscreteTopology (ℕ × WithTopology Bool ⊤)) :=
  have h1353 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1353
  have _h1352 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1353
    exact (inferInstance))
  propLogic34 _ _ fact700 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact735 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1357 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1357
  have _h1356 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1357
    exact (inferInstance))
  have h1359 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1359
  have _h1358 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1359
    exact (inferInstance))
  propLogic58 _ _ _ fact669 («conditional_rule.product-functionally-hausdorff» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact736 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic52 _ _ _ fact712 fact734 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact737 : ¬(TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1365 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1365
  have _h1364 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1365
    exact (inferInstance))
  have h1367 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1367
  have _h1366 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1367
    exact (inferInstance))
  propLogic58 _ _ _ fact681 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact738 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact739 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact738 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact740 : NormalSpace (ℕ × WithTopology Bool ⊤) :=
  have h1375 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1375
  have _h1374 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1375
    exact (inferInstance))
  propLogic47 _ _ _ fact713 fact739 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact741 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact713 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact742 : ParacompactSpace ℕ :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact743 : ParacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic121 _ _ _ fact742 fact732 («conditional_rule.product-paracompact-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact744 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact745 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1387 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1387
  have _h1386 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1387
    exact (inferInstance))
  have h1389 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1389
  have _h1388 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1389
    exact (inferInstance))
  propLogic119 _ _ _ fact744 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact746 : RegularSpace ℕ :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact747 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact724 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact748 : RegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact746 fact747 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact749 : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1399 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1399
  have _h1398 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1399
    exact (inferInstance))
  have h1401 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1401
  have _h1400 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1401
    exact (inferInstance))
  propLogic58 _ _ _ fact643 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact750 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
theorem fact751 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1407 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1407
  have _h1406 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1407
    exact (inferInstance))
  have h1409 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1409
  have _h1408 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1409
    exact (inferInstance))
  propLogic119 _ _ _ fact750 («conditional_rule.product-strongly-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact752 : ¬(Subsingleton (ℕ × WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact734 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact753 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) :=
  have h1415 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1415
  have _h1414 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1415
    exact (inferInstance))
  have h1417 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1417
  have _h1416 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1417
    exact (inferInstance))
  propLogic58 _ _ _ fact642 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact754 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have h1421 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1421
  have _h1420 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1421
    exact (inferInstance))
  have h1423 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1423
  have _h1422 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1423
    exact (inferInstance))
  propLogic58 _ _ _ fact697 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact755 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have h1427 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1427
  have _h1426 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1427
    exact (inferInstance))
  have h1429 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1429
  have _h1428 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1429
    exact (inferInstance))
  propLogic58 _ _ _ fact680 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact756 : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1433 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1433
  have _h1432 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1433
    exact (inferInstance))
  have h1435 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1435
  have _h1434 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1435
    exact (inferInstance))
  propLogic58 _ _ _ fact701 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact757 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1439 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1439
  have _h1438 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1439
    exact (inferInstance))
  have h1441 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1441
  have _h1440 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1441
    exact (inferInstance))
  propLogic58 _ _ _ fact703 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact758 : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1445 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1445
  have _h1444 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1445
    exact (inferInstance))
  have h1447 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1447
  have _h1446 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1447
    exact (inferInstance))
  propLogic58 _ _ _ fact705 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact759 : ¬(T25Space (ℕ × WithTopology Bool ⊤)) :=
  have h1451 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1451
  have _h1450 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1451
    exact (inferInstance))
  have h1453 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1453
  have _h1452 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1453
    exact (inferInstance))
  propLogic58 _ _ _ fact707 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact760 : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact721 fact723 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact761 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem fact762 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact763 : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic30 _ _ fact240 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact764 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact765 : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact764 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact766 : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact762 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact767 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact766 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact768 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic0 _ _ fact767 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact769 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic20 _ _ fact249 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact770 : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact771 : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic34 _ _ fact231 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact772 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic93 _ _ _ _ fact248 fact234 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact773 : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact762 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact774 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2 _ _ fact761 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact775 : ¬(RegularSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogic93 _ _ _ _ fact248 fact234 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact776 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem fact777 : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_hasIsolatedPoint
theorem fact778 : ¬(Subsingleton (OnePoint ℚ)) :=
  have _h1483 : Nonempty (OnePoint ℚ) := inferInstance
  propLogic1 _ _ fact777 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (OnePoint ℚ)))
theorem fact779 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint ℚ)) :=
  propLogic14 _ _ _ fact776 fact778 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (OnePoint ℚ)))
theorem fact780 : CompactSpace (OnePoint ℚ) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact781 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact782 : ¬(TopologicalSpace.MetrizableSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact781 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact783 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact782 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint ℚ)))
theorem fact784 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact785 : T2Space ℚ :=
  propLogic2 _ _ fact784 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact786 : T1Space ℚ :=
  propLogic0 _ _ fact785 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact787 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact788 : ¬(NormalSpace (OnePoint ℚ)) :=
  propLogic93 _ _ _ _ fact786 fact787 («conditional_rule.one-point-compactification-normal» (X := (ℚ)))
theorem fact789 : ¬(CompletelyNormalSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact788 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint ℚ)))
theorem fact790 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic93 _ _ _ _ fact786 fact787 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
theorem fact791 : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) := TopologyByExample.OpcRationals.stronglyConnectedSpace
theorem fact792 : PreconnectedSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact791 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (OnePoint ℚ)))
theorem fact793 : T1Space (OnePoint ℚ) :=
  propLogic28 _ _ fact786 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact794 : TopologyByExample.MetacompactSpace (OnePoint ℚ) :=
  propLogic3 _ _ _ fact776 fact793 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (OnePoint ℚ)))
theorem fact795 : TopologyByExample.CountablyMetacompactSpace (OnePoint ℚ) :=
  propLogic0 _ _ fact794 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (OnePoint ℚ)))
theorem fact796 : ¬(CompactSpace ℚ) :=
  propLogic6 _ _ fact787 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact797 : ¬(DiscreteTopology (OnePoint ℚ)) :=
  propLogic34 _ _ fact796 («conditional_rule.one-point-compactification-not-discrete» (X := (ℚ)))
theorem fact798 : ¬(T25Space (OnePoint ℚ)) :=
  propLogic21 _ _ _ fact787 («conditional_rule.one-point-compactification-urysohn» (X := (ℚ)))
theorem fact799 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact798 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (OnePoint ℚ)))
theorem fact800 : TopologyByExample.HasClosedPoint ℚ :=
  have _h1520 : Nonempty ℚ := inferInstance
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℚ)))
theorem fact801 : TopologyByExample.HasClosedPoint (OnePoint ℚ) :=
  propLogic35 _ _ fact800 («conditional_rule.one-point-compactification-has-closed-point» (X := (ℚ)))
theorem fact802 : Countable ℚ := inferInstance
theorem fact803 : ParacompactSpace ℚ :=
  propLogic2 _ _ fact784 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact804 : NormalSpace ℚ :=
  propLogic8 _ _ _ fact803 fact785 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact805 : RegularSpace ℚ :=
  propLogic2 _ _ fact784 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact806 : R0Space ℚ :=
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact807 : CompletelyRegularSpace ℚ :=
  propLogic8 _ _ _ fact804 fact806 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact808 : ZeroDimensionalSpace ℚ :=
  propLogic38 _ _ _ fact802 fact807 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact809 : T0Space ℚ :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact810 : TotallySeparatedSpace ℚ :=
  propLogic5 _ _ _ fact808 fact809 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact811 : TotallyDisconnectedSpace ℚ :=
  propLogic0 _ _ fact810 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact812 : TopologyByExample.HasDispersionPoint (OnePoint ℚ) :=
  propLogic122 _ _ _ fact792 fact811 («conditional_rule.one-point-compactification-dispersion-point» (X := (ℚ)))
theorem fact813 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact814 : ¬(DiscreteTopology ℚ) :=
  propLogic6 _ _ fact787 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact815 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic52 _ _ _ fact813 fact814 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact816 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic9 _ _ _ fact785 fact815 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact817 : ¬(LocallyPathConnectedSpace (OnePoint ℚ)) :=
  propLogic30 _ _ fact816 («conditional_rule.one-point-compactification-locally-path-connected» (X := (ℚ)))
theorem fact818 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact817 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint ℚ)))
theorem fact819 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic40 _ _ _ fact808 fact816 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact820 : ¬(LocallyConnectedSpace (OnePoint ℚ)) :=
  propLogic30 _ _ fact819 («conditional_rule.one-point-compactification-locally-connected» (X := (ℚ)))
theorem fact821 : ParacompactSpace (OnePoint ℚ) :=
  propLogic2 _ _ fact780 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint ℚ)))
theorem fact822 : ¬(TopologyByExample.UltraconnectedSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact788 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (OnePoint ℚ)))
theorem fact823 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint ℚ)) :=
  propLogic54 _ _ _ _ fact812 fact817 fact822 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (OnePoint ℚ)) (h3 := h3))
theorem fact824 : ¬(PerfectlyNormalSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact789 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (OnePoint ℚ)))
theorem fact825 : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_semiregularSpace
theorem fact826 : ¬(RegularSpace (OnePoint ℚ)) :=
  propLogic6 _ _ fact825 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (OnePoint ℚ)))
theorem fact827 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact828 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact829 : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic67 _ _ _ fact827 fact828 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem fact830 : ¬(TopologyByExample.ScatteredSpace (OnePoint ℚ)) :=
  propLogic25 _ _ fact829 («conditional_rule.one-point-compactification-scattered» (X := (ℚ)))
theorem fact831 : T0Space (OnePoint ℚ) :=
  propLogic28 _ _ fact809 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact832 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic123 _ _ _ fact787 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact833 : ¬(TotallyDisconnectedSpace (OnePoint ℚ)) :=
  propLogic11 _ _ _ fact792 fact797 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint ℚ)))
theorem fact834 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ) :=
  propLogic4 _ _ _ fact776 fact793 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℚ)))
theorem fact835 : ¬(TotallySeparatedSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (OnePoint ℚ)))
theorem fact836 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact790 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
theorem fact837 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact838 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic2 _ _ fact837 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact839 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact840 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact839 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact841 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact840 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact842 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ _ fact841 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact843 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic59 _ _ _ fact838 fact842 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact844 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact845 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact846 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact847 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic124 _ _ _ fact837 fact846 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact848 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic61 _ _ _ fact847 fact843 («conditional_rule.open-extension-locally-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact849 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact850 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact849 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact851 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact837 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact852 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact851 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact853 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic125 _ _ _ fact850 fact852 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact854 : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic28 _ _ fact853 («conditional_rule.open-extension-locally-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact855 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact846 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact856 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic39 _ _ _ fact855 fact851 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact857 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic28 _ _ fact856 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact858 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact859 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ _ fact839 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact860 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic25 _ _ fact859 («conditional_rule.open-extension-t0» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact861 : ¬(T1Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))))
theorem fact862 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  have _h1628 : Nontrivial TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic20 _ _ fact301 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact863 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact864 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1633 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact865 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic15 _ _ fact312 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact866 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1638 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact867 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact868 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact869 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic0 _ _ fact868 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))))
theorem fact870 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1647 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact871 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1650 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact872 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact873 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic96 _ _ _ fact313 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact874 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic16 _ _ fact324 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact875 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic16 _ _ fact321 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact876 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1661 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact877 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact878 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact879 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact880 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1670 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact881 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1673 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact882 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic15 _ _ fact330 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact883 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic16 _ _ fact327 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact884 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1680 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact885 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1683 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact886 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1686 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact887 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1689 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact888 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1692 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact889 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1695 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact890 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1698 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact891 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic15 _ _ fact543 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact892 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic16 _ _ fact527 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact893 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic16 _ _ fact547 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact894 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact895 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic16 _ _ fact894 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact896 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1711 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact897 : ¬(Subsingleton (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic1 _ _ fact896 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact898 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic10 _ _ _ fact895 fact897 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact899 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact900 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1718 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact901 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact902 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic6 _ _ fact901 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact903 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic15 _ _ fact902 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact904 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1725 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact905 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact906 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact907 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic0 _ _ fact906 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact908 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1734 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact909 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact910 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact911 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact912 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic13 _ _ _ fact910 fact911 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact913 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic6 _ _ fact912 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact914 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic96 _ _ _ fact913 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact915 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact916 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic16 _ _ fact915 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact917 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogic15 _ _ fact912 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact918 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1749 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact919 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact920 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact921 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact922 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1758 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact923 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1761 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact924 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic27 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact925 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact926 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic16 _ _ fact925 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact927 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1770 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact928 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1773 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact929 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1776 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact930 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1779 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact931 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1782 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact932 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1785 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact933 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h1788 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact934 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  have _h1791 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic20 _ _ fact489 («conditional_rule.open-extension-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact935 : CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact936 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1796 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact937 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic16 _ _ fact464 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact938 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1801 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact939 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact940 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact941 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact940 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))))
theorem fact942 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1810 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact943 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1813 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact944 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact945 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 _ _ fact458 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact946 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic96 _ _ _ fact945 («conditional_rule.open-extension-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact947 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic16 _ _ fact452 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact948 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic15 _ _ fact458 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact949 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1826 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact950 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact951 : ParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact952 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact953 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1835 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact954 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1838 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact955 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact956 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact957 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact956 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact958 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ fact955 fact957 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact959 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic25 _ _ fact958 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact960 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic15 _ _ fact959 («conditional_rule.open-extension-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact961 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.open-extension-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact962 : T0Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact963 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ fact962 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact964 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic16 _ _ fact963 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact965 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1857 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact966 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1860 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact967 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1863 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact968 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1866 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact969 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1869 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact970 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1872 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact971 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h1875 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact972 : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem fact973 : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact974 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic2 _ _ fact973 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem fact975 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic2 _ _ fact974 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.Mysior)))
theorem fact976 : T2Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
theorem fact977 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  have _h1889 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  propLogic26 _ _ fact976 («conditional_rule.pathless-cone-not-biconnected» (X := (TopologyByExample.Mysior)))
theorem fact978 : ¬(Subsingleton (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact979 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic7 _ _ _ fact975 fact978 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact980 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact979 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact981 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact982 : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogic6 _ _ fact981 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact983 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic15 _ _ fact982 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.Mysior)))
theorem fact984 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem fact985 : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact984 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact986 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic34 _ _ fact985 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact987 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact986 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact988 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact987 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact989 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem fact990 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact989 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem fact991 : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogic52 _ _ _ fact990 fact984 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact992 : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogic6 _ _ fact991 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem fact993 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic34 _ _ fact992 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact994 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem fact995 : ¬(CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic34 _ _ fact994 («conditional_rule.pathless-cone-completely-regular-reflection» (X := (TopologyByExample.Mysior)))
theorem fact996 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic27 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.Mysior)))
theorem fact997 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic34 _ _ fact982 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact998 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact997 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact999 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact1000 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic126 _ _ fact999 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact1001 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic27 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.Mysior)))
theorem fact1002 : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogic6 _ _ fact981 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem fact1003 : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic41 _ _ _ fact973 fact1002 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem fact1004 : ¬(LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic34 _ _ fact1003 («conditional_rule.pathless-cone-locally-connected-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1005 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact1004 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1006 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic6 _ _ fact1005 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1007 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic34 _ _ fact984 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1008 : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogic1 _ _ fact984 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1009 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic15 _ _ fact1008 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact1010 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem fact1011 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic34 _ _ fact1010 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.Mysior)))
theorem fact1012 : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem fact1013 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic126 _ _ fact1012 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.Mysior)))
theorem fact1014 : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem fact1015 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic126 _ _ fact1014 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.Mysior)))
theorem fact1016 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic11 _ _ _ fact996 fact998 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1017 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic10 _ _ _ fact1015 fact1016 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1018 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact1011 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1019 : T0Space TopologyByExample.Mysior :=
  propLogic0 _ _ fact1014 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem fact1020 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic126 _ _ fact1019 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.Mysior)))
theorem fact1021 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic2 _ _ fact976 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.Mysior)))
theorem fact1022 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact1016 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1023 : T25Space TopologyByExample.Mysior :=
  propLogic2 _ _ fact972 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact1024 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic126 _ _ fact1023 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.Mysior)))
theorem fact1025 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic1 _ _ fact995 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact1026 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic2 _ _ fact828 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact1027 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ℚ) :=
  propLogic10 _ _ _ fact802 fact829 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (ℚ)))
theorem fact1028 : PerfectlyNormalSpace ℚ :=
  propLogic2 _ _ fact784 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem fact1029 : CompletelyNormalSpace ℚ :=
  propLogic0 _ _ fact1028 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem fact1030 : TopologyByExample.CountablyParacompactSpace ℚ :=
  propLogic0 _ _ fact1028 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℚ)))
theorem fact1031 : TopologyByExample.CountablyMetacompactSpace ℚ :=
  propLogic0 _ _ fact1030 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℚ)))
theorem fact1032 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact784 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1033 : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic2 _ _ fact784 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
theorem fact1034 : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogic0 _ _ fact1033 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
theorem fact1035 : ¬(Subsingleton ℚ) :=
  have _h1989 : Nonempty ℚ := inferInstance
  propLogic1 _ _ fact827 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact1036 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic4 _ _ _ fact802 fact786 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
theorem fact1037 : T25Space ℚ :=
  propLogic2 _ _ fact1034 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℚ)))
theorem fact1038 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1039 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1040 : TopologyByExample.ArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic57 _ _ _ fact1038 fact1039 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1041 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1042 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1039 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1043 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1044 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1045 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic6 _ _ fact1044 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1046 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1038 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1047 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1046 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1048 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RealsContinuumPower :=
  propLogic3 _ _ _ fact1041 fact1047 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1049 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2008 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  propLogic0 _ _ fact1046 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1050 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1051 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic57 _ _ _ fact1038 fact1050 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1052 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1050 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1053 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact1041 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1054 : ¬(Subsingleton TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1045 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1055 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic38 _ _ _ fact1047 fact1053 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1056 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h2022 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h2022
  have h2023 : Countable ℕ := inferInstance
  let : Countable ℕ := h2023
  have h2024 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h2022
    let h_countable := h2023
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h2022
    let h_countable := h2023
    let h_countable_cofinal := h2024
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
theorem fact1057 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have h2026 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h2027 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h2026
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h2027
  have _h2025 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h2026
    let h_nonempty := h2027
    exact (inferInstance))
  propLogic6 _ _ fact1056 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact1058 : CompactSpace (Topology.WithUpper ℕ) :=
  have h2030 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h2030
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1059 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1060 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1059 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1061 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1058 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact1062 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic29 _ _ _ fact1061 fact1057 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1063 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1062 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact1064 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1059 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1065 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1064 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1066 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1065 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1067 : Countable (Topology.WithUpper ℕ) :=
  have h2047 : Countable ℕ := inferInstance
  let : Countable ℕ := h2047
  (by
    let X := ℕ
    let h_countable := h2047
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1068 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
theorem fact1069 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1061 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1070 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1069 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact1071 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1068 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
theorem fact1072 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1059 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1073 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1072 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1074 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h2060 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h2060
  (by
    let X := ℕ
    let h_nontrivial := h2060
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1075 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic14 _ _ _ fact1073 fact1074 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1076 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1077 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have h2065 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h2066 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h2065
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h2066
  have _h2064 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h2065
    let h_nonempty := h2066
    exact (inferInstance))
  propLogic3 _ _ _ fact1058 fact1076 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact1078 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1060 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1079 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1059 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1080 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1081 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1057 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1082 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic109 _ _ _ _ _ fact1076 fact1078 fact1080 fact1081 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact1083 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic40 _ _ _ fact1076 fact1074 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1084 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic2 _ _ fact1058 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1085 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ _ fact1064 fact1083 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact1086 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ fact1085 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1087 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic12 _ _ _ fact1079 fact1071 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
theorem fact1088 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ _ fact1067 fact1087 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1089 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ _ fact1072 fact1074 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1090 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1089 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact1091 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact1092 : T2Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact1093 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact1094 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic40 _ _ _ fact1092 fact1093 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1095 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact1096 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact1097 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic14 _ _ _ fact1095 fact1096 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1098 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic6 _ _ fact1097 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact1099 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic6 _ _ fact1093 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1100 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact1101 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact1102 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1101 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1103 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic6 _ _ fact1096 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact1104 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact1105 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic41 _ _ _ fact1095 fact1103 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1106 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1107 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic41 _ _ _ fact1106 fact1103 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact1108 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1107 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1109 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1102 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact1110 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact1099 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact1111 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1100 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact1112 : T0Space TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1095 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact1113 : T1Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact1092 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact1114 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1106 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact1115 : T25Space TopologyByExample.SolomonScattered :=
  propLogic2 _ _ fact1091 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact1116 : ¬(T0Space ((WithTopology Bool ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic76 _ _ _ fact642 («conditional_rule.sum-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1117 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
theorem fact1118 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h2137 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic24 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1119 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact1120 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact1119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact1121 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact1120 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact1122 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact1123 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact1122 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact1124 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact1123 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1125 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic41 _ _ _ fact1121 fact1124 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1126 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact1125 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1127 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic34 _ _ fact1126 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1128 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1129 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic0 _ _ fact1128 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1130 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact1131 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic2 _ _ fact1130 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1132 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact1133 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact1132 fact1120 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1134 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact1135 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact1136 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h2165 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic1 _ _ fact1135 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact1137 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic73 _ _ _ fact1134 fact1136 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1138 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact1133 fact1137 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact1139 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic34 _ _ fact1138 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1140 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic34 _ _ fact1125 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact1141 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h2173 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic24 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1142 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic1 _ _ fact1118 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1143 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogic52 _ _ _ fact1128 fact1142 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact1144 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h2180 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  propLogic127 _ _ _ _ _ _ fact249 fact290 fact242 fact263 fact250 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1145 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic103 _ _ _ _ _ fact249 fact290 fact242 fact263 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1146 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic128 _ _ _ _ _ fact249 fact290 fact273 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1147 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic1 _ _ fact1144 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem fact1148 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic105 _ _ _ _ _ fact249 fact290 fact236 fact269 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1149 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogic129 _ _ _ _ _ fact249 fact290 fact231 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1150 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic105 _ _ _ _ _ fact249 fact290 fact227 fact293 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1151 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic105 _ _ _ _ _ fact249 fact290 fact229 fact294 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1152 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogic105 _ _ _ _ _ fact249 fact290 fact230 fact262 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1153 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1154 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1153 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1155 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h2202 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic0 _ _ fact1154 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1156 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact1157 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1156 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1158 : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h2207 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic0 _ _ fact1157 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1159 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1160 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1161 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1162 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1163 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1164 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic56 _ _ _ _ fact1154 fact1161 fact1163 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1165 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1164 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1166 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  have _h2215 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  propLogic127 _ _ _ _ _ _ fact1155 fact1158 fact1159 fact1160 fact1165 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1167 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1168 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2220 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h2219 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1167 h2220
    exact h2219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1169 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2221 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h2218 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1168 h2221
    exact h2218
theorem fact1170 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1171 : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1172 : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1171 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1173 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic103 _ _ _ _ _ fact1155 fact1158 fact1169 fact1172 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1174 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2231 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h2230 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1168 h2231
    exact h2230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1175 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2234 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2233 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1167 h2234
    exact h2233
theorem fact1176 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1177 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact1174 fact1176 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1178 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic8 _ _ _ fact1177 fact1176 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1179 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1180 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact1181 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1180 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1182 : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic8 _ _ _ fact1179 fact1181 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1183 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic103 _ _ _ _ _ fact1155 fact1158 fact1178 fact1182 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1184 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic103 _ _ _ _ _ fact1155 fact1158 fact1159 fact1160 («conditional_rule.wedge-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1185 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1154 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1186 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic3 _ _ _ fact1178 fact1185 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1187 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1188 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1187 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1189 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic103 _ _ _ _ _ fact1155 fact1158 fact1186 fact1188 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1190 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic1 _ _ fact1166 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))))
theorem fact1191 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact1192 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic130 _ _ _ _ _ fact1155 fact1158 fact1191 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1193 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1169 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1194 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1170 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1195 : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic3 _ _ _ fact1180 fact1194 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1196 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic105 _ _ _ _ _ fact1155 fact1158 fact1193 fact1195 («conditional_rule.wedge-normal» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1197 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic105 _ _ _ _ _ fact1155 fact1158 fact1177 fact1179 («conditional_rule.wedge-regular» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1198 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact1157 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1199 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic105 _ _ _ _ _ fact1155 fact1158 fact1185 fact1198 («conditional_rule.wedge-t0» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1200 : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic105 _ _ _ _ _ fact1155 fact1158 fact1154 fact1157 («conditional_rule.wedge-t1» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1201 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic105 _ _ _ _ _ fact1155 fact1158 fact1174 fact1194 («conditional_rule.wedge-t2» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1202 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic105 _ _ _ _ _ fact1155 fact1158 fact1153 fact1156 («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1203 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic38 _ _ _ fact1185 fact1177 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1204 : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact1188 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact1205 : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.LexicographicHilbertCube) (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic105 _ _ _ _ _ fact1155 fact1158 fact1203 fact1204 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared02
