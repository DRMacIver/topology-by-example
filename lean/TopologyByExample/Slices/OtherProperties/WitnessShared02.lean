/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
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
import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.KirchSpace
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DeletedRadiusMetacompact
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
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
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
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointAttachment
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpecializationPairs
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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_pseudocompactSpace
theorem fact1 : ¬(CountablyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact2 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact3 : T2Space TopologyByExample.ArensSquare := inferInstance
theorem fact4 : Countable TopologyByExample.ArensSquare := inferInstance
theorem fact5 : SigmaCompactSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact6 : TotallyDisconnectedSpace TopologyByExample.ArensSquare := inferInstance
theorem fact7 : T1Space TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
theorem fact8 : T0Space TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
theorem fact9 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
theorem fact10 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact11 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic11 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
theorem fact12 : ¬(NormalSpace TopologyByExample.ArensSquare) :=
  propLogic62 _ _ _ _ _ fact3 fact5 fact6 fact11 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
theorem fact13 : ¬(CompletelyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact14 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact15 : ¬(CompletelyRegularSpace TopologyByExample.ArensSquare) :=
  propLogic12 _ _ _ fact8 fact14 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact16 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact17 : ¬(PreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic9 _ _ _ fact4 fact16 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.ArensSquare)))
theorem fact18 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition19 : Nonempty TopologyByExample.ArensSquare := by
  have h30 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  exact h30
theorem fact20 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h31 : Nonempty TopologyByExample.ArensSquare := condition19
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
theorem fact21 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic113 _ _ _ fact18 fact20 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
theorem fact22 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
theorem fact23 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
theorem fact24 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
theorem fact25 : LindelofSpace TopologyByExample.ArensSquare :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ArensSquare)))
theorem fact26 : ¬(LocallyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic19 _ _ _ fact6 fact22 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact27 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ArensSquare)))
theorem fact28 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic40 _ _ _ fact27 fact22 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact29 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact30 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ArensSquare)))
theorem fact31 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic25 _ _ _ fact27 fact20 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensSquare)))
theorem fact32 : ¬(PerfectlyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact33 : ¬(RegularSpace TopologyByExample.ArensSquare) :=
  propLogic20 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact34 : TopologicalSpace.SeparableSpace TopologyByExample.ArensSquare :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ArensSquare)))
theorem fact35 : ¬(SeqCompactSpace TopologyByExample.ArensSquare) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact36 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic21 _ _ _ fact3 fact33 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ArensSquare)))
theorem fact37 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact38 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h65 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h65
  have h66 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h65
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h66
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h65
    let h_infinite := h66
    exact (Infinite.not_finite))
theorem fact39 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact37 fact38 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact40 : ¬(CompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic59 _ _ fact39 («conditional_rule.countable-power-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact41 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact42 : TopologicalSpace.MetrizableSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact41 («conditional_rule.countable-power-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact43 : PerfectlyNormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact44 : CompletelyNormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact45 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact46 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact47 : CompletelyRegularSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact46 («conditional_rule.countable-power-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact48 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact49 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact37 fact48 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact50 : ¬(PreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic59 _ _ fact49 («conditional_rule.countable-power-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact51 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact52 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact51 fact39 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact53 : ¬(CountablyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic30 _ _ fact52 («conditional_rule.countable-power-countably-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact54 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact55 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact54 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact56 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h103 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h103
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h103
    exact (not_countable))
theorem fact57 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic40 _ _ _ fact37 fact56 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact58 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact59 : ¬(LindelofSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic30 _ _ fact58 («conditional_rule.countable-power-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact60 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic105 _ _ _ fact49 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact61 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact62 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic106 _ _ _ fact61 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact63 : ParacompactSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact64 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact65 : T2Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact64 («conditional_rule.countable-power-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact66 : NormalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic5 _ _ _ fact63 fact65 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact67 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic59 _ _ fact61 («conditional_rule.countable-power-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact68 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact69 : RegularSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact68 («conditional_rule.countable-power-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact70 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact71 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact70 fact56 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact72 : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic59 _ _ fact71 («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact73 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic19 _ _ _ fact37 fact56 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact74 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact75 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic59 _ _ fact74 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact76 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact41 fact39 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact77 : ¬(SeqCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic59 _ _ fact76 («conditional_rule.countable-power-sequentially-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact78 : ¬(SigmaCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic97 _ _ fact39 («conditional_rule.countable-power-sigma-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact79 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact80 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact81 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact80 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact82 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact83 : T1Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact82 («conditional_rule.countable-power-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact84 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic15 _ _ _ fact45 fact80 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact85 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact86 : TotallyDisconnectedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact85 («conditional_rule.countable-power-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact87 : TotallySeparatedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact84 («conditional_rule.countable-power-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact88 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ _ fact80 fact68 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact89 : T25Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic54 _ _ fact88 («conditional_rule.countable-power-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact90 : ¬(WeaklyLocallyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic97 _ _ fact39 («conditional_rule.countable-power-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact91 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact92 : ¬(Finite ℕ) :=
  have h173 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h173
  (by
    let X := ℕ
    let h_infinite := h173
    exact (Infinite.not_finite))
theorem fact93 : ¬(CompactSpace ℕ) :=
  propLogic20 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact94 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic59 _ _ fact93 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact95 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact96 : CompletelyRegularSpace ℕ :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact97 : CompletelyRegularSpace (ℕ → ℕ) :=
  propLogic54 _ _ fact96 («conditional_rule.countable-power-completely-regular» (X := (ℕ)))
theorem fact98 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact99 : ¬(PreconnectedSpace ℕ) :=
  propLogic20 _ _ _ fact91 fact98 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact100 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic59 _ _ fact99 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact101 : Countable ℕ :=
  have h192 : Countable ℕ := inferInstance
  let : Countable ℕ := h192
  (by
    let X := ℕ
    let h_countable := h192
    exact (inferInstance))
theorem fact102 : LindelofSpace ℕ :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact103 : ¬(CountablyCompactSpace ℕ) :=
  propLogic40 _ _ _ fact102 fact93 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact104 : ¬(CountablyCompactSpace (ℕ → ℕ)) :=
  propLogic30 _ _ fact103 («conditional_rule.countable-power-countably-compact» (X := (ℕ)))
theorem fact105 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic114 _ _ fact98 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact106 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact107 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact108 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact109 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic54 _ _ fact108 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
theorem fact110 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact111 : T2Space ℕ :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact112 : T1Space ℕ :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition113 : Nonempty ℕ := by
  have h213 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h213
  have h212 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h213
    exact (inferInstance))
  exact h212
theorem fact114 : TopologyByExample.HasClosedPoint ℕ :=
  have _h214 : Nonempty ℕ := condition113
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
theorem fact115 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic37 _ _ fact114 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
theorem fact116 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic54 _ _ fact107 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact117 : LindelofSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact118 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic105 _ _ _ fact99 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact119 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact120 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic106 _ _ _ fact119 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
theorem fact121 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic54 _ _ fact110 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact122 : ParacompactSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → ℕ)))
theorem fact123 : T2Space (ℕ → ℕ) :=
  propLogic54 _ _ fact111 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact124 : NormalSpace (ℕ → ℕ) :=
  propLogic5 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → ℕ)))
theorem fact125 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic59 _ _ fact119 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact126 : RegularSpace ℕ :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact127 : RegularSpace (ℕ → ℕ) :=
  propLogic54 _ _ fact126 («conditional_rule.countable-power-regular» (X := (ℕ)))
theorem fact128 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact129 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic54 _ _ fact128 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact130 : ¬(SeqCompactSpace ℕ) :=
  propLogic21 _ _ _ fact110 fact93 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact131 : ¬(SeqCompactSpace (ℕ → ℕ)) :=
  propLogic59 _ _ fact130 («conditional_rule.countable-power-sequentially-compact» (X := (ℕ)))
theorem fact132 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic97 _ _ fact93 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact133 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact134 : T0Space ℕ :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact135 : T0Space (ℕ → ℕ) :=
  propLogic54 _ _ fact134 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact136 : T1Space (ℕ → ℕ) :=
  propLogic54 _ _ fact112 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact137 : TotallySeparatedSpace ℕ :=
  propLogic15 _ _ _ fact95 fact134 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact138 : TotallyDisconnectedSpace ℕ :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact139 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic54 _ _ fact138 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact140 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic54 _ _ fact137 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem fact141 : T25Space ℕ :=
  propLogic7 _ _ _ fact134 fact126 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact142 : T25Space (ℕ → ℕ) :=
  propLogic54 _ _ fact141 («conditional_rule.countable-power-urysohn» (X := (ℕ)))
theorem fact143 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic97 _ _ fact93 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact144 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic54 _ _ fact95 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact145 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact146 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact147 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact148 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact149 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic15 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact150 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact151 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact152 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact153 : NormalSpace TopologyByExample.Butterfly :=
  propLogic15 _ _ _ fact147 fact152 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact154 : R0Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact155 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact153 fact154 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact156 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact157 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact158 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic40 _ _ _ fact152 fact146 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact159 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact160 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact161 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact162 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact163 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact164 : T25Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact165 : T2Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact166 : T1Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition167 : Nonempty TopologyByExample.Butterfly := by
  have h306 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h306
theorem fact168 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h307 : Nonempty TopologyByExample.Butterfly := condition167
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact169 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact170 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact171 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact147 fact170 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact172 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact173 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact174 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact175 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact176 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact177 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact176 fact169 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact178 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic15 _ _ _ fact147 fact152 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact179 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact180 : T0Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact181 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact157 fact160 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact182 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact183 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic17 _ _ _ fact154 fact170 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact184 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact157 fact170 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact185 : Finite Bool :=
  have h338 : Finite Bool := inferInstance
  let : Finite Bool := h338
  (by
    let X := Bool
    let h_finite := h338
    exact (inferInstance))
theorem fact186 : CompactSpace Bool :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact187 : CompactSpace (ℕ → Bool) :=
  propLogic54 _ _ fact186 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact188 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact189 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h342 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h341 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact188 h342
    exact h341
theorem fact190 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact191 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact192 : CompletelyRegularSpace Bool :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact193 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic54 _ _ fact192 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact194 : ¬(Subsingleton Bool) :=
  have h353 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h353
  (by
    let X := Bool
    let h_nontrivial := h353
    exact (not_subsingleton X))
theorem fact195 : ¬(PreconnectedSpace Bool) :=
  propLogic20 _ _ _ fact190 fact194 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact196 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic59 _ _ fact195 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact197 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)))
theorem fact198 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic114 _ _ fact194 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact199 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact200 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact201 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact202 : FirstCountableTopology (ℕ → Bool) :=
  propLogic54 _ _ fact201 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact203 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact204 : T0Space Bool :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition205 : Nonempty Bool := by
  have h373 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h373
  have h372 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h373
    exact (inferInstance))
  exact h372
theorem fact206 : TopologyByExample.HasClosedPoint Bool :=
  have _h374 : Nonempty Bool := condition205
  propLogic0 _ _ _ fact186 fact204 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact207 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic37 _ _ fact206 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact208 : SecondCountableTopology (ℕ → Bool) :=
  propLogic54 _ _ fact200 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact209 : LindelofSpace (ℕ → Bool) :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact210 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic105 _ _ _ fact195 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact211 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact212 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic106 _ _ _ fact211 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact213 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact214 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic54 _ _ fact213 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact215 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact216 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact217 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic59 _ _ fact211 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact218 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact219 : RegularSpace Bool :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact220 : RegularSpace (ℕ → Bool) :=
  propLogic54 _ _ fact219 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact221 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact222 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic54 _ _ fact221 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact223 : SeqCompactSpace Bool :=
  propLogic47 _ _ _ fact186 fact203 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact224 : SeqCompactSpace (ℕ → Bool) :=
  propLogic54 _ _ fact223 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact225 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic107 _ _ fact186 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact226 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℕ → Bool)))
theorem fact227 : T0Space (ℕ → Bool) :=
  propLogic54 _ _ fact204 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact228 : T2Space Bool :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact229 : T1Space Bool :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact230 : T1Space (ℕ → Bool) :=
  propLogic54 _ _ fact229 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact231 : T2Space (ℕ → Bool) :=
  propLogic54 _ _ fact228 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact232 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact233 : TotallyDisconnectedSpace Bool :=
  propLogic88 _ _ _ _ fact186 fact199 fact232 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact234 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic54 _ _ fact233 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact235 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact236 : TotallySeparatedSpace Bool :=
  propLogic92 _ _ _ fact235 fact195 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact237 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic54 _ _ fact236 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact238 : T25Space Bool :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact239 : T25Space (ℕ → Bool) :=
  propLogic54 _ _ fact238 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact240 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic107 _ _ fact186 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact241 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic54 _ _ fact191 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact242 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact243 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact244 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic59 _ _ fact243 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact245 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic24 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact246 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact247 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact248 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact249 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic59 _ _ fact248 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact250 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic25 _ _ _ fact245 fact249 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition251 : Nonempty TopologyByExample.AttachedDispersionFan := by
  have h461 : Nonempty TopologyByExample.AttachedDispersionFan := ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
  exact h461
theorem fact252 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h462 : Nonempty TopologyByExample.AttachedDispersionFan := condition251
  propLogic26 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact253 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact254 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic24 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact255 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact256 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact257 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact258 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic59 _ _ fact257 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact259 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact260 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact261 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic54 _ _ fact260 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact262 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact263 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact264 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact265 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic54 _ _ fact264 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact266 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic24 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact267 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact268 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h489 : Nonempty TopologyByExample.AttachedDispersionFan := condition251
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact269 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic3 _ _ fact268 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact270 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact271 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact272 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact271 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact273 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic59 _ _ fact272 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact274 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic9 _ _ _ fact270 fact273 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact275 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h501 : Nonempty TopologyByExample.AttachedDispersionFan := condition251
  propLogic26 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact276 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact277 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic59 _ _ fact276 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact278 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic59 _ _ fact242 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact279 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact280 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan)) :=
  propLogic54 _ _ fact279 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact281 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h512 : Nonempty TopologyByExample.AttachedDispersionFan := condition251
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact282 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h515 : Nonempty TopologyByExample.AttachedDispersionFan := condition251
  propLogic26 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact283 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h518 : Nonempty TopologyByExample.AttachedDispersionFan := condition251
  propLogic26 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact284 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))))
theorem fact285 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact286 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  propLogic59 _ _ fact285 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact287 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.AttachedDispersionFan))) :=
  have _h525 : Nonempty TopologyByExample.AttachedDispersionFan := condition251
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact288 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition289 : Nonempty ℝ := by
  have h528 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition290 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h530 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h530
