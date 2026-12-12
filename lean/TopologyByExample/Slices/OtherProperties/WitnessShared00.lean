/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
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
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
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
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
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
public import TopologyByExample.Theorems.SquareConeArcs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch8Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact1 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact2 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact3 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact4 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact5 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact6 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact7 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact8 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact9 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact10 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact11 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact12 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact13 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact14 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact15 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact16 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact17 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact18 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact19 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact20 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact21 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact22 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact23 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact24 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact25 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact26 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact27 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact28 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact29 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact30 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact31 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact32 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact33 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact34 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic5 _ _ _ fact5 fact30 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact35 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact36 : ¬(Finite ℕ) :=
  have h51 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h51
  (by
    let X := ℕ
    let h_infinite := h51
    exact (Infinite.not_finite))
theorem fact37 : ¬(CompactSpace ℕ) :=
  propLogic6 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact38 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact37 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact39 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact40 : CompletelyRegularSpace ℕ :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact41 : CompletelyRegularSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact40 («conditional_rule.countable-power-completely-regular» (X := (ℕ)))
theorem fact42 : ¬(Subsingleton ℕ) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact43 : ¬(PreconnectedSpace ℕ) :=
  propLogic6 _ _ _ fact35 fact42 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact44 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact43 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact45 : Countable ℕ :=
  have h70 : Countable ℕ := inferInstance
  let : Countable ℕ := h70
  (by
    let X := ℕ
    let h_countable := h70
    exact (inferInstance))
theorem fact46 : LindelofSpace ℕ :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact47 : ¬(CountablyCompactSpace ℕ) :=
  propLogic9 _ _ _ fact46 fact37 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact48 : ¬(CountablyCompactSpace (ℕ → ℕ)) :=
  propLogic10 _ _ fact47 («conditional_rule.countable-power-countably-compact» (X := (ℕ)))
theorem fact49 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic11 _ _ fact42 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact50 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact51 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact52 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact53 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic8 _ _ fact52 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
theorem fact54 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact55 : T2Space ℕ :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact56 : T1Space ℕ :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition57 : Nonempty ℕ := by
  have h91 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h91
  have h90 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h91
    exact (inferInstance))
  exact h90
theorem fact58 : TopologyByExample.HasClosedPoint ℕ :=
  have _h92 : Nonempty ℕ := condition57
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℕ)))
theorem fact59 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic12 _ _ fact58 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
theorem fact60 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic8 _ _ fact51 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact61 : LindelofSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact62 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic13 _ _ _ fact43 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact63 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact64 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact63 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
theorem fact65 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact54 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact66 : ParacompactSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → ℕ)))
theorem fact67 : T2Space (ℕ → ℕ) :=
  propLogic8 _ _ fact55 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact68 : NormalSpace (ℕ → ℕ) :=
  propLogic15 _ _ _ fact66 fact67 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → ℕ)))
theorem fact69 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact63 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact70 : RegularSpace ℕ :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact71 : RegularSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact70 («conditional_rule.countable-power-regular» (X := (ℕ)))
theorem fact72 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact73 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact72 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact74 : ¬(SeqCompactSpace ℕ) :=
  propLogic16 _ _ _ fact54 fact37 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact75 : ¬(SeqCompactSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact74 («conditional_rule.countable-power-sequentially-compact» (X := (ℕ)))
theorem fact76 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic17 _ _ fact37 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact77 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact78 : T0Space ℕ :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact79 : T0Space (ℕ → ℕ) :=
  propLogic8 _ _ fact78 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact80 : T1Space (ℕ → ℕ) :=
  propLogic8 _ _ fact56 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact81 : TotallySeparatedSpace ℕ :=
  propLogic18 _ _ _ fact39 fact78 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact82 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact83 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact82 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact84 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact81 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem fact85 : T25Space ℕ :=
  propLogic19 _ _ _ fact78 fact70 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact86 : T25Space (ℕ → ℕ) :=
  propLogic8 _ _ fact85 («conditional_rule.countable-power-urysohn» (X := (ℕ)))
theorem fact87 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic17 _ _ fact37 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact88 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact39 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact89 : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.BingExampleG.closed_discrete_continuum
theorem fact90 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
theorem fact91 : ¬(CompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact92 : CompletelyNormalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact93 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact94 : CompletelyRegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact95 : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_perfectlyNormalSpace
theorem fact96 : ¬(IndiscreteTopology TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact97 : ¬(PreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic20 _ _ _ fact93 fact96 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact98 : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BingExampleG.not_countableChainCondition
theorem fact99 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic21 _ _ fact89 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact100 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic3 _ _ fact99 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact101 : ¬(CountablyCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact102 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact103 : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_firstCountableTopology
theorem fact104 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_metacompactSpace
theorem fact105 : ¬(ParacompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact106 : ¬(LindelofSpace TopologyByExample.BingExampleG.Space) :=
  propLogic22 _ _ _ fact102 fact105 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact107 : ¬(LocallyConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic20 _ _ _ fact93 fact95 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact108 : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact109 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact110 : NormalSpace TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact111 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact112 : RegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact113 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact114 : ¬(SecondCountableTopology TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact115 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact116 : ¬(SeqCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact117 : ¬(SigmaCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact118 : T0Space TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact119 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space :=
  propLogic18 _ _ _ fact93 fact118 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact120 : T2Space TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact121 : T1Space TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact122 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact123 : T25Space TopologyByExample.BingExampleG.Space :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact124 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact125 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact126 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact127 : PerfectlyNormalSpace Circle :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact128 : CompletelyNormalSpace Circle :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact129 : RegularSpace Circle :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact130 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact131 : CompletelyRegularSpace Circle :=
  propLogic15 _ _ _ fact129 fact130 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)))
theorem fact132 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact133 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact134 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact135 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact136 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact137 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact138 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact139 : FirstCountableTopology Circle :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact140 : FrechetUrysohnSpace Circle :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact141 : TopologyByExample.SubmetrizableSpace Circle :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Circle)))
theorem fact142 : TopologyByExample.FunctionallyHausdorffSpace Circle :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Circle)))
theorem fact143 : T2Space Circle :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact144 : T1Space Circle :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition145 : Nonempty Circle := by
  have h234 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h234
theorem fact146 : TopologyByExample.HasClosedPoint Circle :=
  have _h235 : Nonempty Circle := condition145
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Circle)))
theorem fact147 : SigmaCompactSpace Circle :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact148 : LindelofSpace Circle :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Circle)))
theorem fact149 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact150 : LocallyConnectedSpace Circle :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact151 : LocallyPathConnectedSpace Circle :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact152 : NormalSpace Circle :=
  propLogic23 _ _ _ fact125 fact143 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact153 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact154 : TopologicalSpace.SeparableSpace Circle :=
  propLogic19 _ _ _ fact136 fact125 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact155 : SecondCountableTopology Circle :=
  propLogic23 _ _ _ fact126 fact154 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact156 : SequentialSpace Circle :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact157 : SeqCompactSpace Circle :=
  propLogic19 _ _ _ fact156 fact135 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact158 : T0Space Circle :=
  propLogic19 _ _ _ fact154 fact134 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact159 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact160 : ¬(TotallySeparatedSpace Circle) :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact161 : T25Space Circle :=
  propLogic4 _ _ fact142 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Circle)))
theorem fact162 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic24 _ _ _ _ _ fact125 fact143 fact126 fact137 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact163 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact164 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact165 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h269 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h268 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact164 h269
    exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact166 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h271 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h270 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact164 h271
    exact h270
theorem fact167 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact168 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ _ _ _ fact165 fact166 fact167 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact169 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ _ _ fact166 fact167 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact170 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact171 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact172 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact173 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic28 _ _ _ fact170 fact172 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact174 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact175 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact176 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact177 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact178 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact179 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic29 _ _ _ fact178 fact170 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact180 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic30 _ _ _ fact176 fact179 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition181 : Nonempty TopologyByExample.LongRay := by
  have h293 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h293
theorem fact182 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h294 : Nonempty TopologyByExample.LongRay := condition181
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact183 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogic31 _ _ fact182 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact184 : SigmaCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact185 : LindelofSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact186 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact187 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h302 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h301 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic19 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact186 fact173 h302
    exact h301
theorem fact188 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact189 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic32 _ _ _ fact173 fact188 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact190 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact191 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic33 _ _ fact190 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact192 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact193 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ _ _ fact166 fact167 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact194 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ _ _ fact166 fact167 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact195 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact196 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact195 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact197 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact198 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic33 _ _ fact197 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact199 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic34 _ _ fact196 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact200 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact201 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic12 _ _ fact200 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
theorem fact202 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact203 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ fact202 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact204 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ fact176 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact205 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic36 _ _ _ fact166 fact167 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact206 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact207 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact208 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic37 _ _ _ fact172 fact207 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact209 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic33 _ _ fact208 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact210 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact211 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic33 _ _ fact210 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem fact212 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic38 _ _ _ fact166 fact167 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact213 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact214 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact215 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic37 _ _ _ fact172 fact214 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact216 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic33 _ _ fact215 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact217 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact218 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.OrdinalRayArcs.closedRay.1
theorem fact219 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h355 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h355
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact220 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact221 : CompletelyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact222 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact223 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact224 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h367 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h367
  have h368 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h367
    let h_countable_bounded := h368
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact225 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact226 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact227 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic39 _ _ _ fact223 fact226 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact228 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact229 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact230 : PreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact231 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact232 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact233 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact234 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact235 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition236 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h387 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h388 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h387
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h388
  have h386 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h387
    let h_nonempty := h388
    exact (inferInstance))
  exact h386