theorem fact291 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h529 : Nonempty ℝ := condition289
  have _h531 : Nonempty (Set.Ico (0 : ℝ) 1) := condition290
  propLogic44 _ _ _ fact288 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact292 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact293 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact294 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact295 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact293 fact294 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact296 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact297 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact298 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact299 : CompletelyRegularSpace ℝ :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact300 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact301 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact302 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact301 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact303 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ _ fact300 fact302 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact304 : CompletelyRegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact299 fact303 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact305 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact306 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact307 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact308 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact309 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact308 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact310 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact306 fact309 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact311 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact312 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic40 _ _ _ fact298 fact311 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact313 : ¬(CountablyCompactSpace ℝ) :=
  propLogic3 _ _ fact312 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact314 : ¬(CountablyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h564 : Nonempty (Set.Ico (0 : ℝ) 1) := condition290
  propLogic30 _ _ fact313 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact315 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact316 : ¬(Subsingleton ℝ) :=
  have _h569 : Nonempty ℝ := condition289
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact317 : ¬(DiscreteTopology ℝ) :=
  propLogic14 _ _ _ fact306 fact316 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact318 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h572 : Nonempty (Set.Ico (0 : ℝ) 1) := condition290
  propLogic30 _ _ fact317 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact319 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact320 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact321 : FirstCountableTopology ℝ :=
  propLogic1 _ _ fact320 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact322 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact323 : FirstCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact321 fact322 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact324 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact325 : T2Space ℝ :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact326 : T1Space ℝ :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact327 : TopologyByExample.HasClosedPoint ℝ :=
  have _h588 : Nonempty ℝ := condition289
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact328 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact329 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact330 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h595 : Nonempty (Set.Ico (0 : ℝ) 1) := condition290
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact331 : TopologyByExample.HasClosedPoint (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact327 fact330 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact332 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact333 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact334 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact320 fact333 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact335 : LindelofSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact336 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact337 : LocallyConnectedSpace ℝ :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact338 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact339 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact340 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact337 fact339 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact341 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact342 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact343 : LocallyPathConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact336 fact342 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact344 : RegularSpace ℝ :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact345 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact344 fact300 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact346 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact347 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact348 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact346 fact347 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact349 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ _ fact345 fact348 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact350 : ParacompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact351 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact305 fact308 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact352 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact353 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact354 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact352 fact353 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact355 : ¬(SeqCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact356 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact357 : SigmaCompactSpace ℝ :=
  propLogic1 _ _ fact356 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact358 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact301 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact359 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact357 fact358 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact360 : T0Space ℝ :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact361 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact362 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact360 fact361 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact363 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact326 fact329 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact364 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact325 fact328 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact365 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact366 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h658 : Nonempty (Set.Ico (0 : ℝ) 1) := condition290
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact367 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ _ fact308 fact366 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact368 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact367 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact369 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h662 : Nonempty ℝ := condition289
  have _h663 : Nonempty (Set.Ico (0 : ℝ) 1) := condition290
  propLogic44 _ _ _ fact368 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact370 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact368 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact371 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h668 : Nonempty ℝ := condition289
  have _h669 : Nonempty (Set.Ico (0 : ℝ) 1) := condition290
  propLogic44 _ _ _ fact370 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact372 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact373 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact374 : T25Space ℝ :=
  propLogic2 _ _ fact373 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact375 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact376 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact377 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact376 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact378 : T25Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact374 fact377 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact379 : WeaklyLocallyCompactSpace ℝ :=
  propLogic2 _ _ fact356 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact380 : WeaklyLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact379 fact302 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact381 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact382 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ _ fact309 fact381 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact383 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h694 : Nonempty ℝ := condition289
  have _h695 : Nonempty (Set.Ico (0 : ℝ) 1) := condition290
  propLogic44 _ _ _ fact382 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact384 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact385 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact384 fact186 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact386 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact387 : RegularSpace unitInterval :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact388 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact389 : CompletelyRegularSpace unitInterval :=
  propLogic5 _ _ _ fact387 fact388 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact390 : CompletelyRegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact389 fact192 («conditional_rule.sum-completely-regular» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition391 : Nonempty unitInterval := by
  have h708 : Nonempty unitInterval := inferInstance
  exact h708
theorem fact392 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h709 : Nonempty unitInterval := condition391
  have _h710 : Nonempty Bool := condition205
  propLogic26 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact393 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact394 : CountablyCompactSpace Bool :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact395 : CountablyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact393 fact394 («conditional_rule.sum-countably-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact396 : FirstCountableTopology unitInterval :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact397 : FirstCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact396 fact201 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact398 : TopologyByExample.HasClosedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic116 _ _ _ fact206 («conditional_rule.sum-has-closed-point» (X := (unitInterval)) (Y := (Bool)))
theorem fact399 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact400 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact401 : LindelofSpace unitInterval :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (unitInterval)))
theorem fact402 : LindelofSpace Bool :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact403 : LindelofSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact401 fact402 («conditional_rule.sum-lindelof» (X := (unitInterval)) (Y := (Bool)))
theorem fact404 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact405 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact404 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact406 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact407 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact405 fact406 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact408 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact409 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact410 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact411 : LocallyPathConnectedSpace Bool :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact412 : LocallyPathConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact409 fact411 («conditional_rule.sum-locally-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact413 : TopologicalSpace.MetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact386 fact213 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (Bool)))
theorem fact414 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact415 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h751 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h750 : CompletelyNormalSpace unitInterval := propLogic1 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact414 h751
    exact h750
theorem fact416 : NormalSpace unitInterval :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact417 : TopologyByExample.FullyT4Space Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact418 : NormalSpace Bool :=
  propLogic2 _ _ fact417 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact419 : NormalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact416 fact418 («conditional_rule.sum-normal» (X := (unitInterval)) (Y := (Bool)))
theorem fact420 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h759 : Nonempty unitInterval := condition391
  have _h760 : Nonempty Bool := condition205
  propLogic26 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact421 : RegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact387 fact219 («conditional_rule.sum-regular» (X := (unitInterval)) (Y := (Bool)))
theorem fact422 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact400 fact200 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact423 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact424 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic117 _ _ fact423 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact425 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact424 fact221 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact426 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h772 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h771 : SeqCompactSpace unitInterval := propLogic7 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact414 fact393 h772
    exact h771
theorem fact427 : SeqCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact426 fact223 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact428 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact429 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact430 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact428 fact429 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact431 : T2Space unitInterval :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact432 : T1Space unitInterval :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact433 : T0Space unitInterval :=
  propLogic1 _ _ fact432 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact434 : T0Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact433 fact204 («conditional_rule.sum-t0» (X := (unitInterval)) (Y := (Bool)))
theorem fact435 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact432 fact229 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
theorem fact436 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact431 fact228 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
theorem fact437 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact438 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact437 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact439 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic118 _ _ _ fact438 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
theorem fact440 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact438 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact441 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic118 _ _ _ fact440 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
theorem fact442 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact443 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic1 _ _ fact442 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact444 : T25Space unitInterval :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact445 : T25Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact444 fact238 («conditional_rule.sum-urysohn» (X := (unitInterval)) (Y := (Bool)))
theorem fact446 : WeaklyLocallyCompactSpace Bool :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact447 : WeaklyLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic115 _ _ _ fact388 fact446 («conditional_rule.sum-weakly-locally-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact448 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic11 _ _ _ fact433 fact440 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact449 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic118 _ _ _ fact448 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
theorem fact450 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact451 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact452 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h821 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h821
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h821
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact453 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic119 _ _ _ _ fact451 fact450 fact452 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact454 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h826 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h826
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact455 : ¬(DiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact454 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact456 : ¬(Subsingleton (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact455 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact457 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ fact453 fact456 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact458 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h831 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h831
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact459 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact460 : CompletelyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact459 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact461 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact463 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact464 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic6 _ _ _ fact461 fact463 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact465 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact464 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact466 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact467 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact468 : PreconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact469 : CountablyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact458 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact470 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact469 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact471 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact472 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition473 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h857 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h858 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h857
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h858
  have h856 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h857
    let h_nonempty := h858
    exact (inferInstance))
  exact h856
theorem fact474 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have _h859 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition473
  propLogic0 _ _ _ fact458 fact451 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact475 : LindelofSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact476 : LocallyPathConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact450 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact477 : LocallyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact476 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact478 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact471 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact479 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact480 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact479 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact481 : NormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact460 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact482 : ¬(R0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic9 _ _ _ fact451 fact478 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact483 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact484 : TopologicalSpace.SeparableSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact452 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact485 : SeqCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ _ fact458 fact466 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact486 : SigmaCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact458 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact487 : ¬(TotallyDisconnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact488 : ¬(TotallySeparatedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact479 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact489 : ¬(T25Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact479 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact490 : WeaklyLocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact458 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact491 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact465 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact492 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact493 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact494 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact495 : R0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact494 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact496 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact497 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact498 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact499 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic19 _ _ _ fact495 fact498 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact500 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact499 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact501 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact502 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic47 _ _ _ fact501 fact494 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact503 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact504 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact503 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact505 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic12 _ _ _ fact502 fact504 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact506 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact507 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact506 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact508 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact509 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic17 _ _ _ fact507 fact493 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact510 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic19 _ _ _ fact502 fact504 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact511 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact510 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact512 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact513 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact505 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact514 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact515 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact509 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact516 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact517 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact509 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact518 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact494 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact519 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact520 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic19 _ _ _ fact519 fact497 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact521 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact520 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact522 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact520 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact523 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact524 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact525 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact526 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic28 _ _ fact525 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact527 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact528 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact529 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact530 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact527 fact529 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact531 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact532 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact533 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact534 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact527 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact535 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact534 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact536 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact537 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact527 fact536 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact538 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact537 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact539 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact529 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact540 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic29 _ _ _ _ fact527 fact539 fact526 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition541 : Nonempty TopologyByExample.ContinuumCube := by
  have h964 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h964
theorem fact542 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h965 : Nonempty TopologyByExample.ContinuumCube := condition541
  propLogic1 _ _ fact539 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact543 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact527 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact544 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact545 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact546 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact545 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact547 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact546 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact548 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact549 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact548 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact550 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact527 fact529 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact551 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact527 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact552 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ _ fact529 fact551 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact553 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact540 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact554 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact555 : T0Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact539 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact556 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ _ fact533 fact538 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact557 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact556 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact558 : T25Space TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact555 fact552 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact559 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ _ fact547 fact548 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition560 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h1001 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1001
  have h1000 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1001
    exact (inferInstance))
  exact h1000
theorem fact561 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h999 : Nonempty ℕ := condition113
  have _h1002 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic78 _ _ _ fact93 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact562 : ¬(CompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact561 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact563 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact564 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact563 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact565 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact564 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact566 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact565 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact567 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact126 fact566 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact568 : RegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic54 _ _ fact567 («conditional_rule.countable-power-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact569 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact570 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact107 fact569 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact571 : SecondCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic54 _ _ fact570 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact572 : HereditarilyLindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact571 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact573 : PerfectlyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic15 _ _ _ fact568 fact572 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact574 : CompletelyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact575 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact96 fact565 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact576 : CompletelyRegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic54 _ _ fact575 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact577 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1033 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic36 _ _ fact103 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact578 : ¬(CountablyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic30 _ _ fact577 («conditional_rule.countable-power-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact579 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact569 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact580 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact108 fact579 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact581 : FirstCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic54 _ _ fact580 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact582 : LindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic1 _ _ fact571 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact583 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1046 : Nonempty ℕ := condition113
  have _h1047 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic78 _ _ _ fact99 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact584 : ¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic105 _ _ _ fact583 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact585 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1052 : Nonempty ℕ := condition113
  have _h1053 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic78 _ _ _ fact119 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact586 : ¬(LocallyPathConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic106 _ _ _ fact585 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact587 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact563 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact588 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1063 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1063
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1063
    exact (not_subsingleton X))
theorem fact589 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact587 fact588 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact590 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact591 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1066 : Nonempty ℕ := condition113
  have _h1067 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic77 _ _ _ fact590 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact592 : ¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact591 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact593 : NormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic15 _ _ _ fact568 fact582 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact594 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact569 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact595 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact128 fact594 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact596 : TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic54 _ _ fact595 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact597 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic4 _ _ fact577 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact598 : ¬(SeqCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact597 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact599 : ¬(SigmaCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic97 _ _ fact561 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact600 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact563 fact588 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact601 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1088 : Nonempty ℕ := condition113
  have _h1089 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic77 _ _ _ fact600 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact602 : ¬(T0Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact601 («conditional_rule.countable-power-t0» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact603 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact600 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact604 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1096 : Nonempty ℕ := condition113
  have _h1097 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic77 _ _ _ fact603 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact605 : ¬(T1Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact604 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact606 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1102 : Nonempty ℕ := condition113
  have _h1103 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic77 _ _ _ fact589 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact607 : ¬(T2Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact606 («conditional_rule.countable-power-t2» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact608 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact563 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact609 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact563 fact588 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact610 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact608 fact609 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact611 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1114 : Nonempty ℕ := condition113
  have _h1115 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic77 _ _ _ fact610 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact612 : ¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact611 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact613 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact589 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact614 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1122 : Nonempty ℕ := condition113
  have _h1123 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic77 _ _ _ fact613 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact615 : ¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact614 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact616 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact589 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact617 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h1130 : Nonempty ℕ := condition113
  have _h1131 : Nonempty (WithTopology (ℝ) ⊤) := condition560
  propLogic77 _ _ _ fact616 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact618 : ¬(T25Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic59 _ _ fact617 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact619 : ¬(WeaklyLocallyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic97 _ _ fact561 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact620 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact95 fact564 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact621 : ZeroDimensionalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic54 _ _ fact620 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact622 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact563 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact623 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact622 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact624 : CompletelyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h1145 : Nonempty ℕ := condition113
  propLogic55 _ _ _ fact91 fact623 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact625 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact622 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact626 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h1150 : Nonempty ℕ := condition113
  propLogic55 _ _ _ fact91 fact625 («conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact627 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact628 : LindelofSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic121 _ _ _ _ _ fact102 fact627 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact629 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact630 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact631 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact630 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact632 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact631 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact633 : LocallyConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact629 fact632 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact634 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact635 : LocallyPathConnectedSpace ℕ :=
  propLogic2 _ _ fact634 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact636 : LocallyPathConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact635 fact631 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact637 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact563 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact638 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact639 : NormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h1174 : Nonempty ℕ := condition113
  propLogic57 _ _ _ fact91 fact638 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact640 : TopologyByExample.PSpace ℕ :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact641 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic5 _ _ _ fact632 fact564 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact642 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact641 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact643 : TopologyByExample.PSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact640 fact642 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact644 : PerfectlyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h1185 : Nonempty ℕ := condition113
  propLogic57 _ _ _ fact91 fact622 («conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact645 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact646 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact627 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact647 : SigmaCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact645 fact646 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact648 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact649 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact569 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact650 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact648 fact649 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact651 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact652 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact627 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact653 : WeaklyLocallyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic120 _ _ _ fact651 fact652 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact654 : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_sigmaCompactSpace
theorem fact655 : ¬(CompactSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact654 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact656 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.submetrizableSpace
theorem fact657 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact656 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedRadius)))
theorem fact658 : T25Space TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact657 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedRadius)))
theorem fact659 : T2Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact658 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedRadius)))
theorem fact660 : T1Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact659 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedRadius)))
theorem fact661 : R0Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DeletedRadius)))
theorem fact662 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_semiregularSpace
theorem fact663 : ¬(RegularSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedRadius)))
theorem fact664 : ¬(CompletelyRegularSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact665 : ¬(NormalSpace TopologyByExample.DeletedRadius) :=
  propLogic19 _ _ _ fact661 fact664 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact666 : ¬(CompletelyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact665 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact667 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.pathPreconnectedSpace
theorem fact668 : PreconnectedSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact667 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact669 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_pseudocompactSpace
theorem fact670 : ¬(CountablyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact669 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedRadius)))
theorem fact671 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.separableSpace
theorem fact672 : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_secondCountableTopology
theorem fact673 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedRadius) :=
  propLogic12 _ _ _ fact671 fact672 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact674 : ¬(DiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact673 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedRadius)))
theorem fact675 : FirstCountableTopology TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition676 : Nonempty TopologyByExample.DeletedRadius := by
  have h1234 : Nonempty TopologyByExample.DeletedRadius := inferInstance
  exact h1234
theorem fact677 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedRadius :=
  have _h1235 : Nonempty TopologyByExample.DeletedRadius := condition676
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedRadius)))
theorem fact678 : ¬(IndiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic3 _ _ fact672 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact679 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.metacompactSpace
theorem fact680 : LindelofSpace TopologyByExample.DeletedRadius :=
  propLogic120 _ _ _ fact671 fact679 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.DeletedRadius)))
theorem fact681 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.locallyArcConnectedSpace
theorem fact682 : LocallyPathConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic2 _ _ fact681 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact683 : LocallyConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact682 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact684 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact666 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact685 : ¬(SeqCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact670 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact686 : T0Space TopologyByExample.DeletedRadius :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedRadius)))
theorem fact687 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact668 fact674 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact688 : ¬(TotallySeparatedSpace TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact687 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedRadius)))
theorem fact689 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact680 fact654 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact690 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedRadius) :=
  propLogic6 _ _ _ fact668 fact678 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact691 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact692 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h1262 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1262
  have h1263 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1262
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1263
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1262
    let h_infinite := h1263
    exact (Infinite.not_finite))
theorem fact693 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic20 _ _ _ fact691 fact692 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact694 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact695 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact694 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact696 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact692 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact697 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic20 _ _ _ fact691 fact696 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact698 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h1274 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1274
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1274
    exact (not_countable))
theorem fact699 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic19 _ _ _ fact691 fact698 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact700 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic40 _ _ _ fact691 fact698 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact701 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact702 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic19 _ _ _ fact701 fact693 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact703 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact704 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact703 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact705 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact703 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact706 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact705 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition707 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h1293 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1293
  have h1294 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1293
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h1294
  have h1292 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h1293
    let h_infinite := h1294
    exact (inferInstance))
  exact h1292