theorem fact237 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h389 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition236
  propLogic23 _ _ _ fact219 fact235 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact238 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact239 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact240 : LocallyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact241 : LocallyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact242 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact233 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact243 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact244 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact245 : NormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact246 : ¬(R0Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ _ fact235 fact242 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact247 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact248 : ¬(RegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact249 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic23 _ _ _ fact219 fact228 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact250 : ¬(TotallyDisconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact251 : ¬(TotallySeparatedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact252 : ¬(T25Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact253 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact254 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact255 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact256 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h427 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h427
  (by
    let X := ℝ
    let h_uncountable := h427
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact257 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact258 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic18 _ _ _ fact257 fact255 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact259 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact260 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact261 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ _ fact258 fact260 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact262 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact263 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h439 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h439
  (by
    let X := ℝ
    let h_uncountable := h439
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact264 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact263 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition265 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h444 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h444
  have h443 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h444
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h443
theorem fact266 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h445 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact267 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic29 _ _ _ fact266 fact261 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact268 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ _ fact264 fact267 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact269 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact270 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact271 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact272 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact264 fact271 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact273 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact270 fact272 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact274 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact275 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h462 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h462
  (by
    let X := ℝ
    let h_uncountable := h462
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact276 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact277 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact278 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact277 fact261 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact279 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic40 _ _ _ fact263 fact278 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact280 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact262 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact281 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic23 _ _ _ fact255 fact257 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact282 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact281 fact280 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact283 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact282 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact284 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact263 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact285 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact286 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact285 fact280 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact287 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ _ fact277 fact275 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact288 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic39 _ _ _ fact285 fact271 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact289 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact290 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact291 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact270 fact290 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact292 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact293 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic37 _ _ _ fact255 fact276 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact294 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact284 fact280 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact295 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact296 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic41 _ _ _ _ fact255 fact257 fact280 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact297 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ _ fact270 fact295 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact298 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact299 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact298 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact300 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact301 : R0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact302 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact303 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact304 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact305 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic40 _ _ _ fact301 fact304 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact306 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact307 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact308 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic42 _ _ _ fact307 fact300 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact309 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact310 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact311 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic20 _ _ _ fact308 fact310 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact312 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact313 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact314 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact315 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic29 _ _ _ fact313 fact299 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact316 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic40 _ _ _ fact308 fact310 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact317 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact318 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact319 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact320 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact321 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact322 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact323 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact324 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact325 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact326 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic40 _ _ _ fact325 fact303 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact327 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact328 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact329 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact330 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact331 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact332 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact333 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact334 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact335 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact336 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact337 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact338 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact337 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact339 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic15 _ _ _ fact336 fact338 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact340 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact341 : R0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact342 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic15 _ _ _ fact339 fact341 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact343 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact337 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact344 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact345 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact346 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic20 _ _ _ fact343 fact345 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact347 : ¬(CountablyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic9 _ _ _ fact336 fact331 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact348 : FirstCountableTopology TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompleteErdos)))
theorem fact349 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic40 _ _ _ fact343 fact345 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact350 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact351 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact352 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact353 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact354 : ¬(SeqCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic16 _ _ _ fact333 fact331 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact355 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact356 : T25Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact357 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic43 _ _ _ _ fact338 fact343 fact344 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact358 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact359 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
theorem fact360 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact361 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic23 _ _ _ fact358 fact360 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact362 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact363 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
theorem fact364 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact365 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact366 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact364 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
theorem fact367 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact368 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact369 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition370 : Nonempty TopologyByExample.ConcentricCircles := by
  have h610 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h610
theorem fact371 : TopologyByExample.HasClosedPoint TopologyByExample.ConcentricCircles :=
  have _h611 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConcentricCircles)))
theorem fact372 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact364 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact373 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact374 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact375 : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
theorem fact376 : ¬(LocallyPathConnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact377 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic37 _ _ _ fact358 fact366 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)))
theorem fact378 : NormalSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact359 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConcentricCircles)))
theorem fact379 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact380 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic16 _ _ _ fact374 fact372 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact381 : WeaklyLocallyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact382 : RegularSpace TopologyByExample.ConcentricCircles :=
  propLogic15 _ _ _ fact360 fact381 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact383 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact364 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact384 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact383 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact385 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic4 _ _ fact368 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)))
theorem fact386 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic19 _ _ _ fact385 fact365 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact387 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact388 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
theorem fact389 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact390 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact391 : T25Space TopologyByExample.ConcentricCircles :=
  propLogic19 _ _ _ fact387 fact382 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact392 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic5 _ _ _ fact387 fact390 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