theorem fact708 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h1295 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition707
  propLogic1 _ _ fact706 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact709 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact700 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact710 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact711 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact712 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact713 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact701 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact714 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact697 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact715 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact703 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact716 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact717 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic17 _ _ _ fact716 fact698 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact718 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact699 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact719 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic21 _ _ _ fact703 fact693 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact720 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic4 _ _ fact709 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact721 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact716 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact722 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic15 _ _ _ fact694 fact721 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact723 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic1 _ _ fact722 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact724 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic7 _ _ _ fact721 fact715 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact725 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact726 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact727 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact728 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact729 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact728 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact730 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact731 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic70 _ _ _ fact730 fact727 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact732 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact731 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact733 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact734 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact733 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact735 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact734 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact736 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact737 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact736 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact738 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic13 _ _ fact727 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact739 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact740 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact739 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact741 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact742 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact741 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact743 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact744 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition745 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h1350 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h1350
theorem fact746 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1351 : Nonempty TopologyByExample.EverywhereDoubledLine := condition745
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact747 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact748 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic19 _ _ _ fact747 fact726 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact749 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact738 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact750 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact751 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact747 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact752 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact751 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact753 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic17 _ _ _ fact736 fact726 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact754 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact753 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact755 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact742 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact756 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact749 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact757 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact740 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact758 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact749 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact759 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact726 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact760 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact761 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic6 _ _ _ fact737 fact759 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact762 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact753 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact763 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact753 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact764 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact750 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact765 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic6 _ _ _ fact737 fact748 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact766 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact767 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact768 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact769 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact767 fact768 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact770 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact769 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact771 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact766 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact772 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact773 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact774 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact773 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact775 : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
theorem fact776 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact766 fact768 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact777 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact778 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact777 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact779 : ParacompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.paracompactSpace
theorem fact780 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FortissimoSierpinski :=
  propLogic1 _ _ fact779 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact781 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact782 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact781 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact783 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact782 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact784 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact785 : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
theorem fact786 : ¬(LocallyPathConnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact785 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact787 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact773 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact788 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact771 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact789 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact790 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact772 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact791 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact766 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact792 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic14 _ _ _ fact791 fact769 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact793 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact776 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact794 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact795 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact796 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact795 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact797 : ¬(TotallyDisconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact795 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact798 : ¬(TotallySeparatedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact796 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact799 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact796 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact800 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact784 fact769 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact801 : ¬(ZeroDimensionalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact774 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact802 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) :=
  have h1440 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h1440
  (by
    let X := ℝ
    let h_uncountable := h1440
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact803 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact804 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) :=
  have h1445 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h1445
  (by
    let X := ℝ
    let h_uncountable := h1445
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact805 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic6 _ _ _ fact803 fact804 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact806 : ¬(CompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact805 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact807 : LindelofSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact808 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact802 fact804 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)) (h2 := h2))
theorem fact809 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic4 _ _ fact808 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact810 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic14 _ _ _ fact807 fact809 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact811 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact810 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact812 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact813 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact812 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact814 : ¬(CountablyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic40 _ _ _ fact807 fact806 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact815 : RegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact813 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact816 : R0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact817 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact802 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact818 : T0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact817 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact819 : T1Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic47 _ _ _ fact816 fact818 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact820 : ¬(FirstCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic122 _ _ _ _ fact819 fact802 fact811 (fun _ _ _ ↦ «conditional_rule.t1-first-countable-almost-discrete-implies-completely-metrizable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact821 : ¬(HereditarilyLindelofSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic4 _ _ fact808 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact822 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic21 _ _ _ fact807 fact821 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact823 : ¬(SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic14 _ _ _ fact817 fact805 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact824 : T25Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic7 _ _ _ fact818 fact815 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact825 : T2Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact824 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact826 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic15 _ _ _ fact812 fact818 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact827 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact826 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact828 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic6 _ _ _ fact807 fact805 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact829 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact830 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact831 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact832 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact833 : TopologyByExample.RealcompactSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ _ fact830 fact832 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.Helly.Space)))
theorem fact834 : CompletelyRegularSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact833 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact835 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact836 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact835 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact837 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact838 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact837 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact839 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact840 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact839 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact841 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact830 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact842 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact841 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Helly.Space)))
theorem fact843 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic21 _ _ _ fact840 fact838 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact844 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact845 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact844 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact846 : T1Space TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition847 : Nonempty TopologyByExample.Helly.Space := by
  have h1513 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1513
theorem fact848 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1514 : Nonempty TopologyByExample.Helly.Space := condition847
  propLogic1 _ _ fact846 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact849 : SigmaCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact830 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact850 : LindelofSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact849 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Helly.Space)))
theorem fact851 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact852 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact851 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact853 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact852 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact854 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact831 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact855 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact854 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact856 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ _ fact830 fact832 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact857 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact830 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact858 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ _ fact832 fact857 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact859 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact837 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact860 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact861 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact860 fact841 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact862 : T0Space TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact846 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact863 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic6 _ _ _ fact836 fact843 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact864 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact863 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact865 : T25Space TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact862 fact858 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact866 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic6 _ _ _ fact853 fact854 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact867 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact868 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact869 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic55 _ _ _ fact867 fact868 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact870 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact871 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact872 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact871 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact873 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic54 _ _ fact872 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact874 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic55 _ _ _ fact867 fact873 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition875 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1566 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1566
theorem fact876 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1567 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition875
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact877 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic56 _ _ _ fact867 fact876 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact878 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact879 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic55 _ _ _ fact867 fact878 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact880 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact881 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact880 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact882 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic54 _ _ fact881 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact883 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic55 _ _ _ fact867 fact882 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact884 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact885 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic57 _ _ _ fact867 fact884 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact886 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact887 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic54 _ _ fact886 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact888 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic57 _ _ _ fact867 fact887 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact889 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact890 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact891 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact880 fact890 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact892 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact893 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic40 _ _ _ fact889 fact892 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact894 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic59 _ _ fact893 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact895 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic60 _ _ _ fact867 fact894 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact896 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1601 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition875
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact897 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic60 _ _ _ fact867 fact896 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact898 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic3 _ _ fact897 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact899 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact900 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic57 _ _ _ fact867 fact899 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact901 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h1611 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition875
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact902 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic60 _ _ _ fact867 fact901 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact903 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic54 _ _ fact880 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact904 : SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic57 _ _ _ fact867 fact903 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact905 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact880 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact906 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic54 _ _ fact905 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact907 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic57 _ _ _ fact867 fact906 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact908 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact909 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic57 _ _ _ fact867 fact908 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact910 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact911 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic57 _ _ _ fact867 fact910 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact912 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic52 _ _ fact867 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact913 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact912 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact914 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic24 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact915 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic57 _ _ _ fact867 fact914 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact916 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic19 _ _ _ fact915 fact897 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact917 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic52 _ _ fact867 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact918 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic3 _ _ fact917 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact919 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact916 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact920 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic4 _ _ fact916 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact921 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic52 _ _ fact867 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact922 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact923 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h1660 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1660
  (by
    let X := ℕ
    let h_infinite := h1660
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact924 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact923 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact925 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1664 : Countable ℕ := inferInstance
  let : Countable ℕ := h1664
  have h1665 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1665
  (by
    let X := ℕ
    let h_countable := h1664
    let h_infinite := h1665
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact926 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact925 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact927 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ _ fact924 fact926 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact928 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact927 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact929 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ fact928 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact930 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic56 _ _ _ fact922 fact929 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition931 : Nonempty (CofiniteTopology ℕ) := by
  have h1674 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1674
  have h1673 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1674
    exact (inferInstance))
  exact h1673
theorem fact932 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1675 : Nonempty (CofiniteTopology ℕ) := condition931
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact933 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic56 _ _ _ fact922 fact932 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact934 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact935 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic55 _ _ _ fact922 fact934 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact936 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1686 : Countable ℕ := inferInstance
  let : Countable ℕ := h1686
  (by
    let X := ℕ
    let h_countable := h1686
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact937 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact938 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic54 _ _ fact937 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact939 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic55 _ _ _ fact922 fact938 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact940 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact941 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic54 _ _ fact940 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact942 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact922 fact941 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact943 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1699 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1699
  (by
    let X := ℕ
    let h_infinite := h1699
    exact (inferInstance))
theorem fact944 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact943 fact925 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact945 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ fact944 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact946 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic60 _ _ _ fact922 fact945 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact947 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1706 : Nonempty (CofiniteTopology ℕ) := condition931
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℕ)))
theorem fact948 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic60 _ _ _ fact922 fact947 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact949 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact948 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact950 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact951 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact922 fact950 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact952 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1716 : Nonempty (CofiniteTopology ℕ) := condition931
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact953 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic60 _ _ _ fact922 fact952 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact954 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact955 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic54 _ _ fact954 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact956 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact922 fact955 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact957 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact958 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact922 fact957 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact959 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic52 _ _ fact922 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact960 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact959 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact961 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic24 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact962 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact922 fact961 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact963 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic19 _ _ _ fact962 fact948 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact964 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact963 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact965 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact966 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact967 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact966 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact968 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ fact967 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact969 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic55 _ _ _ fact965 fact968 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition970 : Nonempty TopologyByExample.CountableBouquet := by
  have h1750 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h1750
theorem fact971 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1751 : Nonempty TopologyByExample.CountableBouquet := condition970
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact972 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic56 _ _ _ fact965 fact971 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact973 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact974 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic55 _ _ _ fact965 fact973 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact975 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact976 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic59 _ _ fact975 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact977 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic56 _ _ _ fact965 fact976 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact978 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact979 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic57 _ _ _ fact965 fact978 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact980 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact981 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact980 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact982 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ fact981 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact983 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic57 _ _ _ fact965 fact982 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact984 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact985 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact984 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact986 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ fact985 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact987 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic57 _ _ _ fact965 fact986 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact988 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1781 : Nonempty TopologyByExample.CountableBouquet := condition970
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact989 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic60 _ _ _ fact965 fact988 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact990 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact991 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact992 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic57 _ _ _ fact965 fact991 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact993 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1791 : Nonempty TopologyByExample.CountableBouquet := condition970
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact994 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic60 _ _ _ fact965 fact993 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact995 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact975 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact996 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic59 _ _ fact995 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact997 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic60 _ _ _ fact965 fact996 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact998 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact999 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic54 _ _ fact998 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1000 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic57 _ _ _ fact965 fact999 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1001 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1002 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic57 _ _ _ fact965 fact1001 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1003 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ fact965 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1004 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact1003 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1005 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic24 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1006 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic57 _ _ _ fact965 fact1005 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1007 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic19 _ _ _ fact1006 fact989 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1008 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ fact965 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1009 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic3 _ _ fact1008 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1010 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact1007 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1011 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact1007 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact1012 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ fact965 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1013 : CompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (WithTopology Bool ⊤)))
theorem fact1014 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1015 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1014 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1016 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1015 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1017 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ _ fact1016 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1018 : Nonempty (WithTopology Bool ⊤) := by
  have h1839 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1839
  have h1838 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1839
    exact (inferInstance))
  exact h1838
theorem fact1019 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1840 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact1020 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact1021 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1022 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1023 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1024 : FirstCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ _ fact1023 («conditional_rule.open-extension-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1025 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact1026 : LindelofSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-lindelof» (X := (WithTopology Bool ⊤)))
theorem fact1027 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1014 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1028 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1027 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1029 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ _ fact1028 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1030 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ _ fact1027 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1031 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1864 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact1032 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact1033 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1034 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1871 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1035 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1874 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact1036 : SecondCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ _ fact1022 («conditional_rule.open-extension-second-countable» (X := (WithTopology Bool ⊤)))
theorem fact1037 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1022 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact1038 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ _ fact1037 («conditional_rule.open-extension-separable» (X := (WithTopology Bool ⊤)))
theorem fact1039 : SeqCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1040 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact1041 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1889 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1889
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1889
    exact (not_subsingleton X))
theorem fact1042 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact1014 fact1041 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1043 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic23 _ _ fact1042 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact1044 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1893 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact1045 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1896 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact1046 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1899 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1047 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1902 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact1048 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1905 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact1049 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact1050 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1910 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact1051 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact1052 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1053 : Nonempty TopologyByExample.KirchSpace := by
  have h1914 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1914
theorem fact1054 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1915 : Nonempty TopologyByExample.KirchSpace := condition1053
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact1055 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact1051 fact1054 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1056 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact1057 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact1058 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact1059 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1058 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact1060 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic123 _ _ _ _ fact1056 fact1057 fact1059 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1061 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1060 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact1062 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact1057 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact1063 : R0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact1064 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1059 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1065 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic19 _ _ _ fact1063 fact1064 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1066 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1065 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1067 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact1068 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact1067 fact1054 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1069 : LindelofSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact1051 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KirchSpace)))
theorem fact1070 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact1071 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic47 _ _ _ fact1051 fact1062 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1072 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic40 _ _ _ fact1071 fact1068 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact1073 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1059 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1074 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic40 _ _ _ fact1057 fact1055 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1075 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ fact1066 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1076 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic47 _ _ _ fact1051 fact1056 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
theorem fact1077 : TopologicalSpace.SeparableSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact1051 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KirchSpace)))
theorem fact1078 : ¬(SeqCompactSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ fact1060 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact1079 : SigmaCompactSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact1051 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact1080 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact1081 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact1067 fact1054 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1082 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact1083 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact1082 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact1084 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic21 _ _ _ fact1057 fact1059 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1085 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ fact1064 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1086 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact1087 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1088 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1967 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h1966 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact1087 h1967
    exact h1966
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1089 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1971 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1970 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1087 h1971
    exact h1970
theorem fact1090 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1091 : RegularSpace TopologyByExample.LongRay :=
  propLogic5 _ _ _ fact1089 fact1090 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1092 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic5 _ _ _ fact1091 fact1090 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1093 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact1094 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1093 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact1095 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1096 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact1097 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1096 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact1098 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact1099 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1098 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact1100 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1099 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact1101 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact1102 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact1089 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1103 : Nonempty TopologyByExample.LongRay := by
  have h1985 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1985
theorem fact1104 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h1986 : Nonempty TopologyByExample.LongRay := condition1103
  propLogic1 _ _ fact1102 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact1105 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1098 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact1106 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic17 _ _ _ fact1097 fact1086 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact1107 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1108 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1107 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1109 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1108 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1110 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1095 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1111 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1110 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1112 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1106 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1113 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact1102 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1114 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact1094 fact1100 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact1115 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1114 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact1116 : T25Space TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact1113 fact1091 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1117 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact1094 fact1105 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact1118 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1119 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1120 : CompactSpace Unit :=
  propLogic120 _ _ _ fact1118 fact1119 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1121 : Subsingleton Unit := inferInstance
theorem fact1122 : IndiscreteTopology Unit :=
  propLogic1 _ _ fact1121 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1123 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact1122 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1124 : CompletelyNormalSpace Unit :=
  propLogic1 _ _ fact1123 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1125 : CountablyCompactSpace Unit :=
  propLogic2 _ _ fact1120 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1126 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1127 : DiscreteTopology Unit :=
  propLogic1 _ _ fact1121 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1128 : ExtremallyDisconnected Unit :=
  propLogic2 _ _ fact1127 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1129 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact1119 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1130 : FirstCountableTopology Unit :=
  propLogic1 _ _ fact1129 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1131 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1132 : T0Space Unit :=
  propLogic2 _ _ fact1131 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1133 : Nonempty Unit := by
  have h2033 : Nonempty Unit := inferInstance
  exact h2033
theorem fact1134 : TopologyByExample.HasClosedPoint Unit :=
  have _h2034 : Nonempty Unit := condition1133
  propLogic0 _ _ _ fact1120 fact1132 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1135 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact1126 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1136 : LocallyPathConnectedSpace Unit :=
  propLogic2 _ _ fact1126 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1137 : T2Space Unit :=
  propLogic2 _ _ fact1126 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1138 : NormalSpace Unit :=
  propLogic0 _ _ _ fact1120 fact1137 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1139 : SeqCompactSpace Unit :=
  propLogic2 _ _ fact1122 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1140 : WeaklyLocallyCompactSpace Unit :=
  propLogic2 _ _ fact1120 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1141 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h2054 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2054
  (by
    let X := ℝ
    let h_uncountable := h2054
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact1142 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1143 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1144 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h2060 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2060
  have h2059 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h2060
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h2059
theorem fact1145 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h2061 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1144
  propLogic1 _ _ fact1143 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1146 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact1147 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic15 _ _ _ fact1143 fact1146 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1148 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact1149 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1148 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1150 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact1147 fact1149 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1151 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic17 _ _ _ fact1145 fact1150 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1152 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact1142 fact1151 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1153 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact1152 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1154 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2073 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic30 _ _ fact1153 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1155 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic59 _ _ fact1154 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1156 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have h2078 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1144
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2078
  have h2079 : Nonempty (WithTopology Bool ⊤) := condition1018
  let : Nonempty (WithTopology Bool ⊤) := h2079
  have h2077 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  exact h2077
theorem fact1157 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2080 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1158 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1159 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1160 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ _ fact1146 fact1143 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1161 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact1162 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1161 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1163 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic40 _ _ _ fact1160 fact1162 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1164 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1165 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2096 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic30 _ _ fact1164 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1166 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic59 _ _ fact1165 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1167 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1168 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1169 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact1168 fact1028 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1170 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic54 _ _ fact1169 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1171 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact1160 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1172 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic40 _ _ _ fact1171 fact1162 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1173 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2113 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1144
  have _h2114 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic64 _ _ _ fact1172 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1174 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic59 _ _ fact1173 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1175 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2118 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1176 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1177 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1178 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2125 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1179 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2128 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1180 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h2134 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h2134
  (by
    let X := ℝ
    let h_uncountable := h2134
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact1181 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact1180 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1182 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2136 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic30 _ _ fact1181 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1183 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic59 _ _ fact1182 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1184 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2141 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic30 _ _ fact1180 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1185 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic59 _ _ fact1184 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1186 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1187 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h2148 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition1144
  have _h2149 : Nonempty (WithTopology Bool ⊤) := condition1018
  propLogic65 _ _ _ fact1042 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact1188 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic59 _ _ fact1187 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1189 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2153 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1190 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2156 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1191 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2159 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1192 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2162 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1193 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2165 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1194 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic24 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1195 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2170 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1156
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1196 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1197 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1198 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1197 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1199 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ _ fact1198 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1200 : Nonempty TopologyByExample.RadialInterval := by
  have h2179 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h2179
theorem fact1201 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2180 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1202 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1203 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1204 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1205 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic23 _ _ fact1204 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1206 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1207 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1208 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1209 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1208 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1210 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1209 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1211 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ _ fact1210 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1212 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ _ fact1209 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1213 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2201 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1214 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1215 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1216 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2208 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1217 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2211 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1218 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1204 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1219 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic23 _ _ fact1218 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1220 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1221 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1197 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1222 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic124 _ _ _ fact1220 fact1221 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1223 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic23 _ _ fact1222 («conditional_rule.open-extension-separable» (X := (TopologyByExample.RadialInterval)))
theorem fact1224 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1225 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1226 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1227 : T0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1226 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1228 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ _ fact1227 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1229 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2232 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RadialInterval)))
theorem fact1230 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2235 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1231 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2238 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.RadialInterval)))
theorem fact1232 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2241 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.RadialInterval)))
theorem fact1233 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2244 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1234 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic24 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1235 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2249 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RadialInterval)))
theorem fact1236 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic53 _ _ _ fact872 fact150 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1237 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic54 _ _ fact1236 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1238 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h2257 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition875
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2257
  have h2256 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h2256