theorem fact393 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
theorem fact394 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact395 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact396 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact397 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic23 _ _ _ fact394 fact396 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact398 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact399 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact393 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact400 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact401 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact402 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact401 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact403 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact404 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact403 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact405 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition406 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h668 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h668
theorem fact407 : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare :=
  have _h669 : Nonempty TopologyByExample.ConeLexicographicSquare := condition406
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact408 : SigmaCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact409 : LindelofSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact410 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact411 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact412 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact395 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact413 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact414 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic23 _ _ _ fact394 fact396 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact415 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact416 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic15 _ _ _ fact396 fact415 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact417 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact418 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact419 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact404 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact420 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic19 _ _ _ fact419 fact401 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact421 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact405 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact422 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic37 _ _ _ fact410 fact411 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact423 : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic44 _ _ _ _ fact396 fact415 fact422 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact424 : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact423 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact425 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic19 _ _ _ fact421 fact416 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact426 : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
theorem fact427 : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.countable
theorem fact428 : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
theorem fact429 : CountablyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact426 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact430 : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) := TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
theorem fact431 : ¬(PerfectlyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic37 _ _ _ fact429 fact430 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact432 : ¬(NormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic45 _ _ _ _ fact427 fact428 fact431 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact433 : ¬(CompletelyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact432 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact434 : HereditarilyLindelofSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact435 : ¬(RegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ _ fact434 fact431 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact436 : ¬(CompletelyRegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact435 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact437 : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
theorem fact438 : TotallyDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic42 _ _ _ fact437 fact428 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact439 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact440 : ¬(DiscreteTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact441 : ¬(PreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic20 _ _ _ fact438 fact440 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact442 : ¬(TopologyByExample.SubmetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ _ fact429 fact439 (fun _ _ ↦ «conditional_rule.submetrizable-countably-compact-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact443 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic32 _ _ _ fact427 fact442 (fun _ _ ↦ «conditional_rule.countable-functionally-hausdorff-implies-submetrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact444 : ¬(LocallyConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic40 _ _ _ fact438 fact440 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact445 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic42 _ _ _ fact427 fact428 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact446 : ¬(LocallyPathConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic9 _ _ _ fact445 fact440 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact447 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact441 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact448 : ¬(SecondCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact449 : TopologicalSpace.SeparableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact450 : T0Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact451 : WeaklyLocallyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic4 _ _ fact426 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact452 : ¬(T2Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic40 _ _ _ fact451 fact435 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact453 : ¬(TotallySeparatedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact443 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact454 : ¬(T25Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact455 : ¬(ZeroDimensionalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact436 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact456 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact457 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact458 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition459 : Nonempty TopologyByExample.LeftRay := by
  have h757 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition460 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h759 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h759
theorem fact461 : ¬(CompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h758 : Nonempty TopologyByExample.LeftRay := condition459
  have _h760 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact458 («conditional_rule.product-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact462 : ¬(CompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact461 («conditional_rule.countable-power-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact463 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact464 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h765 : Nonempty TopologyByExample.LeftRay := condition459
  propLogic33 _ _ fact463 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact465 : ¬(CompletelyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact464 («conditional_rule.countable-power-completely-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact466 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact467 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact468 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic2 _ _ _ fact466 fact467 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact469 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact468 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact470 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact469 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact471 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h776 : Nonempty TopologyByExample.LeftRay := condition459
  have _h777 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact470 («conditional_rule.product-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact472 : ¬(CompletelyRegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact471 («conditional_rule.countable-power-completely-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact473 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact474 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact475 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact476 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic42 _ _ _ fact474 fact475 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact477 : SeqCompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic15 _ _ _ fact473 fact476 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact478 : SeqCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic8 _ _ fact477 («conditional_rule.countable-power-sequentially-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact479 : CountablyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact480 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact481 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact482 : PreirreducibleSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic15 _ _ _ fact480 fact481 (fun _ _ ↦ «conditional_rule.product-hyperconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact483 : PreirreducibleSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic8 _ _ fact482 («conditional_rule.countable-power-hyperconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact484 : ExtremallyDisconnected (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact483 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact485 : ¬(LindelofSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h796 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic33 _ _ fact456 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact486 : ¬(LindelofSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact485 («conditional_rule.countable-power-lindelof» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact487 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact488 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact489 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact490 : LocallyConnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic15 _ _ _ fact488 fact489 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact491 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact492 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact491 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact493 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact494 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact493 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact495 : PreconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic15 _ _ _ fact492 fact494 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact496 : LocallyConnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic47 _ _ _ fact490 fact495 («conditional_rule.countable-power-locally-connected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact497 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact498 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact497 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact499 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h821 : Nonempty TopologyByExample.LeftRay := condition459
  have _h822 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact498 («conditional_rule.product-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact500 : ¬(TopologicalSpace.MetrizableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact499 («conditional_rule.countable-power-metrizable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact501 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact502 : NormalSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact503 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact480 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact504 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic42 _ _ _ fact502 fact503 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact505 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact506 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic42 _ _ _ fact505 fact493 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact507 : TopologyByExample.UltraconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic15 _ _ _ fact504 fact506 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact508 : TopologyByExample.UltraconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic8 _ _ fact507 («conditional_rule.countable-power-ultraconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact509 : NormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact508 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact510 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact511 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h843 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic33 _ _ fact510 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact512 : ¬(PerfectlyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact511 («conditional_rule.countable-power-perfectly-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact513 : ¬(RegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h848 : Nonempty TopologyByExample.LeftRay := condition459
  have _h849 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact469 («conditional_rule.product-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact514 : ¬(RegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact513 («conditional_rule.countable-power-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact515 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact516 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h856 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic33 _ _ fact515 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact517 : ¬(SecondCountableTopology (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact516 («conditional_rule.countable-power-second-countable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact518 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact519 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact520 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact519 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact521 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic15 _ _ _ fact518 fact520 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact522 : TopologicalSpace.SeparableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic8 _ _ fact521 («conditional_rule.countable-power-separable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact523 : ¬(SigmaCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic17 _ _ fact461 («conditional_rule.countable-power-sigma-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact524 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact475 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact525 : T0Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic15 _ _ _ fact466 fact524 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact526 : T0Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic8 _ _ fact525 («conditional_rule.countable-power-t0» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact527 : ¬(T1Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h875 : Nonempty TopologyByExample.LeftRay := condition459
  have _h876 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact467 («conditional_rule.product-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact528 : ¬(T1Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact527 («conditional_rule.countable-power-t1» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact529 : ¬(T2Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h881 : Nonempty TopologyByExample.LeftRay := condition459
  have _h882 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact497 («conditional_rule.product-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact530 : ¬(T2Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact529 («conditional_rule.countable-power-t2» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact531 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact532 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h889 : Nonempty TopologyByExample.LeftRay := condition459
  have _h890 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact531 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact533 : ¬(TotallyDisconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact532 («conditional_rule.countable-power-totally-disconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact534 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact535 : ¬(TotallySeparatedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h897 : Nonempty TopologyByExample.LeftRay := condition459
  have _h898 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact534 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact536 : ¬(TotallySeparatedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact535 («conditional_rule.countable-power-totally-separated» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact537 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact538 : ¬(T25Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h905 : Nonempty TopologyByExample.LeftRay := condition459
  have _h906 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact537 («conditional_rule.product-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact539 : ¬(T25Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact538 («conditional_rule.countable-power-urysohn» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact540 : ¬(WeaklyLocallyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic17 _ _ fact461 («conditional_rule.countable-power-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact541 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic5 _ _ _ fact466 fact534 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact542 : ¬(ZeroDimensionalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h915 : Nonempty TopologyByExample.LeftRay := condition459
  have _h916 : Nonempty TopologyByExample.PosetTwoZeros := condition460
  propLogic46 _ _ _ fact541 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact543 : ¬(ZeroDimensionalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact542 («conditional_rule.countable-power-zero-dimensional» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact544 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h921 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h920 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic4 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact35 h921
    exact h920
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact545 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h922 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h919 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact544 h922
    exact h919
theorem fact546 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact547 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact548 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact549 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact550 : LocallyPathConnectedSpace ℕ :=
  propLogic4 _ _ fact548 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact551 : NormalSpace ℕ :=
  propLogic4 _ _ fact546 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact552 : TopologyByExample.PSpace ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact553 : ParacompactSpace ℕ :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact554 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact555 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact556 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact557 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact558 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h948 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h948
  have h949 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h948
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h949
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h948
    let h_infinite := h949
    exact (Infinite.not_finite))
theorem fact559 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact557 fact558 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact560 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact561 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact560 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact562 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact558 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact563 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact557 fact562 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact564 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h960 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h960
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h960
    exact (not_countable))
theorem fact565 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic40 _ _ _ fact557 fact564 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact566 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact557 fact564 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact567 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact568 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic40 _ _ _ fact567 fact559 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact569 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact570 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact571 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic3 _ _ fact566 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact572 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact566 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact573 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact574 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact575 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact573 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact576 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact577 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact563 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact578 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact579 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact580 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic29 _ _ _ fact579 fact564 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact581 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact565 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact582 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ fact569 fact559 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact583 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact572 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact584 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact585 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact586 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact585 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact587 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact560 fact584 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact588 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact587 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact589 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact571 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact590 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact584 fact578 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact591 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition592 : Nonempty (WithTopology Bool ⊤) := by
  have h1017 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1017
  have h1016 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1017
    exact (inferInstance))
  exact h1016
theorem fact593 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1018 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic10 _ _ fact269 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact594 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1021 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1022 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic48 _ _ _ fact273 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact595 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact596 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact595 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact597 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact274 fact596 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact598 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1030 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic10 _ _ fact283 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact599 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact595 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact600 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact599 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact601 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic23 _ _ _ fact284 fact600 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact602 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1039 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1040 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic48 _ _ _ fact286 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact603 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1043 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic10 _ _ fact268 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact604 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1046 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1047 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic48 _ _ _ fact288 («conditional_rule.product-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact605 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1050 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1051 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic48 _ _ _ fact291 («conditional_rule.product-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact606 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1054 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic10 _ _ fact292 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact607 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1057 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic10 _ _ fact275 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact608 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1062 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1062
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1062
    exact (not_subsingleton X))
theorem fact609 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic37 _ _ _ fact595 fact608 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact610 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1064 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1065 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic49 _ _ _ fact609 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact611 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact609 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact612 : ¬(T1Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1070 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1071 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic49 _ _ _ fact611 («conditional_rule.product-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact613 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1074 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1075 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic48 _ _ _ fact260 («conditional_rule.product-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact614 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1078 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1079 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic48 _ _ _ fact290 («conditional_rule.product-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact615 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1082 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition265
  have _h1083 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic48 _ _ _ fact296 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact616 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition617 : Nonempty ℝ := by
  have h1086 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1086
theorem fact618 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1087 : Nonempty ℝ := condition617
  have _h1088 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic50 _ _ _ fact616 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact619 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact620 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact619 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact621 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic19 _ _ _ fact620 fact596 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact622 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact623 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic9 _ _ _ fact622 fact616 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact624 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact623 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact625 : ¬(CountablyCompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1099 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic10 _ _ fact624 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact626 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact627 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact626 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact628 : LindelofSpace ℝ :=
  propLogic0 _ _ fact627 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact629 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact630 : LindelofSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic51 _ _ _ _ _ fact628 fact629 («conditional_rule.product-lindelof-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact631 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact595 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact632 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact633 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact632 fact608 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact634 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic29 _ _ _ fact631 fact633 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact635 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact636 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1117 : Nonempty ℝ := condition617
  have _h1118 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic52 _ _ _ fact635 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact637 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact638 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact639 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact638 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact640 : TopologicalSpace.SeparableSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic19 _ _ _ fact637 fact639 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact641 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact642 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact641 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact643 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact629 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact644 : SigmaCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic19 _ _ _ fact642 fact643 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact645 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1134 : Nonempty ℝ := condition617
  have _h1135 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic52 _ _ _ fact609 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact646 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1138 : Nonempty ℝ := condition617
  have _h1139 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic52 _ _ _ fact611 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact647 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1142 : Nonempty ℝ := condition617
  have _h1143 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic52 _ _ _ fact634 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact648 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic2 _ _ _ fact595 fact608 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact649 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic37 _ _ _ fact596 fact648 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact650 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1150 : Nonempty ℝ := condition617
  have _h1151 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic52 _ _ _ fact649 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact651 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact634 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact652 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1156 : Nonempty ℝ := condition617
  have _h1157 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic52 _ _ _ fact651 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact653 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact634 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact654 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1162 : Nonempty ℝ := condition617
  have _h1163 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic52 _ _ _ fact653 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact655 : WeaklyLocallyCompactSpace ℝ :=
  propLogic4 _ _ fact641 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact656 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact629 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact657 : WeaklyLocallyCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic19 _ _ _ fact655 fact656 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact658 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact616 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact659 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic37 _ _ _ fact620 fact658 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact660 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1176 : Nonempty ℝ := condition617
  have _h1177 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic50 _ _ _ fact659 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact661 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact662 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1181 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1181
  have h1182 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1181
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1182
  have h1183 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1181
    let h_nontrivial := h1182
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1183
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1181
    let h_nontrivial := h1182
    let h_nonempty := h1183
    exact (inferInstance))
theorem fact663 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact664 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact665 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact664 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact666 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact667 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact666 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact668 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ fact665 fact667 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact669 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1193 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1193
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1193
    exact (not_countable))
theorem fact670 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic37 _ _ _ fact662 fact669 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact671 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact663 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact672 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact673 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ fact662 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact674 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact661 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact675 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact672 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition676 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1205 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1205
theorem fact677 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1206 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition676
  propLogic23 _ _ _ fact663 fact675 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact678 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact663 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact679 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact678 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact680 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact661 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact681 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact680 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact682 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact662 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact683 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic53 _ _ _ _ _ fact663 fact682 fact674 fact669 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact684 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact683 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact685 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact664 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact686 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ _ fact664 fact667 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact687 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact686 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact688 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact663 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact689 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic40 _ _ _ fact688 fact668 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact690 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic29 _ _ _ fact682 fact669 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact691 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact670 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact692 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact663 fact664 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact693 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact661 fact673 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact694 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact693 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact695 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact683 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact696 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact683 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact697 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact668 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact698 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact699 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact698 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact700 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact701 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact702 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic54 _ _ _ fact700 fact701 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact703 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic33 _ _ fact702 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact704 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic52 _ _ _ fact703 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact705 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact706 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact707 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic15 _ _ _ fact705 fact706 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact708 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic15 _ _ _ fact707 fact706 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact709 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact710 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact711 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic27 _ _ _ _ fact709 fact710 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact712 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact708 fact711 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact713 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact714 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact713 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact715 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact716 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact715 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact717 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact714 fact716 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact718 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact714 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact719 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact716 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact720 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact718 fact719 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact721 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact722 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact721 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact723 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact722 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact724 : ¬(DiscreteTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact723 («conditional_rule.sum-discrete» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact725 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact726 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic52 _ _ _ fact725 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact727 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic29 _ _ _ fact714 fact698 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact728 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact727 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact729 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact730 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact729 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact731 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic56 _ _ _ _ fact705 fact730 fact706 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact732 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 _ _ _ fact731 fact721 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact733 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact732 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact734 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact730 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact735 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ _ fact734 fact723 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact736 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact735 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact737 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact722 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact738 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact739 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic27 _ _ _ _ fact709 fact710 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact740 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact738 fact739 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact741 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact721 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact742 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic27 _ _ _ _ fact709 fact710 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact743 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact707 fact742 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact744 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact745 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact746 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 _ _ fact745 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact747 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact744 fact746 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact748 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact749 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact748 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact750 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact749 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact751 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact752 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 _ _ fact700 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact753 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact751 fact752 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact754 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact713 fact715 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact755 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact727 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact756 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact755 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact757 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact744 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact758 : T0Space TopologyByExample.RationalSequence :=
  propLogic4 _ _ fact745 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact759 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 _ _ fact758 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact760 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact757 fact759 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact761 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact705 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact762 : T1Space TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact709 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact763 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic35 _ _ fact762 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact764 : T1Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact761 fact763 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact765 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic36 _ _ _ fact709 fact710 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact766 : T2Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact705 fact765 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact767 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic42 _ _ _ fact746 fact763 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact768 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact730 fact767 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact769 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact770 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact769 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact771 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic56 _ _ _ _ fact709 fact770 fact710 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact772 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic57 _ _ _ fact771 fact710 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact773 : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic18 _ _ _ fact772 fact759 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact774 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact729 fact773 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact775 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact729 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact776 : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic38 _ _ _ fact709 fact710 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem fact777 : T25Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact775 fact776 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact778 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact779 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact778 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact780 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact706 fact779 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact781 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact731 fact772 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact782 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact783 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact784 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact785 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact786 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact785 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact787 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact788 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact789 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic23 _ _ _ fact787 fact788 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact790 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic29 _ _ _ fact789 fact784 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact791 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ _ fact786 fact790 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact792 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact791 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact793 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact787 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact794 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact793 fact784 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact795 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic40 _ _ _ fact785 fact794 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact796 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact797 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic23 _ _ _ fact782 fact788 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact798 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact797 fact796 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact799 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact798 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact800 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact785 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact801 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic42 _ _ _ fact787 fact788 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact802 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact801 fact796 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact803 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact795 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact804 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact799 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact805 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact787 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact806 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact787 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact807 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact788 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact808 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact809 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact808 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact810 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact809 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact811 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact810 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact812 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact813 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact814 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact815 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic39 _ _ _ fact812 fact814 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact816 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact812 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact817 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact818 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic39 _ _ _ fact816 fact817 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact819 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact820 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact821 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact820 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact822 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact823 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact824 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact825 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact826 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact825 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
theorem fact827 : LindelofSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact825 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Gao.Space)))
theorem fact828 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
theorem fact829 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact812 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact830 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact808 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact831 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact832 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic16 _ _ _ fact831 fact830 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact833 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact834 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact835 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact836 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact825 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact837 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic40 _ _ _ fact836 fact809 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact838 : TopologicalSpace.SeparableSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact825 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Gao.Space)))
theorem fact839 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact840 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic37 _ _ _ fact822 fact830 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact841 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic16 _ _ _ fact829 fact824 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact842 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact832 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact843 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact832 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact844 : WeaklyLocallyCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact828 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact845 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic37 _ _ _ fact829 fact813 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact846 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact847 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact848 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic58 _ _ _ fact846 fact847 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact849 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact850 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact849 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact851 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact850 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact852 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact853 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact852 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact854 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic59 _ _ _ fact851 fact853 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact855 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic8 _ _ fact854 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact856 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic58 _ _ _ fact846 fact855 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition857 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1501 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition858 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := by
  have h1502 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition857
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1502
  have h1500 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := inferInstance
  exact h1500
theorem fact859 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1503 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition858
  propLogic60 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact860 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic61 _ _ _ fact846 fact859 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact861 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact862 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic58 _ _ _ fact846 fact861 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact863 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact864 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic62 _ _ _ fact863 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact865 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic7 _ _ fact864 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact866 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic61 _ _ _ fact846 fact865 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact867 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact868 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic63 _ _ _ fact846 fact867 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact869 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact870 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact871 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact870 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact872 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic59 _ _ _ fact869 fact871 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact873 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic8 _ _ fact872 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact874 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic63 _ _ _ fact846 fact873 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact875 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact876 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact877 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact878 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact876 fact877 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact879 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact878 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact880 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact875 fact879 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact881 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic46 _ _ _ fact880 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact882 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic7 _ _ fact881 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact883 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic64 _ _ _ fact846 fact882 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact884 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1543 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition858
  propLogic60 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact885 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic64 _ _ _ fact846 fact884 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact886 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic1 _ _ fact885 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact887 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact888 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic63 _ _ _ fact846 fact887 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact889 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1553 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition858
  propLogic60 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact890 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic64 _ _ _ fact846 fact889 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact891 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact863 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact892 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic62 _ _ _ fact891 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact893 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic7 _ _ fact892 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact894 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic64 _ _ _ fact846 fact893 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact895 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact876 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact896 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact897 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic59 _ _ _ fact895 fact896 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact898 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic8 _ _ fact897 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact899 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic63 _ _ _ fact846 fact898 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact900 : SeqCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact901 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic63 _ _ _ fact846 fact900 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact902 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact903 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic63 _ _ _ fact846 fact902 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact904 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic65 _ _ fact846 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact905 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic3 _ _ fact904 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact906 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact907 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic63 _ _ _ fact846 fact906 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact908 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic40 _ _ _ fact907 fact885 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact909 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic65 _ _ fact846 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact910 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic1 _ _ fact909 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact911 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic3 _ _ fact908 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact912 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic3 _ _ fact908 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact913 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic65 _ _ fact846 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact914 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact915 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h1602 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h1602
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h1602
    exact (not_subsingleton X))
theorem fact916 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact914 fact915 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact917 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact918 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact919 : PerfectlyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact920 : CompletelyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact919 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact921 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact922 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact921 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact923 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact918 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact924 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact917 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact925 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic2 _ _ _ fact918 fact915 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact926 : PreirreducibleSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact918 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact927 : ExtremallyDisconnected (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact928 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact929 : FirstCountableTopology (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact928 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℕ) ⊤)))
theorem fact930 : LindelofSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact928 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (WithTopology (ℕ) ⊤)))
theorem fact931 : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact932 : LocallyConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact931 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact933 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact934 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic29 _ _ _ fact933 fact916 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact935 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℕ) ⊤)) :=
  propLogic1 _ _ fact934 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact936 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact937 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact936 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact938 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact922 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact939 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact928 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact940 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic42 _ _ _ fact917 fact914 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact941 : SigmaCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact917 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact942 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic37 _ _ _ fact918 fact915 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact943 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact942 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact944 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic37 _ _ _ fact923 fact925 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact945 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact934 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact946 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact934 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact947 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact917 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact948 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
theorem fact949 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact948 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact950 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
theorem fact951 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact950 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact952 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact951 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact953 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact952 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact954 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
theorem fact955 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
theorem fact956 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
theorem fact957 : ¬(CountablyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic9 _ _ _ fact956 fact949 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact958 : FirstCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact951 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact959 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact951 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
theorem fact960 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact959 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition961 : Nonempty TopologyByExample.InfiniteBroom := by
  have h1682 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h1682
theorem fact962 : TopologyByExample.HasClosedPoint TopologyByExample.InfiniteBroom :=
  have _h1683 : Nonempty TopologyByExample.InfiniteBroom := condition961
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.InfiniteBroom)))
theorem fact963 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
theorem fact964 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact963 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact965 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
theorem fact966 : ¬(LocallyPathConnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact965 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact967 : ParacompactSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact951 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact968 : NormalSpace TopologyByExample.InfiniteBroom :=
  propLogic15 _ _ _ fact967 fact959 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.InfiniteBroom)))
theorem fact969 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic19 _ _ _ fact951 fact956 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
theorem fact970 : ¬(SeqCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic16 _ _ _ fact951 fact949 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.InfiniteBroom)))
theorem fact971 : T0Space TopologyByExample.InfiniteBroom :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InfiniteBroom)))
theorem fact972 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
theorem fact973 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic1 _ _ fact972 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact974 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic3 _ _ fact973 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
theorem fact975 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic37 _ _ _ fact954 fact964 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
theorem fact976 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) := TopologyByExample.OrdinalRayArcs.left.1
theorem fact977 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact473 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact978 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact979 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact978 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem fact980 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact981 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact982 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem fact983 : ¬(Subsingleton TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact976 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LeftRay)))
theorem fact984 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic66 _ _ _ fact982 fact983 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact985 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition986 : Nonempty TopologyByExample.ContinuumCube := by
  have h1719 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1719
theorem fact987 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1718 : Nonempty TopologyByExample.LongRay := condition181
  have _h1720 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic50 _ _ _ fact170 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact988 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact989 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact988 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact990 : RegularSpace TopologyByExample.LongRay :=
  propLogic15 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact991 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic15 _ _ _ fact990 fact167 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact992 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact993 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact994 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic23 _ _ _ fact992 fact993 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact995 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact994 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact996 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact991 fact995 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact997 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact998 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact999 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact998 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1000 : PreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact172 fact999 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1001 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1002 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact993 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact1003 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact1004 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic67 _ _ fact1003 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1005 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic68 _ _ _ _ fact992 fact1002 fact1004 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1006 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1747 : Nonempty TopologyByExample.LongRay := condition181
  propLogic10 _ _ fact1005 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1007 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1751 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic0 _ _ fact1002 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact1008 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact182 fact1007 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1009 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1010 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1757 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic10 _ _ fact179 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1011 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1012 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1011 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1013 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact1012 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1014 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1015 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1014 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1016 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1015 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1017 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1013 fact1016 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1018 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1012 fact1015 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1019 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1020 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1019 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1021 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1020 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1022 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1776 : Nonempty TopologyByExample.LongRay := condition181
  have _h1777 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic52 _ _ _ fact1021 («conditional_rule.product-metrizable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1023 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact171 fact998 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1024 : ¬(PerfectlyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1782 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic10 _ _ fact190 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1025 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact992 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1026 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic15 _ _ _ fact993 fact1025 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1027 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact990 fact1026 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1028 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1791 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic10 _ _ fact197 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1029 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1794 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic10 _ _ fact196 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1030 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1031 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact179 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1032 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1799 : Nonempty TopologyByExample.LongRay := condition181
  have _h1800 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic50 _ _ _ fact1031 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1033 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1002 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1034 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact202 fact1033 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1035 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact176 fact1002 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1036 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact166 fact993 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1037 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact1038 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic32 _ _ _ fact992 fact1037 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1039 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1038 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact1040 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic37 _ _ _ fact999 fact1039 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact1041 : ¬(TotallyDisconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1817 : Nonempty TopologyByExample.LongRay := condition181
  have _h1818 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic52 _ _ _ fact1040 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1042 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1040 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1043 : ¬(TotallySeparatedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1823 : Nonempty TopologyByExample.LongRay := condition181
  have _h1824 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic52 _ _ _ fact1042 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1044 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1045 : T25Space TopologyByExample.LongRay :=
  propLogic19 _ _ _ fact202 fact990 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1046 : T25Space TopologyByExample.ContinuumCube :=
  propLogic19 _ _ _ fact1033 fact1026 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1047 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact1045 fact1046 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1048 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact167 fact1025 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1049 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic37 _ _ _ fact1016 fact1020 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1050 : ¬(ZeroDimensionalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1839 : Nonempty TopologyByExample.LongRay := condition181
  have _h1840 : Nonempty TopologyByExample.ContinuumCube := condition986
  propLogic52 _ _ _ fact1049 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1051 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1052 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ fact1051 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1053 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1054 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1055 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1848 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1847 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1054 h1848
    exact h1847
theorem fact1056 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1057 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic15 _ _ _ fact1055 fact1056 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1058 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic15 _ _ _ fact1057 fact1056 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1059 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1058 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1060 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1055 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1061 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1062 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1063 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1062 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1064 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic66 _ _ _ fact1061 fact1063 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact1065 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic69 _ _ _ _ fact1060 fact1064 fact1063 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1066 : ¬(PreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ fact1065 («conditional_rule.countable-power-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1067 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1068 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1067 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1069 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1867 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1864 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic19 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1054 fact1068 h1867
    exact h1864
theorem fact1070 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1069 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1071 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1070 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1072 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1071 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1073 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1074 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1073 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1075 : Nonempty TopologyByExample.OmegaOne := by
  have h1876 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1876
theorem fact1076 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1877 : Nonempty TopologyByExample.OmegaOne := condition1075
  propLogic0 _ _ fact1060 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1077 : TopologyByExample.HasClosedPoint (ℕ → TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact1076 («conditional_rule.countable-power-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1078 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic29 _ _ _ fact1068 fact1051 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1079 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ fact1078 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1080 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic13 _ _ _ fact1065 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1081 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ _ fact1061 fact1063 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1082 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact1055 fact1081 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1083 : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ _ fact1082 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1084 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1085 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1084 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1086 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ fact1085 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1087 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1088 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ fact1082 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1089 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1053 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1090 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1057 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1091 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1092 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1091 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1093 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1092 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1094 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ fact1093 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1095 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ fact1092 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1096 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic17 _ _ fact1051 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1097 : T0Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1061 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1098 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1097 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1099 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1060 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1100 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1055 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact1101 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic42 _ _ _ fact1061 fact1060 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1102 : TotallyDisconnectedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1101 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1103 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic56 _ _ _ _ fact1055 fact1101 fact1056 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1104 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic18 _ _ _ fact1103 fact1097 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1105 : TotallySeparatedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1104 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1106 : T25Space TopologyByExample.OmegaOne :=
  propLogic19 _ _ _ fact1097 fact1057 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1107 : T25Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1106 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1108 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic17 _ _ fact1051 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1109 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic8 _ _ fact1103 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1110 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1111 : CountablyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1112 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic8 _ _ fact570 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1113 : FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ fact1112 («conditional_rule.open-extension-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1114 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1115 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact563 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1116 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ fact1115 («conditional_rule.open-extension-locally-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1117 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact577 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1118 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ fact1117 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1119 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1120 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact581 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact1121 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ fact1120 («conditional_rule.open-extension-separable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1122 : SeqCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1123 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic8 _ _ fact584 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1124 : T0Space (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ fact1123 («conditional_rule.open-extension-t0» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1125 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1126 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic8 _ _ fact168 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1127 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h1973 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h1973
theorem fact1128 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1974 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1129 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1130 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic7 _ _ fact180 («conditional_rule.open-extension-first-countable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1131 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1132 : LindelofSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1133 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic8 _ _ fact187 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1134 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic7 _ _ fact189 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1135 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1989 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1136 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1137 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1138 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1996 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1139 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h1999 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1140 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic7 _ _ fact198 («conditional_rule.open-extension-second-countable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1141 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic7 _ _ fact199 («conditional_rule.open-extension-separable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1142 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic8 _ _ fact203 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1143 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2008 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1144 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2011 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1145 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2014 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1146 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2017 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1147 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2020 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1148 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1149 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2025 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1127
  propLogic60 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1150 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1151 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1152 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ fact799 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1153 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1154 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic35 _ _ fact800 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1155 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ fact802 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1156 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1157 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic35 _ _ fact805 («conditional_rule.open-extension-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1158 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1159 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic35 _ _ fact807 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1160 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1161 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1162 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1163 : CompactSpace Unit :=
  propLogic70 _ _ _ fact1161 fact1162 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1164 : CompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1163 fact629 («conditional_rule.sum-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1165 : Subsingleton Unit := inferInstance
theorem fact1166 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact1165 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1167 : PerfectlyNormalSpace Unit :=
  propLogic4 _ _ fact1166 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1168 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact1167 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1169 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact595 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1170 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1169 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1171 : CompletelyNormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1168 fact1170 («conditional_rule.sum-completely-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1172 : Nonempty Unit := by
  have h2066 : Nonempty Unit := inferInstance
  exact h2066
theorem fact1173 : ¬(PreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2067 : Nonempty Unit := condition1172
  have _h2068 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1174 : Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance
theorem fact1175 : CountablyCompactSpace Unit :=
  propLogic4 _ _ fact1163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1176 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact629 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1177 : CountablyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1175 fact1176 («conditional_rule.sum-countably-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1178 : DiscreteTopology Unit :=
  propLogic0 _ _ fact1165 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1179 : ExtremallyDisconnected Unit :=
  propLogic4 _ _ fact1178 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1180 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact595 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1181 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1182 : ExtremallyDisconnected (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1179 fact1181 («conditional_rule.sum-extremally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1183 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact1162 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1184 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact1183 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1185 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact638 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1186 : FirstCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1184 fact1185 («conditional_rule.sum-first-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1187 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1188 : T0Space Unit :=
  propLogic4 _ _ fact1187 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact1189 : TopologyByExample.HasClosedPoint Unit :=
  have _h2098 : Nonempty Unit := condition1172
  propLogic23 _ _ _ fact1163 fact1188 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1190 : TopologyByExample.HasClosedPoint (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic72 _ _ _ fact1189 («conditional_rule.sum-has-closed-point» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1191 : ¬(PreirreducibleSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2102 : Nonempty Unit := condition1172
  have _h2103 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic60 _ («conditional_rule.sum-not-hyperconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1192 : LindelofSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1174 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1193 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1194 : LocallyConnectedSpace Unit :=
  propLogic4 _ _ fact1193 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1195 : LocallyConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1194 fact600 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1196 : LocallyPathConnectedSpace Unit :=
  propLogic4 _ _ fact1193 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1197 : LocallyPathConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1196 fact599 («conditional_rule.sum-locally-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1198 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic49 _ _ _ fact635 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1199 : T2Space Unit :=
  propLogic4 _ _ fact1193 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1200 : NormalSpace Unit :=
  propLogic23 _ _ _ fact1163 fact1199 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1201 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact595 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1202 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1201 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1203 : NormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1200 fact1202 («conditional_rule.sum-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1204 : ¬(TopologyByExample.PathPreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2128 : Nonempty Unit := condition1172
  have _h2129 : Nonempty (WithTopology Bool ⊤) := condition592
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1205 : SecondCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1183 fact638 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1206 : TopologicalSpace.SeparableSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1174 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1207 : SeqCompactSpace Unit :=
  propLogic4 _ _ fact1166 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1208 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic42 _ _ _ fact629 fact632 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1209 : SeqCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1207 fact1208 («conditional_rule.sum-sequentially-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1210 : SigmaCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1174 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1211 : ¬(T0Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic49 _ _ _ fact609 («conditional_rule.sum-t0» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1212 : ¬(T1Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic49 _ _ _ fact611 («conditional_rule.sum-t1» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1213 : ¬(T2Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic49 _ _ _ fact634 («conditional_rule.sum-t2» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1214 : ¬(TotallyDisconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic49 _ _ _ fact649 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1215 : ¬(TotallySeparatedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic49 _ _ _ fact651 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1216 : ¬(T25Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic49 _ _ _ fact653 («conditional_rule.sum-urysohn» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1217 : WeaklyLocallyCompactSpace Unit :=
  propLogic4 _ _ fact1163 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1218 : WeaklyLocallyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic71 _ _ _ fact1217 fact656 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1219 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact1220 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact1221 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic37 _ _ _ fact1219 fact1220 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1222 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1221 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1223 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h2164 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h2164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1224 : Nonempty TopologyByExample.FortissimoSierpinski := by
  have h2166 : Nonempty TopologyByExample.FortissimoSierpinski := inferInstance
  exact h2166
theorem fact1225 : ¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2165 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2167 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic73 _ _ _ fact1222 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1226 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact1227 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1226 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1228 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1229 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact1228 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1230 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact1231 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact1230 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1232 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact1233 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 _ _ fact1232 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1234 : ¬(CompletelyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic74 _ _ _ _ _ _ _ _ _ fact1227 fact1229 fact1231 fact1233 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1235 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1226 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1236 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1235 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1237 : ¬(CompletelyRegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2184 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2185 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic73 _ _ _ fact1236 («conditional_rule.product-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1238 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact1239 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1238 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1240 : ¬(CountablyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2190 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  propLogic33 _ _ fact1239 («conditional_rule.product-countably-compact-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1241 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1242 : ParacompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.paracompactSpace
theorem fact1243 : ParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic75 _ _ _ fact1241 fact1242 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1244 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic0 _ _ fact1243 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1245 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact1246 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1245 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1247 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1246 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1248 : ¬(FirstCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2201 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  propLogic33 _ _ fact1247 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1249 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact1250 : LindelofSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic76 _ _ _ _ _ fact1241 fact1249 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1251 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2206 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2207 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic77 _ _ _ fact1232 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1252 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact1232 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1253 : ¬(LocallyPathConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2212 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2213 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic77 _ _ _ fact1252 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1254 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1235 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1255 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2218 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2219 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic73 _ _ _ fact1254 («conditional_rule.product-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1256 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1257 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact1256 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1258 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact1259 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic4 _ _ fact1258 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1260 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic4 _ _ fact1259 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1261 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FortissimoSierpinski :=
  propLogic0 _ _ fact1242 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1262 : NormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic78 _ _ _ _ _ _ _ _ _ _ _ fact1241 fact1257 fact1230 fact1260 fact1261 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1263 : ¬(PerfectlyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2232 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  propLogic33 _ _ fact1227 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1264 : ¬(RegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2235 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2236 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic73 _ _ _ fact1235 («conditional_rule.product-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1265 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic4 _ _ fact1258 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1266 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic22 _ _ _ fact1265 fact1221 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1267 : ¬(SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2243 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  propLogic33 _ _ fact1266 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1268 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic37 _ _ _ fact1258 fact1220 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact1269 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1268 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1270 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2250 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  propLogic33 _ _ fact1269 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1271 : ¬(SeqCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic3 _ _ fact1240 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1272 : ¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2255 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2256 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic73 _ _ _ fact1221 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1273 : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact1229 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1274 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic4 _ _ fact1265 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1275 : T0Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic70 _ _ _ fact1273 fact1274 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1276 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1226 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1277 : ¬(T1Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2267 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2268 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic73 _ _ _ fact1276 («conditional_rule.product-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1278 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1276 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1279 : ¬(T2Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2273 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2274 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic73 _ _ _ fact1278 («conditional_rule.product-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1280 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1278 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1281 : ¬(T25Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2279 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1223
  have _h2280 : Nonempty TopologyByExample.FortissimoSierpinski := condition1224
  propLogic73 _ _ _ fact1280 («conditional_rule.product-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1282 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact1283 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1282 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1284 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact1285 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1284 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1286 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1285 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1287 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic40 _ _ _ fact1283 fact1286 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1288 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1287 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1289 : ¬(CompletelyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2293 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic33 _ _ fact1288 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1290 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h2296 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h2296
theorem fact1291 : ¬(CompletelyRegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2297 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  have _h2298 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic46 _ _ _ fact1286 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1292 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact1293 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1292 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1294 : FirstCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic15 _ _ _ fact1293 fact367 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1295 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact1296 : LindelofSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic79 _ _ _ _ _ fact1295 fact374 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1297 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1285 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1298 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2309 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  have _h2310 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic46 _ _ _ fact1297 («conditional_rule.product-metrizable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1299 : ¬(NormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2313 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic33 _ _ fact1287 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1300 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1288 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1301 : ¬(PerfectlyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2318 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic33 _ _ fact1300 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1302 : ¬(RegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2321 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  have _h2322 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic46 _ _ _ fact1285 («conditional_rule.product-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1303 : ¬(SecondCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2325 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  propLogic33 _ _ fact384 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1304 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2328 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  propLogic33 _ _ fact383 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1305 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1282 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1306 : T0Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic15 _ _ _ fact1305 fact387 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1307 : T1Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic15 _ _ _ fact1282 fact369 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1308 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_coherentSpace
theorem fact1309 : ¬(TopologyByExample.KCSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1308 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1310 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1309 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1311 : ¬(T2Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2341 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  have _h2342 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic46 _ _ _ fact1310 («conditional_rule.product-t2» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1312 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact1313 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact1312 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1314 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1313 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1315 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact1316 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact1317 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic29 _ _ _ fact1315 fact1316 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1318 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1317 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1319 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic37 _ _ _ fact1314 fact1318 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1320 : ¬(TotallyDisconnectedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2355 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  have _h2356 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic46 _ _ _ fact1319 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1321 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1310 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1322 : ¬(TotallySeparatedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2361 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  have _h2362 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic46 _ _ _ fact1321 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1323 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1310 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1324 : ¬(T25Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2367 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  have _h2368 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic46 _ _ _ fact1323 («conditional_rule.product-urysohn» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1325 : ¬(ZeroDimensionalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2371 : Nonempty TopologyByExample.CircleTwoOrigins := condition1290
  have _h2372 : Nonempty TopologyByExample.ConcentricCircles := condition370
  propLogic46 _ _ _ fact1317 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1326 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact1327 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) :=
  have h2379 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h2379
  (by
    let X := ℝ
    let h_uncountable := h2379
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact1328 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic37 _ _ _ fact1326 fact1327 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1329 : ¬(CompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic1 _ _ fact1328 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1330 : Nonempty (TopologyByExample.Fortissimo ℝ) := by
  have h2382 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  exact h2382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1331 : Nonempty (ℕ → Bool) := by
  have h2384 : Nonempty (ℕ → Bool) := inferInstance
  exact h2384
theorem fact1332 : ¬(CompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2383 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1330
  have _h2385 : Nonempty (ℕ → Bool) := condition1331
  propLogic46 _ _ _ fact1329 («conditional_rule.product-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1333 : LindelofSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact1334 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) :=
  have h2393 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h2393
  (by
    let X := ℝ
    let h_uncountable := h2393
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact1335 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic37 _ _ _ fact1334 fact1327 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)) (h2 := h2))
theorem fact1336 : ¬(HereditarilyLindelofSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact1335 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1337 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic16 _ _ _ fact1333 fact1336 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1338 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact1339 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact1338 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1340 : T2Space Bool :=
  propLogic4 _ _ fact1339 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1341 : T1Space Bool :=
  propLogic0 _ _ fact1340 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact1342 : T1Space (ℕ → Bool) :=
  propLogic8 _ _ fact1341 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1343 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact1344 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact1343 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact1345 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact1344 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact1346 : FirstCountableTopology (ℕ → Bool) :=
  propLogic8 _ _ fact1345 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1347 : ¬(Subsingleton Bool) :=
  have h2414 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2414
  (by
    let X := Bool
    let h_nontrivial := h2414
    exact (not_subsingleton X))
theorem fact1348 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic11 _ _ fact1347 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact1349 : ¬(CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic80 _ _ _ _ _ _ _ _ _ fact1337 fact1342 fact1346 fact1348 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1350 : ¬(CountablyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic9 _ _ _ fact1333 fact1329 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1351 : ¬(CountablyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2420 : Nonempty (ℕ → Bool) := condition1331
  propLogic33 _ _ fact1350 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1352 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact1334 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1353 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact1354 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1353 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1355 : RegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact1354 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1356 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo ℝ) :=
  propLogic18 _ _ _ fact1352 fact1326 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1357 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic37 _ _ _ fact1333 fact1328 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1358 : ¬(FrechetUrysohnSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic81 _ _ _ _ _ fact1352 fact1355 fact1356 fact1357 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1359 : ¬(FirstCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic1 _ _ fact1358 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1360 : ¬(FirstCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2438 : Nonempty (ℕ → Bool) := condition1331
  propLogic33 _ _ fact1359 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1361 : Finite Bool :=
  have h2444 : Finite Bool := inferInstance
  let : Finite Bool := h2444
  (by
    let X := Bool
    let h_finite := h2444
    exact (inferInstance))
theorem fact1362 : CompactSpace Bool :=
  propLogic0 _ _ fact1361 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact1363 : CompactSpace (ℕ → Bool) :=
  propLogic8 _ _ fact1362 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact1364 : LindelofSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic82 _ _ _ _ _ fact1333 fact1363 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1365 : ¬(PreconnectedSpace Bool) :=
  propLogic6 _ _ _ fact1338 fact1347 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1366 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic13 _ _ _ fact1365 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1367 : ¬(LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2453 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1330
  have _h2454 : Nonempty (ℕ → Bool) := condition1331
  propLogic62 _ _ _ fact1366 («conditional_rule.product-locally-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1368 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic3 _ _ fact1365 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact1369 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact1368 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1370 : ¬(LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2461 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1330
  have _h2462 : Nonempty (ℕ → Bool) := condition1331
  propLogic62 _ _ _ fact1369 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1371 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact1335 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1372 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic22 _ _ _ fact1333 fact1371 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1373 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2469 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1330
  have _h2470 : Nonempty (ℕ → Bool) := condition1331
  propLogic46 _ _ _ fact1372 («conditional_rule.product-metrizable» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1374 : ¬(PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2473 : Nonempty (ℕ → Bool) := condition1331
  propLogic33 _ _ fact1337 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1375 : ¬(SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic22 _ _ _ fact1352 fact1328 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1376 : ¬(SecondCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2478 : Nonempty (ℕ → Bool) := condition1331
  propLogic33 _ _ fact1375 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1377 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2481 : Nonempty (ℕ → Bool) := condition1331
  propLogic33 _ _ fact1371 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1378 : ¬(SeqCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic3 _ _ fact1351 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))))
theorem fact1379 : ¬(SigmaCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2486 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1330
  have _h2487 : Nonempty (ℕ → Bool) := condition1331
  propLogic46 _ _ _ fact1328 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1380 : T0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic4 _ _ fact1352 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1381 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact1338 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact1382 : T0Space Bool :=
  propLogic4 _ _ fact1381 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact1383 : T0Space (ℕ → Bool) :=
  propLogic8 _ _ fact1382 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1384 : T0Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic15 _ _ _ fact1380 fact1383 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1385 : R0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1355 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1386 : T1Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic42 _ _ _ fact1385 fact1380 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1387 : T1Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic15 _ _ _ fact1386 fact1342 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1388 : T25Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic19 _ _ _ fact1380 fact1355 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1389 : T2Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1388 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1390 : T2Space (ℕ → Bool) :=
  propLogic8 _ _ fact1340 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1391 : T2Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic15 _ _ _ fact1389 fact1390 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1392 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic18 _ _ _ fact1353 fact1380 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1393 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact1392 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1394 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact1338 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1395 : TotallyDisconnectedSpace Bool :=
  propLogic83 _ _ _ _ fact1362 fact1343 fact1394 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1396 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic8 _ _ fact1395 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1397 : TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic15 _ _ _ fact1393 fact1396 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1398 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact1338 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1399 : TotallySeparatedSpace Bool :=
  propLogic84 _ _ _ fact1398 fact1365 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1400 : T25Space Bool :=
  propLogic4 _ _ fact1399 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1401 : T25Space (ℕ → Bool) :=
  propLogic8 _ _ fact1400 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1402 : T25Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic15 _ _ _ fact1388 fact1401 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1403 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2536 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1330
  have _h2537 : Nonempty (ℕ → Bool) := condition1331
  propLogic46 _ _ _ fact1357 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1404 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1405 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1404 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1406 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1407 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1406 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1408 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1409 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1410 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1409 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1411 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1412 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1411 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1413 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1414 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic1 _ _ fact1404 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1415 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1416 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1417 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1416 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1418 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2552 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2552
theorem fact1419 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2553 : Nonempty TopologyByExample.RealsContinuumPower := condition1418
  propLogic0 _ _ fact1417 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1420 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic4 _ _ fact1408 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1421 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic39 _ _ _ fact1420 fact1406 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1422 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1423 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1422 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1424 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1413 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1425 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1415 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1426 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic40 _ _ _ fact1416 fact1406 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1427 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1407 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1428 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1415 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1429 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1430 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic40 _ _ _ fact1416 fact1424 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1431 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic0 _ _ fact1417 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1432 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic37 _ _ _ fact1410 fact1414 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1433 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1432 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1434 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic19 _ _ _ fact1431 fact1420 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1435 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic37 _ _ _ fact1423 fact1426 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1436 : Finite Prop := inferInstance
theorem fact1437 : AlexandrovDiscrete Prop :=
  propLogic0 _ _ fact1436 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1438 : CompactSpace Prop :=
  propLogic0 _ _ fact1436 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1439 : CompletelyNormalSpace Prop := inferInstance
theorem fact1440 : T0Space Prop := inferInstance
theorem fact1441 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1442 : ¬(R0Space Prop) :=
  propLogic2 _ _ _ fact1440 fact1441 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1443 : ¬(RegularSpace Prop) :=
  propLogic3 _ _ fact1442 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1444 : ¬(CompletelyRegularSpace Prop) :=
  propLogic1 _ _ fact1443 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1445 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1446 : PreconnectedSpace Prop :=
  propLogic0 _ _ fact1445 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1447 : CountablyCompactSpace Prop :=
  propLogic4 _ _ fact1438 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Prop)))
theorem fact1448 : TopologyByExample.CountablyParacompactSpace Prop :=
  propLogic4 _ _ fact1447 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Prop)))
theorem fact1449 : SecondCountableTopology Prop :=
  propLogic4 _ _ fact1436 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1450 : FirstCountableTopology Prop :=
  propLogic0 _ _ fact1449 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1451 : LindelofSpace Prop :=
  propLogic0 _ _ fact1449 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Prop)))
theorem fact1452 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1453 : LocallyConnectedSpace Prop :=
  propLogic0 _ _ fact1452 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1454 : ¬(T2Space Prop) :=
  propLogic3 _ _ fact1441 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1455 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic1 _ _ fact1454 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1456 : NormalSpace Prop :=
  propLogic4 _ _ fact1439 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1457 : TopologyByExample.PSpace Prop :=
  propLogic4 _ _ fact1437 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact1458 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic1 _ _ fact1442 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1459 : TopologyByExample.ScatteredSpace Prop :=
  propLogic23 _ _ _ fact1436 fact1440 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact1460 : TopologicalSpace.SeparableSpace Prop :=
  propLogic4 _ _ fact1449 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact1461 : SeqCompactSpace Prop :=
  propLogic42 _ _ _ fact1438 fact1459 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Prop)))
theorem fact1462 : SigmaCompactSpace Prop :=
  propLogic4 _ _ fact1438 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact1463 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic3 _ _ fact1441 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1464 : ¬(TotallySeparatedSpace Prop) :=
  propLogic3 _ _ fact1454 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1465 : ¬(T25Space Prop) :=
  propLogic3 _ _ fact1454 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1466 : WeaklyLocallyCompactSpace Prop :=
  propLogic4 _ _ fact1438 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact1467 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic5 _ _ _ fact1440 fact1464 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1468 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact1469 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact1470 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic85 _ _ _ fact1468 fact1469 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact1471 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1472 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
theorem fact1473 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1474 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic23 _ _ _ fact1471 fact1473 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1475 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1474 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1476 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1471 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1477 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact1478 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic1 _ _ fact1477 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact1479 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1480 : T1Space (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1473 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact1481 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic68 _ _ _ _ fact1471 fact1480 fact1470 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact1482 : NormalSpace (Ultrafilter ℕ) :=
  propLogic23 _ _ _ fact1471 fact1473 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1483 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1484 : ¬(TopologyByExample.UltraconnectedSpace (Ultrafilter ℕ)) :=
  propLogic37 _ _ _ fact1471 fact1483 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact1485 : ¬(TopologyByExample.StronglyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic32 _ _ _ fact1482 fact1484 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Ultrafilter ℕ)))
theorem fact1486 : ¬(PreirreducibleSpace (Ultrafilter ℕ)) :=
  propLogic1 _ _ fact1485 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Ultrafilter ℕ)))
theorem fact1487 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1471 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact1488 : LindelofSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1487 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Ultrafilter ℕ)))
theorem fact1489 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic42 _ _ _ fact1479 fact1473 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1490 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1489 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1491 : ¬(LocallyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic40 _ _ _ fact1490 fact1478 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1492 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic23 _ _ _ fact1479 fact1473 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact1493 : TopologyByExample.TotallyPathDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1492 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1494 : ¬(LocallyPathConnectedSpace (Ultrafilter ℕ)) :=
  propLogic9 _ _ _ fact1493 fact1478 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1495 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1471 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1496 : RegularSpace (Ultrafilter ℕ) :=
  propLogic15 _ _ _ fact1473 fact1495 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1497 : ¬(SecondCountableTopology (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact1481 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Ultrafilter ℕ)))
theorem fact1498 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1499 : T0Space (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1480 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Ultrafilter ℕ)))
theorem fact1500 : T25Space (Ultrafilter ℕ) :=
  propLogic4 _ _ fact1489 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Ultrafilter ℕ)))
theorem fact1501 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic56 _ _ _ _ fact1473 fact1490 fact1495 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1502 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact458 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1503 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic46 _ _ _ fact395 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1504 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact470 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1505 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact401 fact977 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1506 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact402 fact978 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1507 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact403 fact981 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1508 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact456 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1509 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact410 fact488 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1510 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic46 _ _ _ fact411 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1511 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic46 _ _ _ fact413 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1512 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact414 fact502 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1513 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic46 _ _ _ fact412 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1514 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact469 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1515 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic46 _ _ _ fact418 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1516 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic46 _ _ _ fact417 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1517 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact420 fact473 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1518 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact457 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1519 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic59 _ _ _ fact421 fact466 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1520 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact467 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1521 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact497 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1522 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic62 _ _ _ fact537 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1523 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact458 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1524 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1523 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1525 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1019 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1526 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact470 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1527 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1526 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1528 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact992 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1529 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1530 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ _ fact977 fact1529 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1531 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic86 _ _ _ fact1528 fact1530 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1532 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1528 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1533 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1534 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ _ fact978 fact1533 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1535 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic86 _ _ _ fact1532 fact1534 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1536 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1005 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1537 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact456 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1538 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1537 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1539 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1540 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1539 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1541 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ _ fact488 fact1540 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1542 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic86 _ _ _ fact1016 fact1541 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1543 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2771 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2771
  (by
    let X := ℕ
    let h_infinite := h2771
    exact (inferInstance))
theorem fact1544 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2773 : Countable ℕ := inferInstance
  let : Countable ℕ := h2773
  have h2774 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2774
  (by
    let X := ℕ
    let h_countable := h2773
    let h_infinite := h2774
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1545 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic32 _ _ _ fact1543 fact1544 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1546 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact1545 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1547 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic62 _ _ _ fact1546 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1548 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1547 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1549 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1021 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1550 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic23 _ _ _ fact992 fact993 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1551 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1552 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ _ fact502 fact1551 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1553 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic86 _ _ _ fact1550 fact1552 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1554 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1020 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1555 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact469 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1556 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1555 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1557 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1005 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact1558 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1557 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1559 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1560 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1561 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1560 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1562 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ _ fact518 fact1561 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1563 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic86 _ _ _ fact1559 fact1562 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1564 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1037 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1565 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact457 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1566 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1565 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1567 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1568 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1567 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1569 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1568 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1570 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ _ fact466 fact1569 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1571 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic86 _ _ _ fact1033 fact1570 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1572 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact467 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1573 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1572 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1574 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact497 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1575 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1574 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1576 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic46 _ _ _ fact537 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1577 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ _ fact1576 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1578 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1579 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic59 _ _ _ fact985 fact1578 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1580 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic86 _ _ _ fact1025 fact1579 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1581 : ¬(CompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic46 _ _ _ fact699 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1582 : ¬(CompletelyNormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic46 _ _ _ fact704 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1583 : CompletelyRegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact712 fact922 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1584 : CountablyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact717 fact924 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1585 : ¬(LindelofSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic46 _ _ _ fact728 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1586 : NormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact740 fact937 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1587 : RegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact743 fact938 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1588 : SeqCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact754 fact940 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1589 : ¬(SigmaCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic46 _ _ _ fact756 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1590 : ¬(T0Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic62 _ _ _ fact942 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1591 : ¬(T1Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic62 _ _ _ fact943 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1592 : ¬(T2Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic62 _ _ _ fact934 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1593 : ¬(TotallyDisconnectedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic62 _ _ _ fact944 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1594 : ¬(TotallySeparatedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic62 _ _ _ fact945 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1595 : ¬(T25Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic62 _ _ _ fact946 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1596 : WeaklyLocallyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact780 fact947 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1597 : ZeroDimensionalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic59 _ _ _ fact781 fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1598 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic86 _ _ _ fact922 fact1475 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1599 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic86 _ _ _ fact924 fact1476 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1600 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic86 _ _ _ fact937 fact1482 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1601 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic86 _ _ _ fact938 fact1496 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1602 : TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic86 _ _ _ fact939 fact1498 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1603 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic73 _ _ _ fact1483 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1604 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic77 _ _ _ fact942 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1605 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic77 _ _ _ fact943 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1606 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic77 _ _ _ fact934 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1607 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic77 _ _ _ fact944 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1608 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic77 _ _ _ fact945 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1609 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic77 _ _ _ fact946 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1610 : WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic86 _ _ _ fact947 fact1495 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1611 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic86 _ _ _ fact921 fact1501 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1612 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact1613 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1614 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1613 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact1615 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1614 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact1616 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact1617 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact1616 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1618 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic41 _ _ _ _ fact1612 fact1615 fact1617 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1619 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact1618 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1620 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic10 _ _ fact1619 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Appert)))
theorem fact1621 : Countable TopologyByExample.Appert := inferInstance
theorem fact1622 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1623 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1622 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact1624 : NormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1623 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact1625 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic87 _ _ _ _ fact1621 fact1615 fact1624 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1626 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic8 _ _ fact1625 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1627 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic0 _ _ fact1626 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1628 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1621 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1629 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact1613 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1630 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic88 _ _ _ _ _ fact1624 fact1614 fact1628 fact1629 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact1631 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact1630 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1632 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic89 _ _ fact1631 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1633 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1634 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic0 _ _ fact1633 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1635 : LindelofSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1621 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1636 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic9 _ _ _ fact1635 fact1619 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact1637 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic7 _ _ fact1636 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact1638 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic25 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1639 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic8 _ _ fact1635 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1640 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic40 _ _ _ fact1629 fact1617 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1641 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic10 _ _ fact1640 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Appert)))
theorem fact1642 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact1625 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1643 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic90 _ _ _ fact1624 fact1642 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1644 : RegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1631 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact1645 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic4 _ _ fact1644 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Appert)))
theorem fact1646 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic20 _ _ _ fact1615 fact1617 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1647 : ¬(Finite TopologyByExample.Appert) :=
  propLogic3 _ _ fact1646 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact1648 : ¬(SeqCompactSpace TopologyByExample.Appert) :=
  propLogic37 _ _ _ fact1612 fact1647 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact1649 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic7 _ _ fact1648 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1650 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic8 _ _ fact1628 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1651 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1622 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact1652 : T0Space TopologyByExample.Appert :=
  propLogic4 _ _ fact1651 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact1653 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic89 _ _ fact1652 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Appert)))
theorem fact1654 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic89 _ _ fact1615 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Appert)))
theorem fact1655 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic4 _ _ fact1614 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Appert)))
theorem fact1656 : T25Space TopologyByExample.Appert :=
  propLogic4 _ _ fact1613 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1657 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic89 _ _ fact1656 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1658 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic91 _ _ fact1619 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1659 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact877 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1660 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic10 _ _ fact1659 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1661 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact850 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1662 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact1661 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1663 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact849 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1664 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact849 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1665 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic15 _ _ _ fact1663 fact1664 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1666 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact875 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1667 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1666 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1668 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic15 _ _ _ fact1665 fact1667 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1669 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic89 _ _ fact1668 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1670 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1671 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact1670 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1672 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact876 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1673 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact1672 fact1659 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1674 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact1673 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1675 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact876 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1676 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact1675 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1677 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1678 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact1672 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1679 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact869 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1680 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic10 _ _ fact880 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1681 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact849 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1682 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1681 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1683 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1664 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1684 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact876 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1685 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic92 _ _ _ _ fact1682 fact1683 fact1684 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1686 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact850 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1687 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic90 _ _ _ fact1665 fact1686 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1688 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact895 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1689 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic16 _ _ _ fact849 fact1659 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1690 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact1689 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1691 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact877 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1692 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1666 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1693 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic89 _ _ fact1692 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1694 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic89 _ _ fact1666 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1695 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact849 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1696 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact1695 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1697 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1696 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1698 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic89 _ _ fact1697 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1699 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic91 _ _ fact1659 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1700 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1701 : Nonempty (CofiniteTopology ℕ) := by
  have h3070 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3070
  have h3069 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3070
    exact (inferInstance))
  exact h3069
theorem fact1702 : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h3071 : Nonempty (CofiniteTopology ℕ) := condition1701
  propLogic4 _ _ fact1700 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem fact1703 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h3078 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3078
  (by
    let X := ℕ
    let h_infinite := h3078
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1704 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1703 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1705 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1544 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1706 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ _ fact1704 fact1705 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1707 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1706 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1708 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic10 _ _ fact1707 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1709 : Countable (CofiniteTopology ℕ) :=
  have h3088 : Countable ℕ := inferInstance
  let : Countable ℕ := h3088
  (by
    let X := ℕ
    let h_countable := h3088
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1710 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h3091 : Countable ℕ := inferInstance
  let : Countable ℕ := h3091
  (by
    let X := ℕ
    let h_countable := h3091
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1711 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h3093 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3093
  (by
    let X := ℕ
    let h_infinite := h3093
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1712 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1713 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h3094 : Nonempty (CofiniteTopology ℕ) := condition1701
  propLogic93 _ _ _ _ _ _ fact1700 fact1710 fact1567 fact1711 fact1712 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1714 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic6 _ _ _ fact1709 fact1713 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1715 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic91 _ _ fact1714 («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1716 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1717 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact1716 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem fact1718 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1710 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1719 : FirstCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1718 («conditional_rule.uniform-cone-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1720 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1721 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1710 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1722 : LindelofSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1721 («conditional_rule.uniform-cone-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1723 : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1539 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1724 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic10 _ _ fact1545 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1725 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h3119 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3119
  (by
    let X := ℕ
    let h_infinite := h3119
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1726 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1725 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1727 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic10 _ _ fact1726 («conditional_rule.uniform-cone-metrizable-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1728 : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic10 _ _ fact1706 («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1729 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1707 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1730 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact1729 («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1731 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1725 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1732 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic6 _ _ _ fact1568 fact1731 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1733 : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic10 _ _ fact1732 («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1734 : SecondCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1710 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1735 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1560 («conditional_rule.uniform-cone-separable» (X := (CofiniteTopology ℕ)))
theorem fact1736 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1737 : SeqCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1736 («conditional_rule.uniform-cone-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1738 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1700 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1739 : SigmaCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1738 («conditional_rule.uniform-cone-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1740 : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic89 _ _ fact1568 («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem fact1741 : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic89 _ _ fact1567 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem fact1742 : ¬(T2Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic10 _ _ fact1725 («conditional_rule.uniform-cone-t2-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1743 : ¬(T25Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic91 _ _ fact1731 («conditional_rule.uniform-cone-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1744 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic89 _ _ fact1700 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1745 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic10 _ _ fact1225 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1746 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic10 _ _ fact1234 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1747 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic91 _ _ fact1237 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1748 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1749 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic0 _ _ fact1748 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))))
theorem fact1750 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic7 _ _ fact1240 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1751 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic7 _ _ fact1248 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1752 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic8 _ _ fact1250 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1753 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic10 _ _ fact1251 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1754 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic10 _ _ fact1253 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1755 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic90 _ _ _ fact1262 fact1244 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1756 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic7 _ _ fact1263 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1757 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic10 _ _ fact1264 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1758 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic10 _ _ fact1267 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1759 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic7 _ _ fact1270 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1760 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic7 _ _ fact1271 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1761 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic7 _ _ fact1272 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1762 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic91 _ _ fact1225 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1763 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic62 _ _ _ fact987 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1764 : ¬(CompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1763 («conditional_rule.uniform-cone-compact-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1765 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1707 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1766 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1765 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1767 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1714 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1768 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic91 _ _ fact1767 («conditional_rule.uniform-cone-completely-regular» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1769 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1700 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1770 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1769 fact1001 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1771 : CountablyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact1770 («conditional_rule.uniform-cone-countably-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1772 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic62 _ _ _ fact1006 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1773 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1772 («conditional_rule.uniform-cone-first-countable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1774 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic62 _ _ _ fact1010 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1775 : ¬(LindelofSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1774 («conditional_rule.uniform-cone-lindelof» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1776 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1539 fact1017 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1777 : LocallyConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic4 _ _ fact1776 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1778 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1545 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1779 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1778 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1780 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1726 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1781 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1780 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1782 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1706 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1783 : ¬(NormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1782 («conditional_rule.uniform-cone-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1784 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1729 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1785 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1784 («conditional_rule.uniform-cone-perfectly-normal» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1786 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1732 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1787 : ¬(RegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1786 («conditional_rule.uniform-cone-regular-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1788 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic62 _ _ _ fact1028 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1789 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1788 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1790 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic62 _ _ _ fact1029 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1791 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1790 («conditional_rule.uniform-cone-separable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1792 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic62 _ _ _ fact1030 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1793 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1792 («conditional_rule.uniform-cone-sequentially-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1794 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic62 _ _ _ fact1032 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1795 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1794 («conditional_rule.uniform-cone-sigma-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1796 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1568 fact1034 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1797 : T0Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic89 _ _ fact1796 («conditional_rule.uniform-cone-t0» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1798 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic59 _ _ _ fact1567 fact1035 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1799 : T1Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic89 _ _ fact1798 («conditional_rule.uniform-cone-t1» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1800 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1725 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1801 : ¬(T2Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1800 («conditional_rule.uniform-cone-t2-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1802 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ _ fact1731 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1803 : ¬(T25Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic91 _ _ fact1802 («conditional_rule.uniform-cone-urysohn» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1804 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic91 _ _ fact1763 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1805 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1806 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic62 _ _ _ fact1805 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1807 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ fact1806 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1808 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact1019 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1809 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ fact1808 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1810 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1811 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3288 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h3287 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1810 h3288
    exact h3287
theorem fact1812 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1813 : RegularSpace TopologyByExample.LongLine :=
  propLogic15 _ _ _ fact1811 fact1812 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1814 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic15 _ _ _ fact1813 fact1812 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1815 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact995 fact1814 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1816 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ fact1815 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1817 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1818 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1817 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1819 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1528 fact1818 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1820 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic8 _ _ fact1819 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1821 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact1005 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1822 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1821 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1823 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic29 _ _ _ fact1818 fact1805 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1824 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic62 _ _ _ fact1823 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1825 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1824 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1826 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1827 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1826 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1828 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1827 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1829 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1016 fact1828 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1830 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1829 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1831 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1015 fact1827 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1832 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic12 _ _ fact1831 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1833 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact1021 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1834 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ fact1833 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1835 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3329 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h3328 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1810 h3329
    exact h3328
theorem fact1836 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1835 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1837 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1550 fact1836 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1838 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1818 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1839 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1532 fact1838 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1840 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ fact1837 fact1839 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1841 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact1020 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1842 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1841 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1843 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1026 fact1813 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1844 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1843 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1845 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact1557 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1846 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ fact1845 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1847 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1848 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1847 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1849 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic62 _ _ _ fact1848 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1850 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1849 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1851 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic46 _ _ _ fact1037 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1852 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1851 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1853 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1823 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1854 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic62 _ _ _ fact1853 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1855 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1854 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1856 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1811 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1857 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1856 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1858 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1033 fact1857 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1859 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ fact1858 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1860 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1002 fact1856 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1861 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ fact1860 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1862 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact993 fact1811 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1863 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1862 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1864 : T25Space TopologyByExample.LongLine :=
  propLogic19 _ _ _ fact1857 fact1813 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1865 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic59 _ _ _ fact1046 fact1864 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1866 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ fact1865 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1867 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic91 _ _ fact1806 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1868 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1869 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1870 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic18 _ _ _ fact1868 fact1869 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1871 : T2Space TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1870 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1872 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1873 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic20 _ _ _ fact1871 fact1872 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1874 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1872 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1875 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1868 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1876 : TotallyDisconnectedSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1870 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1877 : ¬(TopologyByExample.FullyT4Space TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1872 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1878 : ¬(DiscreteTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1877 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.VaughanSpace)))
theorem fact1879 : ¬(PreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic20 _ _ _ fact1876 fact1878 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.VaughanSpace)))
theorem fact1880 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1881 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1882 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1881 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1883 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1884 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1883 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1885 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1875 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1886 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic39 _ _ _ fact1885 fact1872 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1887 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1874 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1888 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic20 _ _ _ fact1868 fact1887 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1889 : ¬(LocallyPathConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1888 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1890 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1879 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1891 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1880 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1892 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1891 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1893 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1884 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1894 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic19 _ _ _ fact1893 fact1882 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1895 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact1886 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1896 : T1Space TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1871 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1897 : T25Space TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1870 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1898 : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
theorem fact1899 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h3439 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition857
  propLogic0 _ _ fact1666 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1900 : T1Space TopologyByExample.CountableBouquet := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1901 : Nonempty TopologyByExample.CountableBouquet := by
  have h3442 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h3442
theorem fact1902 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h3443 : Nonempty TopologyByExample.CountableBouquet := condition1901
  propLogic0 _ _ fact1900 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact1903 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic94 _ _ _ _ _ fact1899 fact1902 fact1659 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1904 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic95 _ _ _ _ _ fact1899 fact1902 fact851 fact853 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1905 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact853 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1906 : R0Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1900 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1907 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic15 _ _ _ fact1905 fact1906 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1908 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic95 _ _ _ _ _ fact1899 fact1902 fact1668 fact1907 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1909 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1910 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1911 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1910 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1912 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic95 _ _ _ _ _ fact1899 fact1902 fact1909 fact1911 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1913 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic94 _ _ _ _ _ fact1899 fact1902 fact1673 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1914 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic96 _ _ _ _ _ fact1899 fact1902 fact863 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1915 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1916 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact1915 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1917 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic97 _ _ _ _ _ fact1899 fact1902 fact1672 fact1916 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1918 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic97 _ _ _ _ _ fact1899 fact1902 fact869 fact871 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1919 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic98 _ _ _ _ _ fact1899 fact1902 fact880 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1920 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic97 _ _ _ _ _ fact1899 fact1902 fact1665 fact1905 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1921 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact1922 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1921 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1923 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h3479 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition857
  propLogic3 _ _ fact1922 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1924 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic39 _ _ _ fact875 fact1923 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1925 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic98 _ _ _ _ _ fact1899 fact1902 fact1924 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1926 : PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic97 _ _ _ _ _ fact1899 fact1902 fact850 fact852 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1927 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1907 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1928 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic97 _ _ _ _ _ fact1899 fact1902 fact1681 fact1927 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1929 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic99 _ _ _ _ _ fact1899 fact1902 fact891 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1930 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic97 _ _ _ _ _ fact1899 fact1902 fact895 fact896 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1931 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic98 _ _ _ _ _ fact1899 fact1902 fact1689 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1932 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic98 _ _ _ _ _ fact1899 fact1902 fact877 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1933 : ¬(LocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic44 _ _ _ _ fact1909 fact849 fact877 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1934 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic16 _ _ _ fact1681 fact1933 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1935 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic98 _ _ _ _ _ fact1899 fact1902 fact1934 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact1936 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1937 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1938 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic100 _ _ _ _ _ fact1007 fact1936 fact992 fact1937 («conditional_rule.wedge-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1939 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic101 _ _ _ _ _ fact1007 fact1936 fact1019 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1940 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3513 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition857
  propLogic60 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1941 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic102 _ _ _ _ _ fact1007 fact1936 fact1940 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1942 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1943 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic100 _ _ _ _ _ fact1007 fact1936 fact1528 fact1942 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1944 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic101 _ _ _ _ _ fact1007 fact1936 fact1005 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1945 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact992 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1946 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1945 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1947 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1948 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic103 _ _ _ _ _ fact1007 fact1936 fact1946 fact1947 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1949 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact869 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1950 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic103 _ _ _ _ _ fact1007 fact1936 fact1016 fact1949 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1951 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact880 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1952 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic104 _ _ _ _ _ fact1007 fact1936 fact1951 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1953 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic105 _ _ _ _ _ fact1007 fact1936 fact1021 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1954 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1955 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic103 _ _ _ _ _ fact1007 fact1936 fact1550 fact1954 («conditional_rule.wedge-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1956 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic105 _ _ _ _ _ fact1007 fact1936 fact1020 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1957 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3548 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition857
  propLogic60 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1958 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic104 _ _ _ _ _ fact1007 fact1936 fact1957 («conditional_rule.wedge-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1959 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic105 _ _ _ _ _ fact1007 fact1936 fact1557 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1960 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact895 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1961 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic103 _ _ _ _ _ fact1007 fact1936 fact1559 fact1960 («conditional_rule.wedge-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1962 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic105 _ _ _ _ _ fact1007 fact1936 fact1037 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1963 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1964 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic103 _ _ _ _ _ fact1007 fact1936 fact1945 fact1963 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1965 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact1692 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1966 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic103 _ _ _ _ _ fact1007 fact1936 fact1033 fact1965 («conditional_rule.wedge-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1967 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3569 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition857
  propLogic60 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1968 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic104 _ _ _ _ _ fact1007 fact1936 fact1967 («conditional_rule.wedge-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1969 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3574 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition857
  propLogic60 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1970 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic104 _ _ _ _ _ fact1007 fact1936 fact1969 («conditional_rule.wedge-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1971 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3579 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition857
  propLogic60 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1972 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic104 _ _ _ _ _ fact1007 fact1936 fact1971 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1973 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1974 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic103 _ _ _ _ _ fact1007 fact1936 fact1025 fact1973 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