theorem fact1239 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2258 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1238
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1240 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic53 _ _ _ fact881 fact161 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1241 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic54 _ _ fact1240 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1242 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1243 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1244 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic53 _ _ _ fact886 fact175 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1245 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic54 _ _ fact1244 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1246 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic58 _ _ _ fact893 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1247 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic59 _ _ fact1246 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1248 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1249 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2279 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1238
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1250 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h2282 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition1238
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1251 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic61 _ _ _ fact169 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1252 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic59 _ _ fact1251 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1253 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic53 _ _ _ fact905 fact176 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact1254 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic54 _ _ fact1253 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1255 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1256 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic24 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact1257 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1258 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact872 fact967 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1259 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ fact1258 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1260 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := by
  have h2304 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition875
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h2304
  have h2303 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := inferInstance
  exact h2303
theorem fact1261 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h2305 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1260
  propLogic26 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1262 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1263 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1264 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic61 _ _ _ fact975 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1265 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic59 _ _ fact1264 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1266 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1267 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1268 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact886 fact981 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1269 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ fact1268 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1270 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact893 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1271 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic59 _ _ fact1270 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1272 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1273 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1274 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h2332 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1260
  propLogic26 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1275 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h2335 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition1260
  propLogic26 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1276 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic61 _ _ _ fact995 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1277 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic59 _ _ fact1276 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1278 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact905 fact998 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1279 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic54 _ _ fact1278 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1280 : SeqCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1281 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1282 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic24 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact1283 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1284 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1283 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1285 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1286 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2354 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2353 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1285 h2354
    exact h2353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1287 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2358 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2357 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1285 h2358
    exact h2357
theorem fact1288 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1289 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ _ fact1287 fact1288 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1290 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ _ fact1289 fact1288 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1291 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1292 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1291 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1293 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1294 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1295 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1296 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1295 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1297 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact1298 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1287 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1299 : Nonempty TopologyByExample.OpenLongRay := by
  have h2368 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h2368
theorem fact1300 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2369 : Nonempty TopologyByExample.OpenLongRay := condition1299
  propLogic1 _ _ fact1298 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1301 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1302 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1301 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1303 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1304 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic14 _ _ _ fact1294 fact1303 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1305 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1306 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1305 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1307 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1306 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1308 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1301 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1309 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1286 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1310 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact1293 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1311 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1310 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1312 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact1283 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1313 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact1304 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1314 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1298 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1315 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact1292 fact1296 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1316 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact1315 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1317 : T25Space TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1314 fact1289 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1318 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact1292 fact1302 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1319 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1320 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1321 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1322 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1321 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1323 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ _ fact1320 fact1322 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1324 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1325 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1326 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1327 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1328 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1327 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1329 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1326 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1330 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ _ fact1328 fact1329 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1331 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1330 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1332 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1333 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1332 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1334 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1333 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1335 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1325 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1336 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1335 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1337 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1319 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1338 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1320 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1339 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2426 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2426
theorem fact1340 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2427 : Nonempty TopologyByExample.PosetTwoZeros := condition1339
  propLogic0 _ _ _ fact1325 fact1338 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1341 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1324 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1342 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1327 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1343 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1332 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1344 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1319 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1345 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1329 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1346 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1347 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic47 _ _ _ fact1346 fact1333 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1348 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1347 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1349 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic47 _ _ _ fact1327 fact1337 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1350 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1327 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1351 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic47 _ _ _ fact1325 fact1320 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1352 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1325 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1353 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic99 _ _ _ _ fact1327 fact1346 fact1329 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1354 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1341 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1355 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1354 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1356 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1325 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1357 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ _ fact1343 fact1329 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1358 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1359 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic59 _ _ fact1358 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1360 : Nonempty (WithTopology (ℕ) ⊤) := by
  have h2465 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2465
  have h2464 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2465
    exact (inferInstance))
  exact h2464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1361 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h2467 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h2467
theorem fact1362 : ¬(CompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2466 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2468 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic61 _ _ _ fact1359 («conditional_rule.product-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1363 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1364 : ¬(CompletelyNormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2471 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  propLogic36 _ _ fact1363 («conditional_rule.product-completely-normal-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1365 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1366 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1365 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1367 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1366 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1368 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1369 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2483 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h2482 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1368 h2483
    exact h2482
theorem fact1370 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1371 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact1369 fact1370 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1372 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact1371 fact1370 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1373 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic54 _ _ fact1372 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1374 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ _ fact1367 fact1373 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1375 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1376 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1377 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1376 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1378 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2495 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h2492 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1368 fact1377 h2495
    exact h2492
theorem fact1379 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic54 _ _ fact1378 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1380 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1379 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1381 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic125 _ _ _ _ _ fact1375 fact1380 («conditional_rule.product-countably-compact-compact-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1382 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic17 _ _ _ fact1377 fact1358 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1383 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic30 _ _ fact1382 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1384 : ¬(LindelofSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2504 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  propLogic36 _ _ fact1383 («conditional_rule.product-lindelof-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1385 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1367 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1386 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1387 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1388 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1380 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1389 : NormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ fact1375 fact1385 fact1386 fact1387 fact1388 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1390 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic54 _ _ fact1371 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1391 : RegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ _ fact1385 fact1390 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1392 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1393 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic47 _ _ _ fact1375 fact1392 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1394 : SeqCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ _ fact1393 fact1379 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1395 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic97 _ _ fact1358 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1396 : ¬(SigmaCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2524 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2525 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic61 _ _ _ fact1395 («conditional_rule.product-sigma-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1397 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2530 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2530
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2530
    exact (not_subsingleton X))
theorem fact1398 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1365 fact1397 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1399 : ¬(T0Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2532 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2533 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic58 _ _ _ fact1398 («conditional_rule.product-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1400 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1398 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1401 : ¬(T1Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2538 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2539 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic58 _ _ _ fact1400 («conditional_rule.product-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1402 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1365 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1403 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic20 _ _ _ fact1392 fact1397 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1404 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic17 _ _ _ fact1402 fact1403 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1405 : ¬(T2Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2548 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2549 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic58 _ _ _ fact1404 («conditional_rule.product-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1406 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1365 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1407 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic9 _ _ _ fact1365 fact1397 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1408 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1406 fact1407 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1409 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2558 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2559 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic58 _ _ _ fact1408 («conditional_rule.product-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1410 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1404 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1411 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2564 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2565 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic58 _ _ _ fact1410 («conditional_rule.product-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1412 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1404 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1413 : ¬(T25Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2570 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2571 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic58 _ _ _ fact1412 («conditional_rule.product-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1414 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic97 _ _ fact1358 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1415 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2576 : Nonempty (WithTopology (ℕ) ⊤) := condition1360
  have _h2577 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1361
  propLogic61 _ _ _ fact1414 («conditional_rule.product-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1416 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1417 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1369 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1418 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic47 _ _ _ fact1416 fact1417 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1419 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic49 _ _ _ _ fact1369 fact1418 fact1370 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1420 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic54 _ _ fact1419 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1421 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ _ fact1366 fact1420 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1422 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic12 _ _ _ fact1197 fact1204 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1423 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic3 _ _ fact1422 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1424 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1198 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1425 : R0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1226 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact1426 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic5 _ _ _ fact1424 fact1425 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1427 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1428 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1427 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1429 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic13 _ _ fact1220 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact1430 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ _ fact1426 fact1227 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
theorem fact1431 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h2606 : Nonempty TopologyByExample.RadialInterval := condition1200
  propLogic1 _ _ fact1226 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1432 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1429 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact1433 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1426 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1434 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1422 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1435 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1432 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1436 : T25Space TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1430 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1437 : T2Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1436 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1438 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic17 _ _ _ fact1197 fact1204 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1439 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact890 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1440 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact1439 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1441 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1442 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1443 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact1441 fact1442 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1444 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact889 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1445 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1444 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1446 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact1443 fact1445 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1447 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact967 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1448 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1449 : R0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1448 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1450 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ _ fact1447 fact1449 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1451 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact1446 fact1450 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1452 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2647 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition875
  have _h2648 : Nonempty TopologyByExample.CountableBouquet := condition970
  propLogic26 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1453 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact880 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1454 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic40 _ _ _ fact1453 fact1439 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1455 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact1454 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1456 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact871 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1457 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact966 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1458 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact1456 fact1457 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1459 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1460 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1459 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1461 : LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact1453 fact1460 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1462 : NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact1443 fact1447 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1463 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  have _h2669 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition875
  have _h2670 : Nonempty TopologyByExample.CountableBouquet := condition970
  propLogic26 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1464 : PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact871 fact966 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1465 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1466 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1450 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1467 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic53 _ _ _ fact1465 fact1466 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1468 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic21 _ _ _ fact870 fact1439 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1469 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact1468 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1470 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact890 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1471 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1472 : ¬(LocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic67 _ _ _ _ fact1471 fact870 fact890 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1473 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic21 _ _ _ fact1465 fact1472 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1474 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic58 _ _ _ fact1473 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1475 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2694 : Nonempty TopologyByExample.LongRay := condition1103
  have _h2695 : Nonempty TopologyByExample.ContinuumCube := condition541
  propLogic22 _ _ _ fact1086 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1476 : ¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1475 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1477 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1478 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1477 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1479 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1478 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1480 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ _ _ fact1089 fact1090 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1481 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1092 fact531 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1482 : CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1480 fact1481 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1483 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic24 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact1484 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2 _ _ fact1483 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1485 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1486 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1484 fact1485 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1487 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic34 _ _ _ fact1102 fact1106 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact1488 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact1487 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1489 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2720 : Nonempty TopologyByExample.ContinuumCube := condition541
  propLogic30 _ _ fact1106 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1490 : ¬(LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1489 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1491 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact1492 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ _ fact1086 fact1094 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1493 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h2727 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h2724 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic7 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact1491 fact1492 h2727
    exact h2724
theorem fact1494 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1109 fact547 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1495 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1493 fact1494 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1496 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact1497 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic10 _ _ _ fact1492 fact1496 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1498 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact1497 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1499 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ fact1098 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact1500 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic3 _ _ fact1499 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1501 : ¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact1500 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1502 : ¬(NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1477 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1503 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact1499 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1504 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic32 _ _ _ _ fact1089 fact1090 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1505 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1091 fact552 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1506 : RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1504 fact1505 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1507 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ fact1111 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact1508 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact1507 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1509 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic23 _ _ fact1110 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact1510 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact1509 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1511 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1512 : ¬(SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1511 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1513 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2763 : Nonempty TopologyByExample.LongRay := condition1103
  have _h2764 : Nonempty TopologyByExample.ContinuumCube := condition541
  propLogic22 _ _ _ fact1112 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1514 : ¬(SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1513 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1515 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ fact1113 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact1516 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1113 fact555 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1517 : T0Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1515 fact1516 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1518 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ fact1102 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact1519 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1102 fact539 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1520 : T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1518 fact1519 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1521 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic38 _ _ _ fact1089 fact1090 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact1522 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1089 fact529 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1523 : T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1521 fact1522 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1524 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic39 _ _ _ fact1089 fact1090 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1525 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1116 fact558 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1526 : T25Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1524 fact1525 («conditional_rule.sum-urysohn» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1527 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1528 : CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1527 fact527 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1529 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact928 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1530 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1527 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1531 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1530 fact534 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1532 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact540 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1533 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1534 : LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1533 fact544 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1535 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact940 fact547 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1536 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact944 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1537 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic58 _ _ _ fact927 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1538 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact553 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1539 : TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact954 fact554 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1540 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact536 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1541 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1527 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1542 : SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1541 fact543 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1543 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1544 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1543 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1545 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1544 fact555 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1546 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1527 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1547 : WeaklyLocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic53 _ _ _ fact1546 fact551 («conditional_rule.sum-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1548 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1549 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1548 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1550 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1549 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1551 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1550 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1552 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic58 _ _ _ fact528 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1553 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1554 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1555 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic9 _ _ _ fact1553 fact1554 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1556 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1555 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1557 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1556 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1558 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1557 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1559 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1560 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1559 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1561 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic53 _ _ _ fact534 fact1560 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1562 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1560 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1563 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic53 _ _ _ fact535 fact1562 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1564 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic58 _ _ _ fact540 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1565 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact542 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1566 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1548 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1567 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1568 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1567 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1569 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic53 _ _ _ fact547 fact1568 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1570 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic53 _ _ _ fact546 fact1567 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1571 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic58 _ _ _ fact549 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1572 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1573 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1572 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1574 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic53 _ _ _ fact550 fact1573 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1575 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic58 _ _ _ fact548 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1576 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1556 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1577 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic58 _ _ _ fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1578 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1579 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic53 _ _ _ fact554 fact1578 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1580 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic58 _ _ _ fact536 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1581 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1549 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1582 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic53 _ _ _ fact555 fact1553 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1583 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1554 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1584 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1554 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1585 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1584 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1586 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1584 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1587 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1586 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1588 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1589 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic53 _ _ _ fact551 fact1588 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1590 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1591 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1590 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1592 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic58 _ _ _ fact528 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1593 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1594 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2907 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2906 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1593 h2907
    exact h2906
theorem fact1595 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1596 : RegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact1594 fact1595 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1597 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact1596 fact1595 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1598 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact531 fact1597 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1599 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1600 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1599 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1601 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact534 fact1600 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1602 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1600 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1603 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact535 fact1602 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1604 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic58 _ _ _ fact540 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1605 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic17 _ _ _ fact1600 fact1590 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1606 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1605 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1607 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1608 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1607 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1609 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1608 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1610 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact547 fact1609 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1611 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact546 fact1608 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1612 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic58 _ _ _ fact549 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1613 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2938 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2937 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic1 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1593 h2938
    exact h2937
theorem fact1614 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1613 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1615 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact550 fact1614 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1616 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic58 _ _ _ fact548 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1617 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact552 fact1596 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1618 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic58 _ _ _ fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1619 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1620 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1619 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1621 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1620 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1622 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic58 _ _ _ fact536 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1623 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1605 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1624 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1623 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1625 : T1Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1594 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1626 : T0Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1625 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1627 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact555 fact1626 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1628 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact539 fact1625 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1629 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact529 fact1594 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1630 : T25Space TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1626 fact1596 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1631 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact558 fact1630 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1632 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic53 _ _ _ fact551 fact1595 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1633 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1634 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic79 _ _ _ fact1367 fact1633 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1635 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1375 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1636 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1637 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic79 _ _ _ fact1635 fact1636 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1638 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact1633 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1639 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic79 _ _ _ fact1385 fact1638 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1640 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact1641 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic77 _ _ _ fact1640 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1642 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact1398 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1643 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact1400 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1644 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact1404 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1645 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact1408 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1646 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact1410 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1647 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic78 _ _ _ fact1412 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1648 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact1649 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier))) :=
  propLogic77 _ _ _ fact1648 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1650 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact1651 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact1638 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1652 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic47 _ _ _ fact1650 fact1651 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1653 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.NovakSpace.Carrier)) :=
  propLogic79 _ _ _ fact1366 fact1652 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1654 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1550 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1655 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic79 _ _ _ fact1560 fact879 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1656 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1548 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1657 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic79 _ _ _ fact1568 fact888 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1658 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic77 _ _ _ fact895 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1659 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic79 _ _ _ fact1578 fact907 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1660 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic78 _ _ _ fact1549 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1661 : ¬(T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic77 _ _ _ fact912 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1662 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic77 _ _ _ fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1663 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic79 _ _ _ fact1588 fact915 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1664 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact1665 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact1666 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic12 _ _ _ fact1664 fact1665 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1667 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 _ _ fact1666 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1668 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 _ _ fact1665 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1669 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 _ _ fact1668 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1670 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic24 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1671 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact1670 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))))
theorem fact1672 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact1673 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact1672 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1674 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic54 _ _ fact1673 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1675 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact1676 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic59 _ _ fact1675 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1677 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact1678 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ fact1664 fact1677 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1679 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic25 _ _ _ fact1678 fact1665 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1680 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic59 _ _ fact1679 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1681 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact1682 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic40 _ _ _ fact1677 fact1675 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1683 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic12 _ _ _ fact1681 fact1682 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1684 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 _ _ fact1683 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1685 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact1683 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1686 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 _ _ fact1685 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1687 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 _ _ fact1665 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1688 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic59 _ _ fact1682 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1689 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact1675 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1690 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic30 _ _ fact1689 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1691 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact1692 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic54 _ _ fact1691 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1693 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic54 _ _ fact1672 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1694 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact1679 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1695 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic59 _ _ fact1694 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1696 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact1697 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact1696 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1698 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic74 _ _ fact1697 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1699 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic75 _ _ fact1666 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1700 : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1701 : RegularSpace TopologyByExample.LongLexicographicProduct :=
  propLogic2 _ _ fact1700 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1702 : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_normalSpace
theorem fact1703 : ¬(ParacompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic19 _ _ _ fact1701 fact1702 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1704 : ¬(CompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic3 _ _ fact1703 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1705 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic30 _ _ fact1704 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1706 : ¬(CompletelyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic3 _ _ fact1702 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1707 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic30 _ _ fact1706 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1708 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic74 _ _ fact1700 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1709 : SeqCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
theorem fact1710 : CountablyCompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact1709 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1711 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic54 _ _ fact1710 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1712 : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
theorem fact1713 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic59 _ _ fact1712 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1714 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic24 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1715 : ¬(LindelofSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic25 _ _ _ fact1701 fact1702 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1716 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic59 _ _ fact1715 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1717 : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1718 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic2 _ _ fact1717 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1719 : PreconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1720 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1721 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
theorem fact1722 : ¬(Subsingleton TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1721 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1723 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic25 _ _ _ fact1720 fact1722 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1724 : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic10 _ _ _ fact1719 fact1723 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1725 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic30 _ _ fact1724 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1726 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic30 _ _ fact1702 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1727 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
theorem fact1728 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic40 _ _ _ fact1727 fact1712 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1729 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic59 _ _ fact1728 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1730 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic2 _ _ fact1701 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1731 : ¬(SecondCountableTopology TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1712 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1732 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic30 _ _ fact1731 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1733 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLexicographicProduct.not_countableChainCondition
theorem fact1734 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1733 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1735 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic59 _ _ fact1734 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1736 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic54 _ _ fact1709 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1737 : ¬(SigmaCompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1715 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1738 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic59 _ _ fact1737 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1739 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic75 _ _ fact1704 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongLexicographicProduct)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1740 : Nonempty TopologyByExample.LongLexicographicProduct := by
  have h3142 : Nonempty TopologyByExample.LongLexicographicProduct := inferInstance
  exact h3142
theorem fact1741 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  have _h3143 : Nonempty TopologyByExample.LongLexicographicProduct := condition1740
  propLogic26 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1742 : ¬(CompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic30 _ _ fact1476 («conditional_rule.uniform-cone-compact-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1743 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic30 _ _ fact1479 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1744 : CompletelyRegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ fact1482 («conditional_rule.uniform-cone-completely-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1745 : CountablyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ fact1486 («conditional_rule.uniform-cone-countably-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1746 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic59 _ _ fact1488 («conditional_rule.uniform-cone-first-countable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1747 : ¬(LindelofSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic59 _ _ fact1490 («conditional_rule.uniform-cone-lindelof» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1748 : LocallyConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact1495 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1749 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic30 _ _ fact1498 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1750 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic30 _ _ fact1501 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1751 : ¬(NormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic30 _ _ fact1502 («conditional_rule.uniform-cone-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1752 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic59 _ _ fact1503 («conditional_rule.uniform-cone-perfectly-normal» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1753 : RegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact1506 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1754 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic30 _ _ fact1508 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1755 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic59 _ _ fact1510 («conditional_rule.uniform-cone-separable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1756 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic59 _ _ fact1512 («conditional_rule.uniform-cone-sequentially-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1757 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic59 _ _ fact1514 («conditional_rule.uniform-cone-sigma-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1758 : T0Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ fact1517 («conditional_rule.uniform-cone-t0» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1759 : T1Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ fact1520 («conditional_rule.uniform-cone-t1» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1760 : T2Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact1523 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1761 : T25Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ fact1526 («conditional_rule.uniform-cone-urysohn» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1762 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic75 _ _ fact1476 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1763 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic30 _ _ fact1551 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1764 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic30 _ _ fact1552 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1765 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic75 _ _ fact1558 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1766 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ fact1561 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1767 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ fact1564 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1768 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ fact1566 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1769 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact1569 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1770 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic37 _ _ fact1570 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1771 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic30 _ _ fact1571 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1772 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic76 _ _ _ fact1574 fact1563 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1773 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ fact1575 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1774 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic30 _ _ fact1576 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1775 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic30 _ _ fact1577 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1776 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ fact1579 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1777 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ fact1580 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1778 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic59 _ _ fact1581 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1779 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ fact1582 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1780 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic75 _ _ fact1583 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1781 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic30 _ _ fact1585 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1782 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic75 _ _ fact1587 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1783 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic75 _ _ fact1551 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1784 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1785 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1786 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic15 _ _ _ fact1784 fact1785 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1787 : T2Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1786 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1788 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1789 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic12 _ _ _ fact1787 fact1788 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1790 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic36 _ _ fact1789 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1791 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1788 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1792 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic36 _ _ fact1791 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1793 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1784 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1794 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic127 _ _ fact1793 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1795 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic24 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1796 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1795 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))))
theorem fact1797 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1798 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1797 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1799 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic27 _ _ fact1798 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1800 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1801 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic27 _ _ fact1800 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1802 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic24 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.VaughanSpace)))
theorem fact1803 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1793 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1804 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic25 _ _ _ fact1803 fact1788 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1805 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic23 _ _ fact1804 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1806 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1791 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1807 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic12 _ _ _ fact1784 fact1806 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1808 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic36 _ _ fact1807 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1809 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic36 _ _ fact1788 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1810 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic23 _ _ fact1806 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1811 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1803 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1812 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1813 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1812 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1814 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1813 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1815 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic36 _ _ fact1814 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1816 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic23 _ _ fact1813 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1817 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1800 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1818 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1817 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1819 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic7 _ _ _ fact1818 fact1798 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1820 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic27 _ _ fact1819 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1821 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact1804 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1822 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic23 _ _ fact1821 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1823 : T0Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic127 _ _ fact1785 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.VaughanSpace)))
theorem fact1824 : T1Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact1787 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1825 : T1Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic127 _ _ fact1824 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1826 : T2Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic1 _ _ fact1787 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1827 : T25Space TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact1786 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1828 : T25Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic127 _ _ fact1827 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1829 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic75 _ _ fact1789 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1830 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact262 fact542 fact243 («conditional_rule.wedge-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1831 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ _ _ _ fact262 fact542 fact528 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1832 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1833 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic9 _ _ _ fact279 fact1832 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1834 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1833 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1835 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1834 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1836 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact262 fact542 fact1835 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1837 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact1838 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1837 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1839 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1838 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1840 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic81 _ _ _ _ _ fact262 fact542 fact1839 fact533 («conditional_rule.wedge-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1841 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic80 _ _ _ _ _ fact262 fact542 fact257 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1842 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ _ _ _ fact262 fact542 fact540 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1843 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic83 _ _ _ _ _ fact262 fact542 fact264 fact544 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1844 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic84 _ _ _ _ _ fact262 fact542 fact246 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1845 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic84 _ _ _ _ _ fact262 fact542 fact247 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1846 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1847 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1846 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1848 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic83 _ _ _ _ _ fact262 fact542 fact1847 fact550 («conditional_rule.wedge-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1849 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic84 _ _ _ _ _ fact262 fact542 fact271 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1850 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1833 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1851 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic84 _ _ _ _ _ fact262 fact542 fact1850 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1852 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic84 _ _ _ _ _ fact262 fact542 fact1834 («conditional_rule.wedge-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1853 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic85 _ _ _ _ _ fact262 fact542 fact553 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1854 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1855 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube)) :=
  propLogic83 _ _ _ _ _ fact262 fact542 fact1854 fact554 («conditional_rule.wedge-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1856 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic84 _ _ _ _ _ fact262 fact542 fact276 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1857 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic84 _ _ _ _ _ fact262 fact542 fact242 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1858 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.AttachedDispersionFan) (TopologyByExample.ContinuumCube))) :=
  propLogic84 _ _ _ _ _ fact262 fact542 fact285 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1859 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h3363 : Nonempty (CofiniteTopology ℕ) := condition931
  propLogic1 _ _ fact1543 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1860 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h3368 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3368
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact1861 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1862 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h3371 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h3372 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3371
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h3372
  have h3370 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h3371
    let h_nonempty := h3372
    exact (inferInstance))
  exact h3370
theorem fact1863 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h3373 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1862
  propLogic0 _ _ _ fact1860 fact1861 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1864 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact1863 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1865 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact1860 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1866 : CompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic128 _ _ _ _ _ fact1859 fact1864 fact1527 fact1865 («conditional_rule.wedge-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1867 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic129 _ _ _ _ _ fact1859 fact1864 fact928 («conditional_rule.wedge-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1868 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3384 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1862
  propLogic26 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1869 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1868 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1870 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic130 _ _ _ _ _ fact1859 fact1864 fact1869 («conditional_rule.wedge-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1871 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1860 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1872 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact1871 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1873 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic128 _ _ _ _ _ fact1859 fact1864 fact1530 fact1872 («conditional_rule.wedge-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1874 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact1875 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1874 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1876 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact1875 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1877 : FirstCountableTopology (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic128 _ _ _ _ _ fact1859 fact1864 fact937 fact1876 («conditional_rule.wedge-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1878 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1860 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1879 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1878 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1880 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact1879 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1881 : LindelofSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic131 _ _ _ _ _ fact1859 fact1864 fact1533 fact1880 («conditional_rule.wedge-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1882 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1883 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1882 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1884 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic131 _ _ _ _ _ fact1859 fact1864 fact940 fact1883 («conditional_rule.wedge-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1885 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic132 _ _ _ _ _ fact1859 fact1864 fact944 («conditional_rule.wedge-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1886 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3420 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1862
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1887 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1886 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1888 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic133 _ _ _ _ _ fact1859 fact1864 fact1887 («conditional_rule.wedge-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1889 : ¬(NormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic132 _ _ _ _ _ fact1859 fact1864 fact927 («conditional_rule.wedge-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1890 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3428 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1862
  propLogic26 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1891 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic133 _ _ _ _ _ fact1859 fact1864 fact1890 («conditional_rule.wedge-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1892 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic133 _ _ _ _ _ fact1859 fact1864 fact1868 («conditional_rule.wedge-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1893 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h3437 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h3437
  have h3438 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h3437
    let h_countable_bounded := h3438
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact1894 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1893 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1895 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic59 _ _ fact1894 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1896 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic133 _ _ _ _ _ fact1859 fact1864 fact1895 («conditional_rule.wedge-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1897 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic24 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1898 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic131 _ _ _ _ _ fact1859 fact1864 fact954 fact1897 («conditional_rule.wedge-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1899 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1900 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact1901 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1900 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1902 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ _ fact1860 fact1901 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1903 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact1902 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1904 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic131 _ _ _ _ _ fact1859 fact1864 fact1899 fact1903 («conditional_rule.wedge-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1905 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact1878 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1906 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic131 _ _ _ _ _ fact1859 fact1864 fact1541 fact1905 («conditional_rule.wedge-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1907 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact1861 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1908 : T0Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic131 _ _ _ _ _ fact1859 fact1864 fact1544 fact1907 («conditional_rule.wedge-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1909 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h3466 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1862
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1910 : ¬(T1Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic133 _ _ _ _ _ fact1859 fact1864 fact1909 («conditional_rule.wedge-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1911 : ¬(T2Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic133 _ _ _ _ _ fact1859 fact1864 fact1886 («conditional_rule.wedge-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1912 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic4 _ _ fact1886 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1913 : ¬(T25Space (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)))) :=
  propLogic133 _ _ _ _ _ fact1859 fact1864 fact1912 («conditional_rule.wedge-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact1914 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1860 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1915 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic54 _ _ fact1914 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1916 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (CofiniteTopology ℕ) (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic131 _ _ _ _ _ fact1859 fact1864 fact1546 fact1915 («conditional_rule.wedge-weakly-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
